"""SAT encoder for family "density_miss" (Python 3 standard library only)."""
from itertools import combinations, permutations

_LEX_CAP = 128


def _norm(x, y):
    return max(abs(x), abs(y), abs(x + y))


def _dist(p, q):
    return _norm(p[0] - q[0], p[1] - q[1])


def _ball(r):
    return [(x, y) for x in range(-r, r + 1) for y in range(-r, r + 1) if _norm(x, y) <= r]


_TEMPLATES = {
    1: ((0, 0), (0, 1), (1, 0)),
    2: tuple(_ball(1)),
    3: tuple((x, y) for x in range(-1, 3) for y in range(-1, 3) if -1 <= x + y <= 2),
    4: tuple(_ball(2)),
}


def _residue(c, w):
    """Homomorphism Z^2 -> Z_n whose kernel-translates of E_c tile the plane (ordering only)."""
    x, y = w
    if c == 2:
        return (x + 3 * y) % 7
    if c == 3:
        return 2 * ((x + 2 * y) % 6) + y % 2
    if c == 4:
        return (x + 8 * y) % 19
    return 0


def _amo_cost(n):
    """(clauses, aux vars) emitted by _Enc.amo on n literals."""
    clauses = aux = carry = 0
    rem = n
    while rem + carry > 4:
        rem -= 3 - carry
        carry = 1
        clauses += 6
        aux += 1
    m = rem + carry
    return clauses + m * (m - 1) // 2, aux


class _Enc:
    def __init__(self, nvars):
        self.nvars = nvars
        self.clauses = []

    def new(self):
        self.nvars += 1
        return self.nvars

    def add(self, cl):
        self.clauses.append(cl)

    def amo(self, lits):
        """At-most-one: pairwise inside groups of <= 4 chained by selector literals."""
        carry, start = [], 0
        while len(lits) - start + len(carry) > 4:
            end = start + 3 - len(carry)
            s = self.new()
            group = carry + lits[start:end] + [s]
            for a, b in combinations(group, 2):
                self.add([-a, -b])
            carry, start = [-s], end
        for a, b in combinations(carry + lits[start:], 2):
            self.add([-a, -b])


# ---------------------------------------------------------------- cardinality

def _axis(p, i):
    return (p[0], p[1], p[0] + p[1])[i]


def _split(items):
    """Spatial bisection along the lattice axis (x, y or x+y) with the largest spread."""
    best, spread = 0, -1
    for i in range(3):
        vals = [_axis(it[0], i) for it in items]
        if max(vals) - min(vals) > spread:
            best, spread = i, max(vals) - min(vals)
    srt = sorted(items, key=lambda it: (_axis(it[0], best), it[0]))
    mid = len(srt) // 2
    return srt[:mid], srt[mid:]


def _at_most(enc, items, B):
    """At most B of the literals true. Totalizer, outputs o[t-1] <- (count >= t), t <= B."""
    def build(its, root):
        if len(its) == 1:
            return [its[0][1]]
        left, right = _split(its)
        a = build(left, False)
        b = build(right, False)
        pa, pb = len(a), len(b)
        for i in range(max(1, B + 1 - pb), min(pa, B) + 1):
            enc.add([-a[i - 1], -b[B - i]])          # i + j = B + 1 is forbidden
        if root:
            return None
        m = min(pa + pb, B)
        o = [enc.new() for _ in range(m)]
        for i in range(pa):
            enc.add([-a[i], o[i]])
        for j in range(pb):
            enc.add([-b[j], o[j]])
        for i in range(1, pa + 1):
            for j in range(1, pb + 1):
                if i + j > m:
                    break
                enc.add([-a[i - 1], -b[j - 1], o[i + j - 1]])
        for t in range(1, m):
            enc.add([-o[t], o[t - 1]])
        return o

    build(items, True)


def _at_least(enc, items, H):
    """At least H of the literals true. Totalizer, outputs o[t-1] -> (count >= t), t <= H."""
    if H == 1:
        enc.add([lit for _, lit in items])
        return

    def build(its, root):
        if len(its) == 1:
            return [its[0][1]]
        left, right = _split(its)
        a = build(left, False)
        b = build(right, False)
        pa, pb = len(a), len(b)
        if root:
            for i in range(max(0, H - 1 - pb), min(pa, H - 1) + 1):
                j = H - 1 - i
                cl = []
                if i < pa:
                    cl.append(a[i])
                if j < pb:
                    cl.append(b[j])
                enc.add(cl)
            return None
        m = min(pa + pb, H)
        o = [enc.new() for _ in range(m)]
        for t in range(1, m + 1):
            for i in range(max(0, t - 1 - pb), min(pa, t - 1) + 1):
                j = t - 1 - i
                cl = [-o[t - 1]]
                if i < pa:
                    cl.append(a[i])
                if j < pb:
                    cl.append(b[j])
                enc.add(cl)
        for t in range(1, m):
            enc.add([-o[t], o[t - 1]])
        return o

    build(items, True)


