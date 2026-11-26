"""
encoder.py - CNF encodings for packing colourings (stdlib only).

  tri2q : 2-quasi-packing k-colouring of the triangular ball B_r(0); colour t needs
          d(u,v) > max(1,t-1).
  rect  : packing k-colouring of P_m x P_n (Manhattan); colour t needs d(u,v) > t.

Variables x[v,c] = var_map[(x,y,c)].  Clause groups and why each one keeps the CNF
equisatisfiable with the exact FINITE problem:

1. ALO + pairwise AMO per vertex: valid colourings are exactly-one assignments.
2. Conflicts for every pair u!=v with d(u,v) <= D_t.  For D_t < 5 all pairs are direct
   binary clauses.  For D_t >= 5 vertices are partitioned into tiles of radius 1 around
   lattice centres (plus-pentomino / 7-hexagon tilings, truncated by the boundary), with
   an auxiliary y[S,t] and x[v,t] -> y[S,t].  (-y[S] v -y[S']) is emitted ONLY if every
   cross pair of S,S' conflicts; every other conflicting pair (inside a tile, or across a
   partially conflicting tile pair) gets a direct clause.  Hence the projection onto x is
   exactly the pairwise constraint set (y := OR of its tile extends any valid colouring).
3. Dominance (only colours c' with D_c' <= 2): if c(v) > c' and no other vertex within
   D_c' of v has colour c', v can be recoloured c'.  A valid colouring minimising the sum
   of colours therefore satisfies all these clauses simultaneously.  For tri2q the clauses
   for c'=1,2 are weakened to "a vertex of colour >=3 has a 1-neighbour and a 2-neighbour"
   so that the clause set stays invariant under the colour swap 1<->2.
4. Symmetry breaking.  Groups 1-3 are invariant under every automorphism of the finite
   graph (D6 of the ball; D2, or D4 if m==n, of the grid; each candidate map is verified
   to be an adjacency-preserving bijection of the finite vertex set) and, for tri2q,
   under the swap of colours 1,2 (equal thresholds).  With ONE fixed total order on the
   x variables (colours k..1, vertices in a fixed order) the lex-max member X of the
   orbit of a solution satisfies X >=_lex X.g for every group element g.  We add chains
   for these g that are prefixes of that common order (positions with identical or
   already-compared variables are skipped), hence implied by the lex-leader property.
   Chain auxiliaries e_i are one-directional "equal so far" flags.
No infinite-lattice transitivity (e.g. fixing the centre colour) is used anywhere.
"""


def _tri_sym(i, s):
    def f(x, y):
        if s:
            x, y = y, x
        for _ in range(i):
            x, y = x + y, -x          # rotation by 60 degrees in axial coordinates
        return (x, y)
    return f


