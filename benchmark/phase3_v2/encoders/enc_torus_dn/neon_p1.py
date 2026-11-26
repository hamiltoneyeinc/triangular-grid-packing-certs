from collections import deque

# All 12 linear isometries of the triangular grid metric max(|x|, |y|, |x + y|).
_D6_MATRICES: tuple[tuple[int, int, int, int], ...] = (
    (1, 0, 0, 1),
    (1, 1, -1, 0),
    (0, 1, -1, -1),
    (-1, 0, 0, -1),
    (-1, -1, 1, 0),
    (0, -1, 1, 1),
    (0, 1, 1, 0),
    (1, 1, 0, -1),
    (1, 0, -1, -1),
    (0, -1, -1, 0),
    (-1, -1, 0, 1),
    (-1, 0, 1, 1),
)

_STEPS: tuple[tuple[int, int], ...] = (
    (1, 0),
    (-1, 0),
    (0, 1),
    (0, -1),
    (1, -1),
    (-1, 1),
)


def _popcount(x: int) -> int:
    return x.bit_count() if hasattr(int, "bit_count") else bin(x).count("1")


def _reduce(x: int, y: int, a: int, s: int, b: int) -> tuple[int, int]:
    q, ry = divmod(y, b)
    rx = (x - q * s) % a
    return rx, ry


def _shortest_lattice_vector(a: int, s: int, b: int) -> int:
    """Exact shortest nonzero lattice vector length lambda_1(Lambda) under d_T."""
    best = a  # d_T(a, 0) = a
    den = 2 * a
    c2 = 1
    while c2 * b < best:
        y = c2 * b
        # d_T(X, Y) = max(Y, |X + Y/2| + Y/2); minimize |c1*a + c2*s + Y/2|.
        c1_lo = (-(2 * c2 * s + y)) // den
        for c1 in (c1_lo, c1_lo + 1):
            x = c1 * a + c2 * s
            d = max(abs(x), y, abs(x + y))
            if d < best:
                best = d
        c2 += 1
    return best


def _bfs_distances(a: int, s: int, b: int) -> list[int]:
    """Exact torus distances D[y*a + x] = d_Lambda((x, y), (0, 0)) via BFS."""
    n_verts = a * b
    dist = [-1] * n_verts
    dist[0] = 0
    dq: deque[int] = deque([0])
    while dq:
        u = dq.popleft()
        du = dist[u] + 1
        y, x = divmod(u, a)
        for dx, dy in _STEPS:
            rx, ry = _reduce(x + dx, y + dy, a, s, b)
            v = ry * a + rx
            if dist[v] == -1:
                dist[v] = du
                dq.append(v)
    return dist


def _point_automorphisms(a: int, s: int, b: int) -> list[list[int]]:
    """Explicitly verified elements of D6 preserving the HNF lattice Lambda."""
    n_verts = a * b
    seen: set[tuple[int, ...]] = set()
    perms: list[list[int]] = []
    for m00, m01, m10, m11 in _D6_MATRICES:
        # M preserves Lambda iff M(b1) in Lambda and M(b2) in Lambda (|det M| = 1).
        if _reduce(m00 * a, m10 * a, a, s, b) != (0, 0):
            continue
        if _reduce(m00 * s + m01 * b, m10 * s + m11 * b, a, s, b) != (0, 0):
            continue
        perm = [0] * n_verts
        for y in range(b):
            row_off = y * a
            for x in range(a):
                rx, ry = _reduce(m00 * x + m01 * y, m10 * x + m11 * y, a, s, b)
                perm[row_off + x] = ry * a + rx
        key = tuple(perm)
        if key not in seen:
            seen.add(key)
            perms.append(perm)
    return perms


