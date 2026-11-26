"""
Standalone Python 3 (stdlib-only) DIMACS CNF encoder for finite-graph packing colorings:
  1. kind == "tri2q" (params={"radius": r}):
     2-quasi-packing k-coloring of B_r^T(0) = {(x, y) in Z^2 : |x| + |y| + |x+y| <= 2r},
     distance d(u, v) = (|dx| + |dy| + |dx+dy|) // 2, threshold D(c) = max(1, c - 1).
  2. kind == "rect" (params={"rows": m, "cols": n}):
     Standard packing k-coloring of P_m □ P_n = {0..m-1} x {0..n-1},
     distance d(u, v) = |dx| + |dy|, threshold D(c) = c.

Finite-Graph Equisatisfiability Proof:
  - Soundness (CNF SAT => valid finite-graph coloring):
    Every vertex has an ALO clause over non-singleton colors 1..c0-1 plus singleton
    indicator h_v (when c0 <= k), and the singleton transition decoder assigns every
    h_v = 1 vertex at least one color c in c0..k while guaranteeing via forward Sinz
    monotonicity that each singleton color is used by at most one vertex. Every pair
    u != v with d(u, v) <= D(c) for c < c0 is excluded directly (D(c) <= 2 or |V| <= 16)
    or via exact diameter-<=D(c) lattice-ball tiles + tile/vertex-tile/residual binary
    clauses. Thus c(v) = min{t : var_map[(x, y, t)] is True} is always a valid coloring.
  - Completeness (valid finite-graph coloring => CNF SAT):
    Given any valid 1-color-per-vertex coloring c of G, apply steps in order:
      1. Run greedy downward-shift recoloring for t = 1..t_max (t_max < c0): while any
         vertex v has c(v) > t and no u != v with d(u, v) <= D(t) has c(u) = t, set
         c(v) <- t. In tri2q with k >= 2 and c0 > 2, if c(0, 0) == 2, globally swap
         colors 1 and 2 (valid since D(1) = D(2) = 1, yielding c(0, 0) = 1) and run
         greedy downward-shift again; c(0, 0) remains 1 != 2 and all maximality clauses
         for 1..t_max hold at every vertex.
      2. Apply gamma* in Aut(G) (D6 for B_r^T(0), fixing (0, 0); D4 for square rect;
         D2 for non-square rect) minimizing (f(w_0), ..., f(w_{m-1})) lexicographically,
         where f(v) = min(c(v), c_sym + 1) and c_sym < c0. Automorphisms preserve
         validity, maximality, and c(0, 0) != 2, and Union-Find skips only pairs forced
         equal by prior comparisons; all unary lex-leader clauses and the implied tri2q
         2-clause (x_{(0,0),1} | x_{(1,0),1}) hold.
      3. Permute singleton colors c0..k (each used <= 1 time since D(c) >= diam(G))
         into canonical vertex order v_0..v_{N-1}. Because all constraints in Steps 1-2
         depend only on colors < c0, Steps 1-2 remain satisfied alongside the collapsed
         h_v Sinz counter and transition decoder.
      4. Local forced-high-color lemmas (K_3 -> c>=3, T_2^+- -> c>=4 in tri2q; 2x2 -> c>=3,
         2x3/3x2 -> c>=4 in rect) and concentric-ball clique shields (sum_{v in Q} [c(v) >=
         c_cut] <= k - c_cut + 1 where D(c_cut) >= diam(Q)) hold for every valid coloring.
"""

from __future__ import annotations


