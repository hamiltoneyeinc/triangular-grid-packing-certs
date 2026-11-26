#!/usr/bin/env python3
"""CNF encoder for periodic triangular-torus (d, n)-packing colouring (family "torus_dn").

Soundness: every true colour of a vertex is constrained by the conflict clauses, so the
min-colour decoding is always a valid colouring of the infinite lift.
Completeness of the symmetry breaking (any valid colouring can be normalised to satisfy it):
  1. If colour c' is used and a lower colour c < c' is unused, move the whole class of c' to c
     (t(c) <= t(c'), so the class stays valid).  Repeat -> used colours are 1..m, m >= 1.
  2. Translate the torus (always an automorphism) so vertex (0,0) carries colour 1.
  3. Inside each equal-threshold block, relabel colours by first occurrence in the fixed
     vertex order (which starts at (0,0)); this keeps colour 1 at (0,0) and keeps the prefix.
No rotation/reflection symmetry of the lattice is used.
"""
from collections import deque

_DIRS = ((1, 0), (-1, 0), (0, 1), (0, -1), (1, -1), (-1, 1))


def _torus_distances(a, s, b):
    """BFS on the quotient Cayley graph: dist[y*a+x] = d_Lambda((x, y), (0, 0))."""
    nv = a * b
    dist = [-1] * nv
    dist[0] = 0
    queue = deque([(0, 0)])
    while queue:
        x, y = queue.popleft()
        nd = dist[y * a + x] + 1
        for dx, dy in _DIRS:
            q, ry = divmod(y + dy, b)
            rx = (x + dx - q * s) % a
            j = ry * a + rx
            if dist[j] < 0:
                dist[j] = nd
                queue.append((rx, ry))
    return dist


def _lambda1(a, s, b):
    """Shortest nonzero lattice vector in the triangular norm (exhaustive over norm <= a)."""
    best = a  # norm of b1 = (a, 0)
    lim = a // b
    for c2 in range(-lim, lim + 1):
        y = c2 * b
        lo = (-a - c2 * s) // a
        hi = -((c2 * s - a) // a)
        for c1 in range(lo, hi + 1):
            if c1 == 0 and c2 == 0:
                continue
            x = c1 * a + c2 * s
            norm = max(abs(x), abs(y), abs(x + y))
            if norm < best:
                best = norm
    return best


def _conflict_pairs(a, s, b, dist, t):
    """All unordered vertex-index pairs (ui < vi) with 1 <= d_Lambda <= t."""
    offsets = [(j % a, j // a) for j, dj in enumerate(dist) if 1 <= dj <= t]
    pairs = []
    for uy in range(b):
        for ux in range(a):
            ui = uy * a + ux
            for wx, wy in offsets:
                sy = uy + wy
                sx = ux + wx
                if sy >= b:
                    sy -= b
                    sx -= s
                vi = sy * a + (sx % a)
                if ui < vi:
                    pairs.append((ui, vi))
    return pairs


def generate_cnf(family, params, k):
    if family != "torus_dn":
        raise ValueError("unsupported family: %r" % (family,))
    a, s, b = int(params["a"]), int(params["s"]), int(params["b"])
    d, n = int(params["d"]), int(params["n"])
    if a <= 0 or b <= 0 or not 0 <= s < a or d < 1 or n < 1:
        raise ValueError("invalid torus_dn parameters")
    k = int(k)
    if k <= 0:
        # At least one vertex and no colours: trivially UNSAT.
        return 1, [[1], [-1]], {}

    nv = a * b
    dist = _torus_distances(a, s, b)
    lam = _lambda1(a, s, b)

    def var(i, c):
        return i * k + c

    def thr(c):
        return d + (c - 1) // n

    var_map = {}
    for y in range(b):
        for x in range(a):
            base = (y * a + x) * k
            for c in range(1, k + 1):
                var_map[(x, y, c)] = base + c

    # Allowed colours are exactly 1..k_eff (thresholds are nondecreasing in c).
    k_eff = 0
    while k_eff < k and thr(k_eff + 1) < lam:
        k_eff += 1

    clauses = [[var(i, c) for c in range(1, k + 1)] for i in range(nv)]

    # Colours whose threshold reaches lambda_1 self-conflict through a periodic copy.
    for c in range(k_eff + 1, k + 1):
        for i in range(nv):
            clauses.append([-var(i, c)])

    # Packing conflicts (colours of one block are consecutive, so a 1-entry cache suffices).
    cached_t, cached_pairs = None, None
    for c in range(1, k_eff + 1):
        t = thr(c)
        if t != cached_t:
            cached_t, cached_pairs = t, _conflict_pairs(a, s, b, dist, t)
        for ui, vi in cached_pairs:
            clauses.append([-var(ui, c), -var(vi, c)])

    # Symmetry breaking (see module docstring for the completeness argument).
    next_var = nv * k + 1
    if k_eff >= 1:
        clauses.append([var(0, 1)])  # translation: vertex (0,0) carries colour 1
        order = sorted(range(nv), key=lambda i: (dist[i], i))  # order[0] == (0,0)
        for c in range(1, k_eff):
            if c % n:
                # c and c+1 share a block: value precedence along `order`.
                m = nv - 1
                chain = list(range(next_var, next_var + m))  # chain[j] -> c on order[0..j]
                next_var += m
                clauses.append([-var(order[0], c + 1)])
                for j in range(m):
                    if j == 0:
                        clauses.append([-chain[0], var(order[0], c)])
                    else:
                        clauses.append([-chain[j], chain[j - 1], var(order[j], c)])
                    clauses.append([-var(order[j + 1], c + 1), chain[j]])
            else:
                # Block boundary: colour c+1 used => colour c used (used colours form a prefix).
                used = next_var
                next_var += 1
                clauses.append([-used] + [var(i, c) for i in range(nv)])
                for i in range(nv):
                    clauses.append([-var(i, c + 1), used])

    return next_var - 1, clauses, var_map