def _tomita_max_clique(adj: list[int], target_cap: int, node_budget: int) -> tuple[int, bool]:
    """
    Exact maximum clique on bitmask graph `adj`.
    Returns (best_size, completed). If `best_size >= target_cap`, stops early
    with completed=True since the caller only needs min(target_cap, omega).
    """
    m = len(adj)
    if m == 0:
        return 0, True
    best = 0
    nodes = 0
    aborted = False

    def expand(cand: int, cur_size: int) -> None:
        nonlocal best, nodes, aborted
        if aborted or best >= target_cap:
            return
        nodes += 1
        if nodes > node_budget:
            aborted = True
            return

        # Greedy coloring upper bound on candidate set.
        p = cand
        order_v: list[int] = []
        order_c: list[int] = []
        color = 0
        while p:
            color += 1
            q = p
            while q:
                v_bit = q & -q
                v = v_bit.bit_length() - 1
                order_v.append(v)
                order_c.append(color)
                p ^= v_bit
                q &= ~(adj[v] | v_bit)

        rem = cand
        for idx in range(len(order_v) - 1, -1, -1):
            if aborted or best >= target_cap:
                return
            if cur_size + order_c[idx] <= best:
                return
            v = order_v[idx]
            v_bit = 1 << v
            rem ^= v_bit
            nxt_size = cur_size + 1
            if nxt_size > best:
                best = nxt_size
                if best >= target_cap:
                    return
            nxt_cand = rem & adj[v]
            if nxt_cand:
                expand(nxt_cand, nxt_size)

    expand((1 << m) - 1, 0)
    return best, not aborted


def _encode_at_most_k(
    lits: list[int], bound: int, next_var: int, clauses: list[list[int]]
) -> int:
    """Encode sum(lits) <= bound using trimmed Sinz sequential counter."""
    m = len(lits)
    if bound >= m:
        return next_var
    if bound <= 0:
        for lit in lits:
            clauses.append([-lit])
        return next_var
    if bound == m - 1:
        clauses.append([-lit for lit in lits])
        return next_var
    if bound == 1 and m <= 4:
        for i in range(m):
            li = -lits[i]
            for j in range(i + 1, m):
                clauses.append([li, -lits[j]])
        return next_var

    # Trimmed Sinz sequential counter: s[i][j] represents sum_{r<=i} lits[r] >= j.
    s01 = next_var
    next_var += 1
    clauses.append([-lits[0], s01])
    prev = [s01]

    for i in range(1, m - 1):
        yi = lits[i]
        lim = i + 1 if i + 1 < bound else bound
        cur = list(range(next_var, next_var + lim))
        next_var += lim
        clauses.append([-yi, cur[0]])
        for j in range(len(prev)):
            clauses.append([-prev[j], cur[j]])
        for j in range(1, lim):
            clauses.append([-yi, -prev[j - 1], cur[j]])
        if len(prev) == bound:
            clauses.append([-yi, -prev[bound - 1]])
        prev = cur

    clauses.append([-lits[m - 1], -prev[bound - 1]])
    return next_var


