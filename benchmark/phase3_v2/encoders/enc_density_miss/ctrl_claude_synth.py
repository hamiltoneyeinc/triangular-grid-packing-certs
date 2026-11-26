#!/usr/bin/env python3
"""CNF encoder for family "density_miss" (partial packing, template-miss window feasibility).

Standard library only.  generate_cnf(family, params, k) -> (nvars, clauses, var_map).
"""
import sys

FAMILY = "density_miss"
IDENT = (1, 0, 0, 1)
SB_LIMIT = 4000           # max non-trivial lex positions per verified symmetry (truncation is sound)
TOT_SOFT_LIMIT = 250000   # totalizer clause estimate above which a pruned sorter is considered


# ------------------------------------------------------------------ geometry
def _norm(p):
    return max(abs(p[0]), abs(p[1]), abs(p[0] + p[1]))


def _ball(r):
    return [(x, y) for x in range(-r, r + 1) for y in range(-r, r + 1) if abs(x + y) <= r]


def _template(c):
    if c == 1:
        t = [(0, 0), (1, 0), (0, 1)]
    elif c == 2:
        t = _ball(1)
    elif c == 3:
        t = [(x, y) for x in range(-1, 3) for y in range(-1, 3) if -1 <= x + y <= 2]
    else:
        t = _ball(2)
    if len(set(t)) != (0, 3, 7, 12, 19)[c]:
        raise AssertionError("template size mismatch for color %d" % c)
    return sorted(t)


def _apply(A, p):
    return (A[0] * p[0] + A[1] * p[1], A[2] * p[0] + A[3] * p[1])


def _mul(A, B):
    return (A[0] * B[0] + A[1] * B[2], A[0] * B[1] + A[1] * B[3],
            A[2] * B[0] + A[3] * B[2], A[2] * B[1] + A[3] * B[3])


def _point_group():
    """The 12 linear isometries of d_T: closure of a 60-degree rotation and x<->y, verified."""
    gens = ((0, -1, 1, 1), (0, 1, 1, 0))
    group, frontier = {IDENT}, [IDENT]
    while frontier:
        nxt = []
        for g in frontier:
            for s in gens:
                h = _mul(s, g)
                if h not in group:
                    group.add(h)
                    nxt.append(h)
        frontier = nxt
    probe = _ball(5)
    pset = set(probe)
    group = [g for g in sorted(group)
             if all(_norm(_apply(g, p)) == _norm(p) for p in probe)
             and {_apply(g, p) for p in probe} == pset]
    if len(group) != 12:
        raise AssertionError("point group construction failed")
    return group


def _symmetries(colors, E, Z, Zset, U, Uset, trans):
    """Affine lattice isometries h(p) = A p + t mapping U onto U and, for every colour c,
    each translate z + E_c onto A z + E_c with A z in Z (so every family maps onto itself)."""
    found = []
    for A in _point_group():
        if A == IDENT:
            continue
        t, ok = None, True
        for c in colors:
            AE = [_apply(A, e) for e in E[c]]
            a0, e0 = min(AE), E[c][0]
            tc = (e0[0] - a0[0], e0[1] - a0[1])
            if t is not None and tc != t:
                ok = False
                break
            if {(q[0] + tc[0], q[1] + tc[1]) for q in AE} != set(E[c]):
                ok = False
                break
            t = tc
        if not ok:
            continue
        h = {}
        for p in U:
            q = _apply(A, p)
            h[p] = (q[0] + t[0], q[1] + t[1])
        if set(h.values()) != Uset:
            continue
        zmap = {z: _apply(A, z) for z in Z}
        if set(zmap.values()) != Zset:
            continue
        if any(frozenset(h[v] for v in trans[c][z]) != trans[c][zmap[z]]
               for c in colors for z in Z):
            continue
        found.append((h, zmap))
    return found


