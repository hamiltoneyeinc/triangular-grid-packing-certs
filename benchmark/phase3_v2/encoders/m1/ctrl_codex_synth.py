"""Encode finite packing colorings as DIMACS clauses.

Each vertex has exactly one color. Direct clauses cover short distances.
For larger distances, exact region ORs compress sets of conflicting pairs.
Every pair splits at one node of the region tree. Bounds certify exclusion
or conflict, and subdivision resolves every undecided pair and color.

Palette cuts follow from packing bounds on the listed finite shapes.
Greedy shortcuts fix only complete colorings checked against the metric.

Use the same vertex order for every symmetry constraint. The lexicographically
least valid coloring satisfies the finite automorphism comparisons and the
triangular 1/2 swap rule. It also uses interchangeable singleton colors in
ascending order, without gaps. Any legal decrease at one vertex would improve
this same coloring, so it satisfies the lower-color blocking clauses as well.
"""

from __future__ import annotations


def _at_most_one(literals, clauses, fresh):
    if len(literals) <= 8:
        for i, literal in enumerate(literals):
            for earlier in literals[:i]:
                clauses.append([-literal, -earlier])
        return

    previous = fresh()
    clauses.append([-literals[0], previous])
    for literal in literals[1:-1]:
        current = fresh()
        clauses.extend((
            [-literal, current],
            [-previous, current],
            [-literal, -previous],
        ))
        previous = current
    clauses.append([-literals[-1], -previous])


def _disjunction(literals, clauses, fresh):
    if len(literals) == 1:
        return literals[0]
    result = fresh()
    clauses.append([-result, *literals])
    clauses.extend([-literal, result] for literal in literals)
    return result


def _greedy(vertices, points, order, k, triangular):
    if len(vertices) > 625:
        return None

    def residue(i):
        x, y = vertices[i]
        if triangular:
            return (x - y) % 3, x & 1, y & 1
        return (x + y) & 1, (x + y) & 2, (x - y) & 2

    limits = [
        max(1, c - 1) if triangular else c
        for c in range(1, k + 1)
    ]
    orders = (
        sorted(range(len(vertices)), key=residue),
        sorted(order, key=residue),
        order,
    )
    for visit in orders:
        buckets = [[] for _ in limits]
        coloring = [0] * len(vertices)
        for i in visit:
            x, y, z = points[i]
            for color, (limit, bucket) in enumerate(zip(limits, buckets), 1):
                if any(
                    abs(x - a) <= limit
                    and abs(y - b) <= limit
                    and abs(z - c) <= limit
                    for a, b, c in bucket
                ):
                    continue
                bucket.append(points[i])
                coloring[i] = color
                break
            else:
                break
        else:
            return coloring
    return None


def _domains(bases, k, use_high_three, use_high_four, clauses, fresh):
    high_three, high_four = {}, {}
    for base in bases.values():
        if not use_high_three:
            colors = range(base + 1, base + k + 1)
            clauses.append(list(colors))
            _at_most_one(colors, clauses, fresh)
            continue

        if use_high_four:
            tail = range(base + 4, base + k + 1)
            high_four[base] = _disjunction(tail, clauses, fresh)
            group = (base + 3, high_four[base])
            clauses.append([-group[0], -group[1]])
        else:
            tail = range(base + 3, base + k + 1)
            group = tail

        _at_most_one(tail, clauses, fresh)
        high_three[base] = _disjunction(group, clauses, fresh)
        domain = [base + 1, base + 2, high_three[base]]
        clauses.append(domain)
        _at_most_one(domain, clauses, fresh)

    return high_three, high_four


def _palette_cuts(bases, triangular, high_three, high_four, clauses):
    if triangular:
        # Each triangle needs three colors. In the six-vertex triangle,
        # its four constituent triangles force all three colors to repeat
        # at distance two if only three colors are available.
        triangle = ((0, 0), (1, 0), (0, 1))
        large = triangle + ((2, 0), (1, 1), (0, 2))
        families = (
            (high_three, (triangle, tuple((-x, -y) for x, y in triangle))),
            (high_four, (large, tuple((-x, -y) for x, y in large))),
        )
    else:
        # A square holds at most two 1s and one 2. A 2-by-3 block holds
        # at most one 3. Two 2s must occupy opposite corners, leaving a
        # four-vertex path, which holds at most two 1s.
        square = tuple((x, y) for x in range(2) for y in range(2))
        short = tuple((x, y) for x in range(2) for y in range(3))
        families = (
            (high_three, (square,)),
            (high_four, (short, tuple((y, x) for x, y in short))),
        )

    for flags, shapes in families:
        if not flags:
            continue
        for x, y in bases:
            for shape in shapes:
                block = [bases.get((x + dx, y + dy)) for dx, dy in shape]
                if None not in block:
                    clauses.append([flags[base] for base in block])


