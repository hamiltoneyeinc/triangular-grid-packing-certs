"""Encode finite packing colorings with one variable per vertex and color.
A complete greedy coloring, when found, is fixed by unit clauses.
Small distance conflicts use binary clauses. Larger ones share exact ORs
over spatial groups when every pair across two groups conflicts.
Local palette clauses follow from packing bounds on the blocks they cover.
The lexicographically least coloring satisfies the finite symmetry constraints
and the lower-color blocking clauses, since a legal decrease improves it.
At-most-one clauses enforce a single color at each vertex.
"""


def _distance(a, b):
    return max(abs(a[0] - b[0]), abs(a[1] - b[1]), abs(a[2] - b[2]))


def _greedy(vertices, points, limits, center_order, triangular):
    if len(vertices) > 625:
        return None

    def residue(i):
        x, y = vertices[i]
        if triangular:
            return (x - y) % 3, x & 1, y & 1
        return (x + y) & 1, (x + y) & 2, (x - y) & 2

    orders = (
        sorted(range(len(vertices)), key=residue),
        sorted(center_order, key=residue),
        center_order,
    )
    for order in orders:
        buckets = [[] for _ in limits]
        coloring = [0] * len(vertices)
        for i in order:
            x, y, z = points[i]
            for color, (limit, bucket) in enumerate(zip(limits, buckets)):
                for a, b, c in bucket:
                    if (abs(x - a) <= limit and abs(y - b) <= limit
                            and abs(z - c) <= limit):
                        break
                else:
                    bucket.append(points[i])
                    coloring[i] = color
                    break
            else:
                break
        else:
            return coloring
    return None


class _Region:
    __slots__ = ("bounds", "size", "vertex", "left", "right", "signals")

    def __init__(self, indices, points):
        self.size = len(indices)
        self.bounds = tuple(
            (min(axis), max(axis)) for axis in zip(*(points[i] for i in indices))
        )
        if self.size == 1:
            self.vertex = indices[0]
        else:
            axis = max(range(3), key=lambda a: self.bounds[a][1] - self.bounds[a][0])
            indices.sort(key=lambda i: points[i][axis])
            middle = self.size // 2
            self.left = _Region(indices[:middle], points)
            self.right = _Region(indices[middle:], points)
            self.signals = {}


def _large_conflicts(points, choices, first, triangular, clauses, fresh):
    root = _Region(list(range(len(points))), points)
    last = len(choices[0])
    # For these colors, zero-based color c has distance limit c + shift.
    shift = 0 if triangular else 1

    def occupied(region, color):
        if region.size == 1:
            return choices[region.vertex][color]
        signal = region.signals.get(color)
        if signal is None:
            left = occupied(region.left, color)
            right = occupied(region.right, color)
            signal = fresh()
            region.signals[color] = signal
            clauses.extend(([-left, signal], [-right, signal], [left, right, -signal]))
        return signal

    def between(a, b, start, stop):
        possible_from = start
        all_from = start
        for (a_low, a_high), (b_low, b_high) in zip(a.bounds, b.bounds):
            possible_from = max(possible_from, a_low - b_high - shift,
                                b_low - a_high - shift)
            if possible_from >= stop:
                return
            all_from = max(all_from, a_high - b_low - shift, b_high - a_low - shift)

        for color in range(all_from, stop):
            clauses.append([-occupied(a, color), -occupied(b, color)])

        partial_stop = min(all_from, stop)
        if possible_from < partial_stop:
            if a.size >= b.size:
                between(a.left, b, possible_from, partial_stop)
                between(a.right, b, possible_from, partial_stop)
            else:
                between(a, b.left, possible_from, partial_stop)
                between(a, b.right, possible_from, partial_stop)

    def within(region):
        if region.size > 1:
            within(region.left)
            within(region.right)
            between(region.left, region.right, first, last)

    within(root)


