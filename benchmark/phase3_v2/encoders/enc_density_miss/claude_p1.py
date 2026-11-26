"""SAT encoder for family "density_miss" (Python 3 standard library only)."""
from itertools import permutations


def _norm(x, y):
    return max(abs(x), abs(y), abs(x + y))


def _ball(r):
    return [(x, y) for x in range(-r, r + 1) for y in range(-r, r + 1) if _norm(x, y) <= r]


def _template(c):
    if c == 1:
        return [(0, 0), (1, 0), (0, 1)]
    if c == 2:
        return _ball(1)
    if c == 3:
        return [(x, y) for x in range(-1, 3) for y in range(-1, 3) if -1 <= x + y <= 2]
    if c == 4:
        return _ball(2)
    raise ValueError("color must be in {1,2,3,4}")


class _CNF:
    def __init__(self):
        self.n = 0
        self.clauses = []

    def new(self):
        self.n += 1
        return self.n

    def add(self, cl):
        self.clauses.append(list(cl))


def _d6():
    """The 12 linear isometries of the triangular metric: permute/negate cube coords."""
    maps = []
    for perm in permutations(range(3)):
        for s in (1, -1):
            def g(p, perm=perm, s=s):
                cube = (p[0], p[1], -p[0] - p[1])
                return (s * cube[perm[0]], s * cube[perm[1]])
            maps.append(g)
    return maps


def _is_identity(g):
    return g((1, 0)) == (1, 0) and g((0, 1)) == (0, 1)


def _is_symmetry(g, Z, E, U, colors):
    """Explicitly verify g preserves the metric, Z, U and every template family {z+E_c}."""
    e1, e2 = g((1, 0)), g((0, 1))
    if abs(e1[0] * e2[1] - e1[1] * e2[0]) != 1:
        return False
    for p in U:
        if g(p) != (p[0] * e1[0] + p[1] * e2[0], p[0] * e1[1] + p[1] * e2[1]):
            return False
    for r in range(1, 5):
        B = set(_ball(r))
        if {g(p) for p in B} != B:
            return False
    Zs = set(Z)
    if {g(z) for z in Z} != Zs:
        return False
    Us = set(U)
    if {g(p) for p in U} != Us:
        return False
    for c in colors:
        Ec = set(E[c])
        if {g(e) for e in Ec} != Ec:
            return False
        fam = {frozenset((z[0] + e[0], z[1] + e[1]) for e in E[c]) for z in Z}
        img = {frozenset(g((z[0] + e[0], z[1] + e[1])) for e in E[c]) for z in Z}
        if fam != img:
            return False
    return True


def _split(items):
    """Spatial bisection along the axis (x, y or x+y) with the largest spread."""
    best_key, best_spread = None, -1
    for idx in range(3):
        vals = [(it[0][0], it[0][1], it[0][0] + it[0][1])[idx] for it in items]
        spread = max(vals) - min(vals)
        if spread > best_spread:
            best_spread, best_key = spread, idx
    srt = sorted(items, key=lambda it: ((it[0][0], it[0][1], it[0][0] + it[0][1])[best_key],
                                        it[0], it[1]))
    mid = len(srt) // 2
    return srt[:mid], srt[mid:]


def _totalizer(cnf, items, bound, upward):
    """items: list of (pos, literal). Returns unary outputs o[0..min(n,bound)-1].
    upward=True : count >= r  ->  o[r-1]   (for at-most constraints)
    upward=False: o[r-1]  ->  count >= r   (for at-least constraints)"""
    if len(items) == 1:
        return [items[0][1]]
    left, right = _split(items)
    a = _totalizer(cnf, left, bound, upward)
    b = _totalizer(cnf, right, bound, upward)
    pa, pb = len(a), len(b)
    m = min(pa + pb, bound)
    o = [cnf.new() for _ in range(m)]
    if upward:
        for i in range(pa + 1):
            for j in range(pb + 1):
                s = i + j
                if s == 0 or s > m:
                    continue
                cl = [o[s - 1]]
                if i:
                    cl.append(-a[i - 1])
                if j:
                    cl.append(-b[j - 1])
                cnf.add(cl)
    else:
        for r in range(1, m + 1):
            for i in range(0, min(pa, r - 1) + 1):
                j = r - 1 - i
                if j > pb:
                    continue
                cl = [-o[r - 1]]
                if i < pa:
                    cl.append(a[i])
                if j < pb:
                    cl.append(b[j])
                cnf.add(cl)
    return o


