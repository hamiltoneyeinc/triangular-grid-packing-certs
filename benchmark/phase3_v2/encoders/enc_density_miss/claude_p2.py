#!/usr/bin/env python3
"""CNF encoder for the density_miss family (partial packing with template misses)."""
from fractions import Fraction
from itertools import permutations
import sys

TOT_BUDGET = 3_000_000  # above this n*cap product, use a sorting network instead


def _ball(r):
    return [(x, y) for x in range(-r, r + 1) for y in range(-r, r + 1) if abs(x + y) <= r]


def _template(c):
    if c == 1:
        return [(0, 0), (1, 0), (0, 1)]
    if c == 2:
        return _ball(1)
    if c == 3:
        return [(x, y) for x in range(-1, 3) for y in range(-1, 3) if -1 <= x + y <= 2]
    return _ball(2)


class _CNF:
    def __init__(self):
        self.n = 0
        self.clauses = []

    def new(self):
        self.n += 1
        return self.n

    def add(self, cl):
        self.clauses.append(cl)


# ---------------------------------------------------------------- cardinality
def _tot_up(cnf, lits, cap):
    """out[s-1] is forced true when >= s inputs are true (s <= cap)."""
    if len(lits) == 1:
        return [lits[0]]
    mid = len(lits) // 2
    a = _tot_up(cnf, lits[:mid], cap)
    b = _tot_up(cnf, lits[mid:], cap)
    m = min(len(a) + len(b), cap)
    out = [cnf.new() for _ in range(m)]
    for s in range(1, m + 1):
        for i in range(max(0, s - len(b)), min(len(a), s) + 1):
            j = s - i
            cl = [out[s - 1]]
            if i:
                cl.append(-a[i - 1])
            if j:
                cl.append(-b[j - 1])
            cnf.add(cl)
    return out


def _tot_down(cnf, lits, cap):
    """out[s-1] can be true only when >= s inputs are true (s <= cap)."""
    if len(lits) == 1:
        return [lits[0]]
    mid = len(lits) // 2
    nl, nr = mid, len(lits) - mid
    a = _tot_down(cnf, lits[:mid], cap)
    b = _tot_down(cnf, lits[mid:], cap)
    m = min(len(lits), cap)
    out = [cnf.new() for _ in range(m)]
    for s in range(1, m + 1):
        for i in range(max(0, s - 1 - nr), min(s - 1, nl) + 1):
            j = s - 1 - i
            cl = [-out[s - 1]]
            if i < len(a):
                cl.append(a[i])
            if j < len(b):
                cl.append(b[j])
            cnf.add(cl)
    return out


def _cmp(cnf, x, y, up):
    hi, lo = cnf.new(), cnf.new()
    if up:
        cnf.add([-x, hi])
        cnf.add([-y, hi])
        cnf.add([-x, -y, lo])
    else:
        cnf.add([-hi, x, y])
        cnf.add([-lo, x])
        cnf.add([-lo, y])
    return hi, lo


def _oe_merge(cnf, a, b, up):
    if len(a) == 1:
        return list(_cmp(cnf, a[0], b[0], up))
    ev = _oe_merge(cnf, a[0::2], b[0::2], up)
    od = _oe_merge(cnf, a[1::2], b[1::2], up)
    out = [ev[0]]
    for i in range(len(od) - 1):
        out.extend(_cmp(cnf, od[i], ev[i + 1], up))
    out.append(od[-1])
    return out


def _oe_sort(cnf, lits, up):
    if len(lits) == 1:
        return list(lits)
    h = len(lits) // 2
    return _oe_merge(cnf, _oe_sort(cnf, lits[:h], up), _oe_sort(cnf, lits[h:], up), up)


def _at_most(cnf, ms, k):
    """At most k of the literals ms are true (0 < k < len(ms))."""
    n = len(ms)
    if k + 1 <= n - k:
        if n * (k + 1) <= TOT_BUDGET:
            out = _tot_up(cnf, ms, k + 1)
            cnf.add([-out[k]])
            return
        lits, up, idx, want = list(ms), True, k, False
    else:
        t = n - k
        hits = [-m for m in ms]
        if n * t <= TOT_BUDGET:
            out = _tot_down(cnf, hits, t)
            cnf.add([out[t - 1]])
            return
        lits, up, idx, want = hits, False, t - 1, True
    size = 1
    while size < len(lits):
        size *= 2
    if size > len(lits):
        f = cnf.new()
        cnf.add([-f])
        lits = lits + [f] * (size - len(lits))
    out = _oe_sort(cnf, lits, up)
    cnf.add([out[idx]] if want else [-out[idx]])