# ------------------------------------------------------------- spatial tree
def _kd_tree(points):
    """Recursive median split along the triangular axis (x, y or x+y) with the largest spread.
    Leaves are points (tuples); internal nodes are 2-element lists."""
    if len(points) == 1:
        return points[0]
    keys = (lambda p: p[0], lambda p: p[1], lambda p: p[0] + p[1])
    best = max(range(3), key=lambda a: max(map(keys[a], points)) - min(map(keys[a], points)))
    pts = sorted(points, key=lambda p: (keys[best](p), p))
    mid = len(pts) // 2
    return [_kd_tree(pts[:mid]), _kd_tree(pts[mid:])]


def _balanced(lits):
    if len(lits) == 1:
        return lits[0]
    mid = len(lits) // 2
    return [_balanced(lits[:mid]), _balanced(lits[mid:])]


def _lit_tree(kd, leaf_lits):
    if isinstance(kd, list):
        return [_lit_tree(kd[0], leaf_lits), _lit_tree(kd[1], leaf_lits)]
    return _balanced(leaf_lits[kd])


def _leaves(node):
    if isinstance(node, list):
        for ch in node:
            yield from _leaves(ch)
    else:
        yield node


# -------------------------------------------------------------- cardinality
class _CNF:
    __slots__ = ("n", "clauses")

    def __init__(self):
        self.n = 0
        self.clauses = []

    def new(self):
        self.n += 1
        return self.n

    def add(self, cl):
        self.clauses.append(cl)


def _tot(cnf, node, cap, up):
    """Totalizer truncated at `cap` over a literal tree.
    up=True : (>= s inputs true) -> out[s-1];   up=False: out[r-1] -> (>= r inputs true)."""
    if not isinstance(node, list):
        return [node]
    a = _tot(cnf, node[0], cap, up)
    b = _tot(cnf, node[1], cap, up)
    pa, pb = len(a), len(b)
    m = min(pa + pb, cap)
    out = [cnf.new() for _ in range(m)]
    for s in range(1, m + 1):
        if up:
            for i in range(max(0, s - pb), min(pa, s) + 1):
                j = s - i
                cl = [out[s - 1]]
                if i:
                    cl.append(-a[i - 1])
                if j:
                    cl.append(-b[j - 1])
                cnf.add(cl)
        else:
            for i in range(max(0, s - 1 - pb), min(pa, s - 1) + 1):
                j = s - 1 - i
                cl = [-out[s - 1]]
                if i < pa:
                    cl.append(a[i])
                if j < pb:
                    cl.append(b[j])
                cnf.add(cl)
    return out


def _tot_cost(node, cap, up):
    """(output length, clause count) of _tot on `node` without emitting anything."""
    if not isinstance(node, list):
        return 1, 0
    pa, ca = _tot_cost(node[0], cap, up)
    pb, cb = _tot_cost(node[1], cap, up)
    m = min(pa + pb, cap)
    d = 0 if up else 1
    cnt = 0
    for s in range(1, m + 1):
        t = s - d
        cnt += min(pa, t) - max(0, t - pb) + 1
    return m, ca + cb + cnt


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


def _sorter_plan(lits, k):
    """Half odd-even merge sorter (ascending, upward implications) pruned to the cone of
    the wire that is true iff >= k+1 inputs are true.  Node 0 = constant false."""
    n = 1
    while n < len(lits):
        n *= 2
    ops = [None]
    wires = []
    for l in lits:
        ops.append((0, l, 0))
        wires.append(len(ops) - 1)
    wires.extend([0] * (n - len(lits)))
    for lo, hi in _batcher_pairs(n):
        a, b = wires[lo], wires[hi]
        if not a or not b:
            wires[lo], wires[hi] = 0, (a or b)
            continue
        ops.append((1, a, b))   # min = AND
        ops.append((2, a, b))   # max = OR
        wires[lo], wires[hi] = len(ops) - 2, len(ops) - 1
    root = wires[n - 1 - k]
    need, stack = set(), ([root] if root else [])
    while stack:
        v = stack.pop()
        if v not in need:
            need.add(v)
            if ops[v][0]:
                stack.extend(ops[v][1:])
    cost = sum(ops[v][0] for v in need)   # AND node: 1 clause, OR node: 2 clauses
    return ops, root, need, cost