def generate_cnf(family, params, k):
    if family != "density_miss":
        raise ValueError("unsupported family: %r" % (family,))
    colors = [int(c) for c in params["colors"]]
    if not colors or len(set(colors)) != len(colors) or any(c not in (1, 2, 3, 4) for c in colors):
        raise ValueError("colors must be a non-empty list of distinct values from {1,2,3,4}")
    R = int(params["radius"])
    if R < 0:
        raise ValueError("radius must be >= 0")
    k = int(k)

    cnf = _CNF()
    Z = sorted(_ball(R), key=lambda p: (_norm(*p), p))
    E = {c: _template(c) for c in colors}
    Uc = {c: {(z[0] + e[0], z[1] + e[1]) for z in Z for e in E[c]} for c in colors}
    U = sorted(set().union(*Uc.values()), key=lambda p: (_norm(*p), p))

    var_map = {}
    for p in U:
        for c in colors:
            var_map[(p[0], p[1], c)] = cnf.new()

    def X(p, c):
        return var_map[(p[0], p[1], c)]

    allowed = {p: [c for c in colors if p in Uc[c]] for p in U}

    # (1) Dominance: a color-c vertex outside Z+E_c hits nothing -> uncolor it (sound).
    for p in U:
        for c in colors:
            if p not in Uc[c]:
                cnf.add([-X(p, c)])

    # (2) At most one color per vertex.
    for p in U:
        L = allowed[p]
        for i in range(len(L)):
            for j in range(i + 1, len(L)):
                cnf.add([-X(p, L[i]), -X(p, L[j])])

    # (3) Packing: same color c at distance <= c forbidden (exact pairwise conflicts).
    for c in colors:
        offs = [o for o in _ball(c) if o > (0, 0)]
        for p in U:
            if p not in Uc[c]:
                continue
            for o in offs:
                q = (p[0] + o[0], p[1] + o[1])
                if q in Uc[c]:
                    cnf.add([-X(p, c), -X(q, c)])

    # (4) Maximality dominance: adding a color never increases misses, so some optimal
    #     solution is maximal: uncolored v is blocked for every usable color c.
    for c in colors:
        nb = [o for o in _ball(c) if o != (0, 0)]
        for p in U:
            if p not in Uc[c]:
                continue
            cl = [X(p, cc) for cc in allowed[p]]
            for o in nb:
                q = (p[0] + o[0], p[1] + o[1])
                if q in Uc[c]:
                    cl.append(X(q, c))
            cnf.add(cl)

    # (5) Miss accounting.
    N = len(colors) * len(Z)
    if k < 0:
        cnf.add([1])
        cnf.add([-1])
    elif k == 0:
        for z in Z:
            for c in colors:
                cnf.add([X((z[0] + e[0], z[1] + e[1]), c) for e in E[c]])
    elif k < N:
        items = []
        for z in Z:
            for c in colors:
                T = [X((z[0] + e[0], z[1] + e[1]), c) for e in E[c]]
                h = cnf.new()  # h <-> template translate (c,z) is hit
                cnf.add([-h] + T)
                for t in T:
                    cnf.add([-t, h])
                items.append((z, h))
        K = k + 1      # at most k misses
        L = N - k      # at least N-k hits
        if K <= L:
            outs = _totalizer(cnf, [(z, -h) for z, h in items], K, True)
            cnf.add([-outs[K - 1]])
        else:
            outs = _totalizer(cnf, [(z, h) for z, h in items], L, False)
            cnf.add([outs[L - 1]])
    # k >= N: no miss constraint needed.

    # (6) Symmetry breaking: lex-leader X <=lex X∘g for every verified non-identity
    #     automorphism g (group = intersection of stabilizers; prefix-truncated, sound).
    group = [g for g in _d6() if not _is_identity(g) and _is_symmetry(g, Z, E, U, colors)]
    order = [(p, c) for p in U for c in sorted(allowed[p], reverse=True)]
    MAXPOS = 600
    for g in group:
        prev = None
        seen = set()
        cnt = 0
        for (p, c) in order:
            a = X(p, c)
            b = X(g(p), c)
            if a == b or (b, a) in seen:
                continue
            seen.add((a, b))
            base = [] if prev is None else [-prev]
            cnf.add(base + [-a, b])
            cnt += 1
            if cnt >= MAXPOS:
                break
            e = cnf.new()
            cnf.add(base + [-a, e])
            cnf.add(base + [b, e])
            prev = e

    return cnf.n, cnf.clauses, var_map
