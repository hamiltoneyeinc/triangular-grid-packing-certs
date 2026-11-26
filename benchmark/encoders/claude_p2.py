"""
encoder.py -- CNF encodings for packing colorings (stdlib only).

kind == "tri2q": 2-quasi-packing k-coloring of the triangular ball B_r(0)
                 (color t needs pairwise distance > max(1, t-1)).
kind == "rect" : packing k-coloring of the grid P_m x P_n
                 (color t needs pairwise distance > t, L1 metric).

BASE ENCODING (exact for the finite graph)
  * x[v,c] = var_map[(x, y, c)]  <=>  vertex v may take color c.
  * ALO: for every vertex, (x[v,1] v ... v x[v,k]).
  * Conflicts: for every color t and every unordered pair u != v with
    d(u,v) <= D_t, the clause (-x[u,t] v -x[v,t]), where d is exactly the
    distance formula of the task and D_t the exact threshold.  Only pairs of
    vertices that both exist in the finite graph are used; nothing is
    borrowed from the infinite lattice.
  * No at-most-one-color clauses.  A model may set several colors at a
    vertex; since every conflict clause is purely negative, picking the
    minimum true color at each vertex gives a valid coloring.  Conversely
    every valid coloring is a model of ALO + conflicts.

SYMMETRY BREAKING (all redundant-for-satisfiability, finite graph only)
  Let Sol be the set of x-assignments satisfying ALO + conflicts.
  * Geometric symmetries.  Candidates are the affine maps of D2/D4 (grid;
    the transposing half only when m == n) and D6 (ball; the 12 signed
    permutations of cube coordinates).  Each candidate is VERIFIED at
    generation time: (a) its linear part preserves the distance norm on
    every difference vector that can occur in the finite graph, and (b) it
    is a bijection of the finite vertex set.  Such a map permutes the
    clauses of the base encoding, so Sol is closed under it.  Maps failing
    the check are simply not used.
  * Lex-leader.  Fix ONE total order of the x variables that starts with
    x[.,k], then x[.,k-1], x[.,k-2] (vertices in sorted order).  For each
    verified symmetry s we require  alpha <=_lex alpha o s  on a prefix of
    that order.  The lexicographically least element of the orbit of any
    solution satisfies alpha <= alpha o s for every group element s
    simultaneously (the orbit is closed under composition), and full-order
    lex <= implies prefix lex <=.  Hence a solution survives iff one
    existed.  Positions with s(v) = v are identical literals and skipped;
    the second position of a 2-cycle of s is skipped because it is forced
    equal whenever the prefix is equal (equivalent constraint).  The chain
    variables e_i ("prefix equal up to i") are only forced in one direction
    and every lex-<= assignment extends to them, so they never remove a
    solution.
  * Color 1/2 swap (tri2q, k >= 2).  Colors 1 and 2 have the same threshold,
    so swapping them maps Sol to Sol.  We add the unit -x[center,2].
    Soundness: given a solution with x[center,2] true, either x[center,1] is
    also true and x[center,2] can be switched off (ALO still holds,
    conflicts are negative), or we swap colors 1 and 2.  The center is fixed
    by every D6 map, so the restricted solution set is still closed under
    D6 and the lex-leader argument is applied inside it.
"""


def _norm_tri(dx, dy):
    return (abs(dx) + abs(dy) + abs(dx + dy)) // 2


def _norm_rect(dx, dy):
    return abs(dx) + abs(dy)


_LEX_COLORS = 3      # number of top color blocks compared by the lex-leader
_LEX_CAP = 6000      # max compared positions per symmetry (prefix => sound)


