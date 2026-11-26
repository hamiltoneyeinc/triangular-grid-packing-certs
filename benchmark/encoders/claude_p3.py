"""
encoder.py -- CNF encodings for 2-quasi-packing colourings of triangular balls
("tri2q") and packing colourings of rectangular grids ("rect").  Stdlib only.

Variables: x[v,c] = var_map[(x, y, c)] = index(v)*k + c.  Auxiliary variables
(block indicators y, lex-chain prefix flags e) have larger ids.

Base (exact) part
  * ALO: every vertex has at least one colour.  No AMO: every true colour of a
    vertex is subject to all conflict constraints, so min-decoding is valid.
  * Conflicts: for each colour t with threshold D_t (tri2q: max(1,t-1); rect: t)
    and each pair u != v with d(u,v) <= D_t, x[u,t] and x[v,t] are excluded
    either by a direct binary clause or through blocks (below).  Hence every
    model decodes to a valid colouring of the finite graph.
  * Blocks (colours with D_t >= 5): vertices are partitioned into "plus" blocks
    (rect) / 7-vertex "flower" blocks (tri).  y[B,t] <- x[v,t] for v in B, and
    (-y[B,t] v -y[B',t]) only if the EXACT maximum cross distance of B,B' in the
    finite graph is <= D_t.  Setting y[B,t] = OR x[v,t] satisfies these for any
    valid colouring, so nothing is lost; pairs not covered get direct clauses.

Redundant parts (all satisfied by one common witness when a colouring exists)
  Let W be the set of valid colourings minimising Phi = sum of w(c(v)), with
  w(c)=c, except w(1)=w(2)=1 when colours 1,2 have equal thresholds (tri2q).
  * Dominance: in W, a vertex of colour > c' (c' with D_c' <= 2) has a vertex of
    colour c' within D_c' (else recolouring it lowers Phi).  Only vertices of
    the finite graph are listed, so this is exact at the boundary.
  * Symmetries: distance-preserving bijections of the finite vertex set (D6 of
    the ball, D2/D4 of the grid; each map is verified programmatically), the
    colour swap 1<->2 when D_1 == D_2, and transpositions of colours t,t+1 with
    D_t >= max(diameter,3) (such colours occur at most once, so exchanging them
    keeps validity).  All of them preserve validity and the dominance property.
    Taking the lexicographically largest element (w.r.t. ONE fixed variable
    order) of the orbit of a colouring in W satisfies X >=lex X.pi for every
    group element pi; we add these constraints for a subset of elements,
    truncated to a prefix of the order (both weakenings are implied).  Chain
    flags e_i are set to "prefix equal".  No infinite-grid argument is used.
"""