def _kd_order(items):
    """Spatial bisection order so totalizer subtrees count local regions."""
    if len(items) <= 1:
        return items
    axes = (lambda it: it[0], lambda it: it[1], lambda it: -it[0] - it[1])
    best = max(range(3), key=lambda a: max(axes[a](it) for it in items) - min(axes[a](it) for it in items))
    srt = sorted(items, key=lambda it: (axes[best](it), it[0], it[1], it[2]))
    mid = len(srt) // 2
    return _kd_order(srt[:mid]) + _kd_order(srt[mid:])


# ---------------------------------------------------------------- symmetry
def _linear_maps():
    maps = []
    basis = ((1, 0, -1), (0, 1, -1))
    for perm in permutations(range(3)):
        for s in (1, -1):
            imgs = []
            for b in basis:
                cb = [s * b[perm[t]] for t in range(3)]
                imgs.append((cb[0], cb[1]))
            maps.append(tuple(imgs))
    return maps


def _find_symmetries(U, uset, Z, E, colors):
    """Affine lattice isometries mapping U and every template family onto itself."""
    unit = set(_ball(1))
    n = len(U)
    cx = Fraction(sum(v[0] for v in U), n)
    cy = Fraction(sum(v[1] for v in U), n)
    fams = {c: {frozenset((z[0] + e[0], z[1] + e[1]) for e in E[c]) for z in Z} for c in colors}
    found = []
    for a, b in _linear_maps():
        if (a, b) == ((1, 0), (0, 1)):
            continue
        if {(p[0] * a[0] + p[1] * b[0], p[0] * a[1] + p[1] * b[1]) for p in unit} != unit:
            continue  # not an isometry of d_T
        tx = cx - (cx * a[0] + cy * b[0])
        ty = cy - (cx * a[1] + cy * b[1])
        if tx.denominator != 1 or ty.denominator != 1:
            continue  # cannot fix the centroid of U
        tx, ty = int(tx), int(ty)
        g = {v: (v[0] * a[0] + v[1] * b[0] + tx, v[0] * a[1] + v[1] * b[1] + ty) for v in U}
        if set(g.values()) != uset:
            continue
        if all({frozenset(g[p] for p in T) for T in fams[c]} == fams[c] for c in colors):
            found.append(g)
    return found


def _lex_break(cnf, U, colors, var_map, active, syms):
    """x <=lex x∘g for every non-identity verified symmetry g (lex-leader)."""
    n = len(U)
    cx = Fraction(sum(v[0] for v in U), n)
    cy = Fraction(sum(v[1] for v in U), n)

    def key(v):
        dx, dy = v[0] - cx, v[1] - cy
        return (max(abs(dx), abs(dy), abs(dx + dy)), v)

    cols = sorted(colors, reverse=True)
    positions = [(v[0], v[1], c) for v in sorted(U, key=key) for c in cols]
    for g in syms:
        parent = {"F": "F"}

        def find(a):
            if a not in parent:
                parent[a] = a if a in active else "F"
            root = a
            while parent[root] != root:
                root = parent[root]
            while parent[a] != root:
                parent[a], a = root, parent[a]
            return root

        pairs = []
        for p in positions:
            gx, gy = g[(p[0], p[1])]
            q = (gx, gy, p[2])
            ra, rb = find(p), find(q)
            if ra == rb:
                continue  # equal under prefix equality
            parent[ra] = rb
            pairs.append((var_map[p], var_map[q]))
        prev = None
        for idx, (xa, xb) in enumerate(pairs):
            last = idx == len(pairs) - 1
            if prev is None:
                cnf.add([-xa, xb])
                if not last:
                    e = cnf.new()
                    cnf.add([-xa, e])
                    cnf.add([xb, e])
                    prev = e
            else:
                cnf.add([-prev, -xa, xb])
                if not last:
                    e = cnf.new()
                    cnf.add([-prev, -xa, e])
                    cnf.add([-prev, xb, e])
                    prev = e