def _sorter_emit(cnf, plan):
    ops, root, need, _ = plan
    if not root:
        return
    lit = {}
    for v in sorted(need):
        kind, a, b = ops[v]
        if kind == 0:
            lit[v] = a
            continue
        x = cnf.new()
        lit[v] = x
        if kind == 1:
            cnf.add([-lit[a], -lit[b], x])
        else:
            cnf.add([-lit[a], x])
            cnf.add([-lit[b], x])
    cnf.add([-lit[root]])


# -------------------------------------------------------- symmetry breaking
def _lex_pairs(order, perm, limit):
    """Non-trivial lex positions; skip those whose equality is implied by earlier equalities."""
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
    for a in order:
        b = perm[a]
        if a == b:
            continue
        ra, rb = find(a), find(b)
        if ra == rb:
            continue
        parent[ra] = rb
        pairs.append((a, b))
        if len(pairs) >= limit:
            break
    return pairs


def _lex_leq(cnf, pairs):
    """X <=_lex X o perm over `pairs` (false < true); prefix-truncated chain is sound."""
    prev = None
    last = len(pairs) - 1
    for idx, (a, b) in enumerate(pairs):
        guard = [] if prev is None else [-prev]
        cnf.add(guard + [-a, b])
        if idx == last:
            break
        e = cnf.new()
        cnf.add(guard + [-a, e])
        cnf.add(guard + [b, e])
        prev = e


