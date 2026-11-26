"""Generate standalone CNF encodings for finite packing colorings.

Low-distance conflicts are binary. A spatial tree compresses higher-distance
conflicts using exact occupancy disjunctions only where all cross pairs
conflict. Recursive subdivision covers every remaining conflicting pair.
Vertex domains assign exactly one color. An elementary triangle needs a
higher color because each of colors 1 and 2 is an independent set.

In tri2q, a valid coloring minimizing the D_6- and (1<->2)-invariant potential
Phi(c) = sum_v max(c(v), 2) satisfies the dominance clauses by single-vertex
recoloring, preserving the 1<->2 swap. Dominance also survives relabeling colors
whose thresholds reach the graph diameter. For k >= 6 (where the top four
ordinary color blocks are all >= 3), all spatial comparisons precede the low-color
swap in the common lexicographic order.

Spatial comparisons share one lexicographic order. Singleton occupancy
comes first, then central cliques in descending color order, then color
positions. An orbit maximum has a canonical first singleton vertex or,
when the singleton suffix is unused, a canonical highest central witness.
Singleton labels can then be assigned in vertex order. The low-color swap
uses the same lexicographic order. All spatial maps preserve the finite
vertex set and its metric.
"""

from bisect import bisect_right


def _or_literal(literals, clauses, fresh):
    if len(literals) == 1:
        return literals[0]
    result = fresh()
    clauses.extend([-literal, result] for literal in literals)
    clauses.append([-result, *literals])
    return result


def _at_most_one(literals, clauses, fresh):
    if len(literals) <= 8:
        for i, a in enumerate(literals):
            clauses.extend([-a, -b] for b in literals[i + 1:])
        return

    previous = literals[0]
    for i, literal in enumerate(literals[1:], 1):
        clauses.append([-previous, -literal])
        if i + 1 < len(literals):
            prefix = fresh()
            clauses.extend(([-previous, prefix], [-literal, prefix]))
            previous = prefix


def _domains(vertices, index, k, triangular, clauses, fresh):
    high = [fresh() for _ in vertices] if triangular and k >= 3 else []
    for i in range(len(vertices)):
        base = i * k
        if high:
            low1, low2, gate = base + 1, base + 2, high[i]
            higher = list(range(base + 3, base + k + 1))
            clauses.extend((
                [low1, low2, gate],
                [-low1, -low2],
                [-low1, -gate],
                [-low2, -gate],
                [-gate, *higher],
            ))
            clauses.extend([-literal, gate] for literal in higher)
            _at_most_one(higher, clauses, fresh)
        else:
            colors = list(range(base + 1, base + k + 1))
            clauses.append(colors)
            _at_most_one(colors, clauses, fresh)

    if high:
        for i, (x, y) in enumerate(vertices):
            right = index.get((x + 1, y))
            if right is not None:
                for point in ((x, y + 1), (x + 1, y - 1)):
                    third = index.get(point)
                    if third is not None:
                        clauses.append([high[i], high[right], high[third]])


def _direct_conflicts(vertices, index, k, triangular, last, distance, clauses):
    if last == 0:
        return
    reach = max(1, last - 1) if triangular else last
    offsets = []
    for dx in range(reach + 1):
        for dy in range(-reach, reach + 1):
            if dx == 0 and dy <= 0:
                continue
            d = distance(dx, dy)
            first = d + 1 if triangular and d > 1 else d
            if first <= last:
                offsets.append((dx, dy, first))

    dominated = min(last, k - 1, 3 if triangular else 2)
    if triangular and k <= 2:
        dominated = 0
    coverage = [
        [list(range(i * k + 1, i * k + max(color, low_limit) + 1))
         for i in range(len(vertices))]
        for low_limit in (2 if triangular else 1,)
        for color in range(1, dominated + 1)
    ]

    for i, (x, y) in enumerate(vertices):
        base = i * k
        for dx, dy, first in offsets:
            j = index.get((x + dx, y + dy))
            if j is None:
                continue
            other = j * k
            for color in range(first, last + 1):
                a, b = base + color, other + color
                clauses.append([-a, -b])
                if color <= dominated:
                    family = coverage[color - 1]
                    family[i].append(b)
                    family[j].append(a)

    for family in coverage:
        clauses.extend(family)


