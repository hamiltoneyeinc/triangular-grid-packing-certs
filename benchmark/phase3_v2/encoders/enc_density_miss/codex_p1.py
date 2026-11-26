from __future__ import annotations

from itertools import combinations, islice, permutations


def _ball(radius):
    return [
        (x, y)
        for x in range(-radius, radius + 1)
        for y in range(max(-radius, -radius - x), min(radius, radius - x) + 1)
    ]


_TEMPLATES = {
    1: ((0, 0), (0, 1), (1, 0)),
    2: tuple(_ball(1)),
    3: tuple(
        (x, y)
        for x in range(-1, 3)
        for y in range(-1, 3)
        if -1 <= x + y <= 2
    ),
    4: tuple(_ball(2)),
}


def _bound_misses(misses, k, clauses, fresh, at_most_one):
    if k == 1:
        at_most_one(misses)
        return

    hits_needed = len(misses) - k
    if hits_needed == 1:
        clauses.append([-miss for miss in misses])
        return

    count_hits = hits_needed < k + 1
    limit = hits_needed if count_hits else k + 1
    inputs = [-miss for miss in misses] if count_hits else misses

    # Each gate uses the implication direction required by the bound.
    # Exact gate values extend any assignment that satisfies the bound.
    def high(a, b):
        out = fresh()
        if count_hits:
            clauses.append([-out, a, b])
        else:
            clauses.extend(([-a, out], [-b, out]))
        return out

    def low(a, b):
        out = fresh()
        if count_hits:
            clauses.extend(([-out, a], [-out, b]))
        else:
            clauses.append([-a, -b, out])
        return out

    def merge(a, b, width):
        width = min(width, len(a) + len(b))
        if not a or not b:
            return (a or b)[:width]
        if width == 1:
            return [high(a[0], b[0])]
        if len(a) == len(b) == 1:
            return [high(a[0], b[0]), low(a[0], b[0])]

        odd = merge(a[::2], b[::2], width // 2 + 1)
        even = merge(a[1::2], b[1::2], width // 2)
        result = [odd[0]]
        for i, value in enumerate(even):
            if i + 1 == len(odd):
                result.append(value)
            else:
                other = odd[i + 1]
                result.append(high(value, other))
                if len(result) < width:
                    result.append(low(value, other))
        result.extend(odd[len(even) + 1:])
        return result[:width]

    def sorted_prefix(values):
        if len(values) == 1:
            return values
        mid = len(values) // 2
        return merge(sorted_prefix(values[:mid]), sorted_prefix(values[mid:]), limit)

    mid = len(inputs) // 2
    left = sorted_prefix(inputs[:mid])
    right = sorted_prefix(inputs[mid:])

    # Impose the bound directly on the two sorted halves.
    split_total = limit - 1 if count_hits else limit
    for i in range(max(0, split_total - len(right)), min(split_total, len(left)) + 1):
        j = split_total - i
        if count_hits:
            clause = ([left[i]] if i < len(left) else [])
            clause += ([right[j]] if j < len(right) else [])
        else:
            clause = ([-left[i - 1]] if i else [])
            clause += ([-right[j - 1]] if j else [])
        clauses.append(clause)


def _break_symmetries(vertices, centers, colors, support, var_map, clauses, fresh):
    vertex_set = set(vertices)
    center_set = set(centers)
    templates = {c: set(_TEMPLATES[c]) for c in colors}
    reference = templates[colors[0]]
    ref_x, ref_y = min(reference)

    # A common sign and a permutation of (x, y, -x-y) preserve distance.
    for i, j, _ in permutations(range(3)):
        for sign in (1, -1):
            if (i, j, sign) == (0, 1, 1):
                continue

            def linear(point):
                x, y = point
                coords = (x, y, -x - y)
                return sign * coords[i], sign * coords[j]

            image_x, image_y = min(map(linear, reference))
            tx, ty = ref_x - image_x, ref_y - image_y

            def affine(point):
                x, y = linear(point)
                return x + tx, y + ty

            # The image of z + E_c is linear(z) + affine(E_c).
            if any(set(map(affine, template)) != template for template in templates.values()):
                continue
            if set(map(linear, centers)) != center_set:
                continue
            images = {point: affine(point) for point in vertices}
            if set(images.values()) != vertex_set:
                continue

            # The lexicographically greatest assignment in each orbit
            # satisfies every prefix comparison.
            pairs = list(islice(
                (
                    (var_map[(*point, c)], var_map[(*images[point], c)])
                    for point in vertices
                    if point != images[point]
                    for c in colors
                    if point in support[c]
                ),
                64,
            ))
            guard = []
            for index, (a, b) in enumerate(pairs):
                clauses.append(guard + [a, -b])
                if index + 1 < len(pairs):
                    equal_prefix = fresh()
                    clauses.append(guard + [a, equal_prefix])
                    clauses.append(guard + [-b, equal_prefix])
                    guard = [-equal_prefix]


def generate_cnf(family: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    if family != "density_miss":
        raise ValueError("family must be 'density_miss'")

    colors = params["colors"]
    radius = params["radius"]
    if (
        not isinstance(colors, list)
        or not colors
        or any(type(c) is not int or c not in _TEMPLATES for c in colors)
        or len(set(colors)) != len(colors)
    ):
        raise ValueError("colors must be a non-empty list of distinct integers in 1..4")
    if type(radius) is not int or radius < 0:
        raise ValueError("radius must be a non-negative integer")
    if type(k) is not int or k < 0:
        raise ValueError("k must be a non-negative integer")

    colors = sorted(colors)
    centers = _ball(radius)
    support = {
        c: {
            (zx + x, zy + y)
            for zx, zy in centers
            for x, y in _TEMPLATES[c]
        }
        for c in colors
    }
    vertices = sorted(
        set().union(*support.values()),
        key=lambda p: (max(abs(p[0]), abs(p[1]), abs(sum(p))), p),
    )
    var_map = {
        (x, y, c): index * len(colors) + offset
        for index, (x, y) in enumerate(vertices)
        for offset, c in enumerate(colors, start=1)
    }
    nvars = len(var_map)
    clauses = []

    def fresh():
        nonlocal nvars
        nvars += 1
        return nvars

    def at_most_one(lits):
        # Split into cliques of at most four with shared selector literals.
        carry = []
        start = 0
        while len(lits) - start + len(carry) > 4:
            end = start + 3 - len(carry)
            selector = fresh()
            group = carry + lits[start:end] + [selector]
            clauses.extend([-a, -b] for a, b in combinations(group, 2))
            carry = [-selector]
            start = end
        clauses.extend([-a, -b] for a, b in combinations(carry + lits[start:], 2))

    for point in vertices:
        choices = []
        for c in colors:
            variable = var_map[(*point, c)]
            if point in support[c]:
                choices.append(variable)
            else:
                # Clearing this variable preserves every window's coverage.
                clauses.append([-variable])
        at_most_one(choices)

    for c in colors:
        active = {point: var_map[(*point, c)] for point in vertices if point in support[c]}
        offsets = [point for point in _ball(c) if point > (0, 0)]
        offset_bits = [(dx, dy, 1 << i) for i, (dx, dy) in enumerate(offsets)]
        uncovered = {
            (x, y): sum(bit for dx, dy, bit in offset_bits if (x + dx, y + dy) in active)
            for x, y in active
        }

        template = _TEMPLATES[c]
        if c >= 2:
            bits = {(dx, dy): bit for dx, dy, bit in offset_bits}
            template_masks = [
                sum(bits[bx - ax, by - ay] for bx, by in template[i + 1:])
                for i, (ax, ay) in enumerate(template)
            ]

            # A residue class visits disjoint translates first. The ordering
            # affects compression only.
            def residue(point):
                x, y = point
                if c == 2:
                    return (x + 3 * y) % 7
                if c == 3:
                    return 2 * ((x + 2 * y) % 6) + y % 2
                return (x + 8 * y) % 19

            clique_cost = 3 * len(template) - 6
            for zx, zy in sorted(centers, key=residue):
                points = [(zx + x, zy + y) for x, y in template]
                saved_pairs = sum(
                    bin(uncovered[point] & mask).count("1")
                    for point, mask in zip(points, template_masks)
                )
                if saved_pairs > clique_cost:
                    at_most_one([active[point] for point in points])
                    for point, mask in zip(points, template_masks):
                        uncovered[point] &= ~mask

        for (x, y), mask in uncovered.items():
            variable = active[x, y]
            while mask:
                bit = mask & -mask
                dx, dy = offsets[bit.bit_length() - 1]
                clauses.append([-variable, -active[x + dx, y + dy]])
                mask ^= bit

    if k < len(centers) * len(colors):
        misses = []
        for zx, zy in centers:
            for c in colors:
                witnesses = [var_map[zx + x, zy + y, c] for x, y in _TEMPLATES[c]]
                if k == 0:
                    clauses.append(witnesses)
                else:
                    miss = fresh()
                    misses.append(miss)
                    clauses.append([miss] + witnesses)
                    clauses.extend([-miss, -witness] for witness in witnesses)
        if k:
            _bound_misses(misses, k, clauses, fresh, at_most_one)

    _break_symmetries(vertices, centers, colors, support, var_map, clauses, fresh)
    return nvars, clauses, var_map