def _build_graph(kind: str, params: dict) -> tuple[list[tuple[int, int]], int]:
    """Return center-outward vertex list and exact finite-graph diameter."""
    if kind == "tri2q":
        if "radius" not in params:
            raise ValueError("tri2q requires params['radius']")
        r = int(params["radius"])
        if r < 0:
            raise ValueError(f"radius must be >= 0, got {r}")
        limit = 2 * r
        verts = [
            (x, y)
            for x in range(-r, r + 1)
            for y in range(-r, r + 1)
            if abs(x) + abs(y) + abs(x + y) <= limit
        ]
        verts.sort(
            key=lambda p: (
                (abs(p[0]) + abs(p[1]) + abs(p[0] + p[1])) // 2,
                p[0] * p[0] + p[0] * p[1] + p[1] * p[1],
                -p[0],
                -p[1],
            )
        )
        return verts, 2 * r

    if kind == "rect":
        if "rows" not in params or "cols" not in params:
            raise ValueError("rect requires params['rows'] and params['cols']")
        m = int(params["rows"])
        n = int(params["cols"])
        if m < 1 or n < 1:
            raise ValueError(f"rows and cols must be >= 1, got ({m}, {n})")
        verts = [(x, y) for x in range(m) for y in range(n)]
        rm1 = m - 1
        cm1 = n - 1
        verts.sort(
            key=lambda p: (
                (2 * p[0] - rm1) ** 2 + (2 * p[1] - cm1) ** 2,
                p[0],
                p[1],
            )
        )
        return verts, rm1 + cm1

    raise ValueError(f"Unsupported kind: {kind!r}")


def _conflict_radius(kind: str, c: int) -> int:
    if kind == "tri2q":
        return 1 if c <= 2 else c - 1
    return c


def _exact_subset_diameter(kind: str, subset_coords: list[tuple[int, int]]) -> int:
    if len(subset_coords) <= 1:
        return 0
    if kind == "tri2q":
        xs = [p[0] for p in subset_coords]
        ys = [p[1] for p in subset_coords]
        zs = [-(p[0] + p[1]) for p in subset_coords]
        return max(max(xs) - min(xs), max(ys) - min(ys), max(zs) - min(zs))
    us = [p[0] + p[1] for p in subset_coords]
    vs = [p[0] - p[1] for p in subset_coords]
    return max(max(us) - min(us), max(vs) - min(vs))


def _assign_ball_tile(kind: str, x: int, y: int, s: int) -> tuple[int, int]:
    """Map (x, y) to its unique center index (a, b) in the exact lattice s-ball tiling."""
    if kind == "rect":
        ns = 2 * s * s + 2 * s + 1
        a0 = round(((s + 1) * x + s * y) / ns)
        b0 = round((-s * x + (s + 1) * y) / ns)
        for da in (0, -1, 1):
            for db in (0, -1, 1):
                a = a0 + da
                b = b0 + db
                cx = a * (s + 1) - b * s
                cy = a * s + b * (s + 1)
                if abs(x - cx) + abs(y - cy) <= s:
                    return (a, b)
    else:
        ns = 3 * s * s + 3 * s + 1
        a0 = round(((2 * s + 1) * x + s * y) / ns)
        b0 = round((-s * x + (s + 1) * y) / ns)
        for da in (0, -1, 1):
            for db in (0, -1, 1):
                a = a0 + da
                b = b0 + db
                cx = a * (s + 1) - b * s
                cy = a * s + b * (2 * s + 1)
                dx = x - cx
                dy = y - cy
                if (abs(dx) + abs(dy) + abs(dx + dy)) // 2 <= s:
                    return (a, b)
    raise RuntimeError(f"Failed to tile ({x}, {y}) for kind={kind}, s={s}")