class _Region:
    __slots__ = ("low", "high", "diameter", "children", "vertex")

    def __init__(self, points):
        axes = tuple(zip(*(coords for _, coords in points)))
        self.low = tuple(min(axis) for axis in axes)
        self.high = tuple(max(axis) for axis in axes)
        widths = tuple(hi - lo for lo, hi in zip(self.low, self.high))
        self.diameter = max(widths)
        if len(points) == 1:
            self.vertex = points[0][0]
            self.children = ()
            return

        axis = widths.index(self.diameter)
        midpoint = (self.low[axis] + self.high[axis]) // 2
        left, right = [], []
        for point in points:
            side = left if point[1][axis] <= midpoint else right
            side.append(point)
        self.children = (_Region(left), _Region(right))


def _region_conflicts(root, threshold, color, k, clauses, fresh):
    occupancy = {}

    def occupied(region):
        if not region.children:
            return region.vertex * k + color
        literal = occupancy.get(region)
        if literal is None:
            left, right = region.children
            literal = _or_literal([occupied(left), occupied(right)], clauses, fresh)
            occupancy[region] = literal
        return literal

    def between(a, b):
        all_close = True
        for alo, ahi, blo, bhi in zip(a.low, a.high, b.low, b.high):
            if alo - bhi > threshold or blo - ahi > threshold:
                return
            if ahi - blo > threshold or bhi - alo > threshold:
                all_close = False

        if all_close:
            clauses.append([-occupied(a), -occupied(b)])
        elif a.children and (not b.children or a.diameter >= b.diameter):
            for child in a.children:
                between(child, b)
        else:
            for child in b.children:
                between(a, child)

    def within(region):
        if region.children:
            left, right = region.children
            if region.diameter <= threshold:
                clauses.append([-occupied(left), -occupied(right)])
            else:
                between(left, right)
            within(left)
            within(right)

    within(root)


def _ordered_singletons(first, k, size, clauses, fresh):
    previous = None
    for color in range(first, k + 1):
        start = color - first
        before = [0] * size
        seen = 0
        clauses.extend([-(i * k + color)] for i in range(start))
        for i in range(start, size):
            before[i] = seen
            literal = i * k + color
            if previous is not None:
                clauses.append([-literal, previous[i]])
            if seen:
                clauses.append([-literal, -seen])
            if i + 1 < size or color == first:
                seen = _or_literal([seen, literal], clauses, fresh) if seen else literal
        if color == first:
            any_singleton = seen
        previous = before

    occupancy = [
        _or_literal(list(range(i * k + first, i * k + min(k, first + i) + 1)),
                    clauses, fresh)
        for i in range(size)
    ]
    return occupancy, any_singleton


def _lex_prefix(pairs, limit, clauses, fresh):
    comparisons = []
    seen = set()
    for a, b in pairs:
        if a == b:
            continue
        key = (min(a, b), max(a, b))
        if key in seen:
            continue
        # Either orientation of a repeated pair is equal on a tied prefix.
        seen.add(key)
        comparisons.append((a, b))
        if len(comparisons) == limit:
            break

    tied = 0
    for i, (a, b) in enumerate(comparisons):
        prefix = [-tied] if tied else []
        clauses.append([*prefix, a, -b])
        if i + 1 < len(comparisons):
            tied = fresh()
            clauses.extend(([*prefix, a, tied], [*prefix, -b, tied]))


def _break_symmetry(perms, center, k, triangular, regular, singletons, used,
                    clauses, fresh):
    size = len(center)
    canonical = [all(i <= p[i] for p in perms) for i in range(size)]
    central = {}
    guard = used

    if singletons:
        clauses.extend(
            [-(i * k + regular + 1)] for i in range(size) if not canonical[i]
        )

    for color in range(regular, 2 if triangular else 1, -1):
        threshold = color - 1 if triangular else color
        end = bisect_right(center, threshold)
        central[color] = end
        witnesses = [guard] if guard else []
        for i in range(end):
            literal = i * k + color
            if canonical[i]:
                witnesses.append(literal)
            else:
                clauses.append([-literal, guard] if guard else [-literal])
        if witnesses:
            guard = _or_literal(witnesses, clauses, fresh)

    if not singletons:
        # With all central blocks empty, color k is the first ordinary block.
        earlier = guard
        for i, is_canonical in enumerate(canonical):
            literal = i * k + k
            if is_canonical:
                earlier = _or_literal([earlier, literal], clauses, fresh) if earlier else literal
            else:
                clauses.append([-literal, earlier] if earlier else [-literal])

    def comparisons(p):
        if singletons:
            for i, j in enumerate(p):
                yield singletons[i], singletons[j]
        for color, end in central.items():
            for i in range(end):
                yield i * k + color, p[i] * k + color
        for color in range(regular, max(0, regular - 4), -1):
            for i in range(central.get(color, 0), size):
                yield i * k + color, p[i] * k + color

    for p in perms:
        _lex_prefix(comparisons(p), 192, clauses, fresh)
    if triangular and k >= 2:
        # Color 2 precedes color 1 in the common order. All earlier features
        # are swap-invariant. If needed, append the low-color blocks to it.
        _lex_prefix(((i * k + 2, i * k + 1) for i in range(size)),
                    96, clauses, fresh)


