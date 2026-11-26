#!/usr/bin/env python3
"""Origin-pinned S_2 encoders (direct+D6 vs triharness_synth_codex+pin) for Phase 0 Item 4.

Soundness of origin pinning for infinite triangular grid T:
  Suppose T has a valid 2-quasi-packing k-coloring. Pick any target color p in 3..k.
  If p appears at some vertex v, translate v -> (0,0). If p does not appear anywhere,
  recolor (0,0) to p (no other vertex has color p, so distance constraints hold trivially!).
  Restricting to B_r^T(0) yields a valid k-coloring of B_r^T(0) with c(0,0) = p.

  For the optimized encoder (proven sound for k >= 6 and 3 <= p <= k < 2*r + 1),
  we minimize the D_6- and (1<->2)-invariant potential
      Phi(c) = sum_{v != (0,0)} max(c(v), 2)
  over finite colorings SUBJECT TO c(0,0)=p:
  - Origin (0,0) is exempted from ALOD dominance clauses (all other vertices retain sound ALOD).
  - D_6 automorphisms fix (0,0), so D_6 lex-leader symmetry breaking over colors >= 3 remains 100% sound.
  - Because p >= 3 and k >= 6, all spatial comparisons use colors >= 3 only, so the 1<->2 color swap fixes both p and Phi(c) and remains 100% sound.
  - Because p < first_singleton (2*r + 1), singleton color permutations fix p and remain sound.
"""
import sys
import pathlib

_HERE = str(pathlib.Path(__file__).resolve().parent)
if _HERE not in sys.path:
    sys.path.insert(0, _HERE)
import triharness_synth_codex as tsc


def _tri_dist(u, v):
    dx, dy = u[0] - v[0], u[1] - v[1]
    return (abs(dx) + abs(dy) + abs(dx + dy)) // 2


def _tri_vertices(radius: int):
    verts = [
        (x, y)
        for x in range(-radius, radius + 1)
        for y in range(max(-radius, -radius - x), min(radius, radius - x) + 1)
    ]
    verts.sort(key=lambda pt: (2 * max(abs(pt[0]), abs(pt[1]), abs(pt[0] + pt[1])), pt))
    return verts


def encode_direct_pinned(radius: int, k: int, origin_color: int, use_d6: bool = True):
    """Minimal, trivially auditable direct CNF + origin pin (+ optional D6 wedge)."""
    verts = _tri_vertices(radius)
    n = len(verts)
    idx = {v: i for i, v in enumerate(verts)}
    var_map = {(x, y, c): i * k + c for i, (x, y) in enumerate(verts) for c in range(1, k + 1)}

    def vlit(i, c):
        return i * k + c

    clauses = []
    # ALO for all vertices; exact pin at origin (0,0)
    oi = idx[(0, 0)]
    clauses.append([vlit(oi, origin_color)])
    for c in range(1, k + 1):
        if c != origin_color:
            clauses.append([-vlit(oi, c)])

    for i in range(n):
        if i == oi:
            continue
        clauses.append([vlit(i, c) for c in range(1, k + 1)])

    # Direct distance conflicts
    for i in range(n):
        u = verts[i]
        for j in range(i + 1, n):
            d = _tri_dist(u, verts[j])
            for c in range(1, k + 1):
                th = 1 if c <= 2 else c - 1
                if d <= th:
                    clauses.append([-vlit(i, c), -vlit(j, c)])

    if use_d6:
        def in_wedge(pt):
            return pt[0] >= 0 and pt[1] >= pt[0]

        higher = []
        for c in range(k, 2, -1):
            if c == origin_color:
                continue
            rad = (c - 1) // 2
            if rad == 0:
                continue
            w_lits = []
            for i, pt in enumerate(verts):
                if i == oi:
                    continue
                if _tri_dist((0, 0), pt) <= rad:
                    if in_wedge(pt):
                        w_lits.append(vlit(i, c))
                    else:
                        clauses.append([-vlit(i, c)] + higher)
            higher = higher + w_lits

    return n * k, clauses, var_map


def encode_triharness_pinned(radius: int, k: int, origin_color: int):
    """Optimized triharness_synth_codex encoder with sound origin pin (origin exempted from ALOD)."""
    if origin_color < 3 or origin_color > k:
        raise ValueError("origin_color must be in 3..k")
    first_singleton = 2 * radius + 1
    if origin_color >= first_singleton:
        raise ValueError(f"origin_color {origin_color} >= first_singleton {first_singleton}")

    vertices = _tri_vertices(radius)
    size = len(vertices)
    var_map = {
        (x, y, color): i * k + color
        for i, (x, y) in enumerate(vertices)
        for color in range(1, k + 1)
    }
    nvars = size * k

    def fresh():
        nonlocal nvars
        nvars += 1
        return nvars

    def distance(x, y):
        return max(abs(x), abs(y), abs(x + y))

    def centered(x, y):
        return 2 * distance(x, y)

    def images(x, y):
        for _ in range(6):
            yield x, y
            yield y, x
            x, y = x + y, -x

    index = {pt: i for i, pt in enumerate(vertices)}
    oi = index[(0, 0)]
    clauses = []
    tsc._domains(vertices, index, k, True, clauses, fresh)

    # Pin origin (0,0) = origin_color
    clauses.append([oi * k + origin_color])

    regular = min(k, first_singleton - 1)
    last_direct = min(regular, 5)

    # Direct conflicts + ALOD dominance EXEMPTING origin vertex oi!
    if last_direct > 0:
        reach = max(1, last_direct - 1)
        offsets = []
        for dx in range(reach + 1):
            for dy in range(-reach, reach + 1):
                if dx == 0 and dy <= 0:
                    continue
                d = distance(dx, dy)
                first = d + 1 if d > 1 else d
                if first <= last_direct:
                    offsets.append((dx, dy, first))

        dominated = min(last_direct, k - 1, 3) if k > 2 else 0
        coverage = [
            [list(range(i * k + 1, i * k + max(color, 2) + 1)) for i in range(size)]
            for color in range(1, dominated + 1)
        ]
        for i, (x, y) in enumerate(vertices):
            base = i * k
            for dx, dy, first in offsets:
                j = index.get((x + dx, y + dy))
                if j is None:
                    continue
                other = j * k
                for color in range(first, last_direct + 1):
                    a, b = base + color, other + color
                    clauses.append([-a, -b])
                    if color <= dominated:
                        family = coverage[color - 1]
                        family[i].append(b)
                        family[j].append(a)
        for family in coverage:
            for i, cl in enumerate(family):
                if i != oi:  # SOUNDNESS: never apply ALOD to the pinned origin!
                    clauses.append(cl)

    if last_direct < regular:
        points = [(i, (x, y, x + y)) for i, (x, y) in enumerate(vertices)]
        root = tsc._Region(points)
        for color in range(last_direct + 1, regular + 1):
            tsc._region_conflicts(root, color - 1, color, k, clauses, fresh)

    singletons, used = [], 0
    if first_singleton <= k:
        singletons, used = tsc._ordered_singletons(first_singleton, k, size, clauses, fresh)

    image_rows = [tuple(index[p] for p in images(*pt)) for pt in vertices]
    identity = tuple(range(size))
    perms = tuple(dict.fromkeys(p for p in zip(*image_rows) if p != identity))
    center = [centered(*pt) for pt in vertices]
    tsc._break_symmetry(perms, center, k, True, regular, singletons, used, clauses, fresh)

    return nvars, clauses, var_map
