"""Encode finite packing colorings with one-hot vertex colors.
Block indicators are ORs of their members, so a block exclusion represents
all corresponding pair exclusions. Sequential at-most-one states can be
set to prefix ORs, and lexicographic guards can be set to prefix ties.
Order the vertices starting with the selected comparison vertices. The
least valid coloring in this order satisfies the comparisons under finite
graph automorphisms and the triangular color-1/2 swap. It also satisfies
the saturation clauses, since an unblocked lower color would allow a
lexicographically smaller single-vertex recoloring.
"""

from __future__ import annotations

from bisect import bisect_left
from heapq import nsmallest
from itertools import product


def generate_cnf(kind: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    if type(k) is not int or k < 1:
        raise ValueError("k must be a positive integer")

    triangular = kind == "tri2q"
    if triangular:
        radius = params["radius"]
        if type(radius) is not int or radius < 0:
            raise ValueError("radius must be a nonnegative integer")
        origin = -radius
        x_span = y_span = diameter = 2 * radius
        vertices = (
            (x, y)
            for x in range(-radius, radius + 1)
            for y in range(max(-radius, -radius - x), min(radius, radius - x) + 1)
        )
        thresholds = [max(1, color - 1) for color in range(1, k + 1)]

        def distance(dx, dy):
            return max(abs(dx), abs(dy), abs(dx + dy))

    elif kind == "rect":
        rows, cols = params["rows"], params["cols"]
        if any(type(size) is not int or size < 0 for size in (rows, cols)):
            raise ValueError("rows and cols must be nonnegative integers")
        if rows == 0 or cols == 0:
            return 1, [], {}
        origin = 0
        x_span, y_span = rows - 1, cols - 1
        diameter = x_span + y_span
        vertices = product(range(rows), range(cols))
        thresholds = range(1, k + 1)

        def distance(dx, dy):
            return abs(dx) + abs(dy)

    else:
        raise ValueError("kind must be 'tri2q' or 'rect'")

    bases = {vertex: index * k for index, vertex in enumerate(vertices)}
    var_map = {
        (x, y, color): base + color
        for (x, y), base in bases.items()
        for color in range(1, k + 1)
    }
    primary_count = nvars = len(var_map)
    clauses = []
    append = clauses.append

    def fresh():
        nonlocal nvars
        nvars += 1
        return nvars

    def at_most_one(literals):
        if len(literals) <= 10:
            for index, literal in enumerate(literals):
                for earlier in literals[:index]:
                    append([-literal, -earlier])
            return

        previous = fresh()
        append([-literals[0], previous])
        for literal in literals[1:-1]:
            current = fresh()
            append([-literal, current])
            append([-previous, current])
            append([-literal, -previous])
            previous = current
        append([-literals[-1], -previous])

    for base in bases.values():
        colors = list(range(base + 1, base + k + 1))
        append(colors)
        at_most_one(colors)

    def first_color(separation):
        return bisect_left(thresholds, separation) + 1

    def forward_offsets(limit, step=1):
        for dx in range(0, min(x_span, limit) + 1, step):
            lower = max(-y_span, -limit if triangular else dx - limit)
            upper = min(y_span, limit - dx)
            start = step if dx == 0 else lower + (-lower) % step
            for dy in range(start, upper + 1, step):
                yield dx, dy

    first_global = first_color(diameter)
    first_grouped = min(first_global, first_color(4))

    if first_grouped > 1:
        for dx, dy in forward_offsets(thresholds[first_grouped - 2]):
            colors = range(first_color(distance(dx, dy)), first_grouped)
            for (x, y), left in bases.items():
                right = bases.get((x + dx, y + dy))
                if right is not None:
                    clauses.extend([-left - color, -right - color] for color in colors)

    if first_grouped < first_global:
        grouped_colors = range(first_grouped, first_global)
        members_by_anchor = {}
        for (x, y), base in bases.items():
            ox, oy = (x - origin) % 2, (y - origin) % 2
            members_by_anchor.setdefault((x - ox, y - oy), []).append(((ox, oy), base))

        blocks = {}
        for anchor, members in members_by_anchor.items():
            shape = tuple(offset for offset, _ in members)
            member_bases = tuple(base for _, base in members)
            group_base = member_bases[0]
            if len(members) > 1:
                group_base = nvars + 1 - first_grouped
                nvars += len(grouped_colors)
                for color in grouped_colors:
                    literals = [base + color for base in member_bases]
                    group = group_base + color
                    for literal in literals:
                        append([-literal, group])
                    append([-group, *literals])
                    # A 2-by-2 block has diameter at most two in either metric.
                    at_most_one(literals)
            blocks[anchor] = (shape, (*member_bases, group_base))

        def block_rules(dx, dy, left_shape, right_shape):
            pair_starts = [
                [
                    first_color(distance(dx + rx - lx, dy + ry - ly))
                    for rx, ry in right_shape
                ]
                for lx, ly in left_shape
            ]
            row_starts = [max(row) for row in pair_starts]
            col_starts = [max(column) for column in zip(*pair_starts)]
            full_start = max(row_starts)
            rules = []

            def add_rule(left_index, right_index, start, stop):
                colors = range(max(first_grouped, start), min(first_global, stop))
                if colors:
                    rules.append((left_index, right_index, colors))

            # Index -1 selects the block indicator. A row or column exclusion
            # starts when every pair in that row or column is forbidden.
            add_rule(-1, -1, full_start, first_global)
            for i, start in enumerate(row_starts):
                add_rule(i, -1, start, full_start)
            for j, start in enumerate(col_starts):
                add_rule(-1, j, start, full_start)
            for i, row in enumerate(pair_starts):
                for j, start in enumerate(row):
                    add_rule(i, j, start, min(row_starts[i], col_starts[j]))
            return rules

        # Member offsets can change the distance between anchors by at most two.
        limit = thresholds[first_global - 2] + 2
        for dx, dy in forward_offsets(limit, step=2):
            rules_by_shape = {}
            for (x, y), (left_shape, left_ids) in blocks.items():
                right = blocks.get((x + dx, y + dy))
                if right is None:
                    continue
                right_shape, right_ids = right
                shapes = left_shape, right_shape
                rules = rules_by_shape.get(shapes)
                if rules is None:
                    rules = block_rules(dx, dy, left_shape, right_shape)
                    rules_by_shape[shapes] = rules
                for i, j, colors in rules:
                    left, right_base = left_ids[i], right_ids[j]
                    clauses.extend(
                        [-left - color, -right_base - color] for color in colors
                    )

    for color in range(first_global, k + 1):
        at_most_one(range(color, primary_count + 1, k))

    # A vertex using a higher color must be blocked from each of these colors.
    for color in range(1, min(2, k - 1) + 1):
        offsets = list(forward_offsets(thresholds[color - 1]))
        offsets += [(-dx, -dy) for dx, dy in offsets]
        for (x, y), base in bases.items():
            clause = list(range(base + 1, base + color + 1))
            for dx, dy in offsets:
                neighbor = bases.get((x + dx, y + dy))
                if neighbor is not None:
                    clause.append(neighbor + color)
            append(clause)

    if k == 1 or len(bases) == 1:
        return nvars, clauses, var_map

    if triangular:
        anchors = nsmallest(7, bases, key=lambda point: (distance(*point), point))
        images = []
        for reflected in (False, True):
            image = [(y, x) if reflected else (x, y) for x, y in anchors]
            for _ in range(6):
                images.append(image)
                image = [(-y, x + y) for x, y in image]

        earlier_ones = []
        for point in anchors:
            base = bases[point]
            append([-(base + 2), *earlier_ones])
            earlier_ones.append(base + 1)
    else:
        anchors = nsmallest(
            7,
            bases,
            key=lambda p: (abs(2 * p[0] - x_span) + abs(2 * p[1] - y_span), p),
        )
        images = []
        for transpose in range(1 + (rows == cols)):
            for flip_x, flip_y in product((False, True), repeat=2):
                image = []
                for x, y in anchors:
                    if transpose:
                        x, y = y, x
                    image.append((x_span - x if flip_x else x, y_span - y if flip_y else y))
                images.append(image)

    prefixes = {}

    def color_prefixes(base):
        if base not in prefixes:
            literals = [base + 1]
            for color in range(2, k):
                previous = literals[-1]
                current = fresh()
                literal = base + color
                append([-previous, current])
                append([-literal, current])
                append([-current, previous, literal])
                literals.append(current)
            prefixes[base] = literals
        return prefixes[base]

    seen = set()
    for image in images:
        pairs = tuple((bases[a], bases[b]) for a, b in zip(anchors, image) if a != b)
        if not pairs or pairs in seen:
            continue
        seen.add(pairs)

        guard = []
        for index, (left, right) in enumerate(pairs):
            for color, prefix in enumerate(color_prefixes(left), 1):
                append([*guard, -(right + color), prefix])

            if index + 1 < len(pairs):
                tied = fresh()
                for color in range(1, k + 1):
                    append([*guard, -(left + color), -(right + color), tied])
                guard = [-tied]

    return nvars, clauses, var_map
