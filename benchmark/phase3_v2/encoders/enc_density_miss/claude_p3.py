#!/usr/bin/env python3
"""CNF encoder for the `density_miss` family (partial-packing template-miss window feasibility)."""

FAMILY = "density_miss"
SB_LIMIT = 1500          # max non-trivial lex positions per symmetry
IDENT = (1, 0, 0, 1)


# ---------------------------------------------------------------- geometry
def _norm(p):
    return max(abs(p[0]), abs(p[1]), abs(p[0] + p[1]))


def _dist(a, b):
    return _norm((a[0] - b[0], a[1] - b[1]))


def _add(a, b):
    return (a[0] + b[0], a[1] + b[1])


def _ball(r):
    return [(x, y) for x in range(-r, r + 1) for y in range(-r, r + 1) if abs(x + y) <= r]


def _templates():
    t = {
        1: [(0, 0), (1, 0), (0, 1)],
        2: _ball(1),
        3: [(x, y) for x in range(-1, 3) for y in range(-1, 3) if -1 <= x + y <= 2],
        4: _ball(2),
    }
    for c, size in ((1, 3), (2, 7), (3, 12), (4, 19)):
        if len(set(t[c])) != size:
            raise AssertionError("template size mismatch for color %d" % c)
        if any(_dist(a, b) > c for a in t[c] for b in t[c]):
            raise AssertionError("template %d is not a clique of the distance-%d graph" % (c, c))
    return t


def _apply(A, p):
    return (A[0] * p[0] + A[1] * p[1], A[2] * p[0] + A[3] * p[1])


def _mul(A, B):
    return (A[0] * B[0] + A[1] * B[2], A[0] * B[1] + A[1] * B[3],
            A[2] * B[0] + A[3] * B[2], A[2] * B[1] + A[3] * B[3])


def _point_group():
    """The 12 linear isometries of the triangular lattice (verified on a probe ball)."""
    rot, ref = (0, -1, 1, 1), (0, 1, 1, 0)
    group, frontier = {IDENT}, [IDENT]
    while frontier:
        nxt = []
        for g in frontier:
            for s in (rot, ref):
                h = _mul(s, g)
                if h not in group:
                    group.add(h)
                    nxt.append(h)
        frontier = nxt
    probe = _ball(6)
    group = [g for g in sorted(group) if all(_norm(_apply(g, p)) == _norm(p) for p in probe)]
    if len(group) != 12:
        raise AssertionError("point group construction failed")
    return group


def _symmetries(colors, templ, Z, Zset, U, trans):
    """Affine lattice isometries h(p) = A p - t mapping U and every translate family onto itself."""
    found = []
    for A in _point_group():
        if A == IDENT:
            continue
        shift, ok = None, True
        for c in colors:
            E = templ[c]
            AE = [_apply(A, e) for e in E]
            a0, e0 = min(AE), min(E)
            tc = (a0[0] - e0[0], a0[1] - e0[1])
            if {(q[0] - tc[0], q[1] - tc[1]) for q in AE} != set(E):
                ok = False
                break
            if shift is None:
                shift = tc
            elif shift != tc:
                ok = False
                break
        if not ok:
            continue
        hmap = {}
        for p in U:
            q = _apply(A, p)
            hmap[p] = (q[0] - shift[0], q[1] - shift[1])
        if set(hmap.values()) != set(U):
            continue
        zmap = {z: _apply(A, z) for z in Z}
        if set(zmap.values()) != Zset:
            continue
        if any(frozenset(hmap[v] for v in trans[c][z]) != trans[c][zmap[z]]
               for c in colors for z in Z):
            continue
        found.append((hmap, zmap))
    return found


def _kd_order(points):
    """Spatially coherent ordering (recursive median split on the longer Euclidean axis)."""
    if len(points) <= 1:
        return list(points)
    xs = [2 * p[0] + p[1] for p in points]
    ys = [p[1] for p in points]
    sx, sy = max(xs) - min(xs), max(ys) - min(ys)
    if sx * sx >= 3 * sy * sy:
        pts = sorted(points, key=lambda p: (2 * p[0] + p[1], p[1]))
    else:
        pts = sorted(points, key=lambda p: (p[1], 2 * p[0] + p[1]))
    mid = len(pts) // 2
    return _kd_order(pts[:mid]) + _kd_order(pts[mid:])


