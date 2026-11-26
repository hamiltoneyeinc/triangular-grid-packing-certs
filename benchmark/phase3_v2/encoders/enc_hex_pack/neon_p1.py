import heapq

if hasattr(int, "bit_count"):
    def _popcount(x: int) -> int:
        return x.bit_count()
else:
    def _popcount(x: int) -> int:
        return bin(x).count("1")


def _mask_to_list(mask: int) -> list[int]:
    res: list[int] = []
    idx = 0
    while mask:
        lsb = mask & -mask
        shift = lsb.bit_length() - 1
        idx += shift
        res.append(idx)
        mask >>= shift + 1
        idx += 1
    return res


def generate_cnf(family: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    if family != "hex_pack":
        raise ValueError(f"Unsupported family: {family!r}")
    rows = int(params["rows"])
    cols = int(params["cols"])
    k = int(k)
    if rows < 1 or cols < 1 or k < 1:
        raise ValueError(
            f"rows, cols, and k must be >= 1; got rows={rows}, cols={cols}, k={k}"
        )

    n = rows * cols
    adj: list[list[int]] = [[] for _ in range(n)]
    edges: list[tuple[int, int]] = []
    for r in range(rows):
        row_off = r * cols
        for c in range(cols):
            u = row_off + c
            if c + 1 < cols:
                v = u + 1
                adj[u].append(v)
                adj[v].append(u)
                edges.append((u, v))
            if r + 1 < rows and ((r + c) & 1) == 0:
                v = u + cols
                adj[u].append(v)
                adj[v].append(u)
                edges.append((u, v))

    # Exact unweighted shortest-path balls via level-by-level BFS up to cutoff min(k, n - 1)
    dist_limit = min(k, n - 1)
    ball_masks: list[list[int]] = []
    for start in range(n):
        visited = 1 << start
        frontier = [start]
        masks = [visited]
        d = 0
        while frontier and d < dist_limit:
            nxt: list[int] = []
            for u in frontier:
                for w in adj[u]:
                    bit = 1 << w
                    if not (visited & bit):
                        visited |= bit
                        nxt.append(w)
            if not nxt:
                break
            d += 1
            frontier = nxt
            masks.append(visited)
        ball_masks.append(masks)

    def get_ball_mask(u: int, radius: int) -> int:
        ms = ball_masks[u]
        return ms[radius] if radius < len(ms) else ms[-1]

    # Connected components (used to detect diameter <= t cliques)
    components: list[tuple[int, list[int]]] = []
    comp_seen = 0
    for start in range(n):
        if (comp_seen >> start) & 1:
            continue
        cmask = 1 << start
        stack = [start]
        comp_verts = [start]
        while stack:
            u = stack.pop()
            for w in adj[u]:
                bit = 1 << w
                if not (cmask & bit):
                    cmask |= bit
                    stack.append(w)
                    comp_verts.append(w)
        comp_seen |= cmask
        components.append((cmask, comp_verts))

    # Isometric 6-cycle hexagonal faces in the brick-wall lattice
    hexagons: list[tuple[int, int, int, int, int, int]] = []
    for r in range(rows - 1):
        r0 = r * cols
        r1 = r0 + cols
        for c in range(cols - 2):
            if ((r + c) & 1) == 0:
                hexagons.append(
                    (r0 + c, r0 + c + 1, r0 + c + 2, r1 + c + 2, r1 + c + 1, r1 + c)
                )

    # Allocate direct color variables x[u][col] = var_map[(r, c, col)]
    var_map: dict[tuple[int, int, int], int] = {}
    x: list[list[int]] = [[0] * (k + 1) for _ in range(n)]
    next_var = 1
    for r in range(rows):
        row_off = r * cols
        for c in range(cols):
            u = row_off + c
            for col in range(1, k + 1):
                var_map[(r, c, col)] = next_var
                x[u][col] = next_var
                next_var += 1

    clauses: list[list[int]] = []

    # Cumulative order variables s[u][t] <=> (color(u) <= t) for 1 <= t <= k - 1
    # Enforces exact ALO + AMO per vertex with full unit-propagation completeness.
    s: list[list[int]] = [[0] * k for _ in range(n)]
    if k == 1:
        for u in range(n):
            clauses.append([x[u][1]])
    else:
        for u in range(n):
            s[u][1] = x[u][1]
            for t in range(2, k):
                s[u][t] = next_var
                next_var += 1
            for t in range(2, k):
                st = s[u][t]
                sp = s[u][t - 1]
                xt = x[u][t]
                clauses.append([-sp, st])
                clauses.append([-xt, st])
                clauses.append([-xt, -sp])
                clauses.append([-st, sp, xt])
            clauses.append([-x[u][k], -s[u][k - 1]])
            clauses.append([s[u][k - 1], x[u][k]])

    # Packing constraints for each color t in 1..k
    for t in range(1, k + 1):
        if t <= 3:
            for u in range(n):
                m = get_ball_mask(u, t) >> (u + 1)
                xu = -x[u][t]
                v = u + 1
                while m:
                    lsb = m & -m
                    shift = lsb.bit_length() - 1
                    v += shift
                    clauses.append([xu, -x[v][t]])
                    m >>= shift + 1
                    v += 1
        else:
            uncov = [get_ball_mask(u, t) & ~(1 << u) for u in range(n)]
            cand_masks: set[int] = set()
            r_half = t >> 1
            if (t & 1) == 0:
                for w in range(n):
                    cand_masks.add(get_ball_mask(w, r_half))
            else:
                for a, b in edges:
                    cand_masks.add(get_ball_mask(a, r_half) | get_ball_mask(b, r_half))
                for hx in hexagons:
                    hmask = 0
                    for w in hx:
                        hmask |= get_ball_mask(w, r_half - 1)
                    cand_masks.add(hmask)

            for comp_mask, comp_verts in components:
                if len(comp_verts) >= 8 and all(
                    (get_ball_mask(v, t) & comp_mask) == comp_mask for v in comp_verts
                ):
                    cand_masks.add(comp_mask)

            # Cost-aware greedy clique-ball AMO cover (Sinz sequential counter)
            # Threshold: require net clauses saved > aux vars added (peeled_m > 4p - 7)
            cand_list: list[tuple[int, list[int]]] = []
            heap: list[tuple[int, int]] = []
            for cmask in cand_masks:
                p = _popcount(cmask)
                if p < 8:
                    continue
                m_edges = (p * (p - 1)) >> 1
                if m_edges > 4 * p - 7:
                    idx = len(cand_list)
                    cand_list.append((cmask, _mask_to_list(cmask)))
                    heapq.heappush(heap, (-m_edges, idx))

            while heap:
                _, idx = heapq.heappop(heap)
                cmask, verts = cand_list[idx]
                active: list[int] = []
                double_m = 0
                for u in verts:
                    m = uncov[u] & cmask
                    if m:
                        active.append(u)
                        double_m += _popcount(m)
                cur_m = double_m >> 1
                if len(active) < 8 or cur_m <= 25:
                    continue
                if heap and cur_m < -heap[0][0]:
                    heapq.heappush(heap, (-cur_m, idx))
                    continue

                # Peel vertices with uncovered degree <= 3 inside active
                amask = 0
                for u in active:
                    amask |= 1 << u
                while len(active) >= 8:
                    changed = False
                    new_active: list[int] = []
                    for u in active:
                        if _popcount(uncov[u] & amask) <= 3:
                            amask &= ~(1 << u)
                            changed = True
                        else:
                            new_active.append(u)
                    active = new_active
                    if not changed:
                        break

                p = len(active)
                if p < 8:
                    continue
                peeled_m = 0
                for u in active:
                    peeled_m += _popcount(uncov[u] & amask)
                peeled_m >>= 1
                if peeled_m <= 4 * p - 7:
                    continue

                # Emit Sinz AMO on [x[u][t] for u in active] (p - 2 aux vars, 3p - 5 clauses)
                lits = [x[u][t] for u in active]
                prev = lits[0]
                for i in range(1, p - 1):
                    ai = next_var
                    next_var += 1
                    li = lits[i]
                    clauses.append([-li, ai])
                    clauses.append([-prev, ai])
                    clauses.append([-li, -prev])
                    prev = ai
                clauses.append([-lits[p - 1], -prev])

                inv_amask = ~amask
                for u in active:
                    uncov[u] &= inv_amask

            # Emit all remaining uncovered pairs directly as binary clauses
            for u in range(n):
                m = uncov[u] >> (u + 1)
                xu = -x[u][t]
                v = u + 1
                while m:
                    lsb = m & -m
                    shift = lsb.bit_length() - 1
                    v += shift
                    clauses.append([xu, -x[v][t]])
                    m >>= shift + 1
                    v += 1

    # ALOD (greedy color dominance) clauses for t = 1..min(k - 1, 7)
    # Closed under Aut(G): safe to combine with exact automorphism symmetry breaking.
    alod_limit = min(k, 8)
    for t in range(1, alod_limit):
        for u in range(n):
            clause = [s[u][t]]
            m = get_ball_mask(u, t) & ~(1 << u)
            w = 0
            while m:
                lsb = m & -m
                shift = lsb.bit_length() - 1
                w += shift
                clause.append(x[w][t])
                m >>= shift + 1
                w += 1
            clauses.append(clause)

    # Provably implied local bipartite / girth-6 bounds
    if k >= 3:
        # Star-center color-1 neighbor bounds: if c(w)=1, neighbors have pairwise d=2
        for w in range(n):
            nbrs = adj[w]
            deg = len(nbrs)
            if deg >= 2:
                nw1 = -x[w][1]
                for i in range(deg):
                    si2 = -s[nbrs[i]][2]
                    for j in range(i + 1, deg):
                        clauses.append([nw1, si2, -s[nbrs[j]][2]])
                if k >= 4 and deg == 3:
                    clauses.append(
                        [nw1, -s[nbrs[0]][3], -s[nbrs[1]][3], -s[nbrs[2]][3]]
                    )

        # Isometric hexagon C6 bounds: n_1 + n_2 <= 4 and (for k >= 4) n_1 + n_2 + n_3 <= 5
        for hx in hexagons:
            for omit in range(6):
                clauses.append([-s[hx[i]][2] for i in range(6) if i != omit])
            if k >= 4:
                clauses.append([-s[v][3] for v in hx])

    # Programmatically verified exact graph automorphism symmetry breaking (lex-leader)
    if k >= 2 and n >= 2:
        adj_sets = [set(nbrs) for nbrs in adj]

        def _is_automorphism(perm: list[int]) -> bool:
            if len(set(perm)) != n:
                return False
            for u in range(n):
                pu = perm[u]
                if len(adj_sets[u]) != len(adj_sets[pu]):
                    return False
                for v in adj_sets[u]:
                    if perm[v] not in adj_sets[pu]:
                        return False
            return True

        cand_perms = [
            [r * cols + (cols - 1 - c) for r in range(rows) for c in range(cols)],
            [(rows - 1 - r) * cols + c for r in range(rows) for c in range(cols)],
            [
                (rows - 1 - r) * cols + (cols - 1 - c)
                for r in range(rows)
                for c in range(cols)
            ],
        ]
        seen_perms: set[tuple[int, ...]] = {tuple(range(n))}
        verified_autos: list[list[int]] = []
        for perm in cand_perms:
            tp = tuple(perm)
            if tp not in seen_perms and _is_automorphism(perm):
                seen_perms.add(tp)
                verified_autos.append(perm)

        if verified_autos:
            rm1 = rows - 1
            cm1 = cols - 1
            vertex_order = sorted(
                range(n),
                key=lambda u: (
                    (2 * (u // cols) - rm1) ** 2 + (2 * (u % cols) - cm1) ** 2,
                    u // cols,
                    u % cols,
                ),
            )
            max_pairs = max(4, 64 // (k - 1))
            for perm in verified_autos:
                is_involution = all(perm[perm[u]] == u for u in range(n))
                pairs: list[tuple[int, int]] = []
                seen_2cycles: set[tuple[int, int]] = set()
                for u in vertex_order:
                    w = perm[u]
                    if u == w:
                        continue
                    if is_involution:
                        key = (u, w) if u < w else (w, u)
                        if key in seen_2cycles:
                            continue
                        seen_2cycles.add(key)
                    pairs.append((u, w))
                    if len(pairs) >= max_pairs:
                        break

                # Enforce c(u) <= c(w) lexicographically via thermometer bits:
                # (s[w][1..k-1]) <=_lex (s[u][1..k-1])
                a_bits: list[int] = []
                b_bits: list[int] = []
                for u, w in pairs:
                    for t in range(1, k):
                        a_bits.append(s[w][t])
                        b_bits.append(s[u][t])

                m_bits = len(a_bits)
                if m_bits == 0:
                    continue
                clauses.append([-a_bits[0], b_bits[0]])
                if m_bits > 1:
                    e_prev = next_var
                    next_var += 1
                    clauses.append([-a_bits[0], e_prev])
                    clauses.append([b_bits[0], e_prev])
                    for i in range(1, m_bits):
                        ai = a_bits[i]
                        bi = b_bits[i]
                        clauses.append([-e_prev, -ai, bi])
                        if i < m_bits - 1:
                            e_curr = next_var
                            next_var += 1
                            clauses.append([-e_prev, -ai, e_curr])
                            clauses.append([-e_prev, bi, e_curr])
                            e_prev = e_curr

    nvars = next_var - 1
    return nvars, clauses, var_map