# --------------------------------------------------------------------- main
def generate_cnf(family, params, k):
    if family != FAMILY:
        raise ValueError("unsupported family: %r" % (family,))
    colors_in = []
    for c in params["colors"]:
        if isinstance(c, bool) or c not in (1, 2, 3, 4):
            raise ValueError("colors must be distinct values from {1,2,3,4}")
        colors_in.append(int(c))
    if not colors_in or len(set(colors_in)) != len(colors_in):
        raise ValueError("colors must be a non-empty list of distinct values from {1,2,3,4}")
    R = params["radius"]
    if isinstance(R, bool) or int(R) != R or R < 0:
        raise ValueError("radius must be an integer >= 0")
    R = int(R)
    k = int(k)

    colors = sorted(colors_in, reverse=True)
    E = {c: _template(c) for c in colors}
    Z = sorted(_ball(R))
    Zset = set(Z)
    trans = {c: {z: frozenset((z[0] + e[0], z[1] + e[1]) for e in E[c]) for z in Z}
             for c in colors}
    Uc = {c: frozenset().union(*trans[c].values()) for c in colors}
    Uset = frozenset().union(*Uc.values())

    # central-first order around the centroid of U (fixed by every automorphism)
    n = len(Uset)
    sx = sum(p[0] for p in Uset)
    sy = sum(p[1] for p in Uset)

    def ckey(p):
        dx, dy = n * p[0] - sx, n * p[1] - sy
        return (dx * dx + dx * dy + dy * dy, p)

    U = sorted(Uset, key=ckey)

    cnf = _CNF()
    X = {}
    for p in U:
        for c in colors:
            X[(p, c)] = cnf.new()
    var_map = {(p[0], p[1], c): X[(p, c)] for p in U for c in colors_in}
    live = {p: [c for c in colors if p in Uc[c]] for p in U}

    # (1) dead colours: v in no c-translate -> uncolouring it changes no hit (WLOG off)
    # (2) at most one colour per vertex (over live colours)
    for p in U:
        for c in colors:
            if p not in Uc[c]:
                cnf.add([-X[(p, c)]])
        L = live[p]
        for i in range(len(L)):
            for j in range(i + 1, len(L)):
                cnf.add([-X[(p, L[i])], -X[(p, L[j])]])

    # (3) packing: same colour c at distance <= c forbidden (each edge once)
    offs = {c: [d for d in _ball(c) if d != (0, 0)] for c in colors}
    for c in colors:
        uc = Uc[c]
        half = [d for d in offs[c] if d > (0, 0)]
        for p in U:
            if p not in uc:
                continue
            xp = X[(p, c)]
            for d in half:
                q = (p[0] + d[0], p[1] + d[1])
                if q in uc:
                    cnf.add([-xp, -X[(q, c)]])

    N = len(colors) * len(Z)
    if k < 0:                      # misses >= 0 > k
        cnf.add([1])
        cnf.add([-1])
        return cnf.n, cnf.clauses, var_map
    if k >= N:                     # miss bound vacuous
        return cnf.n, cnf.clauses, var_map

    # (4) maximality dominance: greedy extension keeps packing valid and never adds misses
    for p in U:
        own = [X[(p, c)] for c in live[p]]
        for c in live[p]:
            cl = list(own)
            uc = Uc[c]
            for d in offs[c]:
                q = (p[0] + d[0], p[1] + d[1])
                if q in uc:
                    cl.append(X[(q, c)])
            cnf.add(cl)

    # (5) miss accounting
    M = {}
    if k == 0:
        for c in colors:
            for z in Z:
                cnf.add([X[(v, c)] for v in sorted(trans[c][z])])
    else:
        for z in Z:
            for c in colors:
                M[(c, z)] = cnf.new()
        for z in Z:
            for c in colors:
                m = M[(c, z)]
                xs = [X[(v, c)] for v in sorted(trans[c][z])]
                cnf.add([m] + xs)              # not hit -> miss
                for xv in xs:
                    cnf.add([-m, -xv])         # miss -> not hit (exact definition)
    nv_base = cnf.n

    # (6) verified symmetry breaking: geometric check + base clause-set invariance check
    perms = []
    ident = list(range(nv_base + 1))
    for h, zmap in _symmetries(colors, E, Z, Zset, U, Uset, trans):
        perm = list(ident)
        for (p, c), v in X.items():
            perm[v] = X[(h[p], c)]
        for (c, z), v in M.items():
            perm[v] = M[(c, zmap[z])]
        if sorted(perm) == ident:
            perms.append(perm)
    if perms:
        bset = {tuple(sorted(cl)) for cl in cnf.clauses}
        order = [X[(p, c)] for p in U for c in live[p]]
        for perm in perms:
            if all(tuple(sorted(perm[l] if l > 0 else -perm[-l] for l in cl)) in bset
                   for cl in bset):
                _lex_leq(cnf, _lex_pairs(order, perm, SB_LIMIT))

    # (7) cardinality: misses <= k (spatially local tree; cheaper direction)
    if k > 0:
        kd = _kd_tree(Z)
        up = k + 1 <= N - k
        cap = k + 1 if up else N - k
        sgn = 1 if up else -1
        tree = _lit_tree(kd, {z: [sgn * M[(c, z)] for c in colors] for z in Z})
        _, tcost = _tot_cost(tree, cap, up)
        plan = None
        if tcost > TOT_SOFT_LIMIT:
            plan = _sorter_plan([M[(c, z)] for z in _leaves(kd) for c in colors], k)
            if 3 * plan[3] >= 2 * tcost:
                plan = None
        if plan is not None:
            _sorter_emit(cnf, plan)
        else:
            out = _tot(cnf, tree, cap, up)
            cnf.add([-out[k]] if up else [out[cap - 1]])

    return cnf.n, cnf.clauses, var_map


if __name__ == "__main__":
    if len(sys.argv) != 4:
        sys.stderr.write("usage: %s COLORS(e.g. 1,2,4) RADIUS MAX_MISSES\n" % sys.argv[0])
        sys.exit(2)
    cols = [int(t) for t in sys.argv[1].split(",") if t]
    nv, cls, _ = generate_cnf(FAMILY, {"colors": cols, "radius": int(sys.argv[2])},
                              int(sys.argv[3]))
    w = sys.stdout.write
    w("p cnf %d %d\n" % (nv, len(cls)))
    for cl in cls:
        w(" ".join(map(str, cl)) + " 0\n")