# ---------------------------------------------------------------- main entry
def generate_cnf(family, params, k):
    if family != "density_miss":
        raise ValueError("unsupported family: %r" % (family,))
    colors = [int(c) for c in params["colors"]]
    if not colors or len(set(colors)) != len(colors) or any(c not in (1, 2, 3, 4) for c in colors):
        raise ValueError("colors must be distinct values from {1,2,3,4}")
    R = int(params["radius"])
    k = int(k)
    if R < 0 or k < 0:
        raise ValueError("radius and max_misses must be >= 0")

    E = {c: _template(c) for c in colors}
    Z = sorted(_ball(R))
    uset = set()
    for c in colors:
        for zx, zy in Z:
            for ex, ey in E[c]:
                uset.add((zx + ex, zy + ey))
    U = sorted(uset)

    cnf = _CNF()
    var_map = {}
    for x, y in U:
        for c in colors:
            var_map[(x, y, c)] = cnf.new()

    # w_c(v) > 0 <=> v lies in some template of color c
    active = set()
    for c in colors:
        for zx, zy in Z:
            for ex, ey in E[c]:
                active.add((zx + ex, zy + ey, c))

    # Dominance 1: coloring v with c is useless when v is in no c-template.
    for key, var in var_map.items():
        if key not in active:
            cnf.add([-var])

    # At most one color per vertex.
    for x, y in U:
        lits = [var_map[(x, y, c)] for c in colors if (x, y, c) in active]
        for i in range(len(lits)):
            for j in range(i + 1, len(lits)):
                cnf.add([-lits[i], -lits[j]])

    # Same-color distance constraint d_T(u, v) > c (pairwise; edges deduplicated).
    offsets = {c: [o for o in _ball(c) if o != (0, 0)] for c in colors}
    for c in colors:
        half = [o for o in offsets[c] if o > (0, 0)]
        for x, y in U:
            kv = (x, y, c)
            if kv not in active:
                continue
            for ox, oy in half:
                ku = (x + ox, y + oy, c)
                if ku in active:
                    cnf.add([-var_map[kv], -var_map[ku]])

    # Dominance 2 (maximality): an uncolored vertex with no c-colored vertex
    # within distance c could take color c and only gain hits.
    for x, y in U:
        own = [var_map[(x, y, c)] for c in colors if (x, y, c) in active]
        for c in colors:
            if (x, y, c) not in active:
                continue
            cl = list(own)
            for ox, oy in offsets[c]:
                ku = (x + ox, y + oy, c)
                if ku in active:
                    cl.append(var_map[ku])
            cnf.add(cl)

    # Miss constraint.
    N = len(colors) * len(Z)
    if k == 0:
        for c in colors:
            for zx, zy in Z:
                cnf.add([var_map[(zx + ex, zy + ey, c)] for ex, ey in E[c]])
    elif k < N:
        items = []
        for c in colors:
            for zx, zy in Z:
                m = cnf.new()
                xs = [var_map[(zx + ex, zy + ey, c)] for ex, ey in E[c]]
                cnf.add([m] + xs)            # miss -> m
                for xv in xs:
                    cnf.add([-m, -xv])       # m -> miss (functional definition)
                items.append((zx, zy, c, m))
        ms = [it[3] for it in _kd_order(items)]
        _at_most(cnf, ms, k)

    # Exact, explicitly verified symmetry breaking.
    syms = _find_symmetries(U, uset, Z, E, colors)
    if syms:
        _lex_break(cnf, U, colors, var_map, active, syms)

    return cnf.n, cnf.clauses, var_map


if __name__ == "__main__":
    if len(sys.argv) != 4:
        sys.stderr.write("usage: %s COLORS(e.g. 1,2,4) RADIUS MAX_MISSES\n" % sys.argv[0])
        sys.exit(2)
    cols = [int(t) for t in sys.argv[1].split(",") if t]
    nv, cls, _ = generate_cnf("density_miss", {"colors": cols, "radius": int(sys.argv[2])}, int(sys.argv[3]))
    out = ["p cnf %d %d" % (nv, len(cls))]
    out.extend(" ".join(map(str, cl)) + " 0" for cl in cls)
    sys.stdout.write("\n".join(out) + "\n")
