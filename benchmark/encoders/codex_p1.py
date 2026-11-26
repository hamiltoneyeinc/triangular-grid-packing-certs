"""Encode packing colorings of finite triangular balls and rectangular grids.
Vertex clauses provide a color, and distance clauses forbid equal colors on close pairs.
Region variables are exact disjunctions. A conflict between two regions forbids
all cross pairs, and the encoder adds it only when every cross pair conflicts.
The triangle clauses follow from the two lowest colors being independent sets.
A coloring minimizing the sum of its colors satisfies the local domination clauses.
Finite graph symmetries can move the first anchor vertex to an orbit representative.
Colors whose thresholds reach the diameter can then be assigned in vertex order.
"""


class _Region:
    __slots__ = ("low", "high", "diameter", "children", "vertex")

    def __init__(self, points):
        axes = tuple(zip(*(coordinates for _, coordinates in points)))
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


def _or_literal(a, b, clauses, fresh):
    result = fresh()
    clauses.extend(([-a, result], [-b, result], [-result, a, b]))
    return result


def _region_conflicts(root, distance, color, k, clauses, fresh):
    literals = {}

    def occupied(region):
        if not region.children:
            return region.vertex * k + color
        literal = literals.get(region)
        if literal is None:
            left, right = region.children
            literal = _or_literal(occupied(left), occupied(right), clauses, fresh)
            literals[region] = literal
        return literal

    def between(a, b):
        all_close = True
        for alo, ahi, blo, bhi in zip(a.low, a.high, b.low, b.high):
            if alo - bhi > distance or blo - ahi > distance:
                return
            if ahi - blo > distance or bhi - alo > distance:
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
            within(left)
            within(right)
            if region.diameter <= distance:
                clauses.append([-occupied(left), -occupied(right)])
            else:
                between(left, right)

    within(root)
    literals.clear()


def _direct_conflicts(vertices, bases, k, triangular, last, dominated, clauses):
    if last < 1:
        return
    reach = max(1, last - 1) if triangular else last
    offsets = []
    for dx in range(reach + 1):
        for dy in range(-reach, reach + 1):
            if dx == 0 and dy <= 0:
                continue
            if triangular:
                distance = max(dx, abs(dy), abs(dx + dy))
                first = 1 if distance == 1 else distance + 1
            else:
                first = dx + abs(dy)
            if first <= last:
                offsets.append((dx, dy, first))

    coverage = [
        [list(range(base + 1, base + color + 1)) for base in bases.values()]
        for color in range(1, dominated + 1)
    ]
    for i, (x, y) in enumerate(vertices):
        base = i * k
        for dx, dy, first in offsets:
            other = bases.get((x + dx, y + dy))
            if other is None:
                continue
            for color in range(first, last + 1):
                a, b = base + color, other + color
                clauses.append([-a, -b])
                if color <= dominated:
                    coverage[color - 1][i].append(b)
                    coverage[color - 1][other // k].append(a)

    for family in coverage:
        clauses.extend(family)


def _triangular_domains(bases, k, clauses, fresh):
    high = {point: fresh() for point in bases}
    for point, base in bases.items():
        gate = high[point]
        low1, low2 = base + 1, base + 2
        higher = range(base + 3, base + k + 1)
        clauses.extend((
            [low1, low2, gate],
            [-low1, -low2],
            [-low1, -gate],
            [-low2, -gate],
            [-gate, *higher],
        ))
        clauses.extend([-literal, gate] for literal in higher)

    for (x, y), gate in high.items():
        right = high.get((x + 1, y))
        if right is None:
            continue
        for third in ((x, y + 1), (x + 1, y - 1)):
            other = high.get(third)
            if other is not None:
                clauses.append([gate, right, other])


def _ordered_singletons(first, k, size, clauses, fresh):
    previous = None
    for color in range(first, k + 1):
        before_position = [0] * size
        seen = 0
        for i in range(size):
            before_position[i] = seen
            variable = i * k + color
            if i < color - first:
                clauses.append([-variable])
                continue
            if previous is not None:
                clauses.append([-variable, previous[i]])

            if seen:
                clauses.append([-variable, -seen])
                if i + 1 < size:
                    seen = _or_literal(seen, variable, clauses, fresh)
            else:
                seen = variable

        previous = before_position


def _triangular_representative(x, y):
    low, middle, high = sorted((x, y, -x - y))
    return (x, y) == min((low, middle), (-high, -middle))


def generate_cnf(kind: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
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
        diameter = 2 * radius
    elif kind == "rect":
        rows, cols = params["rows"], params["cols"]
        if rows < 0 or cols < 0:
            raise ValueError("grid dimensions must be nonnegative")
        vertices = [(x, y) for x in range(rows) for y in range(cols)]
        diameter = rows + cols - 2
    else:
        raise ValueError("kind must be 'tri2q' or 'rect'")

    size = len(vertices)
    bases = {point: i * k for i, point in enumerate(vertices)}
    var_map = {
        (x, y, color): base + color
        for (x, y), base in bases.items()
        for color in range(1, k + 1)
    }
    nvars = max(1, size * k)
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

    clauses = []
    if triangular and k >= 3:
        _triangular_domains(bases, k, clauses, fresh)
    else:
        clauses.extend(list(range(base + 1, base + k + 1)) for base in bases.values())

    # Both metrics are maximum coordinate differences in the projections below.
    singleton = diameter + 1 if triangular else diameter
    last_regular = min(k, singleton - 1)
    last_direct = min(last_regular, 5 if triangular else 4)
    dominated = min(last_direct, k - 1, 3 if triangular else 2)
    _direct_conflicts(vertices, bases, k, triangular, last_direct, dominated, clauses)

    if last_direct < last_regular:
        if triangular:
            points = [(i, (x, y, x + y)) for i, (x, y) in enumerate(vertices)]
        else:
            points = [(i, (x + y, x - y)) for i, (x, y) in enumerate(vertices)]
        root = _Region(points)
        for color in range(last_direct + 1, last_regular + 1):
            distance = color - 1 if triangular else color
            _region_conflicts(root, distance, color, k, clauses, fresh)

    if triangular:
        representatives = [_triangular_representative(x, y) for x, y in vertices]
    else:
        representatives = [
            2 * x <= rows - 1 and 2 * y <= cols - 1 and (rows != cols or x <= y)
            for x, y in vertices
        ]

    if singleton <= k:
        _ordered_singletons(singleton, k, size, clauses, fresh)
        # The first occupied vertex of the singleton suffix is its anchor.
        clauses.extend(
            [-(i * k + singleton)]
            for i, representative in enumerate(representatives)
            if not representative
        )
    else:
        # If color k is used, its earliest occurrence must represent its orbit.
        earlier = 0
        for i, representative in enumerate(representatives):
            variable = i * k + k
            if representative:
                earlier = _or_literal(earlier, variable, clauses, fresh) if earlier else variable
            else:
                clauses.append([-variable, earlier] if earlier else [-variable])

    return nvars, clauses, var_map