# ---------------------------------------------------------------- packing

def _pack_color(enc, c, U, Ac, zset, X, miss):
    """All same-color conflicts plus miss/hit exclusivity, compressed by a greedy clique cover."""
    E = _TEMPLATES[c]
    if any(_dist(p, q) > c for p, q in combinations(E, 2)):
        raise AssertionError("template E_%d is not a conflict clique" % c)
    act = {p: X(p, c) for p in U if p in Ac}
    pos = [o for o in _ball(c) if o > (0, 0)]
    pending = set()
    for p, v in act.items():
        for o in pos:
            w = act.get((p[0] + o[0], p[1] + o[1]))
            if w is not None:
                pending.add((v, w) if v < w else (w, v))
    cands = {}
    for w in {(p[0] - e[0], p[1] - e[1]) for p in act for e in E}:
        lits = [act[q] for q in ((w[0] + e[0], w[1] + e[1]) for e in E) if q in act]
        m = miss.get((c, w)) if w in zset else None
        if m is not None:
            for v in lits:
                pending.add((v, m) if v < m else (m, v))
            lits.append(m)
        cands[w] = lits
    if c >= 2:
        for w in sorted(cands, key=lambda w: (_residue(c, w), _norm(*w), w)):
            lits = cands[w]
            if len(lits) < 5:
                continue
            cost, aux = _amo_cost(len(lits))
            new = [pr for pr in ((a, b) if a < b else (b, a) for a, b in combinations(lits, 2))
                   if pr in pending]
            if len(new) > cost + aux:
                enc.amo(lits)
                pending.difference_update(new)
    for a, b in sorted(pending):
        enc.add([-a, -b])


# ---------------------------------------------------------------- symmetry

def _linear_isometries():
    """The 12 linear isometries of d_T: signed permutations of cube coordinates."""
    out = []
    e1, e2 = (1, 0, -1), (0, 1, -1)
    for i, j, _ in permutations(range(3)):
        for s in (1, -1):
            out.append((s * e1[i], s * e2[i], s * e1[j], s * e2[j]))
    return out


def _automorphisms(U, colors, A, fams):
    """Affine isometries g != id that map U, every support A_c and every family {z+E_c} onto itself."""
    Uset, n = set(U), len(U)
    sx, sy = sum(p[0] for p in U), sum(p[1] for p in U)
    units = set(_ball(1)) - {(0, 0)}
    found = []
    for a, b, c, d in _linear_isometries():
        if (a, b, c, d) == (1, 0, 0, 1):
            continue
        if {(a * x + b * y, c * x + d * y) for x, y in units} != units:
            continue
        # Any bijection of U fixes its centroid, which pins the translation.
        nx, ny = sx - (a * sx + b * sy), sy - (c * sx + d * sy)
        if nx % n or ny % n:
            continue
        tx, ty = nx // n, ny // n

        def g(p, a=a, b=b, c=c, d=d, tx=tx, ty=ty):
            return (a * p[0] + b * p[1] + tx, c * p[0] + d * p[1] + ty)

        if {g(p) for p in U} != Uset:
            continue
        if all({g(p) for p in A[col]} == A[col]
               and {frozenset(map(g, t)) for t in fams[col]} == fams[col]
               for col in colors):
            found.append(g)
    return found