def generate_cnf(kind, params, k):
    k = int(k)
    if k < 1:
        raise ValueError("k must be >= 1")
    maps = []
    if kind == "tri2q":
        r = int(params["radius"])
        verts = [(x, y) for x in range(-r, r + 1) for y in range(-r, r + 1)
                 if abs(x) + abs(y) + abs(x + y) <= 2 * r]
        diam = max(0, 2 * r)
        ex = ey = max(0, 2 * r)
        D = [0] + [max(1, t - 1) for t in range(1, k + 1)]

        def norm(dx, dy):
            return (abs(dx) + abs(dy) + abs(dx + dy)) // 2

        bmod, bcoef = 7, 3
        bcen = {0: (0, 0), 1: (-1, 0), 6: (1, 0), 3: (0, -1), 4: (0, 1),
                5: (-1, 1), 2: (1, -1)}
        mats = [(1, 0, 0, 1)]
        mseen = set(mats)
        qi = 0
        while qi < len(mats) and len(mats) <= 12:
            a, b, c, d = mats[qi]
            qi += 1
            for (e, f, g, h) in ((1, 1, -1, 0), (0, 1, 1, 0)):
                N = (e * a + f * c, e * b + f * d, g * a + h * c, g * b + h * d)
                if N not in mseen:
                    mseen.add(N)
                    mats.append(N)
        maps = [(a, b, c, d, 0, 0) for (a, b, c, d) in mats]

        def okey(v):
            return (norm(v[0], v[1]), v[0], v[1])
    elif kind == "rect":
        m = int(params["rows"])
        nn = int(params["cols"])
        verts = [(x, y) for x in range(m) for y in range(nn)]
        diam = max(0, m + nn - 2)
        ex, ey = max(0, m - 1), max(0, nn - 1)
        D = [0] + list(range(1, k + 1))

        def norm(dx, dy):
            return abs(dx) + abs(dy)

        bmod, bcoef = 5, 2
        bcen = {0: (0, 0), 1: (-1, 0), 4: (1, 0), 2: (0, -1), 3: (0, 1)}
        for fx in (0, 1):
            for fy in (0, 1):
                a, e = (-1, m - 1) if fx else (1, 0)
                d, f = (-1, nn - 1) if fy else (1, 0)
                maps.append((a, 0, 0, d, e, f))
                if m == nn:
                    maps.append((0, d, a, 0, f, e))

        def okey(v):
            return (abs(2 * v[0] - (m - 1)) + abs(2 * v[1] - (nn - 1)), v[0], v[1])
    else:
        raise ValueError("unknown kind: %r" % (kind,))

    n = len(verts)
    if n == 0:
        return 1, [[1]], {}
    idx = {v: i for i, v in enumerate(verts)}
    var_map = {}
    for i, (x, y) in enumerate(verts):
        base = i * k
        for c in range(1, k + 1):
            var_map[(x, y, c)] = base + c
    cnt = [n * k]
    clauses = []

    # ---- at least one colour per vertex
    for i in range(n):
        clauses.append(list(range(i * k + 1, i * k + k + 1)))

    # ---- tge[d] = smallest colour t with D[t] >= d (k+1 if none)
    lim = max(diam, 5) + 1
    tge = []
    t = 1
    for d in range(lim + 1):
        while t <= k and D[t] < d:
            t += 1
        tge.append(t)

    Dmax = min(D[k], diam)
    half = []
    for dx in range(-Dmax, Dmax + 1):
        for dy in range(-Dmax, Dmax + 1):
            d = norm(dx, dy)
            if 0 < d <= Dmax and (dx > 0 or (dx == 0 and dy > 0)):
                half.append((dx, dy, d))

    # ---- blocks (any partition is sound; coverage uses exact distances)
    useblocks = tge[5] <= k
    blk = [0] * n
    members = []
    if useblocks:
        bid = {}
        for i, (x, y) in enumerate(verts):
            ox, oy = bcen[(x + bcoef * y) % bmod]
            key = (x + ox, y + oy)
            b = bid.get(key)
            if b is None:
                b = len(members)
                bid[key] = b
                members.append([])
            blk[i] = b
            members[b].append(i)

    # ---- conflicts
    bm = {}
    for u in range(n):
        x, y = verts[u]
        uk = u * k
        ba = blk[u]
        for dx, dy, d in half:
            v = idx.get((x + dx, y + dy))
            if v is None:
                continue
            tlo = tge[d]
            thi = k
            if useblocks:
                bb = blk[v]
                if ba != bb:
                    key = (ba, bb) if ba < bb else (bb, ba)
                    mm = bm.get(key)
                    if mm is None:
                        mm = 0
                        for p in members[ba]:
                            px, py = verts[p]
                            for q in members[bb]:
                                qx, qy = verts[q]
                                dd = norm(px - qx, py - qy)
                                if dd > mm:
                                    mm = dd
                        bm[key] = mm
                    tc = tge[mm if mm > 5 else 5]
                    if tc <= k:
                        thi = tc - 1
            vk = v * k
            for t in range(tlo, thi + 1):
                clauses.append([-(uk + t), -(vk + t)])

    if useblocks:
        yvar = {}
        for (ba, bb), mm in bm.items():
            tc = tge[mm if mm > 5 else 5]
            for t in range(tc, k + 1):
                ya = yvar.get((ba, t))
                if ya is None:
                    cnt[0] += 1
                    ya = cnt[0]
                    yvar[(ba, t)] = ya
                yb = yvar.get((bb, t))
                if yb is None:
                    cnt[0] += 1
                    yb = cnt[0]
                    yvar[(bb, t)] = yb
                clauses.append([-ya, -yb])
        for (ba, t), yv in yvar.items():
            for p in members[ba]:
                clauses.append([-(p * k + t), yv])

    # ---- dominance (Phi-minimal colourings)
    swap_ok = (k >= 2 and D[1] == D[2])
    near = []
    for dx in range(-2, 3):
        for dy in range(-2, 3):
            d = norm(dx, dy)
            if 0 < d <= 2:
                near.append((dx, dy, d))
    for c in range(1, k + 1):
        if D[c] > 2:
            break
        hd = max(c, 2) if swap_ok else c
        if hd >= k:
            continue
        dc = D[c]
        for i, (x, y) in enumerate(verts):
            cl = [i * k + j for j in range(1, hd + 1)]
            for dx, dy, d in near:
                if d <= dc:
                    j = idx.get((x + dx, y + dy))
                    if j is not None:
                        cl.append(j * k + c)
            clauses.append(cl)

    # ---- verified geometric automorphisms
    ident = tuple(range(n))
    perms = []
    pseen = set()
    for (a, b, c, d, e, f) in maps:
        ok = True
        for dx in range(-ex, ex + 1):
            for dy in range(-ey, ey + 1):
                if norm(a * dx + b * dy, c * dx + d * dy) != norm(dx, dy):
                    ok = False
                    break
            if not ok:
                break
        if not ok:
            continue
        P = []
        for (x, y) in verts:
            j = idx.get((a * x + b * y + e, c * x + d * y + f))
            if j is None:
                ok = False
                break
            P.append(j)
        if not ok:
            continue
        P = tuple(P)
        if len(set(P)) != n or P in pseen:
            continue
        pseen.add(P)
        perms.append(P)

    # ---- lex-leader chains: X >=lex X.pi, one global order
    order = sorted(range(n), key=lambda i: okey(verts[i]))

    def add_lex(P, cp, cap):
        items = []
        seen = set()
        for i in order:
            ik = i * k
            jk = P[i] * k
            for c in range(k, 0, -1):
                a = ik + c
                b = jk + cp[c]
                if a == b or (b, a) in seen:
                    continue
                seen.add((a, b))
                items.append((a, b))
            if len(items) >= cap:
                break
        e = 0
        last = len(items) - 1
        for pos, (a, b) in enumerate(items):
            if e:
                clauses.append([-e, -b, a])
            else:
                clauses.append([-b, a])
            if pos < last:
                cnt[0] += 1
                e2 = cnt[0]
                if e:
                    clauses.append([-e, -b, e2])
                    clauses.append([-e, a, e2])
                else:
                    clauses.append([-b, e2])
                    clauses.append([a, e2])
                e = e2

    idcp = list(range(k + 1))
    swcp = list(range(k + 1))
    if swap_ok:
        swcp[1], swcp[2] = 2, 1
    cap = 20 * k
    big = n * k + 1
    if swap_ok:
        add_lex(ident, swcp, big)
    for P in perms:
        if P == ident:
            continue
        add_lex(P, idcp, cap)
        if swap_ok:
            add_lex(P, swcp, cap)

    # interchangeable "singleton" colours (threshold >= diameter, and >= 3)
    t0 = tge[max(diam, 3)]
    for t in range(t0, k):
        cp = list(range(k + 1))
        cp[t], cp[t + 1] = t + 1, t
        add_lex(ident, cp, big)

    return cnt[0], clauses, var_map