def _symmetry_data(
    kind: str,
    params: dict,
    verts: list[tuple[int, int]],
    coord_to_idx: dict[tuple[int, int], int],
) -> tuple[list[int], list[list[int]]]:
    """Return (sym_verts, non_identity_automorphisms) for the exact finite graph."""
    n = len(verts)
    if n <= 1:
        return [], []

    ident = tuple(range(n))
    seen: set[tuple[int, ...]] = {ident}
    syms: list[list[int]] = []

    if kind == "tri2q":
        r = int(params["radius"])
        if r < 1:
            return [], []
        cube_perms = (
            (0, 1),
            (0, 2),
            (1, 0),
            (1, 2),
            (2, 0),
            (2, 1),
        )
        for sign in (1, -1):
            for p0, p1 in cube_perms:
                perm = [0] * n
                for idx, (x, y) in enumerate(verts):
                    cube = (x, y, -x - y)
                    perm[idx] = coord_to_idx[(sign * cube[p0], sign * cube[p1])]
                key = tuple(perm)
                if key not in seen:
                    seen.add(key)
                    syms.append(perm)

        sym_coords = [(1, 0), (0, 1), (1, -1), (-1, 1), (0, -1), (-1, 0)]
        if r >= 2:
            sym_coords.extend(
                [(1, 1), (2, -1), (-1, 2), (1, -2), (-2, 1), (-1, -1)]
            )
        return [coord_to_idx[c] for c in sym_coords], syms

    m = int(params["rows"])
    cols = int(params["cols"])
    raw_maps = [
        lambda x, y: (m - 1 - x, y),
        lambda x, y: (x, cols - 1 - y),
        lambda x, y: (m - 1 - x, cols - 1 - y),
    ]
    if m == cols:
        raw_maps.extend(
            [
                lambda x, y: (y, x),
                lambda x, y: (cols - 1 - y, x),
                lambda x, y: (y, m - 1 - x),
                lambda x, y: (cols - 1 - y, m - 1 - x),
            ]
        )

    for fn in raw_maps:
        perm = [coord_to_idx[fn(x, y)] for (x, y) in verts]
        key = tuple(perm)
        if key not in seen:
            seen.add(key)
            syms.append(perm)

    if not syms:
        return [], []

    # Collect complete non-fixed orbits near the center (verts is center-sorted).
    sym_verts: list[int] = []
    used: set[int] = set()
    for idx in range(n):
        if idx in used:
            continue
        orbit = [idx]
        orbit_set = {idx}
        for perm in syms:
            img = perm[idx]
            if img not in orbit_set:
                orbit_set.add(img)
                orbit.append(img)
        if len(orbit) == 1:
            continue
        for u in orbit:
            used.add(u)
            sym_verts.append(u)
        if len(sym_verts) >= 12:
            break
    return sym_verts, syms