# ------------------------------------------------------------- cardinality
def _totalizer(lits, cap, new, clauses):
    """Upward totalizer truncated at `cap`; returns r_1..r_m with (>= j inputs true) -> r_j."""
    if len(lits) == 1:
        return [lits[0]]
    mid = len(lits) // 2
    a = _totalizer(lits[:mid], cap, new, clauses)
    b = _totalizer(lits[mid:], cap, new, clauses)
    m = min(len(a) + len(b), cap)
    r = [new() for _ in range(m)]
    for i in range(len(a) + 1):
        for j in range(len(b) + 1):
            s = i + j
            if s == 0 or s > m:
                continue
            cl = []
            if i:
                cl.append(-a[i - 1])
            if j:
                cl.append(-b[j - 1])
            cl.append(r[s - 1])
            clauses.append(cl)
    return r


def _tot_cost(n, cap, memo):
    if n <= 1:
        return 0
    if n in memo:
        return memo[n]
    left = n // 2
    right = n - left
    la, lb = min(left, cap), min(right, cap)
    m = min(la + lb, cap)
    cnt = 0
    for i in range(la + 1):
        hi = min(lb, m - i)
        lo = 1 if i == 0 else 0
        if hi >= lo:
            cnt += hi - lo + 1
    memo[n] = cnt + _tot_cost(left, cap, memo) + _tot_cost(right, cap, memo)
    return memo[n]


def _batcher_pairs(n):
    pairs = []
    p = 1
    while p < n:
        k = p
        while k >= 1:
            for j in range(k % p, n - k, 2 * k):
                for i in range(min(k, n - j - k)):
                    if (i + j) // (2 * p) == (i + j + k) // (2 * p):
                        pairs.append((i + j, i + j + k))
            k //= 2
        p *= 2
    return pairs


def _sorter_atmost(lits, k, new, clauses):
    """Batcher odd-even merge sorter with half comparators; asserts at most k inputs true."""
    n = 1
    while n < len(lits):
        n *= 2
    wires = list(lits) + [0] * (n - len(lits))       # 0 = constant false
    for lo, hi in _batcher_pairs(n):
        a, b = wires[lo], wires[hi]
        if a == 0:
            wires[lo], wires[hi] = 0, b
            continue
        if b == 0:
            wires[lo], wires[hi] = 0, a
            continue
        mx, mn = new(), new()
        clauses.append([-a, mx])
        clauses.append([-b, mx])
        clauses.append([-a, -b, mn])
        wires[lo], wires[hi] = mn, mx
    w = wires[n - 1 - k]
    if w:
        clauses.append([-w])


# ------------------------------------------------------- symmetry breaking
def _lex_pairs(order, perm, limit):
    parent = {}

    def find(v):
        root = v
        while parent.get(root, root) != root:
            root = parent[root]
        while parent.get(v, v) != root:
            nxt = parent[v]
            parent[v] = root
            v = nxt
        return root

    pairs = []
    for y in order:
        b = perm[y]
        if b == y:
            continue
        ry, rb = find(y), find(b)
        if ry == rb:          # equality already implied by the prefix
            continue
        parent[ry] = rb
        pairs.append((y, b))
        if len(pairs) >= limit:
            break
    return pairs


def _lex_leq(pairs, new, clauses):
    """X <=_lex X∘pi over `pairs` (truncated prefix; sound)."""
    prev = 0
    last = len(pairs) - 1
    for idx, (a, b) in enumerate(pairs):
        guard = [-prev] if prev else []
        clauses.append(guard + [-a, b])
        if idx == last:
            break
        e = new()
        clauses.append(guard + [-a, e])
        clauses.append(guard + [b, e])
        prev = e


