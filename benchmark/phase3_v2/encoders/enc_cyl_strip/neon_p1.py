"""Standalone SAT encoder for standard packing k-coloring of C_m x P_n."""

from __future__ import annotations


def _partition_range(total: int, max_size: int) -> list[list[int]]:
    """Split range(total) into balanced contiguous blocks of size <= max_size."""
    step = max(1, max_size)
    n_blocks = (total + step - 1) // step
    base, rem = divmod(total, n_blocks)
    blocks: list[list[int]] = []
    start = 0
    for idx in range(n_blocks):
        size = base + (1 if idx < rem else 0)
        blocks.append(list(range(start, start + size)))
        start += size
    return blocks


def _choose_block_dims(m: int, n: int, half_m: int, t: int) -> tuple[int, int]:
    """Choose clique block (height, width) maximizing compression for distance t."""
    s = max(2, (t + 2) // 3)
    candidates: list[tuple[int, int]] = [(min(m, s), min(n, s))]
    if t >= half_m + 1:
        w_ring = min(n, max(1, (t - half_m + 1) // 2))
        candidates.append((m, w_ring))
    if t >= n:
        h_strip = min(m, max(1, (t - n + 2) // 2))
        candidates.append((h_strip, n))

    best = (1, 1)
    best_area = 1
    for bh, bw in candidates:
        if min(bh - 1, half_m) + (bw - 1) <= t:
            area = bh * bw
            if area > best_area:
                best = (bh, bw)
                best_area = area
    return best


def generate_cnf(
    family: str, params: dict, k: int
) -> tuple[int, list[list[int]], dict]:
    """Build an equisatisfiable CNF for packing k-coloring of C_m x P_n."""
    if family != "cyl_strip":
        raise ValueError(f"Unsupported family: {family!r}; expected 'cyl_strip'")
    if not isinstance(params, dict) or "rows" not in params or "cols" not in params:
        raise ValueError("params must be a dict containing 'rows' and 'cols'")

    m = params["rows"]
    n = params["cols"]
    for name, val, lo in (("rows", m, 3), ("cols", n, 1), ("k", k, 1)):
        if not isinstance(val, int) or isinstance(val, bool) or val < lo:
            raise ValueError(f"{name} must be an integer >= {lo}, got {val!r}")

    verts: list[tuple[int, int]] = [(r, c) for r in range(m) for c in range(n)]
    n_verts = m * n
    half_m = m // 2
    diam = half_m + (n - 1)
    low_k = min(k, diam - 1)

    var_map: dict[tuple[int, int, int], int] = {}
    next_var = 1
    for r, c in verts:
        for col in range(1, k + 1):
            var_map[(r, c, col)] = next_var
            next_var += 1

    clauses: list[list[int]] = []

    def new_var() -> int:
        nonlocal next_var
        v = next_var
        next_var += 1
        return v

    row_dist: list[list[int]] = [
        [min(abs(r1 - r2), m - abs(r1 - r2)) for r2 in range(m)]
        for r1 in range(m)
    ]

    def ball_neighbors(r: int, c: int, radius: int) -> list[tuple[int, int]]:
        """All distinct vertices u != (r, c) with d((r, c), u) <= radius."""
        res: list[tuple[int, int]] = []
        max_dr = min(radius, half_m)
        for d_row in range(max_dr + 1):
            if d_row == 0:
                r2s = (r,)
            elif 2 * d_row == m:
                r2s = ((r + d_row) % m,)
            else:
                r2s = ((r + d_row) % m, (r - d_row) % m)
            dc_max = radius - d_row
            c_lo = max(0, c - dc_max)
            c_hi = min(n - 1, c + dc_max)
            for r2 in r2s:
                for c2 in range(c_lo, c_hi + 1):
                    if r2 != r or c2 != c:
                        res.append((r2, c2))
        return res

    # ------------------------------------------------------------------
    # 1. ALO + Singleton-color canonical sequential counter (t >= diam)
    # ------------------------------------------------------------------
    y_vars: list[int] | None = None
    if k < diam:
        for r, c in verts:
            clauses.append([var_map[(r, c, col)] for col in range(1, k + 1)])
    else:
        m_single = k - diam + 1
        m_eff = min(m_single, n_verts)

        # Colors >= diam + m_eff are never needed (at most n_verts vertices exist)
        if diam + m_eff <= k:
            for r, c in verts:
                for col in range(diam + m_eff, k + 1):
                    clauses.append([-var_map[(r, c, col)]])

        if m_eff == 1:
            for r, c in verts:
                clauses.append([var_map[(r, c, col)] for col in range(1, diam + 1)])
            y_vars = [var_map[(r, c, diam)] for r, c in verts]
            # Sinz AMO on the single singleton color (n_verts >= 3 always)
            prev = y_vars[0]
            for idx in range(1, n_verts):
                xi = y_vars[idx]
                clauses.append([-xi, -prev])
                if idx < n_verts - 1:
                    cur = new_var()
                    clauses.append([-prev, cur])
                    clauses.append([-xi, cur])
                    prev = cur
        else:
            y_vars = [new_var() for _ in range(n_verts)]
            for idx, (r, c) in enumerate(verts):
                alo = [var_map[(r, c, col)] for col in range(1, diam)]
                alo.append(y_vars[idx])
                clauses.append(alo)

            # Exact sequential counter s[(i, j)] <=> sum_{p=0..i} y_p >= j
            seq: dict[tuple[int, int], int] = {(0, 1): y_vars[0]}
            for i in range(1, n_verts):
                yi = y_vars[i]
                if i >= m_eff:
                    clauses.append([-yi, -seq[(i - 1, m_eff)]])
                if i < n_verts - 1:
                    max_j = min(i + 1, m_eff)
                    for j in range(1, max_j + 1):
                        sij = new_var()
                        seq[(i, j)] = sij
                        if j == 1:
                            p_same = seq[(i - 1, 1)]
                            clauses.append([-p_same, sij])
                            clauses.append([-yi, sij])
                            clauses.append([-sij, p_same, yi])
                        elif j <= i:
                            p_same = seq[(i - 1, j)]
                            p_less = seq[(i - 1, j - 1)]
                            clauses.append([-p_same, sij])
                            clauses.append([-yi, -p_less, sij])
                            clauses.append([-sij, p_same, yi])
                            clauses.append([-sij, p_same, p_less])
                        else:
                            p_less = seq[(i - 1, j - 1)]
                            clauses.append([-yi, -p_less, sij])
                            clauses.append([-sij, yi])
                            clauses.append([-sij, p_less])

            # Canonical bijection between the j-th singleton vertex and color diam+j-1
            for i, (r, c) in enumerate(verts):
                yi = y_vars[i]
                max_j = min(i + 1, m_eff)
                for j in range(1, m_eff + 1):
                    x_ij = var_map[(r, c, diam + j - 1)]
                    if j > max_j:
                        clauses.append([-x_ij])
                    else:
                        clauses.append([-x_ij, yi])
                        fwd = [-yi, x_ij]
                        if j >= 2:
                            p_less = seq[(i - 1, j - 1)]
                            clauses.append([-x_ij, p_less])
                            fwd.append(-p_less)
                        if j <= i:
                            p_same = seq[(i - 1, j)]
                            clauses.append([-x_ij, -p_same])
                            fwd.append(p_same)
                        clauses.append(fwd)

    # ------------------------------------------------------------------
    # 2. Distance-t packing conflicts for t in 1..low_k
    # ------------------------------------------------------------------
    for t in range(1, min(low_k, 2) + 1):
        for r, c in verts:
            u_idx = r * n + c
            xu = var_map[(r, c, t)]
            for r2, c2 in ball_neighbors(r, c, t):
                if u_idx < r2 * n + c2:
                    clauses.append([-xu, -var_map[(r2, c2, t)]])

    for t in range(3, low_k + 1):
        bh, bw = _choose_block_dims(m, n, half_m, t)
        r_blocks = _partition_range(m, bh)
        c_blocks = _partition_range(n, bw)
        n_rb = len(r_blocks)
        n_cb = len(c_blocks)

        rb_min = [
            [
                min(row_dist[r1][r2] for r1 in r_blocks[a] for r2 in r_blocks[b])
                for b in range(n_rb)
            ]
            for a in range(n_rb)
        ]
        rb_max = [
            [
                max(row_dist[r1][r2] for r1 in r_blocks[a] for r2 in r_blocks[b])
                for b in range(n_rb)
            ]
            for a in range(n_rb)
        ]
        r_to_rb_max = [
            [max(row_dist[r][r2] for r2 in r_blocks[b]) for b in range(n_rb)]
            for r in range(m)
        ]

        # Build blocks and intra-block clique AMO + exact block indicator
        blocks: list[tuple[int, int, int, int, list[tuple[int, int]], int]] = []
        for ri, rb in enumerate(r_blocks):
            for ci, cb in enumerate(c_blocks):
                cells = [(r, c) for r in rb for c in cb]
                xs = [var_map[(r, c, t)] for r, c in cells]
                sz = len(xs)
                if sz == 1:
                    bvar = xs[0]
                elif sz <= 5:
                    bvar = new_var()
                    for i in range(sz):
                        xi = xs[i]
                        clauses.append([-xi, bvar])
                        for j in range(i + 1, sz):
                            clauses.append([-xi, -xs[j]])
                    clauses.append([-bvar] + xs)
                else:
                    prev = xs[0]
                    for idx in range(1, sz):
                        xi = xs[idx]
                        cur = new_var()
                        clauses.append([-xi, -prev])
                        clauses.append([-prev, cur])
                        clauses.append([-xi, cur])
                        clauses.append([-cur, prev, xi])
                        prev = cur
                    bvar = prev
                blocks.append((ri, ci, cb[0], cb[-1], cells, bvar))

        # 3-level inter-block conflict compression: block-block, vertex-block, pairwise
        n_blk = len(blocks)
        for a in range(n_blk):
            ri1, _, c1_lo, c1_hi, cells1, bvar1 = blocks[a]
            for b in range(a + 1, n_blk):
                ri2, _, c2_lo, c2_hi, cells2, bvar2 = blocks[b]
                c_min = max(0, c2_lo - c1_hi, c1_lo - c2_hi)
                if rb_min[ri1][ri2] + c_min > t:
                    continue
                c_max = max(abs(c1_hi - c2_lo), abs(c2_hi - c1_lo))
                if rb_max[ri1][ri2] + c_max <= t:
                    clauses.append([-bvar1, -bvar2])
                    continue

                rem1: list[tuple[int, int]] = []
                for r1, c1 in cells1:
                    max_d = r_to_rb_max[r1][ri2] + max(abs(c1 - c2_lo), abs(c1 - c2_hi))
                    if max_d <= t:
                        clauses.append([-var_map[(r1, c1, t)], -bvar2])
                    else:
                        rem1.append((r1, c1))

                rem2: list[tuple[int, int]] = []
                for r2, c2 in cells2:
                    max_d = r_to_rb_max[r2][ri1] + max(abs(c2 - c1_lo), abs(c2 - c1_hi))
                    if max_d <= t:
                        clauses.append([-bvar1, -var_map[(r2, c2, t)]])
                    else:
                        rem2.append((r2, c2))

                for r1, c1 in rem1:
                    x1 = var_map[(r1, c1, t)]
                    rd1 = row_dist[r1]
                    for r2, c2 in rem2:
                        if rd1[r2] + abs(c1 - c2) <= t:
                            clauses.append([-x1, -var_map[(r2, c2, t)]])

    # ------------------------------------------------------------------
    # 3. Automorphism-invariant greedy dominance (ALOD) for t < min(k, diam)
    # ------------------------------------------------------------------
    dom_max = min(k - 1, low_k)
    if dom_max >= 1:
        for r, c in verts:
            cl = [var_map[(r, c, 1)]]
            for r2, c2 in ball_neighbors(r, c, 1):
                cl.append(var_map[(r2, c2, 1)])
            clauses.append(cl)

    if dom_max >= 2:
        for r, c in verts:
            x1 = var_map[(r, c, 1)]
            x2 = var_map[(r, c, 2)]
            clauses.append([-x1, -x2])
            cl = [x1, x2]
            for r2, c2 in ball_neighbors(r, c, 2):
                cl.append(var_map[(r2, c2, 2)])
            clauses.append(cl)

    if dom_max >= 3 and len(ball_neighbors(0, n // 2, 3)) <= 12:
        for r, c in verts:
            x1 = var_map[(r, c, 1)]
            x2 = var_map[(r, c, 2)]
            x3 = var_map[(r, c, 3)]
            clauses.append([-x1, -x3])
            clauses.append([-x2, -x3])
            cl = [x1, x2, x3]
            for r2, c2 in ball_neighbors(r, c, 3):
                cl.append(var_map[(r2, c2, 3)])
            clauses.append(cl)

    # Low-color exclusion against singleton indicator y_vars
    if y_vars is not None and low_k >= 1:
        for idx, (r, c) in enumerate(verts):
            yi = y_vars[idx]
            clauses.append([-var_map[(r, c, 1)], -yi])
            if low_k >= 2:
                clauses.append([-var_map[(r, c, 2)], -yi])

    # ------------------------------------------------------------------
    # 4. Exact D_m x Z_2 lex-leader symmetry breaking on capped colors
    # ------------------------------------------------------------------
    cap_t = min(k, diam)
    if cap_t >= 2:
        thermo_cache: dict[tuple[int, int], list[int]] = {}

        def get_thermometer(r: int, c: int) -> list[int]:
            """Thermometer vector [g_{v, cap_t}, ..., g_{v, 2}] where g_{v,j} <=> c(v) >= j."""
            key = (r, c)
            cached = thermo_cache.get(key)
            if cached is not None:
                return cached
            g_prev = -var_map[(r, c, 1)]
            lits = [g_prev]
            for j in range(3, cap_t + 1):
                g_cur = new_var()
                x_prev = var_map[(r, c, j - 1)]
                clauses.append([-g_cur, g_prev])
                clauses.append([-g_cur, -x_prev])
                clauses.append([g_cur, -g_prev, x_prev])
                lits.append(g_cur)
                g_prev = g_cur
            lits.reverse()
            thermo_cache[key] = lits
            return lits

        def add_lex_geq(vec_a: list[int], vec_b: list[int]) -> None:
            """Encode vec_a >=_lex vec_b over equal-length literal vectors."""
            pairs = [(a, b) for a, b in zip(vec_a, vec_b) if a != b]
            if not pairs:
                return
            e_prev: int | None = None
            last_idx = len(pairs) - 1
            for idx, (ai, bi) in enumerate(pairs):
                if ai == -bi:
                    clauses.append([ai] if e_prev is None else [-e_prev, ai])
                    return
                clauses.append([-bi, ai] if e_prev is None else [-e_prev, -bi, ai])
                if idx < last_idx:
                    ei = new_var()
                    if e_prev is None:
                        clauses.append([ai, bi, ei])
                        clauses.append([-ai, -bi, ei])
                    else:
                        clauses.append([-e_prev, ai, bi, ei])
                        clauses.append([-e_prev, -ai, -bi, ei])
                    e_prev = ei

        c_mid = (n - 1) // 2
        u_anchor = get_thermometer(0, c_mid)
        h_cap = min((m - 1) // 2, 4)

        if n % 2 == 1:
            # Break cyclic row shifts rho_t: f(0, c_mid) >= f(r, c_mid)
            for r in range(1, m):
                for ga, gb in zip(u_anchor, get_thermometer(r, c_mid)):
                    clauses.append([-gb, ga])
            # Break row reflection tau (fixes (0, c_mid))
            vec_a: list[int] = []
            vec_b: list[int] = []
            for r in range(1, h_cap + 1):
                vec_a.extend(get_thermometer(r, c_mid))
                vec_b.extend(get_thermometer(m - r, c_mid))
            add_lex_geq(vec_a, vec_b)
            # Break column mirror mu (fixes entire column c_mid)
            if n >= 3:
                c_cap = min(m, 4)
                vec_a = []
                vec_b = []
                for r in range(c_cap):
                    vec_a.extend(get_thermometer(r, c_mid - 1))
                    vec_b.extend(get_thermometer(r, c_mid + 1))
                add_lex_geq(vec_a, vec_b)
        else:
            # Break cyclic row shifts rho_t and shifted mirror rho_t o mu
            for r in range(1, m):
                for ga, gb in zip(u_anchor, get_thermometer(r, c_mid)):
                    clauses.append([-gb, ga])
            for r in range(m):
                for ga, gb in zip(u_anchor, get_thermometer(r, c_mid + 1)):
                    clauses.append([-gb, ga])
            # Break row reflection tau (fixes (0, c_mid))
            vec_a = []
            vec_b = []
            for r in range(1, h_cap + 1):
                vec_a.extend(get_thermometer(r, c_mid))
                vec_b.extend(get_thermometer(m - r, c_mid))
            add_lex_geq(vec_a, vec_b)
            # Tie-break column mirror mu on (0..h_cap, c_mid) vs (0..h_cap, c_mid + 1)
            vec_a = []
            vec_b = []
            for r in range(h_cap + 1):
                vec_a.extend(get_thermometer(r, c_mid))
                vec_b.extend(get_thermometer(r, c_mid + 1))
            add_lex_geq(vec_a, vec_b)

    return next_var - 1, clauses, var_map
