"""
Standalone SAT encoder (Python 3 stdlib only) for finite-graph packing colorings:
  1. kind == "tri2q": 2-quasi-packing k-coloring of B_r^T(0), D(t) = max(1, t - 1).
  2. kind == "rect":  standard packing k-coloring of P_m x P_n, D(t) = t.

Finite-Graph Equisatisfiability Proof Sketch:
  - Soundness (CNF SAT => valid finite-graph coloring):
    Every vertex has an ALO clause over non-singleton colors (< c0) plus h_v (where h_v
    forces at least one singleton color in c0..k via the forward Sinz counter decoder,
    and no two vertices can share any singleton color). Every pair u != v with
    d(u, v) <= D(c) is forbidden from sharing color c via direct binary clauses (D <= 3),
    exact lattice s-ball tile AMO + tile-tile/vertex-tile/vertex-vertex binary clauses
    (D >= 4), or the singleton counter (D >= diam(G)). Hence c(v) = min{c : var_map[v,c]}
    always defines a valid coloring of the exact finite graph.
  - Completeness (valid finite-graph coloring => CNF SAT):
    Given any valid 1-color-per-vertex coloring c of G (for k < |V|), transform it in
    order so every step preserves all earlier invariants:
      1. (tri2q, r >= 1, c0 > 2) Since D(1) = D(2) = 1, swap colors 1 and 2 if c(0,0) = 2,
         enforcing c(0, 0) != 2.
      2. (c0 > 1, k >= 2) Greedily recolor vertices with c(v) > 1 and no color-1 neighbor
         to color 1 until C_1 is maximal. Preserves validity and Step 1.
      3. (c0 > 2, k >= 3) Greedily recolor vertices (excluding (0, 0) in tri2q) with
         c(v) > 2 and no color-2 vertex within D(2) to color 2. Preserves Steps 1-2.
      4. (tri2q, c0 > 3, k >= 4) Greedily recolor vertices with c(v) > 3 and no color-3
         vertex within D(3) = 2 to color 3. Preserves Steps 1-3.
      5. Apply gamma* in Aut(G) (verified finite-graph isometries: D6 for tri2q fixing
         (0, 0); D4/D2 for rect) maximizing the color-major bit-vector over low colors
         (< c0) and the singleton indicator (c(v) >= c0) on central vertices W. Every
         gamma in Aut(G) preserves Steps 1-4 and satisfies all Crawford lex-leader chains.
      6. Permute used singleton colors (c >= c0, each used at most once) into vertex
         order; colors < c0 and the set {v : c(v) >= c0} are unchanged, preserving
         Steps 1-5 and satisfying the Sinz counter + exact decoder.
      7. K_3 triangle clauses on tri2q high-gates (c >= 3), the implied tri2q 2-clause
         [x_{(0,0),1}, x_{(1,0),1}], and concentric ball clique-shields are pure logical
         consequences of Steps 1-6 on the finite graph.
"""

from __future__ import annotations


def _build_graph(kind: str, params: dict) -> tuple[list[tuple[int, int]], int]:
    """Return center-outward vertex list and exact finite-graph diameter."""
    if kind == "tri2q":
        if "radius" not in params:
            raise ValueError("tri2q requires params['radius']")
        r = int(params["radius"])
        if r < 0:
            raise ValueError("radius must be >= 0")
        verts = [
            (x, y)
            for x in range(-r, r + 1)
            for y in range(max(-r, -r - x), min(r, r - x) + 1)
        ]
        verts.sort(key=lambda p: (max(abs(p[0]), abs(p[1]), abs(p[0] + p[1])), p[0], p[1]))
        diam = 2 * r if len(verts) > 1 else 0
        return verts, diam

    if kind == "rect":
        if "rows" not in params or "cols" not in params:
            raise ValueError("rect requires params['rows'] and params['cols']")
        m = int(params["rows"])
        n = int(params["cols"])
        if m < 0 or n < 0:
            raise ValueError("rows and cols must be >= 0")
        verts = [(x, y) for x in range(m) for y in range(n)]
        verts.sort(key=lambda p: ((2 * p[0] - (m - 1)) ** 2 + (2 * p[1] - (n - 1)) ** 2, p[0], p[1]))
        diam = (m - 1) + (n - 1) if len(verts) > 1 else 0
        return verts, diam

    raise ValueError(f"Unsupported kind: {kind!r}")