def generate_cnf(kind, params, k):
    k = int(k)
    if k < 1:
        raise ValueError("k must be >= 1")

    if kind == "tri2q":
        r = int(params["radius"])
        tri = True
        verts = [(x, y) for x in range(-r, r + 1) for y in range(-r, r + 1)
                 if abs(x) + abs(y) + abs(x + y) <= 2 * r]

        def norm(dx, dy):
            return (abs(dx) + abs(dy) + abs(dx + dy)) // 2

        def thr(t):
            return t - 1 if t > 2 else 1

        nbrs = ((1, 0), (-1, 0), (0, 1), (0, -1), (1, -1), (-1, 1))
        fa, fb, fm = 1, 3, 7
        symfuncs = [_tri_sym(i, s) for s in (0, 1) for i in range(6)]
        vorder = sorted(verts, key=lambda v: (norm(v[0], v[1]), v[0], v[1]))
    elif kind == "rect":
        m = int(params["rows"])
        n_cols = int(params["cols"])
        tri = False
        verts = [(x, y) for x in range(m) for y in range(n_cols)]

        def norm(dx, dy):
            return abs(dx) + abs(dy)

        def thr(t):
            return t

        nbrs = ((1, 0), (-1, 0), (0, 1), (0, -1))
        fa, fb, fm = 1, 2, 5
        symfuncs = [lambda x, y: (m - 1 - x, y),
                    lambda x, y: (x, n_cols - 1 - y),
                    lambda x, y: (m - 1 - x, n_cols - 1 - y)]
        if m == n_cols:
            symfuncs += [lambda x, y: (y, x),
                         lambda x, y: (m - 1 - y, x),
                         lambda x, y: (y, m - 1 - x),
                         lambda x, y: (m - 1 - y, m - 1 - x)]
        vorder = list(verts)
    else:
        raise ValueError("unknown kind: %r" % (kind,))

    n = len(verts)
    if n == 0:
        return 1, [[1]], {}

    vid = {v: i for i, v in enumerate(verts)}
    var_map = {}
    for i, (x, y) in enumerate(verts):
        b = i * k
        for c in range(1, k + 1):
            var_map[(x, y, c)] = b + c
    nv = n * k
    clauses = []
    add = clauses.append

    # ---- 1. exactly one colour per vertex --------------------------------------
    for i in range(n):
        b = i * k
        add([b + c for c in range(1, k + 1)])
        for c1 in range(1, k):
            for c2 in range(c1 + 1, k + 1):
                add([-(b + c1), -(b + c2)])

    # ---- 2. distance conflicts ---------------------------------------------------
    REG_MIN_D = 5
    regs = None
    bydc = None
    if thr(k) >= REG_MIN_D:
        members = {}
        cand = ((0, 0),) + tuple(nbrs)
        for i, (x, y) in enumerate(verts):
            for ox, oy in cand:
                cx, cy = x - ox, y - oy
                if (fa * cx + fb * cy) % fm == 0:
                    break
            else:
                cx, cy = x, y
            members.setdefault((cx, cy), []).append((i, x, y))
        regs = [(cx, cy, mem) for (cx, cy), mem in members.items()]
        R = len(regs)
        dmax = thr(k) + 2
        bydc = {}
        for a in range(R):
            ax, ay = regs[a][0], regs[a][1]
            for b2 in range(a + 1, R):
                d = norm(ax - regs[b2][0], ay - regs[b2][1])
                if d <= dmax:
                    lst = bydc.get(d)
                    if lst is None:
                        bydc[d] = [(a, b2)]
                    else:
                        lst.append((a, b2))

    for t in range(1, k + 1):
        D = thr(t)
        if regs is None or D < REG_MIN_D:
            offs = [(dx, dy) for dx in range(0, D + 1) for dy in range(-D, D + 1)
                    if (dx > 0 or dy > 0) and norm(dx, dy) <= D]
            for i, (x, y) in enumerate(verts):
                a = -(i * k + t)
                for dx, dy in offs:
                    j = vid.get((x + dx, y + dy))
                    if j is not None:
                        add([a, -(j * k + t)])
            continue
        # region ("tile") encoding; every member is within distance 1 of its centre
        rl = []
        for cx, cy, mem in regs:
            if len(mem) == 1:
                rl.append(mem[0][0] * k + t)
                continue
            nv += 1
            yv = nv
            rl.append(yv)
            lits = [mem_i[0] * k + t for mem_i in mem]
            for a in lits:
                add([-a, yv])
            for p in range(len(lits)):          # inside a tile: d <= 2 <= D
                for q in range(p + 1, len(lits)):
                    add([-lits[p], -lits[q]])
        for d, lst in bydc.items():
            if d + 2 <= D:                      # every cross pair conflicts
                for a, b2 in lst:
                    add([-rl[a], -rl[b2]])
            elif d - 2 <= D:                    # fringe: check pairs exactly
                for a, b2 in lst:
                    am = regs[a][2]
                    bm = regs[b2][2]
                    prs = [(i, j) for (i, xi, yi) in am for (j, xj, yj) in bm
                           if norm(xi - xj, yi - yj) <= D]
                    if len(prs) == len(am) * len(bm):
                        add([-rl[a], -rl[b2]])
                    else:
                        for i, j in prs:
                            add([-(i * k + t), -(j * k + t)])
            # d - 2 > D : no cross pair conflicts

    # ---- 3. dominance clauses for colours with threshold <= 2 ----------------------
    for c in range(1, k):
        D = thr(c)
        if D > 2:
            break
        pre = max(c, 2) if tri else c
        if pre >= k:
            continue
        offs = [(dx, dy) for dx in range(-D, D + 1) for dy in range(-D, D + 1)
                if (dx != 0 or dy != 0) and norm(dx, dy) <= D]
        for i, (x, y) in enumerate(verts):
            b = i * k
            cl = [b + j for j in range(1, pre + 1)]
            for dx, dy in offs:
                j = vid.get((x + dx, y + dy))
                if j is not None:
                    cl.append(j * k + c)
            add(cl)

    # ---- 4. lex-leader symmetry breaking (X >=_lex X.g, common variable order) ------
    def lex_chain(pairs, maxlen):
        nonlocal nv
        seen = set()
        items = []
        for a, b in pairs:
            if a == b or (a, b) in seen or (b, a) in seen:
                continue
            seen.add((a, b))
            items.append((a, b))
            if len(items) >= maxlen:
                break
        prev = 0
        last = len(items) - 1
        for idx, (a, b) in enumerate(items):
            if prev:
                add([-prev, a, -b])
            else:
                add([a, -b])
            if idx < last:
                nv += 1
                e = nv
                if prev:
                    add([-prev, a, e])
                    add([-prev, -b, e])
                else:
                    add([a, e])
                    add([-b, e])
                prev = e

    ident = tuple(range(n))
    perms = []
    seenp = set()
    for f in symfuncs:
        try:
            p = tuple(vid[f(x, y)] for (x, y) in verts)
        except KeyError:
            continue
        if p == ident or p in seenp or len(set(p)) != n:
            continue
        ok = True
        for i, (x, y) in enumerate(verts):
            px, py = verts[p[i]]
            for dx, dy in nbrs:
                j = vid.get((x + dx, y + dy))
                if j is not None:
                    qx, qy = verts[p[j]]
                    if norm(px - qx, py - qy) != 1:
                        ok = False
                        break
            if not ok:
                break
        if not ok:
            continue
        seenp.add(p)
        perms.append(p)

    vord = [vid[v] for v in vorder]
    C = min(k, 4)
    for p in perms:
        lex_chain(((i * k + c, p[i] * k + c)
                   for c in range(k, k - C, -1) for i in vord), C * n)

    if tri and k >= 2:
        # colour swap 1<->2: positions of colours >= 3 are fixed, so the chain starts in
        # the colour-2 block of the common order (first vertex with a 1/2 colour gets 2).
        lex_chain(((i * k + 2, i * k + 1) for i in vord), 64)

    return nv, clauses, var_map