def _images(vertices, triangular, rows, cols):
    if triangular:
        rotated = vertices
        for _ in range(6):
            yield rotated
            yield [(y, x) for x, y in rotated]
            rotated = [(-y, x + y) for x, y in rotated]
    else:
        for flip_x in (False, True):
            for flip_y in (False, True):
                image = [(rows - 1 - x if flip_x else x,
                          cols - 1 - y if flip_y else y) for x, y in vertices]
                yield image
                if rows == cols:
                    yield [(y, x) for x, y in image]


def _lex_constraints(images, index, order, choices, negative, clauses, fresh):
    seen = set()
    k = len(choices[0])
    for image in images:
        pairs = []
        compared = set()
        for i in order:
            j = index[image[i]]
            if i == j:
                continue
            pair = (min(i, j), max(i, j))
            if pair in compared:
                continue
            compared.add(pair)
            pairs.append((i, j))
            if len(pairs) == 6:
                break

        signature = tuple(pairs)
        if not pairs or signature in seen:
            continue
        seen.add(signature)
        guard = []
        for step, (i, j) in enumerate(pairs):
            for color in range(1, k):
                clauses.append(guard + [negative[i][color], *choices[j][color:]])
            if step + 1 < len(pairs):
                equal_prefix = fresh()
                for a, b in zip(negative[i], negative[j]):
                    clauses.append(guard + [a, b, equal_prefix])
                guard = [-equal_prefix]


def _palette_blocks(triangular):
    if triangular:
        triangle = ((0, 0), (1, 0), (0, 1))
        # The four elementary triangles in this larger triangle force each
        # color of a proper 3-coloring to repeat at distance two.
        large = triangle + ((2, 0), (1, 1), (0, 2))
        for cutoff, shape in ((3, triangle), (4, large)):
            yield cutoff, (shape, tuple((-x, -y) for x, y in shape))
    else:
        # In a 2 by 2 block, color 1 covers at most two and color 2 at most one.
        square = tuple((x, y) for x in range(2) for y in range(2))
        yield 3, (square,)
        # In a 2 by 3 block color 3 is a singleton. With at most one color 2,
        # at most three color 1 vertices fit. Two color 2 vertices must occupy
        # opposite corners, leaving a four-vertex path for colors 1 and 3.
        short = tuple((x, y) for x in range(2) for y in range(3))
        yield 4, (short, tuple((y, x) for x, y in short))