def generate_cnf(kind, params, k):
    k = int(k)
    if k < 1:
        raise ValueError("k must be >= 1")

    # ------------------------------------------------------------------
    # Graph description
    # ------------------------------------------------------------------
    if kind == "tri2q":
        r = int(params["radius"])
        verts = [(x, y)
                 for x in range(-r, r + 1)
                 for y in range(-r, r + 1)
                 if abs(x) + abs(y) + abs(x + y) <= 2 * r]
        norm = _norm_tri
        thr = [0] + [max(1, t - 1) for t in range(1, k + 1)]
        maxdx = maxdy = 2 * r
        lin = [(1, 0, 0, 1), (0, 1, 1, 0), (1, 0, -1, -1),
               (-1, -1, 0, 1), (0, 1, -1, -1), (-1, -1, 1, 0)]
        affine = [(s * a, s * b, s * c, s * d, 0, 0)
                  for s in (1, -1) for (a, b, c, d) in lin]
    elif kind == "rect":
        m = int(params["rows"])
        n_cols = int(params["cols"])
        verts = [(x, y) for x in range(m) for y in range(n_cols)]
        norm = _norm_rect
        thr = list(range(k + 1))
        maxdx, maxdy = m - 1, n_cols - 1
        affine = []
        for swap in ((False, True) if m == n_cols else (False,)):
            for s1 in (1, -1):
                for s2 in (1, -1):
                    e = (m - 1) if s1 < 0 else 0
                    f = (n_cols - 1) if s2 < 0 else 0
                    if swap:
                        affine.append((0, s1, s2, 0, e, f))
                    else:
                        affine.append((s1, 0, 0, s2, e, f))
    else:
        raise ValueError("unknown kind: %r" % (kind,))

    n = len(verts)
    if n == 0:
        # Empty graph: trivially colorable.
        return 1, [[1]], {}

    idx = {}
    for i, v in enumerate(verts):
        idx[v] = i

    var_map = {}
    for i, (x, y) in enumerate(verts):
        base = i * k
        for c in range(1, k + 1):
            var_map[(x, y, c)] = base + c
    nv = n * k

    clauses = []
    append = clauses.append
    extend = clauses.extend

    # ------------------------------------------------------------------
    # At least one color per vertex
    # ------------------------------------------------------------------
    for i in range(n):
        base = i * k
        append(list(range(base + 1, base + k + 1)))

    # ------------------------------------------------------------------
    # Pairwise conflicts (each unordered pair once, via "positive" offsets)
    # ------------------------------------------------------------------
    dmax = thr[k]
    rings = {}
    for dx in range(0, maxdx + 1):
        for dy in range(-maxdy, maxdy + 1):
            if dx == 0 and dy <= 0:
                continue
            d = norm(dx, dy)
            if 1 <= d <= dmax:
                lst = rings.get(d)
                if lst is None:
                    rings[d] = [(dx, dy)]
                else:
                    lst.append((dx, dy))
    maxring = max(rings) if rings else 0

    get = idx.get
    nb = [[] for _ in range(n)]   # nb[i]: k*j for partners j within built
    built = 0
    for t in range(1, k + 1):
        D = thr[t]
        if D > maxring:
            D = maxring
        while built < D:
            built += 1
            ring = rings.get(built)
            if not ring:
                continue
            for i in range(n):
                x, y = verts[i]
                li = nb[i]
                for dx, dy in ring:
                    j = get((x + dx, y + dy))
                    if j is not None:
                        li.append(j * k)
        for i in range(n):
            li = nb[i]
            if li:
                a = -(i * k + t)
                extend([[a, -(jk + t)] for jk in li])

    # ------------------------------------------------------------------
    # Verified geometric symmetries of the finite graph
    # ------------------------------------------------------------------
    perms = []
    seen = set()
    seen.add(tuple(range(n)))
    for (a, b, c, d, e, f) in affine:
        ok = True
        for dx in range(-maxdx, maxdx + 1):
            for dy in range(-maxdy, maxdy + 1):
                if norm(a * dx + b * dy, c * dx + d * dy) != norm(dx, dy):
                    ok = False
                    break
            if not ok:
                break
        if not ok:
            continue
        p = []
        for (x, y) in verts:
            j = get((a * x + b * y + e, c * x + d * y + f))
            if j is None:
                ok = False
                break
            p.append(j)
        if not ok:
            continue
        tp = tuple(p)
        if tp in seen or len(set(tp)) != n:
            continue
        seen.add(tp)
        perms.append(p)

    # ------------------------------------------------------------------
    # Truncated lex-leader constraints (same variable order for all perms)
    # ------------------------------------------------------------------
    lex_colors = list(range(k, max(0, k - _LEX_COLORS), -1))
    for p in perms:
        pairs = []
        full = False
        for c in lex_colors:
            for i in range(n):
                j = p[i]
                if j == i:
                    continue                      # same literal
                if j < i and p[j] == i:
                    continue                      # 2-cycle, already compared
                pairs.append((i * k + c, j * k + c))
                if len(pairs) >= _LEX_CAP:
                    full = True
                    break
            if full:
                break
        L = len(pairs)
        e_prev = 0
        for q in range(L):
            a, b = pairs[q]
            last = (q == L - 1)
            if e_prev == 0:
                append([-a, b])
                if not last:
                    nv += 1
                    e_new = nv
                    append([-a, e_new])
                    append([b, e_new])
                    e_prev = e_new
            else:
                append([-e_prev, -a, b])
                if not last:
                    nv += 1
                    e_new = nv
                    append([-e_prev, -a, e_new])
                    append([-e_prev, b, e_new])
                    e_prev = e_new

    # ------------------------------------------------------------------
    # Color 1 <-> 2 swap symmetry of the 2-quasi-packing problem
    # ------------------------------------------------------------------
    if kind == "tri2q" and k >= 2:
        ci = idx.get((0, 0))
        if ci is not None:
            append([-(ci * k + 2)])

    return nv, clauses, var_map