def _build_conflict_cover(
    t: int,
    n_verts: int,
    a: int,
    s: int,
    b: int,
    dist: list[int],
    clique_0: list[int],
) -> tuple[list[list[int]], list[tuple[int, int]]]:
    """
    Build an exact edge cover of G_t as (cliques, remaining_edges).
    Uses pairwise edges directly for sparse/moderate graphs, and greedy
    translates of clique_0 only when it strictly reduces clause count.
    """
    ball = [v for v in range(1, n_verts) if dist[v] <= t]
    deg = len(ball)
    num_edges = (n_verts * deg) // 2

    coords = [(v % a, v // a) for v in range(n_verts)]
    ball_coords = [coords[v] for v in ball]

    if len(clique_0) < 10 or num_edges <= 2000:
        edges: list[tuple[int, int]] = []
        for u in range(n_verts):
            ux, uy = coords[u]
            for bx, by in ball_coords:
                rx, ry = _reduce(ux + bx, uy + by, a, s, b)
                v = ry * a + rx
                if u < v:
                    edges.append((u, v))
        return [], edges

    # Build adjacency bitmasks of G_t.
    uncovered = [0] * n_verts
    for u in range(n_verts):
        ux, uy = coords[u]
        mask = 0
        for bx, by in ball_coords:
            rx, ry = _reduce(ux + bx, uy + by, a, s, b)
            mask |= 1 << (ry * a + rx)
        uncovered[u] = mask

    clq_coords = [coords[v] for v in clique_0]
    clq_len = len(clique_0)
    threshold_edges = 4 * clq_len
    cover_cliques: list[list[int]] = []

    for w in range(n_verts):
        wx, wy = coords[w]
        clq_w: list[int] = []
        q_mask = 0
        for cx, cy in clq_coords:
            rx, ry = _reduce(wx + cx, wy + cy, a, s, b)
            v = ry * a + rx
            clq_w.append(v)
            q_mask |= 1 << v
        new_edges = sum(_popcount(uncovered[v] & q_mask) for v in clq_w) // 2
        if new_edges >= threshold_edges:
            cover_cliques.append(clq_w)
            inv_mask = ~q_mask
            for v in clq_w:
                uncovered[v] &= inv_mask

    rem_edges: list[tuple[int, int]] = []
    for u in range(n_verts):
        m_u = uncovered[u] >> (u + 1)
        off = u + 1
        while m_u:
            lsb = m_u & -m_u
            v = off + lsb.bit_length() - 1
            rem_edges.append((u, v))
            m_u ^= lsb
    return cover_cliques, rem_edges


def generate_cnf(
    family: str, params: dict, k: int
) -> tuple[int, list[list[int]], dict]:
    if family != "torus_dn":
        raise ValueError(f"Unsupported family: {family!r}")

    a = int(params["a"])
    s = int(params["s"])
    b = int(params["b"])
    d_param = int(params["d"])
    n_param = int(params["n"])
    k = int(k)

    if a <= 0 or b <= 0 or not (0 <= s < a) or d_param < 1 or n_param < 1:
        raise ValueError(f"Invalid torus_dn params: {params!r}")

    n_verts = a * b

    # Allocate primary DIMACS variables 1..N*k for all (x, y, c).
    var_map: dict[tuple[int, int, int], int] = {}
    x_var: list[list[int]] = [[0] * (k + 1) for _ in range(n_verts)]
    vid = 0
    for y in range(b):
        row_off = y * a
        for x in range(a):
            v_idx = row_off + x
            xv = x_var[v_idx]
            for c in range(1, k + 1):
                vid += 1
                var_map[(x, y, c)] = vid
                xv[c] = vid

    if k <= 0:
        return 1, [[1], [-1]], var_map

    next_var = vid + 1
    lam1 = _shortest_lattice_vector(a, s, b)
    dist = _bfs_distances(a, s, b)
    coords = [(v % a, v // a) for v in range(n_verts)]

    def d_torus(u: int, v: int) -> int:
        ux, uy = coords[u]
        vx, vy = coords[v]
        dy = uy - vy
        if dy >= 0:
            rx = (ux - vx) % a
            ry = dy
        else:
            rx = (ux - vx + s) % a
            ry = dy + b
        return dist[ry * a + rx]

    # Partition colors into active blocks (t(c) < lam1) and forbidden colors.
    forbidden_colors: list[int] = []
    blocks: list[tuple[int, list[int]]] = []
    block_by_t: dict[int, list[int]] = {}
    for c in range(1, k + 1):
        t = d_param + (c - 1) // n_param
        if t >= lam1:
            forbidden_colors.append(c)
        else:
            if t not in block_by_t:
                lst: list[int] = []
                block_by_t[t] = lst
                blocks.append((t, lst))
            block_by_t[t].append(c)

    if not blocks:
        return vid, [[1], [-1]], var_map

    # Compute maximal clique Q_t and provable upper bound U(t) >= alpha(G_t) per threshold.
    clique_by_t: dict[int, list[int]] = {}
    upper_by_t: dict[int, int] = {}

    for t, _ in blocks:
        w_t = [v for v in range(1, n_verts) if dist[v] > t]
        if not w_t:
            clique_by_t[t] = list(range(n_verts))
            upper_by_t[t] = 1
            continue

        # Canonical diameter-t maximal clique H_t mod Lambda.
        r = t // 2
        lo = -r
        hi = r if (t % 2 == 0) else (r + 1)
        q_set: set[int] = set()
        for cx in range(lo, hi + 1):
            y_lo = lo if lo >= lo - cx else lo - cx
            y_hi = hi if hi <= hi - cx else hi - cx
            for cy in range(y_lo, y_hi + 1):
                rx, ry = _reduce(cx, cy, a, s, b)
                q_set.add(ry * a + rx)

        # Greedily extend to a maximal clique of G_t (captures torus wrap-around).
        for v in range(1, n_verts):
            if v not in q_set and dist[v] <= t:
                if all(d_torus(v, u) <= t for u in q_set):
                    q_set.add(v)

        clique = sorted(q_set)
        clique_by_t[t] = clique
        u_clique = n_verts // len(clique)
        upper = u_clique

        # Tighten U(t) toward exact alpha(G_t) = 1 + omega(compat(W_t)) when tractable.
        if u_clique >= 2 and len(w_t) <= 120:
            m_w = len(w_t)
            adj = [0] * m_w
            any_edge = False
            for i in range(m_w):
                ui = w_t[i]
                for j in range(i + 1, m_w):
                    if d_torus(ui, w_t[j]) > t:
                        adj[i] |= 1 << j
                        adj[j] |= 1 << i
                        any_edge = True
            if not any_edge:
                upper = 2
            else:
                omega, completed = _tomita_max_clique(adj, u_clique - 1, 15000)
                if completed:
                    upper = min(u_clique, 1 + omega)

        upper_by_t[t] = upper

    # Global pigeonhole check: sum_c U(t(c)) < N => provably UNSAT.
    total_cap = sum(len(cols) * upper_by_t[t] for t, cols in blocks)
    if total_cap < n_verts:
        return vid, [[1], [-1]], var_map

    slack = total_cap - n_verts
    num_blocks = len(blocks)

    # Smallest block index j_min_max whose prefix capacity reaches N.
    cum_cap = 0
    j_min_max = num_blocks - 1
    for j, (t, cols) in enumerate(blocks):
        cum_cap += len(cols) * upper_by_t[t]
        if cum_cap >= n_verts:
            j_min_max = j
            break

    # Deterministic vertex ordering starting with v_0 = (0, 0) and Q_{t_0} first.
    q0_set = set(clique_by_t[blocks[0][0]])
    q0_rest = sorted((v for v in q0_set if v != 0), key=lambda v: (dist[v], v))
    other_verts = sorted((v for v in range(1, n_verts) if v not in q0_set), key=lambda v: (dist[v], v))
    vertex_order = [0] + q0_rest + other_verts

    clauses: list[list[int]] = []

    # Track per-color vertices forced False (we emit unit clauses for all of them).
    fixed_false: dict[int, set[int]] = {
        c: set() for _, cols in blocks for c in cols
    }

    # Unit clauses for all forbidden colors (t(c) >= lambda_1).
    for c in forbidden_colors:
        for v in range(n_verts):
            clauses.append([-x_var[v][c]])

    # ------------------------------------------------------------------
    # Stage 1 Symmetry Breaking: Translation + highest used block at v_0
    # ------------------------------------------------------------------
    forced_v0_color: int | None = None
    if j_min_max == num_blocks - 1:
        t_last, cols_last = blocks[num_blocks - 1]
        forced_v0_color = cols_last[0]
        clauses.append([x_var[0][forced_v0_color]])
        for _, cols in blocks:
            for c in cols:
                if c != forced_v0_color:
                    fixed_false[c].add(0)
        # Immediate neighborhood exclusion of forced_v0_color around v_0.
        for v in range(1, n_verts):
            if dist[v] <= t_last:
                fixed_false[forced_v0_color].add(v)
    else:
        allowed_v0 = {blocks[j][1][0] for j in range(j_min_max, num_blocks)}
        for _, cols in blocks:
            for c in cols:
                if c not in allowed_v0:
                    fixed_false[c].add(0)

        # used_ge[j] (j in j_min_max+1 .. num_blocks-1): some block >= j is used.
        used_ge: dict[int, int] = {}
        for j in range(j_min_max + 1, num_blocks):
            used_ge[j] = next_var
            next_var += 1
        for j in range(j_min_max + 1, num_blocks):
            ug_j = used_ge[j]
            for c in blocks[j][1]:
                ff_c = fixed_false[c]
                for v in range(n_verts):
                    if v not in ff_c:
                        clauses.append([-x_var[v][c], ug_j])
            if j + 1 < num_blocks:
                clauses.append([-used_ge[j + 1], ug_j])
        for j in range(j_min_max, num_blocks - 1):
            c_first = blocks[j][1][0]
            clauses.append([-used_ge[j + 1], -x_var[0][c_first]])

    # ------------------------------------------------------------------
    # Stage 3 Symmetry Breaking: Explicit G_0 stabilizer chain on blocks
    # (Preserves Stage 1 and is invariant under within-block Stage 2 RGS.)
    # ------------------------------------------------------------------
    if num_blocks >= 2:
        g_cur = _point_automorphisms(a, s, b)
        fixed_geom: set[int] = {0}
        orbit_constraints: list[tuple[int, list[int]]] = []
        while len(g_cur) > 1:
            best_key: tuple[int, int, int] | None = None
            best_orbit: set[int] | None = None
            for w in range(1, n_verts):
                if w in fixed_geom:
                    continue
                orb = {perm[w] for perm in g_cur}
                if len(orb) <= 1:
                    continue
                key = (dist[w], -len(orb), min(orb))
                if best_key is None or key < best_key:
                    best_key = key
                    best_orbit = orb
            if best_orbit is None:
                break
            u_star = min(best_orbit)
            others = sorted(v for v in best_orbit if v != u_star)
            orbit_constraints.append((u_star, others))
            fixed_geom.add(u_star)
            g_cur = [perm for perm in g_cur if perm[u_star] == u_star]

        if orbit_constraints:
            # Order-encode block index ge_blk[v][j] (beta(v) >= j) for involved vertices.
            needed_u: set[int] = set()
            for _, others in orbit_constraints:
                needed_u.update(others)

            ge_blk: dict[int, list[int]] = {}
            for u in sorted(needed_u):
                arr = [0] * num_blocks
                for j in range(1, num_blocks):
                    arr[j] = next_var
                    next_var += 1
                ge_blk[u] = arr
                for j in range(1, num_blocks):
                    gj = arr[j]
                    for c in blocks[j][1]:
                        if u not in fixed_false[c]:
                            clauses.append([-x_var[u][c], gj])
                    if j + 1 < num_blocks:
                        clauses.append([-arr[j + 1], gj])

            for u_star, others in orbit_constraints:
                for u in others:
                    arr_u = ge_blk[u]
                    for j in range(num_blocks - 1):
                        neg_ge_next = -arr_u[j + 1]
                        for c in blocks[j][1]:
                            if u_star not in fixed_false[c]:
                                clauses.append([-x_var[u_star][c], neg_ge_next])

    # ------------------------------------------------------------------
    # Stage 2 Symmetry Breaking: Within-block S_n First-Occurrence RGS
    # ------------------------------------------------------------------
    for j, (_, cols) in enumerate(blocks):
        r_j = len(cols)
        if r_j <= 1:
            continue
        start_p0 = 1 if j < j_min_max else 0
        for i, c in enumerate(cols):
            min_p = start_p0 + i
            lim_p = min_p if min_p < n_verts else n_verts
            ff_c = fixed_false[c]
            for p in range(lim_p):
                ff_c.add(vertex_order[p])

        for i in range(r_j - 1):
            c_cur = cols[i]
            c_nxt = cols[i + 1]
            # If c_cur is already forced True at v_0 (p=0), seen[c_cur, p] is always True.
            if c_cur == forced_v0_color:
                continue
            min_p = start_p0 + i
            if min_p + 1 >= n_verts:
                continue
            seen_prev = x_var[vertex_order[min_p]][c_cur]
            clauses.append([-x_var[vertex_order[min_p + 1]][c_nxt], seen_prev])
            for p in range(min_p + 1, n_verts - 1):
                cur = next_var
                next_var += 1
                xp = x_var[vertex_order[p]][c_cur]
                clauses.append([-xp, cur])
                clauses.append([-seen_prev, cur])
                clauses.append([-cur, seen_prev, xp])
                clauses.append([-x_var[vertex_order[p + 1]][c_nxt], cur])
                seen_prev = cur

    # Emit all unit clauses for fixed_false variables (required for min-decoding soundness).
    for _, cols in blocks:
        for c in cols:
            for v in sorted(fixed_false[c]):
                clauses.append([-x_var[v][c]])

    # ------------------------------------------------------------------
    # Vertex At-Least-One (ALO) clauses
    # ------------------------------------------------------------------
    active_colors = [c for _, cols in blocks for c in cols]
    for v in range(n_verts):
        if v == 0 and forced_v0_color is not None:
            continue
        alo = [x_var[v][c] for c in active_colors if v not in fixed_false[c]]
        if not alo:
            return next_var - 1, [[1], [-1]], var_map
        clauses.append(alo)

    # ------------------------------------------------------------------
    # Distance-t conflict constraints + global cardinality bounds
    # ------------------------------------------------------------------
    for t, cols in blocks:
        upper_t = upper_by_t[t]
        if upper_t == 1:
            # G_t is K_N: a single AMO replaces all N*(N-1)/2 pairwise edges.
            for c in cols:
                if c == forced_v0_color:
                    continue
                ff_c = fixed_false[c]
                cand = [x_var[v][c] for v in vertex_order if v not in ff_c]
                next_var = _encode_at_most_k(cand, 1, next_var, clauses)
        else:
            cover_cliques, rem_edges = _build_conflict_cover(
                t, n_verts, a, s, b, dist, clique_by_t[t]
            )
            for c in cols:
                ff_c = fixed_false[c]
                for clq in cover_cliques:
                    cand = [x_var[v][c] for v in clq if v not in ff_c]
                    if len(cand) >= 2:
                        next_var = _encode_at_most_k(cand, 1, next_var, clauses)
                for u, v in rem_edges:
                    if u not in ff_c and v not in ff_c:
                        clauses.append([-x_var[u][c], -x_var[v][c]])

                # Global cardinality upper bound sum_v x[v, c] <= U(t).
                if c == forced_v0_color:
                    cand = [
                        x_var[v][c]
                        for v in vertex_order
                        if v != 0 and v not in ff_c
                    ]
                    cap = upper_t - 1
                else:
                    cand = [x_var[v][c] for v in vertex_order if v not in ff_c]
                    cap = upper_t

                if cap < len(cand):
                    work = len(cand) * cap
                    if cap <= 1 or (cap <= 8 and work <= 1200) or (slack <= 6 and work <= 2500):
                        next_var = _encode_at_most_k(cand, cap, next_var, clauses)

        # Low-slack mandatory color presence clause: if U(t) - slack >= 1, color must appear.
        if upper_t - slack >= 1:
            for c in cols:
                if c == forced_v0_color:
                    continue
                ff_c = fixed_false[c]
                present = [x_var[v][c] for v in vertex_order if v not in ff_c]
                if not present:
                    return next_var - 1, [[1], [-1]], var_map
                clauses.append(present)

    return next_var - 1, clauses, var_map