def generate_cnf(kind: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    """
    Generate an equisatisfiable DIMACS CNF for packing / 2-quasi-packing k-coloring.

    Args:
        kind: "tri2q" (params={"radius": r}) or "rect" (params={"rows": m, "cols": n}).
        params: dict of integer dimensions.
        k: number of colors (integer >= 1).

    Returns:
        (nvars, clauses, var_map)
        - nvars: total number of DIMACS variables (int >= 1).
        - clauses: list of non-empty lists of non-zero int literals in [-nvars, nvars].
        - var_map: dict mapping (x, y, c) -> positive int DIMACS variable ID.
    """
    if isinstance(k, bool) or not isinstance(k, int) or k < 1:
        raise ValueError(f"k must be an integer >= 1, got {k!r}")

    verts, diam = _build_graph(kind, params)
    n = len(verts)
    coord_to_idx = {coord: idx for idx, coord in enumerate(verts)}

    clauses: list[list[int]] = []
    next_var = 0

    def new_var() -> int:
        nonlocal next_var
        next_var += 1
        return next_var

    # Allocate primary variables var_map[(x, y, c)] in center-outward vertex order.
    var_map: dict[tuple[int, int, int], int] = {}
    xvar: list[list[int]] = [[0] * (k + 1) for _ in range(n)]
    for i, (x, y) in enumerate(verts):
        row = xvar[i]
        for c in range(1, k + 1):
            vid = new_var()
            var_map[(x, y, c)] = vid
            row[c] = vid

    # Precompute exact finite-graph distance matrix.
    dist_mat: list[list[int]] = [[0] * n for _ in range(n)]
    if kind == "tri2q":
        for i in range(n):
            xi, yi = verts[i]
            di = dist_mat[i]
            for j in range(i + 1, n):
                dx = xi - verts[j][0]
                dy = yi - verts[j][1]
                d = (abs(dx) + abs(dy) + abs(dx + dy)) // 2
                di[j] = d
                dist_mat[j][i] = d
    else:
        for i in range(n):
            xi, yi = verts[i]
            di = dist_mat[i]
            for j in range(i + 1, n):
                d = abs(xi - verts[j][0]) + abs(yi - verts[j][1])
                di[j] = d
                dist_mat[j][i] = d

    # Identify singleton colors c0..k where D(c) >= diam(G).
    c0 = k + 1
    for c in range(1, k + 1):
        if _conflict_radius(kind, c) >= diam:
            c0 = c
            break
    s_sing = k - c0 + 1

    # Collapsed singleton indicator h_vars[i] <=> vertex i uses a color in c0..k.
    h_vars: list[int] | None
    if s_sing == 0:
        h_vars = None
    elif s_sing == 1:
        h_vars = [xvar[i][k] for i in range(n)]
    else:
        h_vars = [new_var() for _ in range(n)]

    def add_at_most_k(lits: list[int], bound: int) -> None:
        m_len = len(lits)
        if bound >= m_len:
            return
        if bound == 0:
            for lit in lits:
                clauses.append([-lit])
            return
        if bound == 1:
            if m_len <= 4:
                for a in range(m_len):
                    la = -lits[a]
                    for b in range(a + 1, m_len):
                        clauses.append([la, -lits[b]])
                return
            prev = lits[0]
            for idx in range(1, m_len - 1):
                li = lits[idx]
                curr = new_var()
                clauses.append([-li, curr])
                clauses.append([-prev, curr])
                clauses.append([-li, -prev])
                prev = curr
            clauses.append([-lits[m_len - 1], -prev])
            return

        prev_row: list[int] = [lits[0]]
        for idx in range(1, m_len):
            li = lits[idx]
            if idx >= bound:
                clauses.append([-li, -prev_row[bound - 1]])
            if idx == m_len - 1:
                break
            top_prev = len(prev_row)
            top_curr = min(idx + 1, bound)
            curr_row = [new_var() for _ in range(top_curr)]
            clauses.append([-li, curr_row[0]])
            clauses.append([-prev_row[0], curr_row[0]])
            for j in range(1, top_curr):
                clauses.append([-li, -prev_row[j - 1], curr_row[j]])
                if j < top_prev:
                    clauses.append([-prev_row[j], curr_row[j]])
            prev_row = curr_row

    # 1. At-Least-One (ALO) color per vertex.
    for i in range(n):
        alo = xvar[i][1:c0]
        if h_vars is not None:
            alo.append(h_vars[i])
        clauses.append(alo)

    # 2. Singleton color constraints: AMO for s_sing == 1, or collapsed counter + decoder.
    if s_sing == 1 and h_vars is not None:
        add_at_most_k(h_vars, 1)
    elif s_sing >= 2 and h_vars is not None:
        s_eff = min(s_sing, n)
        r_rows: list[list[int]] = []
        if n >= 2:
            r_rows.append([h_vars[0]])
            for i in range(1, n - 1):
                hi = h_vars[i]
                prev_row = r_rows[i - 1]
                top_prev = len(prev_row)
                top_curr = min(i + 1, s_eff)
                curr_row = [new_var() for _ in range(top_curr)]
                clauses.append([-hi, curr_row[0]])
                clauses.append([-prev_row[0], curr_row[0]])
                for j in range(1, top_curr):
                    clauses.append([-hi, -prev_row[j - 1], curr_row[j]])
                    if j < top_prev:
                        clauses.append([-prev_row[j], curr_row[j]])
                r_rows.append(curr_row)

            for i in range(s_eff, n):
                clauses.append([-h_vars[i], -r_rows[i - 1][s_eff - 1]])

        # Link rank j (1..s_sing) to var_map[(x, y, c0 + j - 1)].
        for i in range(n):
            hi = h_vars[i]
            row = xvar[i]
            max_j = min(i + 1, s_eff)
            for j in range(1, s_sing + 1):
                xij = row[c0 + j - 1]
                if j > max_j:
                    clauses.append([-xij])
                elif i == 0:
                    clauses.append([-xij, hi])
                    clauses.append([-hi, xij])
                else:
                    prev_row = r_rows[i - 1]
                    top_prev = len(prev_row)
                    if j == 1:
                        r_j = prev_row[0]
                        clauses.append([-xij, hi])
                        clauses.append([-xij, -r_j])
                        clauses.append([-hi, r_j, xij])
                    elif j <= top_prev:
                        r_jm1 = prev_row[j - 2]
                        r_j = prev_row[j - 1]
                        clauses.append([-xij, hi])
                        clauses.append([-xij, r_jm1])
                        clauses.append([-xij, -r_j])
                        clauses.append([-hi, -r_jm1, r_j, xij])
                    else:
                        r_jm1 = prev_row[j - 2]
                        clauses.append([-xij, hi])
                        clauses.append([-xij, r_jm1])
                        clauses.append([-hi, -r_jm1, xij])

    # 3. Distance exclusions for multi-use colors (1..c0 - 1).
    tiling_cache: dict[int, tuple[list[list[int]], list[tuple[int, int, int, int]]]] = {}

    def get_tiling(s_tile: int) -> tuple[list[list[int]], list[tuple[int, int, int, int]]]:
        cached = tiling_cache.get(s_tile)
        if cached is not None:
            return cached
        buckets: dict[tuple[int, int], list[int]] = {}
        for idx, (x, y) in enumerate(verts):
            buckets.setdefault(_assign_ball_tile(kind, x, y, s_tile), []).append(idx)
        tiles = list(buckets.values())
        pair_bounds: list[tuple[int, int, int, int]] = []
        n_tiles = len(tiles)
        for a in range(n_tiles):
            ta = tiles[a]
            for b in range(a + 1, n_tiles):
                tb = tiles[b]
                d_min = 10**9
                d_max = 0
                for u in ta:
                    du = dist_mat[u]
                    for v in tb:
                        d = du[v]
                        if d < d_min:
                            d_min = d
                        if d > d_max:
                            d_max = d
                pair_bounds.append((a, b, d_min, d_max))
        res = (tiles, pair_bounds)
        tiling_cache[s_tile] = res
        return res

    for c in range(1, c0):
        d_rad = _conflict_radius(kind, c)
        if d_rad <= 2 or n <= 16:
            for i in range(n):
                di = dist_mat[i]
                neg_vi = -xvar[i][c]
                for j in range(i + 1, n):
                    if di[j] <= d_rad:
                        clauses.append([neg_vi, -xvar[j][c]])
            continue

        # Exact lattice s-ball tiling (guaranteed tile diameter <= 2 * s_tile <= d_rad).
        if d_rad <= 7:
            s_tile = 1
        elif d_rad <= 11:
            s_tile = 2
        else:
            s_tile = min(d_rad // 4, 4)

        tiles, pair_bounds = get_tiling(s_tile)
        tile_or: list[int] = []
        for tile in tiles:
            m_t = len(tile)
            if m_t == 1:
                tile_or.append(xvar[tile[0]][c])
            elif m_t <= 4:
                y = new_var()
                lits = [xvar[u][c] for u in tile]
                for lit in lits:
                    clauses.append([-lit, y])
                for a in range(m_t):
                    la = -lits[a]
                    for b in range(a + 1, m_t):
                        clauses.append([la, -lits[b]])
                tile_or.append(y)
            else:
                # Integrated Sinz AMO + tile-OR summary (all binary clauses).
                lits = [xvar[u][c] for u in tile]
                prev = lits[0]
                for idx in range(1, m_t):
                    li = lits[idx]
                    curr = new_var()
                    clauses.append([-li, curr])
                    clauses.append([-prev, curr])
                    clauses.append([-li, -prev])
                    prev = curr
                tile_or.append(prev)

        for a, b, d_min, d_max in pair_bounds:
            if d_min > d_rad:
                continue
            ya = tile_or[a]
            yb = tile_or[b]
            if d_max <= d_rad:
                clauses.append([-ya, -yb])
                continue
            ta = tiles[a]
            tb = tiles[b]
            cov_a: set[int] = set()
            for u in ta:
                du = dist_mat[u]
                if max(du[v] for v in tb) <= d_rad:
                    clauses.append([-xvar[u][c], -yb])
                    cov_a.add(u)
            cov_b: set[int] = set()
            for v in tb:
                dv = dist_mat[v]
                if max(dv[u] for u in ta) <= d_rad:
                    clauses.append([-xvar[v][c], -ya])
                    cov_b.add(v)
            for u in ta:
                if u in cov_a:
                    continue
                du = dist_mat[u]
                neg_vu = -xvar[u][c]
                for v in tb:
                    if v in cov_b:
                        continue
                    if du[v] <= d_rad:
                        clauses.append([neg_vu, -xvar[v][c]])

    # 4. Proven local forced-high-color lemmas (colors >= 3 and >= 4).
    regions_h3: list[list[int]] = []
    regions_h4: list[list[int]] = []
    if kind == "tri2q":
        if k >= 3 and c0 >= 3:
            for x, y in verts:
                if (x + 1, y) in coord_to_idx and (x, y + 1) in coord_to_idx:
                    regions_h3.append(
                        [coord_to_idx[(x, y)], coord_to_idx[(x + 1, y)], coord_to_idx[(x, y + 1)]]
                    )
                if (x - 1, y) in coord_to_idx and (x, y - 1) in coord_to_idx:
                    regions_h3.append(
                        [coord_to_idx[(x, y)], coord_to_idx[(x - 1, y)], coord_to_idx[(x, y - 1)]]
                    )
        if k >= 4 and c0 >= 4:
            for x, y in verts:
                t_up = [(x, y), (x + 1, y), (x + 2, y), (x, y + 1), (x + 1, y + 1), (x, y + 2)]
                if all(p in coord_to_idx for p in t_up):
                    regions_h4.append([coord_to_idx[p] for p in t_up])
                t_dn = [(x, y), (x - 1, y), (x - 2, y), (x, y - 1), (x - 1, y - 1), (x, y - 2)]
                if all(p in coord_to_idx for p in t_dn):
                    regions_h4.append([coord_to_idx[p] for p in t_dn])
    else:
        rows = int(params["rows"])
        cols = int(params["cols"])
        if k >= 3 and c0 >= 3 and rows >= 2 and cols >= 2:
            for x in range(rows - 1):
                for y in range(cols - 1):
                    regions_h3.append(
                        [
                            coord_to_idx[(x, y)],
                            coord_to_idx[(x + 1, y)],
                            coord_to_idx[(x, y + 1)],
                            coord_to_idx[(x + 1, y + 1)],
                        ]
                    )
        if k >= 4 and c0 >= 4:
            if rows >= 2 and cols >= 3:
                for x in range(rows - 1):
                    for y in range(cols - 2):
                        regions_h4.append(
                            [
                                coord_to_idx[(x, y)],
                                coord_to_idx[(x, y + 1)],
                                coord_to_idx[(x, y + 2)],
                                coord_to_idx[(x + 1, y)],
                                coord_to_idx[(x + 1, y + 1)],
                                coord_to_idx[(x + 1, y + 2)],
                            ]
                        )
            if rows >= 3 and cols >= 2:
                for x in range(rows - 2):
                    for y in range(cols - 1):
                        regions_h4.append(
                            [
                                coord_to_idx[(x, y)],
                                coord_to_idx[(x, y + 1)],
                                coord_to_idx[(x + 1, y)],
                                coord_to_idx[(x + 1, y + 1)],
                                coord_to_idx[(x + 2, y)],
                                coord_to_idx[(x + 2, y + 1)],
                            ]
                        )

    h3_map: dict[int, int] = {}
    if regions_h3:
        used_h3 = sorted({idx for reg in regions_h3 for idx in reg})
        for idx in used_h3:
            row = xvar[idx]
            if c0 == 3 and h_vars is not None:
                hv = h_vars[idx]
                h3_map[idx] = hv
                clauses.append([-row[1], -hv])
                clauses.append([-row[2], -hv])
            else:
                hv = new_var()
                h3_map[idx] = hv
                clauses.append([-row[1], -hv])
                clauses.append([-row[2], -hv])
                hi_lits = row[3:c0]
                if h_vars is not None:
                    hi_lits.append(h_vars[idx])
                clauses.append([-hv] + hi_lits)
                for lit in hi_lits:
                    clauses.append([-lit, hv])
        for reg in regions_h3:
            clauses.append([h3_map[idx] for idx in reg])

    h4_map: dict[int, int] = {}
    if regions_h4:
        used_h4 = sorted({idx for reg in regions_h4 for idx in reg})
        for idx in used_h4:
            row = xvar[idx]
            if c0 == 4 and h_vars is not None:
                hv = h_vars[idx]
                h4_map[idx] = hv
                clauses.append([-row[3], -hv])
                if idx not in h3_map:
                    clauses.append([-row[1], -hv])
                    clauses.append([-row[2], -hv])
            else:
                hv = new_var()
                h4_map[idx] = hv
                clauses.append([-row[3], -hv])
                if idx in h3_map:
                    clauses.append([-hv, h3_map[idx]])
                else:
                    clauses.append([-row[1], -hv])
                    clauses.append([-row[2], -hv])
                hi_lits = row[4:c0]
                if h_vars is not None:
                    hi_lits.append(h_vars[idx])
                clauses.append([-hv] + hi_lits)
                for lit in hi_lits:
                    clauses.append([-lit, hv])
        for reg in regions_h4:
            clauses.append([h4_map[idx] for idx in reg])

    # 5. Downward-shift maximality (small multi-use colors < c0) + tri2q center break + low AMO.
    origin_idx = coord_to_idx.get((0, 0), -1) if kind == "tri2q" else -1
    tri2q_center_no_2 = kind == "tri2q" and k >= 2 and c0 > 2 and origin_idx >= 0
    if tri2q_center_no_2:
        clauses.append([-xvar[origin_idx][2]])

    if c0 > 2:
        for i in range(n):
            clauses.append([-xvar[i][1], -xvar[i][2]])
    if h_vars is not None:
        for i in range(n):
            if i not in h3_map:
                if c0 > 1:
                    clauses.append([-xvar[i][1], -h_vars[i]])
                if c0 > 2:
                    clauses.append([-xvar[i][2], -h_vars[i]])

    t_cap = 3 if kind == "tri2q" else 2
    t_max = min(t_cap, k - 1, c0 - 1)
    for t in range(1, t_max + 1):
        d_lim = _conflict_radius(kind, t)
        for i in range(n):
            cl = xvar[i][1 : t + 1]
            di = dist_mat[i]
            for j in range(n):
                if j != i and di[j] <= d_lim:
                    if t == 2 and tri2q_center_no_2 and j == origin_idx:
                        continue
                    cl.append(xvar[j][t])
            clauses.append(cl)

    # 6. Finite-graph spatial symmetry breaking (D6 for tri2q; D4/D2 for rect) via vertex-major
    #    unary lex-leader on colors 1..c_sym (c_sym < c0) with Union-Find pair reduction.
    c_sym = min(c0 - 1, 8)
    if c_sym >= 1:
        sym_verts, syms = _symmetry_data(kind, params, verts, coord_to_idx)
        if sym_verts and syms:
            max_vpairs = 6
            aut_chains: list[list[tuple[int, int]]] = []
            seen_chains: set[tuple[tuple[int, int], ...]] = set()
            for perm in syms:
                parent: dict[int, int] = {}

                def find(u: int) -> int:
                    while parent.get(u, u) != u:
                        parent[u] = parent.get(parent[u], parent[u])
                        u = parent[u]
                    return u

                vpairs: list[tuple[int, int]] = []
                for vi in sym_verts:
                    vj = perm[vi]
                    if vi == vj:
                        continue
                    ri, rj = find(vi), find(vj)
                    if ri == rj:
                        continue
                    parent[ri] = rj
                    vpairs.append((vi, vj))
                    if len(vpairs) >= max_vpairs:
                        break
                if vpairs:
                    key = tuple(vpairs)
                    if key not in seen_chains:
                        seen_chains.add(key)
                        aut_chains.append(vpairs)

            if aut_chains:
                sym_pool = sorted({u for ch in aut_chains for pair in ch for u in pair})
                # g_var[(vi, c)] <=> (min_color(vi) <= c) for c in 1..c_sym.
                g_var: dict[tuple[int, int], int] = {}
                for vi in sym_pool:
                    g_prev = xvar[vi][1]
                    g_var[(vi, 1)] = g_prev
                    for c in range(2, c_sym + 1):
                        g_cur = new_var()
                        x_vc = xvar[vi][c]
                        clauses.append([-g_prev, g_cur])
                        clauses.append([-x_vc, g_cur])
                        clauses.append([-g_cur, g_prev, x_vc])
                        g_var[(vi, c)] = g_cur
                        g_prev = g_cur

                emitted_le: set[tuple[int, int]] = set()
                for vpairs in aut_chains:
                    u0, w0 = vpairs[0]
                    if (u0, w0) not in emitted_le:
                        emitted_le.add((u0, w0))
                        for c in range(1, c_sym + 1):
                            clauses.append([-g_var[(w0, c)], g_var[(u0, c)]])
                    if len(vpairs) == 1:
                        continue

                    # Propagate equality across vpairs[0..L-2], then enforce vpairs[L-1].
                    e_prev = new_var()
                    gu0 = g_var[(u0, 1)]
                    gw0 = g_var[(w0, 1)]
                    clauses.append([gu0, e_prev])
                    clauses.append([-gw0, e_prev])
                    for c in range(2, c_sym + 1):
                        e_next = new_var()
                        clauses.append([-e_prev, g_var[(u0, c)], e_next])
                        clauses.append([-e_prev, -g_var[(w0, c)], e_next])
                        e_prev = e_next

                    last_idx = len(vpairs) - 1
                    for j in range(1, len(vpairs)):
                        uj, wj = vpairs[j]
                        e_start = e_prev
                        for c in range(1, c_sym + 1):
                            clauses.append([-e_start, -g_var[(wj, c)], g_var[(uj, c)]])
                        if j < last_idx:
                            for c in range(1, c_sym + 1):
                                e_next = new_var()
                                clauses.append([-e_prev, g_var[(uj, c)], e_next])
                                clauses.append([-e_prev, -g_var[(wj, c)], e_next])
                                e_prev = e_next

                # Implied binary clause for tri2q: color-1 maximality at (0,0) + D6 lex-leader
                # on (1,0) forces either (0,0) or (1,0) to receive color 1.
                if kind == "tri2q" and k >= 2 and (1, 0) in coord_to_idx and origin_idx >= 0:
                    clauses.append([xvar[origin_idx][1], xvar[coord_to_idx[(1, 0)]][1]])

    # 7. Concentric ball clique-shield cardinality bounds (implied valid-coloring invariants).
    if n >= 7 and c0 > 2:
        center_idx = (
            origin_idx
            if kind == "tri2q"
            else coord_to_idx[(int(params["rows"]) // 2, int(params["cols"]) // 2)]
        )
        d_center = dist_mat[center_idx]
        max_rho = max(d_center)
        best_by_cut: dict[int, tuple[int, list[int]]] = {}
        for rho in range(2, max_rho):
            q_indices = [i for i in range(n) if d_center[i] <= rho]
            if len(q_indices) < 7:
                continue
            d_q = _exact_subset_diameter(kind, [verts[i] for i in q_indices])
            c_cut = (1 if d_q <= 1 else d_q + 1) if kind == "tri2q" else max(1, d_q)
            if c_cut >= c0:
                continue
            cap = k - c_cut + 1
            if cap < 1 or cap > 10 or cap > len(q_indices) - 2:
                continue
            prev = best_by_cut.get(c_cut)
            if prev is None or len(q_indices) > len(prev[1]):
                best_by_cut[c_cut] = (cap, q_indices)

        selected_shields = sorted(
            best_by_cut.items(), key=lambda item: (item[1][0], -len(item[1][1]))
        )[:4]
        for c_cut, (cap, q_indices) in selected_shields:
            q_lits: list[int] = []
            for idx in q_indices:
                row = xvar[idx]
                if c_cut == 3 and idx in h3_map:
                    qv = h3_map[idx]
                    clauses.append([row[1], row[2], qv])
                elif c_cut == 4 and idx in h4_map:
                    qv = h4_map[idx]
                    clauses.append([row[1], row[2], row[3], qv])
                else:
                    qv = new_var()
                    clauses.append(row[1:c_cut] + [qv])
                    for c in range(c_cut, c0):
                        clauses.append([-row[c], qv])
                    if h_vars is not None:
                        clauses.append([-h_vars[idx], qv])
                q_lits.append(qv)
            add_at_most_k(q_lits, cap)

    return next_var, clauses, var_map