# -------------------------------------------------------------------- main
def generate_cnf(family, params, k):
    if family != FAMILY:
        raise ValueError("unsupported family: %r" % (family,))
    colors_in = list(params["colors"])
    if (not colors_in or len(set(colors_in)) != len(colors_in)
            or any(isinstance(c, bool) or c not in (1, 2, 3, 4) for c in colors_in)):
        raise ValueError("colors must be a non-empty list of distinct values from {1,2,3,4}")
    radius = params["radius"]
    if isinstance(radius, bool) or not isinstance(radius, int) or radius < 0:
        raise ValueError("radius must be an integer >= 0")
    if isinstance(k, bool) or not isinstance(k, int) or k < 0:
        raise ValueError("max_misses must be an integer >= 0")

    templ = _templates()
    colors = sorted(colors_in, reverse=True)
    Z = sorted(_ball(radius))
    Zset = set(Z)
    trans = {c: {z: frozenset(_add(z, e) for e in templ[c]) for z in Z} for c in colors}
    Uc = {c: frozenset().union(*trans[c].values()) for c in colors}
    U = frozenset().union(*Uc.values())

    # central-first vertex order (distance to the centroid of U, which every automorphism fixes)
    n = len(U)
    sx = sum(p[0] for p in U)
    sy = sum(p[1] for p in U)

    def ckey(p):
        dx, dy = n * p[0] - sx, n * p[1] - sy
        return (dx * dx + dx * dy + dy * dy, p)

    order = sorted(U, key=ckey)

    state = [0]

    def new():
        state[0] += 1
        return state[0]

    X = {}
    for p in order:
        for c in colors:
            X[(p, c)] = new()
    var_map = {(p[0], p[1], c): X[(p, c)] for p in order for c in colors_in}

    offs = {c: [d for d in _ball(c) if d != (0, 0)] for c in colors}
    base = []

    # dead colors (v in no c-translate) are WLOG off; per-vertex AMO over live colors
    for p in order:
        live = [c for c in colors if p in Uc[c]]
        for c in colors:
            if p not in Uc[c]:
                base.append([-X[(p, c)]])
        for i in range(len(live)):
            for j in range(i + 1, len(live)):
                base.append([-X[(p, live[i])], -X[(p, live[j])]])

    # packing: union of all maximal-clique AMOs of the distance-<=c graph = conflict edges
    for c in colors:
        uc = Uc[c]
        for p in sorted(uc):
            for d in offs[c]:
                q = _add(p, d)
                if q in uc and p < q:
                    base.append([-X[(p, c)], -X[(q, c)]])

    N = len(colors) * len(Z)
    active = k < N
    M = {}
    if active:
        if k == 0:
            for c in colors:
                for z in Z:
                    base.append([X[(v, c)] for v in sorted(trans[c][z])])
        else:
            for z in Z:
                for c in colors:
                    M[(c, z)] = new()
            for z in Z:
                for c in colors:
                    m = M[(c, z)]
                    xs = [X[(v, c)] for v in sorted(trans[c][z])]
                    base.append([m] + xs)            # not hit -> miss
                    for xv in xs:
                        base.append([-m, -xv])       # miss -> not hit (exact definition)
        # maximality (greedy extension never adds misses, preserves packing)
        for p in order:
            colored = [X[(p, c2)] for c2 in colors if p in Uc[c2]]
            for c in colors:
                if p not in Uc[c]:
                    continue
                blockers = []
                for d in offs[c]:
                    q = _add(p, d)
                    if q in Uc[c]:
                        blockers.append(X[(q, c)])
                base.append(colored + blockers)

    clauses = list(base)

    # verified symmetry breaking
    if active:
        nv_base = state[0]
        perms = []
        for hmap, zmap in _symmetries(colors, templ, Z, Zset, U, trans):
            perm = list(range(nv_base + 1))
            for (p, c), var in X.items():
                perm[var] = X[(hmap[p], c)]
            for (c, z), var in M.items():
                perm[var] = M[(c, zmap[z])]
            if sorted(perm[1:]) != list(range(1, nv_base + 1)):
                continue
            perms.append(perm)
        if perms:
            bset = {tuple(sorted(cl)) for cl in base}
            kept = []
            for pm in perms:
                ok = True
                for cl in bset:
                    img = tuple(sorted(pm[l] if l > 0 else -pm[-l] for l in cl))
                    if img not in bset:
                        ok = False
                        break
                if ok:
                    kept.append(pm)
            live_order = [X[(p, c)] for p in order for c in colors if p in Uc[c]]
            for pm in kept:
                pairs = _lex_pairs(live_order, pm, SB_LIMIT)
                if pairs:
                    _lex_leq(pairs, new, clauses)

    # cardinality: misses <= k
    if active and k > 0:
        zorder = _kd_order(Z)
        lits = [M[(c, z)] for z in zorder for c in colors]
        cap = k + 1
        tot = _tot_cost(len(lits), cap, {})
        use_sorter = False
        if tot > 100000:
            npad = 1
            while npad < len(lits):
                npad *= 2
            use_sorter = 3 * len(_batcher_pairs(npad)) * 2 < tot
        if use_sorter:
            _sorter_atmost(lits, k, new, clauses)
        else:
            out = _totalizer(lits, cap, new, clauses)
            clauses.append([-out[k]])

    return state[0], clauses, var_map


if __name__ == "__main__":
    nv, cls, vm = generate_cnf(FAMILY, {"colors": [1, 2], "radius": 1}, 1)
    print("p cnf %d %d" % (nv, len(cls)))