def _direct_conflicts(vertices, bases, k, triangular, stop, clauses):
    if stop <= 1:
        return

    reach = max(1, stop - 2) if triangular else stop - 1
    blocked_colors = min(stop - 1, k - 1, 4 if triangular else 3)
    blocking = [
        [list(range(base + 1, base + color + 1)) for base in bases.values()]
        for color in range(1, blocked_colors + 1)
    ]

    offsets = []
    for dx in range(reach + 1):
        lower = -reach if triangular else dx - reach
        for dy in range(lower if dx else 1, reach - dx + 1):
            if triangular:
                distance = max(dx, abs(dy), abs(dx + dy))
                first = 1 if distance == 1 else distance + 1
            else:
                first = dx + abs(dy)
            offsets.append((dx, dy, range(first, stop)))

    append = clauses.append
    for i, (x, y) in enumerate(vertices):
        left = i * k
        for dx, dy, colors in offsets:
            right = bases.get((x + dx, y + dy))
            if right is None:
                continue
            for color in colors:
                a, b = left + color, right + color
                append([-a, -b])
                if color <= blocked_colors:
                    family = blocking[color - 1]
                    family[i].append(b)
                    family[right // k].append(a)

    for family in blocking:
        clauses.extend(family)


class _Region:
    __slots__ = ("bounds", "diameter", "base", "left", "right", "signals")

    def __init__(self, members):
        self.bounds = tuple(
            (min(axis), max(axis))
            for axis in zip(*(point for point, _ in members))
        )
        widths = tuple(high - low for low, high in self.bounds)
        self.diameter = max(widths)
        if len(members) == 1:
            self.base = members[0][1]
            self.left = self.right = None
            return

        axis = widths.index(self.diameter)
        low, high = self.bounds[axis]
        middle = (low + high) // 2
        left, right = [], []
        for member in members:
            branch = left if member[0][axis] <= middle else right
            branch.append(member)
        self.left = _Region(left)
        self.right = _Region(right)
        self.signals = {}


def _region_conflicts(points, k, first, stop, triangular, clauses, fresh):
    root = _Region([(point, i * k) for i, point in enumerate(points)])
    shift = int(triangular)
    append = clauses.append

    def occupied(region, color):
        if region.left is None:
            return region.base + color
        signal = region.signals.get(color)
        if signal is None:
            signal = _disjunction(
                (occupied(region.left, color), occupied(region.right, color)),
                clauses,
                fresh,
            )
            region.signals[color] = signal
        return signal

    def between(a, b, start, end):
        # For these colors the threshold is color - shift. Coordinate
        # interval gaps bound every cross distance from below. The largest
        # endpoint separation bounds every cross distance from above.
        all_from = start
        for (alo, ahi), (blo, bhi) in zip(a.bounds, b.bounds):
            start = max(start, alo - bhi + shift, blo - ahi + shift)
            if start >= end:
                return
            all_from = max(all_from, ahi - blo + shift, bhi - alo + shift)

        all_from = max(start, all_from)
        for color in range(all_from, end):
            append([-occupied(a, color), -occupied(b, color)])

        end = min(end, all_from)
        if start < end:
            # A partial interval requires a region of positive diameter.
            if a.diameter >= b.diameter:
                between(a.left, b, start, end)
                between(a.right, b, start, end)
            else:
                between(a, b.left, start, end)
                between(a, b.right, start, end)

    def within(region):
        if region.left is not None:
            within(region.left)
            within(region.right)
            between(region.left, region.right, first, stop)

    within(root)


def _ordered_singletons(first, k, ordered_bases, clauses, fresh):
    previous = None
    size = len(ordered_bases)
    for color in range(first, k + 1):
        before = [0] * size
        seen = 0
        for i, base in enumerate(ordered_bases):
            literal = base + color
            if i < color - first:
                clauses.append([-literal])
                continue

            before[i] = seen
            if previous is not None:
                # The preceding color is eligible at position i - 1.
                clauses.append([-literal, previous[i]])
            if seen:
                clauses.append([-literal, -seen])
                if i + 1 < size:
                    seen = _disjunction((seen, literal), clauses, fresh)
            else:
                seen = literal
        previous = before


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
                image = [
                    (rows - 1 - x if flip_x else x,
                     cols - 1 - y if flip_y else y)
                    for x, y in vertices
                ]
                yield image
                if rows == cols:
                    yield [(y, x) for x, y in image]


def _lex_leaders(ordered, images, bases, k, high_three, high_four,
                 clauses, fresh):
    prefixes = {}

    def color_prefixes(base):
        if base not in prefixes:
            signals = [base + 1]
            for color in range(2, k):
                if color + 1 == k:
                    signal = -(base + k)
                elif color == 2 and base in high_three:
                    signal = -high_three[base]
                elif color == 3 and base in high_four:
                    signal = -high_four[base]
                else:
                    signal = _disjunction(
                        (signals[-1], base + color), clauses, fresh
                    )
                signals.append(signal)
            prefixes[base] = signals
        return prefixes[base]

    emitted = set()
    for image in images:
        pairs = []
        compared = set()
        for point, other in zip(ordered, image):
            left, right = bases[point], bases[other]
            if left == right:
                continue
            pair = (min(left, right), max(left, right))
            if pair in compared:
                continue
            compared.add(pair)
            pairs.append((left, right))
            if len(pairs) == 7:
                break

        signature = tuple(pairs)
        if not signature or signature in emitted:
            continue
        emitted.add(signature)

        guard = []
        for i, (left, right) in enumerate(pairs):
            for color, prefix in enumerate(color_prefixes(left), 1):
                clauses.append([*guard, -(right + color), prefix])
            if i + 1 < len(pairs):
                tied = fresh()
                for color in range(1, k + 1):
                    clauses.append([
                        *guard, -(left + color), -(right + color), tied
                    ])
                guard = [-tied]


def generate_cnf(kind: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    """Return the DIMACS variable count, clauses, and vertex-color map."""
    if type(k) is not int or k < 1:
        raise ValueError("k must be a positive integer")

    triangular = kind == "tri2q"
    rows = cols = 0
    if triangular:
        radius = params["radius"]
        if type(radius) is not int or radius < 0:
            raise ValueError("radius must be a nonnegative integer")
        vertices = [
            (x, y)
            for x in range(-radius, radius + 1)
            for y in range(max(-radius, -radius - x), min(radius, radius - x) + 1)
        ]
        points = [(x, y, x + y) for x, y in vertices]
        first_singleton = 2 * radius + 1
        use_high_three = radius >= 1
        use_high_four = radius >= 2
        center_distance = [max(abs(x), abs(y), abs(z)) for x, y, z in points]
    elif kind == "rect":
        rows, cols = params["rows"], params["cols"]
        if any(type(d) is not int or d < 0 for d in (rows, cols)):
            raise ValueError("rows and cols must be nonnegative integers")
        if not rows or not cols:
            return 1, [], {}
        vertices = [(x, y) for x in range(rows) for y in range(cols)]
        points = [(x + y, x - y, 0) for x, y in vertices]
        first_singleton = rows + cols - 2
        use_high_three = min(rows, cols) >= 2
        use_high_four = use_high_three and max(rows, cols) >= 3
        center_distance = [
            abs(2 * x - rows + 1) + abs(2 * y - cols + 1)
            for x, y in vertices
        ]
    else:
        raise ValueError("kind must be 'tri2q' or 'rect'")

    size = len(vertices)
    bases = {vertex: i * k for i, vertex in enumerate(vertices)}
    var_map = {
        (x, y, color): base + color
        for (x, y), base in bases.items()
        for color in range(1, k + 1)
    }
    nvars = size * k

    if (
        (k == 1 and size > 1)
        or (k < 3 and use_high_three)
        or (k < 4 and use_high_four)
    ):
        return nvars, [[1], [-1]], var_map

    order = sorted(range(size), key=center_distance.__getitem__)
    witness = (
        range(1, size + 1) if k >= size
        else _greedy(vertices, points, order, k, triangular)
    )
    if witness is not None:
        clauses = [
            [base + color if color == chosen else -(base + color)]
            for base, chosen in zip(bases.values(), witness)
            for color in range(1, k + 1)
        ]
        return nvars, clauses, var_map

    def fresh():
        nonlocal nvars
        nvars += 1
        return nvars

    clauses = []
    high_three, high_four = _domains(
        bases, k, use_high_three, use_high_four, clauses, fresh
    )
    _palette_cuts(bases, triangular, high_three, high_four, clauses)

    # The projected L-infinity metrics agree with the specified distances.
    regular_stop = min(k + 1, first_singleton)
    direct_stop = min(regular_stop, 5 + int(triangular))
    _direct_conflicts(vertices, bases, k, triangular, direct_stop, clauses)
    if direct_stop < regular_stop:
        _region_conflicts(
            points, k, direct_stop, regular_stop, triangular, clauses, fresh
        )

    ordered = [vertices[i] for i in order]
    if first_singleton <= k:
        _ordered_singletons(
            first_singleton, k, [bases[point] for point in ordered], clauses, fresh
        )
    if triangular:
        earlier_ones = []
        for point in ordered[:7]:
            base = bases[point]
            clauses.append([-(base + 2), *earlier_ones])
            earlier_ones.append(base + 1)

    _lex_leaders(
        ordered, _images(ordered, triangular, rows, cols), bases, k,
        high_three, high_four, clauses, fresh,
    )
    return nvars, clauses, var_map