def generate_cnf(kind: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    """Return the DIMACS variable count, clauses, and vertex-color mapping."""
    if k < 1:
        raise ValueError("k must be positive")

    triangular = kind == "tri2q"
    if triangular:
        radius = params["radius"]
        if radius < 0:
            raise ValueError("radius must be nonnegative")
        vertices = [
            (x, y)
            for x in range(-radius, radius + 1)
            for y in range(max(-radius, -radius - x), min(radius, radius - x) + 1)
        ]
        first_singleton = 2 * radius + 1

        def distance(x, y):
            return max(abs(x), abs(y), abs(x + y))

        def centered(x, y):
            return 2 * distance(x, y)

        def images(x, y):
            for _ in range(6):
                yield x, y
                yield y, x
                x, y = x + y, -x

    elif kind == "rect":
        rows, cols = params["rows"], params["cols"]
        if rows < 0 or cols < 0:
            raise ValueError("grid dimensions must be nonnegative")
        vertices = [(x, y) for x in range(rows) for y in range(cols)]
        first_singleton = rows + cols - 2

        def distance(x, y):
            return abs(x) + abs(y)

        def centered(x, y):
            return abs(2 * x - rows + 1) + abs(2 * y - cols + 1)

        def images(x, y):
            for a in (x, rows - 1 - x):
                for b in (y, cols - 1 - y):
                    yield a, b
                    if rows == cols:
                        yield b, a

    else:
        raise ValueError("kind must be 'tri2q' or 'rect'")

    size = len(vertices)
    if not size:
        return 1, [[1]], {}

    vertices.sort(key=lambda point: (centered(*point), point))
    var_map = {
        (x, y, color): i * k + color
        for i, (x, y) in enumerate(vertices)
        for color in range(1, k + 1)
    }
    nvars = size * k
    if k >= size:
        clauses = [
            [i * k + color if color == i + 1 else -(i * k + color)]
            for i in range(size)
            for color in range(1, k + 1)
        ]
        return nvars, clauses, var_map

    def fresh():
        nonlocal nvars
        nvars += 1
        return nvars

    index = {point: i for i, point in enumerate(vertices)}
    clauses = []
    _domains(vertices, index, k, triangular, clauses, fresh)

    regular = min(k, first_singleton - 1)
    last_direct = min(regular, 5 if triangular else 4)
    _direct_conflicts(vertices, index, k, triangular, last_direct, distance, clauses)

    if last_direct < regular:
        # In both projections the metric is the maximum coordinate difference.
        if triangular:
            points = [(i, (x, y, x + y)) for i, (x, y) in enumerate(vertices)]
        else:
            points = [(i, (x + y, x - y)) for i, (x, y) in enumerate(vertices)]
        root = _Region(points)
        for color in range(last_direct + 1, regular + 1):
            threshold = color - 1 if triangular else color
            _region_conflicts(root, threshold, color, k, clauses, fresh)

    singletons, used = [], 0
    if first_singleton <= k:
        singletons, used = _ordered_singletons(first_singleton, k, size, clauses, fresh)

    image_rows = [tuple(index[p] for p in images(*point)) for point in vertices]
    identity = tuple(range(size))
    perms = tuple(dict.fromkeys(p for p in zip(*image_rows) if p != identity))
    center = [centered(*point) for point in vertices]
    _break_symmetry(perms, center, k, triangular, regular, singletons, used,
                    clauses, fresh)

    return nvars, clauses, var_map