def _conflict_radius(kind: str, c: int) -> int:
    if kind == "tri2q":
        return 1 if c <= 2 else c - 1
    return c


def _exact_subset_diameter(kind: str, coords: list[tuple[int, int]]) -> int:
    if len(coords) <= 1:
        return 0
    if kind == "tri2q":
        xs = [p[0] for p in coords]
        ys = [p[1] for p in coords]
        zs = [-(p[0] + p[1]) for p in coords]
        return max(max(xs) - min(xs), max(ys) - min(ys), max(zs) - min(zs))
    us = [p[0] + p[1] for p in coords]
    vs = [p[0] - p[1] for p in coords]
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
                if max(abs(dx), abs(dy), abs(dx + dy)) <= s:
                    return (a, b)
    raise RuntimeError(f"Failed to tile ({x}, {y}) for kind={kind}, s={s}")


def _verified_automorphisms(
    kind: str,
    params: dict,
    verts: list[tuple[int, int]],
    coord_to_idx: dict[tuple[int, int], int],
) -> list[list[int]]:
    """Return all verified non-identity finite-graph automorphisms as index permutations."""
    n_verts = len(verts)
    if n_verts <= 1:
        return []

    if kind == "tri2q":
        nbrs = ((1, 0), (-1, 0), (0, 1), (0, -1), (1, -1), (-1, 1))
        raw_maps = [
            lambda x, y: (x, -x - y),
            lambda x, y: (y, x),
            lambda x, y: (y, -x - y),
            lambda x, y: (-x - y, x),
            lambda x, y: (-x - y, y),
            lambda x, y: (-x, -y),
            lambda x, y: (-x, x + y),
            lambda x, y: (-y, -x),
            lambda x, y: (-y, x + y),
            lambda x, y: (x + y, -x),
            lambda x, y: (x + y, -y),
        ]
    else:
        m = int(params["rows"])
        n = int(params["cols"])
        nbrs = ((1, 0), (-1, 0), (0, 1), (0, -1))
        raw_maps = [
            lambda x, y: (m - 1 - x, y),
            lambda x, y: (x, n - 1 - y),
            lambda x, y: (m - 1 - x, n - 1 - y),
        ]
        if m == n:
            raw_maps.extend(
                [
                    lambda x, y: (y, x),
                    lambda x, y: (m - 1 - y, x),
                    lambda x, y: (y, m - 1 - x),
                    lambda x, y: (m - 1 - y, m - 1 - x),
                ]
            )

    ident = tuple(range(n_verts))
    seen = {ident}
    perms: list[list[int]] = []
    for fn in raw_maps:
        try:
            perm = tuple(coord_to_idx[fn(x, y)] for (x, y) in verts)
        except KeyError:
            continue
        if perm in seen or len(set(perm)) != n_verts:
            continue
        ok = True
        for i, (x, y) in enumerate(verts):
            px, py = verts[perm[i]]
            for dx, dy in nbrs:
                j = coord_to_idx.get((x + dx, y + dy))
                if j is not None:
                    qx, qy = verts[perm[j]]
                    d = (
                        max(abs(px - qx), abs(py - qy), abs((px - qx) + (py - qy)))
                        if kind == "tri2q"
                        else abs(px - qx) + abs(py - qy)
                    )
                    if d != 1:
                        ok = False
                        break
            if not ok:
                break
        if ok:
            seen.add(perm)
            perms.append(list(perm))
    return perms