def generate_cnf(kind: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    """Return the variable count, DIMACS clauses, and vertex-color variable map."""
    if type(k) is not int or k < 1:
        raise ValueError("k must be a positive integer")

    triangular = kind == "tri2q"
    rows = cols = 0
    if triangular:
        r = params["radius"]
        if type(r) is not int or r < 0:
            raise ValueError("radius must be a nonnegative integer")
        vertices = [
            (x, y)
            for x in range(-r, r + 1)
            for y in range(max(-r, -r - x), min(r, r - x) + 1)
        ]
        points = [(x, y, x + y) for x, y in vertices]
        center = (0, 0)
        limits = [max(1, color - 1) for color in range(1, k + 1)]
    elif kind == "rect":
        rows, cols = params["rows"], params["cols"]
        if any(type(d) is not int or d < 0 for d in (rows, cols)):
            raise ValueError("rows and cols must be nonnegative integers")
        vertices = [(x, y) for x in range(rows) for y in range(cols)]
        points = [(x + y, x - y, 0) for x, y in vertices]
        center = ((rows - 1) // 2, (cols - 1) // 2)
        limits = list(range(1, k + 1))
    else:
        raise ValueError("kind must be 'tri2q' or 'rect'")

    if not vertices:
        return 1, [], {}

    index = {vertex: i for i, vertex in enumerate(vertices)}
    choices = [tuple(range(i * k + 1, (i + 1) * k + 1)) for i in range(len(vertices))]
    var_map = {
        (x, y, color): variable
        for (x, y), row in zip(vertices, choices)
        for color, variable in enumerate(row, 1)
    }
    nvars = len(vertices) * k

    def fresh():
        nonlocal nvars
        nvars += 1
        return nvars

    if k == 1 and len(vertices) > 1:
        return nvars, [[1], [-1]], var_map

    center_point = points[index[center]]
    distances = [_distance(point, center_point) for point in points]
    order = sorted(range(len(vertices)), key=distances.__getitem__)
    witness = range(len(vertices)) if k >= len(vertices) else _greedy(
        vertices, points, limits, order, triangular
    )
    if witness is not None:
        units = [
            [variable if color == chosen else -variable]
            for row, chosen in zip(choices, witness)
            for color, variable in enumerate(row)
        ]
        return nvars, units, var_map

    negative = [tuple(-v for v in row) for row in choices]
    clauses = [list(row) for row in choices]

    for cutoff, shapes in _palette_blocks(triangular):
        flags = {}
        for x, y in vertices:
            for shape in shapes:
                block = [index.get((x + dx, y + dy)) for dx, dy in shape]
                if None in block:
                    continue
                if k < cutoff:
                    return len(vertices) * k, [[1], [-1]], var_map
                if k == cutoff:
                    clauses.append([choices[i][-1] for i in block])
                    continue
                for i in block:
                    if i not in flags:
                        high = fresh()
                        flags[i] = high
                        clauses.append([high, *choices[i][:cutoff - 1]])
                        for low in negative[i][:cutoff - 1]:
                            clauses.append([-high, low])
                clauses.append([flags[i] for i in block])

    for row, neg in zip(choices, negative):
        if k <= 16:
            for color, a in enumerate(neg):
                for b in neg[color + 1:]:
                    clauses.append([a, b])
        else:
            previous = 0
            for a in neg[:-1]:
                prefix = fresh()
                clauses.append([a, prefix])
                if previous:
                    clauses.extend(([-previous, prefix], [a, -previous]))
                previous = prefix
            clauses.append([neg[-1], -previous])

    direct_colors = min(k, 6 if triangular else 5)
    reach = limits[direct_colors - 1]
    offsets = []
    for dx in range(reach + 1):
        for dy in range(-reach, reach + 1):
            if dx == 0 and dy <= 0:
                continue
            d = max(dx, abs(dy), abs(dx + dy)) if triangular else dx + abs(dy)
            if d <= reach:
                first = (0 if d == 1 else d) if triangular else d - 1
                offsets.append((dx, dy, d, range(first, direct_colors)))

    dominance_colors = min(k - 1, 4 if triangular else 3)
    dominance_reach = limits[dominance_colors - 1]
    for i, (x, y) in enumerate(vertices):
        nearby = [(i, 0)]
        a = negative[i]
        for dx, dy, d, colors in offsets:
            j = index.get((x + dx, y + dy))
            if j is not None:
                b = negative[j]
                for color in colors:
                    clauses.append([a[color], b[color]])
                if d <= dominance_reach:
                    nearby.append((j, d))
            if d <= dominance_reach:
                j = index.get((x - dx, y - dy))
                if j is not None:
                    nearby.append((j, d))

        for color in range(dominance_colors):
            clause = list(choices[i][:color])
            clause.extend(choices[j][color] for j, d in nearby if d <= limits[color])
            clauses.append(clause)

    if direct_colors < k:
        _large_conflicts(points, choices, direct_colors, triangular, clauses, fresh)

    if triangular:
        # A first use of color 2 before color 1 would improve under their swap.
        # The color-1 blocking clauses ensure a color 1 in this first ball.
        earlier_ones = []
        for i in order:
            if distances[i] > 1:
                break
            clauses.append([negative[i][1], *earlier_ones])
            earlier_ones.append(choices[i][0])

    _lex_constraints(_images(vertices, triangular, rows, cols), index, order,
                     choices, negative, clauses, fresh)
    return nvars, clauses, var_map