def _lex_leader(enc, g, order, X):
    """X >=lex X∘g on a shared order; skips positions whose equality is already implied."""
    parent = {}

    def find(x):
        root = x
        while parent.get(root, root) != root:
            root = parent[root]
        while x != root:
            nxt = parent[x]
            parent[x] = root
            x = nxt
        return root

    chain = []
    for p, c in order:
        gp = g(p)
        if gp == p:
            continue
        ru, rv = find((p, c)), find((gp, c))
        if ru == rv:
            continue
        parent[ru] = rv
        chain.append((X(p, c), X(gp, c), _dist(p, gp) <= c))
        if len(chain) >= _LEX_CAP:
            break
    prev = None
    for idx, (va, vb, conflict) in enumerate(chain):
        guard = [] if prev is None else [-prev]
        if conflict:
            enc.add(guard + [-vb])           # va >= vb and not both true => vb false
        else:
            enc.add(guard + [va, -vb])
        if idx == len(chain) - 1:
            break
        e = enc.new()                        # e <- prefix still equal
        enc.add(guard + [va, e])
        if not conflict:
            enc.add(guard + [-vb, e])
        prev = e


# ---------------------------------------------------------------- entry point

def generate_cnf(family, params, k):
    if family != "density_miss":
        raise ValueError("unsupported family: %r" % (family,))
    raw = params["colors"]
    R = params["radius"]
    if (not isinstance(raw, (list, tuple)) or not raw
            or any(isinstance(c, bool) or not isinstance(c, int) or c not in _TEMPLATES for c in raw)
            or len(set(raw)) != len(raw)):
        raise ValueError("colors must be a non-empty list of distinct integers from {1,2,3,4}")
    if isinstance(R, bool) or not isinstance(R, int) or R < 0:
        raise ValueError("radius must be a non-negative integer")
    if isinstance(k, bool) or not isinstance(k, int):
        raise ValueError("k must be an integer")
    colors = sorted(raw)

    Z = sorted(_ball(R), key=lambda p: (_norm(*p), p))
    tpl = {c: [[(z[0] + e[0], z[1] + e[1]) for e in _TEMPLATES[c]] for z in Z] for c in colors}
    A = {c: {p for t in tpl[c] for p in t} for c in colors}
    U = sorted(set().union(*A.values()), key=lambda p: (_norm(*p), p))

    var_map = {}
    for p in U:
        for c in colors:
            var_map[(p[0], p[1], c)] = len(var_map) + 1
    enc = _Enc(len(var_map))

    def X(p, c):
        return var_map[(p[0], p[1], c)]

    if k < 0:
        enc.add([1])
        enc.add([-1])
        return enc.nvars, enc.clauses, var_map

    allowed = {p: [c for c in colors if p in A[c]] for p in U}
    N = len(colors) * len(Z)

    # (1) Dominance: color c at p outside every z+E_c hits nothing; uncoloring is always valid.
    for p in U:
        for c in colors:
            if p not in A[c]:
                enc.add([-X(p, c)])

    # (2) At most one color per vertex.
    for p in U:
        for a, b in combinations([X(p, c) for c in allowed[p]], 2):
            enc.add([-a, -b])

    # (3) Miss variables (exact: miss <-> no vertex of z+E_c has color c) and hit-or-miss clauses.
    miss = {}
    if 0 < k < N:
        for c in colors:
            for z in Z:
                miss[(c, z)] = enc.new()
    if k < N:
        for c in colors:
            for z, t in zip(Z, tpl[c]):
                cl = [X(p, c) for p in t]
                if miss:
                    cl.insert(0, miss[(c, z)])
                enc.add(cl)

    # (4) Packing (d > c for equal colors) + miss exclusivity, clique-cover compressed.
    zset = set(Z)
    for c in colors:
        _pack_color(enc, c, U, A[c], zset, X, miss)

    # (5) Maximality dominance: an uncolored p in A_c is blocked by a c-vertex within distance c.
    for c in colors:
        nb = [o for o in _ball(c) if o != (0, 0)]
        for p in U:
            if p not in A[c]:
                continue
            cl = [X(p, cc) for cc in allowed[p]]
            for o in nb:
                q = (p[0] + o[0], p[1] + o[1])
                if q in A[c]:
                    cl.append(X(q, c))
            enc.add(cl)

    # (6) Total misses <= k.
    if miss:
        items = [(z, miss[(c, z)]) for z in Z for c in colors]
        if k + 1 <= N - k:
            _at_most(enc, items, k)
        else:
            _at_least(enc, [(z, -m) for z, m in items], N - k)

    # (7) Lex-leader symmetry breaking over the verified automorphism group.
    fams = {c: {frozenset(t) for t in tpl[c]} for c in colors}
    order = [(p, c) for p in U for c in allowed[p]]
    for g in _automorphisms(U, colors, A, fams):
        _lex_leader(enc, g, order, X)

    return enc.nvars, enc.clauses, var_map