def generate_cnf(kind: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    """
    Generate a DIMACS CNF encoding for finite-graph packing / 2-quasi-packing k-coloring.

    Args:
        kind: "tri2q" (params={"radius": r}) or "rect" (params={"rows": m, "cols": n}).
        params: dict of integer dimensions.
        k: number of colors (integer >= 1).

    Returns:
        (nvars, clauses, var_map)
    """
    k = int(k)
    if k < 1:
        raise ValueError("k must be >= 1")

    verts, diam = _build_graph(kind, params)
    n_verts = len(verts)
    if n_verts == 0:
        return 1, [[1]], {}

    coord_to_idx = {coord: idx for idx, coord in enumerate(verts)}
    var_map: dict[tuple[int, int, int], int] = {}
    vmap: list[list[int]] = [[0] * (k + 1) for _ in range(n_verts)]
    next_var = 1
    for i, (x, y) in enumerate(verts):
        row = vmap[i]
        for c in range(1, k + 1):
            var_map[(x, y, c)] = next_var
            row[c] = next_var
            next_var += 1

    # Trivial SAT short-circuit: k >= |V| admits assigning distinct colors 1..|V|.
    if k >= n_verts:
        clauses = [
            [vmap[i][c] if c == i + 1 else -vmap[i][c]]
            for i in range(n_verts)
            for c in range(1, k + 1)
        ]
        return next_var - 1, clauses, var_map

    clauses: list[list[int]] = []
    add = clauses.append

    def new_var() -> int:
        nonlocal next_var
        v = next_var
        next_var += 1
        return v

    def add_at_most_k(lits: list[int], bound: int) -> None:
        m = len(lits)
        if bound >= m:
            return
        if bound == 0:
            for lit in lits:
                add([-lit])
            return
        if bound == 1:
            if m <= 4:
                for a in range(m):
                    for b in range(a + 1, m):
                        add([-lits[a], -lits[b]])
                return
            prev = lits[0]
            for i in range(1, m - 1):
                curr = new_var()
                add([-lits[i], curr])
                add([-prev, curr])
                add([-lits[i], -prev])
                prev = curr
            add([-lits[m - 1], -prev])
            return

        prev_row: list[int] = [lits[0]]
        for i in range(1, m):
            li = lits[i]
            if i >= bound:
                add([-li, -prev_row[bound - 1]])
            if i == m - 1:
                break
            top_prev = len(prev_row)
            top_curr = min(i + 1, bound)
            curr_row = [new_var() for _ in range(top_curr)]
            add([-li, curr_row[0]])
            add([-prev_row[0], curr_row[0]])
            for j in range(1, top_curr):
                add([-li, -prev_row[j - 1], curr_row[j]])
                if j < top_prev:
                    add([-prev_row[j], curr_row[j]])
            prev_row = curr_row

    # Singleton color threshold c0: smallest c in 1..k with D(c) >= diam (else k + 1).
    c0 = k + 1
    for c in range(1, k + 1):
        if _conflict_radius(kind, c) >= diam:
            c0 = c
            break
    s_single = k - c0 + 1  # Since k < n_verts, s_single < n_verts.

    h_vars: list[int] | None
    if s_single == 0:
        h_vars = None
    elif s_single == 1:
        h_vars = [vmap[i][k] for i in range(n_verts)]
    else:
        h_vars = [new_var() for _ in range(n_verts)]

    # 1. Vertex ALO + tri2q high-color gate (c >= 3) & exact K_3 triangle clauses.
    use_tri_gate = kind == "tri2q" and k >= 3
    gate_vars: list[int] | None = None
    if use_tri_gate:
        if c0 == 3 and h_vars is not None:
            gate_vars = h_vars
        else:
            gate_vars = [new_var() for _ in range(n_verts)]

        for i in range(n_verts):
            row = vmap[i]
            v1, v2, g = row[1], row[2], gate_vars[i]
            add([v1, v2, g])
            add([-v1, -v2])
            add([-v1, -g])
            add([-v2, -g])
            if gate_vars is not h_vars:
                hi_lits = [row[c] for c in range(3, c0)]
                if h_vars is not None:
                    hi_lits.append(h_vars[i])
                add([-g, *hi_lits])
                for lit in hi_lits:
                    add([-lit, g])

        # Every K_3 in B_r^T(0) has at most one color-1 and one color-2 vertex, so >=1 gate.
        for i, (x, y) in enumerate(verts):
            r_idx = coord_to_idx.get((x + 1, y))
            if r_idx is None:
                continue
            gi, gr = gate_vars[i], gate_vars[r_idx]
            for third in ((x, y + 1), (x + 1, y - 1)):
                t_idx = coord_to_idx.get(third)
                if t_idx is not None:
                    add([gi, gr, gate_vars[t_idx]])
    else:
        for i in range(n_verts):
            row = vmap[i]
            alo = [row[c] for c in range(1, c0)]
            if h_vars is not None:
                alo.append(h_vars[i])
            add(alo)

    # 2. Singleton colors (c0..k): AMO for s == 1, or collapsed Sinz counter + exact decoder.
    if s_single == 1 and h_vars is not None:
        add_at_most_k(h_vars, 1)
    elif s_single >= 2 and h_vars is not None:
        r_rows: list[list[int]] = [[h_vars[0]]]
        for i in range(1, n_verts - 1):
            hi = h_vars[i]
            prev_row = r_rows[i - 1]
            top_prev = len(prev_row)
            top_curr = min(i + 1, s_single)
            curr_row = [new_var() for _ in range(top_curr)]
            add([-hi, curr_row[0]])
            add([-prev_row[0], curr_row[0]])
            for j in range(1, top_curr):
                add([-hi, -prev_row[j - 1], curr_row[j]])
                if j < top_prev:
                    add([-prev_row[j], curr_row[j]])
            r_rows.append(curr_row)

        for i in range(s_single, n_verts):
            add([-h_vars[i], -r_rows[i - 1][s_single - 1]])

        # Exact gate-eliminable decoder linking var_map[(x, y, c0 + j - 1)] to transitions.
        for i in range(n_verts):
            hi = h_vars[i]
            row = vmap[i]
            max_j = min(i + 1, s_single)
            for j in range(1, s_single + 1):
                xvar = row[c0 + j - 1]
                if j > max_j:
                    add([-xvar])
                elif i == 0:
                    add([-xvar, hi])
                    add([-hi, xvar])
                else:
                    prev_row = r_rows[i - 1]
                    top_prev = len(prev_row)
                    if j == 1:
                        rj = prev_row[0]
                        add([-xvar, hi])
                        add([-xvar, -rj])
                        add([-hi, rj, xvar])
                    elif j <= top_prev:
                        rjm1 = prev_row[j - 2]
                        rj = prev_row[j - 1]
                        add([-xvar, hi])
                        add([-xvar, rjm1])
                        add([-xvar, -rj])
                        add([-hi, -rjm1, rj, xvar])
                    else:
                        rjm1 = prev_row[j - 2]
                        add([-xvar, hi])
                        add([-xvar, rjm1])
                        add([-hi, -rjm1, xvar])

    # Helper for half-space offsets (for O(n) direct conflict generation at small radii).
    def half_offsets(d_rad: int) -> list[tuple[int, int]]:
        offs: list[tuple[int, int]] = []
        for dx in range(0, d_rad + 1):
            for dy in range(-d_rad, d_rad + 1):
                if dx == 0 and dy <= 0:
                    continue
                d = max(dx, abs(dy), abs(dx + dy)) if kind == "tri2q" else dx + abs(dy)
                if d <= d_rad:
                    offs.append((dx, dy))
        return offs

    def full_offsets(d_rad: int) -> list[tuple[int, int]]:
        offs: list[tuple[int, int]] = []
        for dx in range(-d_rad, d_rad + 1):
            for dy in range(-d_rad, d_rad + 1):
                if dx == 0 and dy == 0:
                    continue
                d = max(abs(dx), abs(dy), abs(dx + dy)) if kind == "tri2q" else abs(dx) + abs(dy)
                if d <= d_rad:
                    offs.append((dx, dy))
        return offs

    # Lazy pairwise distance matrix (only computed when needed for tiling or ball shields).
    dist_mat: list[list[int]] | None = None

    def get_dist_mat() -> list[list[int]]:
        nonlocal dist_mat
        if dist_mat is not None:
            return dist_mat
        dm = [[0] * n_verts for _ in range(n_verts)]
        if kind == "tri2q":
            for i in range(n_verts):
                xi, yi = verts[i]
                di = dm[i]
                for j in range(i + 1, n_verts):
                    dx = xi - verts[j][0]
                    dy = yi - verts[j][1]
                    d = max(abs(dx), abs(dy), abs(dx + dy))
                    di[j] = d
                    dm[j][i] = d
        else:
            for i in range(n_verts):
                xi, yi = verts[i]
                di = dm[i]
                for j in range(i + 1, n_verts):
                    d = abs(xi - verts[j][0]) + abs(yi - verts[j][1])
                    di[j] = d
                    dm[j][i] = d
        dist_mat = dm
        return dm

    # 3. Distance conflict clauses for non-singleton colors (1..c0 - 1).
    tiling_cache: dict[int, tuple[list[list[int]], list[tuple[int, int, int, int]]]] = {}

    def get_tiling(s_tile: int) -> tuple[list[list[int]], list[tuple[int, int, int, int]]]:
        cached = tiling_cache.get(s_tile)
        if cached is not None:
            return cached
        dm = get_dist_mat()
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
                    du = dm[u]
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

    direct_off_cache: dict[int, list[tuple[int, int]]] = {}
    for c in range(1, c0):
        d_rad = _conflict_radius(kind, c)
        if d_rad <= 3 or n_verts <= 20:
            offs = direct_off_cache.get(d_rad)
            if offs is None:
                offs = half_offsets(d_rad)
                direct_off_cache[d_rad] = offs
            for i, (x, y) in enumerate(verts):
                neg_vi = -vmap[i][c]
                for dx, dy in offs:
                    j = coord_to_idx.get((x + dx, y + dy))
                    if j is not None:
                        add([neg_vi, -vmap[j][c]])
            continue

        # Exact lattice s-ball tiling (tile diameter <= 2 * s_tile <= d_rad); all binary.
        if d_rad <= 7:
            s_tile = 1
        elif d_rad <= 11:
            s_tile = 2
        elif d_rad <= 15:
            s_tile = 3
        else:
            s_tile = min(d_rad // 4, 5)

        dm = get_dist_mat()
        tiles, pair_bounds = get_tiling(s_tile)
        tile_or: list[int] = []
        for tile in tiles:
            m = len(tile)
            if m == 1:
                tile_or.append(vmap[tile[0]][c])
            elif m <= 4:
                y = new_var()
                lits = [vmap[u][c] for u in tile]
                for lit in lits:
                    add([-lit, y])
                for a in range(m):
                    for b in range(a + 1, m):
                        add([-lits[a], -lits[b]])
                tile_or.append(y)
            else:
                lits = [vmap[u][c] for u in tile]
                prev = lits[0]
                for idx in range(1, m):
                    curr = new_var()
                    add([-lits[idx], curr])
                    add([-prev, curr])
                    add([-lits[idx], -prev])
                    prev = curr
                tile_or.append(prev)

        for a, b, d_min, d_max in pair_bounds:
            if d_min > d_rad:
                continue
            ya = tile_or[a]
            yb = tile_or[b]
            if d_max <= d_rad:
                add([-ya, -yb])
                continue
            ta = tiles[a]
            tb = tiles[b]
            cov_a: set[int] = set()
            for u in ta:
                du = dm[u]
                if max(du[v] for v in tb) <= d_rad:
                    add([-vmap[u][c], -yb])
                    cov_a.add(u)
            cov_b: set[int] = set()
            for v in tb:
                dv = dm[v]
                if max(dv[u] for u in ta) <= d_rad:
                    add([-vmap[v][c], -ya])
                    cov_b.add(v)
            for u in ta:
                if u in cov_a:
                    continue
                du = dm[u]
                neg_vu = -vmap[u][c]
                for v in tb:
                    if v in cov_b:
                        continue
                    if du[v] <= d_rad:
                        add([neg_vu, -vmap[v][c]])

    # 4. tri2q color-1/2 swap break + greedy maximality (D <= 2) + low-color AMO.
    origin_idx = coord_to_idx.get((0, 0), -1) if kind == "tri2q" else -1
    tri2q_center_no_2 = kind == "tri2q" and int(params["radius"]) >= 1 and c0 > 2
    if tri2q_center_no_2:
        add([-vmap[origin_idx][2]])

    offs1 = full_offsets(1)
    if c0 > 1 and k >= 2:
        for i, (x, y) in enumerate(verts):
            cl = [vmap[i][1]]
            for dx, dy in offs1:
                j = coord_to_idx.get((x + dx, y + dy))
                if j is not None:
                    cl.append(vmap[j][1])
            add(cl)

            if not use_tri_gate:
                neg_v1 = -vmap[i][1]
                row = vmap[i]
                for c in range(2, c0):
                    add([neg_v1, -row[c]])
                if h_vars is not None:
                    add([neg_v1, -h_vars[i]])

    if c0 > 2 and k >= 3:
        d2 = _conflict_radius(kind, 2)
        offs2 = offs1 if d2 == 1 else full_offsets(d2)
        for i, (x, y) in enumerate(verts):
            if not (tri2q_center_no_2 and i == origin_idx):
                cl = [vmap[i][1], vmap[i][2]]
                for dx, dy in offs2:
                    j = coord_to_idx.get((x + dx, y + dy))
                    if j is not None and not (tri2q_center_no_2 and j == origin_idx):
                        cl.append(vmap[j][2])
                add(cl)

            if not use_tri_gate:
                neg_v2 = -vmap[i][2]
                row = vmap[i]
                for c in range(3, c0):
                    add([neg_v2, -row[c]])
                if h_vars is not None:
                    add([neg_v2, -h_vars[i]])

    if kind == "tri2q" and c0 > 3 and k >= 4 and gate_vars is not None:
        offs3 = full_offsets(2)
        for i, (x, y) in enumerate(verts):
            cl = [-gate_vars[i], vmap[i][3]]
            for dx, dy in offs3:
                j = coord_to_idx.get((x + dx, y + dy))
                if j is not None:
                    cl.append(vmap[j][3])
            add(cl)

    # 5. Verified finite-graph Aut(G) lex-leader over low colors (< c0) + h_vars.
    perms = _verified_automorphisms(kind, params, verts, coord_to_idx)
    if perms and (c0 > 1 or h_vars is not None):
        sym_colors = list(range(1, min(c0, 7)))
        sym_rows: list[list[int]] = [[vmap[i][c] for i in range(n_verts)] for c in sym_colors]
        if h_vars is not None:
            sym_rows.append(h_vars)

        if kind == "tri2q":
            ring1 = [(1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1)]
            ring2_mid = [(1, 1), (-1, 2), (-2, 1), (-1, -1), (1, -2), (2, -1)]
            w_indices = [coord_to_idx[p] for p in ring1 if p in coord_to_idx]
            w_indices.extend(coord_to_idx[p] for p in ring2_mid if p in coord_to_idx)
        else:
            w_indices = [
                idx for idx in range(n_verts) if any(perm[idx] != idx for perm in perms)
            ][:12]

        if w_indices:
            orbit_verts = set(w_indices)
            for perm in perms:
                for idx in w_indices:
                    orbit_verts.add(perm[idx])
            hi_sym_rows = [[vmap[i][c] for i in range(n_verts)] for c in sym_colors if c >= 3]
            if h_vars is not None:
                hi_sym_rows.append(h_vars)
            if len(hi_sym_rows) >= 2:
                for idx in orbit_verts:
                    for a in range(len(hi_sym_rows)):
                        va = hi_sym_rows[a][idx]
                        for b in range(a + 1, len(hi_sym_rows)):
                            add([-va, -hi_sym_rows[b][idx]])

            max_bits = 48
            for perm in perms:
                u_lits: list[int] = []
                v_lits: list[int] = []
                seen_pairs: set[tuple[int, int]] = set()
                for srow in sym_rows:
                    for idx in w_indices:
                        img = perm[idx]
                        if idx == img:
                            continue
                        ul = srow[idx]
                        vl = srow[img]
                        if (vl, ul) in seen_pairs:
                            continue
                        seen_pairs.add((ul, vl))
                        u_lits.append(ul)
                        v_lits.append(vl)
                        if len(u_lits) >= max_bits:
                            break
                    if len(u_lits) >= max_bits:
                        break

                m_bits = len(u_lits)
                if m_bits == 0:
                    continue
                if m_bits == 1:
                    add([-v_lits[0], u_lits[0]])
                    continue

                e_prev = new_var()
                add([-v_lits[0], u_lits[0]])
                add([u_lits[0], e_prev])
                add([-v_lits[0], e_prev])
                for p in range(1, m_bits - 1):
                    up = u_lits[p]
                    vp = v_lits[p]
                    e_next = new_var()
                    add([-e_prev, -vp, up])
                    add([-e_prev, up, e_next])
                    add([-e_prev, -vp, e_next])
                    e_prev = e_next
                add([-e_prev, -v_lits[m_bits - 1], u_lits[m_bits - 1]])

            # Implied 2-clause for tri2q: C_1 maximality at (0,0) + D6 lex-leader on (1,0).
            if kind == "tri2q" and c0 > 1 and k >= 2 and (1, 0) in coord_to_idx and origin_idx >= 0:
                add([vmap[origin_idx][1], vmap[coord_to_idx[(1, 0)]][1]])

    # 6. Concentric ball clique-shield cardinality bounds (implied multi-color PHP bounds).
    if n_verts >= 7 and c0 > 2:
        dm = get_dist_mat()
        center_idx = (
            origin_idx
            if kind == "tri2q"
            else coord_to_idx[(int(params["rows"]) // 2, int(params["cols"]) // 2)]
        )
        d_center = dm[center_idx]
        max_rho = max(d_center)
        best_by_cut: dict[int, tuple[int, list[int]]] = {}
        for rho in range(1, max_rho):
            q_indices = [i for i in range(n_verts) if d_center[i] <= rho]
            if len(q_indices) < 7:
                continue
            d_q = _exact_subset_diameter(kind, [verts[i] for i in q_indices])
            c_cut = (1 if d_q <= 1 else d_q + 1) if kind == "tri2q" else max(1, d_q)
            if c_cut >= c0:
                continue
            cap = k - c_cut + 1
            if cap < 2 or cap > 12 or cap > len(q_indices) - 2 or len(q_indices) * cap > 1200:
                continue
            prev = best_by_cut.get(c_cut)
            if prev is None or len(q_indices) > len(prev[1]):
                best_by_cut[c_cut] = (cap, q_indices)

        selected_shields = sorted(
            best_by_cut.items(), key=lambda item: (item[1][0], -len(item[1][1]))
        )[:4]
        for c_cut, (cap, q_indices) in selected_shields:
            if use_tri_gate and gate_vars is not None and c_cut == 3:
                q_lits = [gate_vars[idx] for idx in q_indices]
            else:
                q_lits = []
                for idx in q_indices:
                    qv = new_var()
                    q_lits.append(qv)
                    row = vmap[idx]
                    add([row[c] for c in range(1, c_cut)] + [qv])
                    for c in range(c_cut, c0):
                        add([-row[c], qv])
                    if h_vars is not None:
                        add([-h_vars[idx], qv])
            add_at_most_k(q_lits, cap)

    return next_var - 1, clauses, var_map
