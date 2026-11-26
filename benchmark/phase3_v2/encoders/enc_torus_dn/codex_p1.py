from __future__ import annotations


def generate_cnf(
    family: str, params: dict, k: int
) -> tuple[int, list[list[int]], dict]:
    if family != "torus_dn":
        raise ValueError(f"Unsupported family {family!r}")

    a, s, b, d, n = (params[key] for key in ("a", "s", "b", "d", "n"))
    if not all(isinstance(value, int) for value in (a, s, b, d, n, k)):
        raise ValueError("All parameters and k must be integers")
    if a <= 0 or b <= 0 or not 0 <= s < a or d < 1 or n < 1 or k < 0:
        raise ValueError("Parameters are outside the torus_dn domain")
    if k == 0:
        return 0, [[]], {}

    vertex_count = a * b
    nvars = vertex_count * k
    var_map = {
        (x, y, color): (y * a + x) * k + color
        for y in range(b)
        for x in range(a)
        for color in range(1, k + 1)
    }

    # The shortest nonzero horizontal lattice vector has length a.
    # Negation lets us check only positive vertical components.
    shortest = a
    multiple = 1
    while multiple * b < shortest:
        dy = multiple * b
        # For fixed dy, the norm is max(dy, (dy + |2*dx + dy|) / 2).
        # Varying the horizontal lattice coefficient shifts 2*dx by 2*a.
        residue = (2 * multiple * s + dy) % (2 * a)
        centered = min(residue, 2 * a - residue)
        shortest = min(shortest, max(dy, (dy + centered) // 2))
        multiple += 1

    usable = min(k, max(0, shortest - d) * n)
    if usable == 0:
        return nvars, [[]], var_map

    # For threshold 2*r, use a radius-r ball as a conflict clique.
    # For 2*r+1, use the union of three radius-r balls centered at
    # (0, 0), (1, 0), and (0, 1). Relative to one ball, this union adds
    # one point to each of its 2*r+1 rows and a new row of r+1 points.
    # Each clique projects injectively since its diameter is < shortest.
    # Counting intersections with all translates bounds a color class by
    # floor(vertex_count / clique_size).
    capacity = 0
    for start in range(0, usable, n):
        radius, odd = divmod(d + start // n, 2)
        clique_size = 1 + 3 * radius * (radius + 1)
        if odd:
            clique_size += 3 * radius + 2
        capacity += min(n, usable - start) * (vertex_count // clique_size)
        if capacity >= vertex_count:
            break
    if capacity < vertex_count:
        return nvars, [[]], var_map

    # Translate a use of color 1 to the origin. If color 1 is absent,
    # assigning it to the origin is valid because color 1 is usable.
    clauses = [[1]]
    for vertex in range(vertex_count):
        base = vertex * k
        clauses.append(list(range(base + 1, base + usable + 1)))
        clauses.extend([-var] for var in range(base + usable + 1, base + k + 1))

    # Order first occurrences within each equal-threshold block.
    # A true prefix variable must be backed by an earlier use of color.
    for color in range(1, usable):
        if color % n == 0:
            continue
        clauses.append([-(color + 1)])
        if color == 1:
            continue

        seen = color
        for vertex in range(1, vertex_count):
            base = vertex * k
            clauses.append([-(base + color + 1), seen])
            if vertex + 1 < vertex_count:
                nvars += 1
                clauses.append([-nvars, seen, base + color])
                seen = nvars

    # Enumerate one half of the displacement ball. Pair each reduced
    # displacement with its inverse and keep the minimum lift length.
    radius = d + (usable - 1) // n
    offsets = {}
    for dy in range(radius + 1):
        q, ry = divmod(dy, b)
        inverse_q, inverse_y = divmod(-dy, b)
        for dx in range(1 if dy == 0 else -radius, radius - dy + 1):
            distance = max(abs(dx), dy, abs(dx + dy))
            forward = (ry, (dx - q * s) % a)
            inverse = (inverse_y, (-dx - inverse_q * s) % a)
            offset = min(forward, inverse)
            previous = offsets.get(offset)
            if previous is None or distance < previous[0]:
                offsets[offset] = (distance, forward == inverse)

    for (offset_y, offset_x), (distance, self_inverse) in offsets.items():
        first_color = 1 + n * max(0, distance - d)
        colors = range(first_color, usable + 1)
        for y in range(b):
            carry, target_y = divmod(y + offset_y, b)
            shift = (offset_x - carry * s) % a
            for x in range(a):
                source = y * a + x
                target = target_y * a + (x + shift) % a
                if self_inverse and source >= target:
                    continue
                source_base = source * k
                target_base = target * k
                clauses.extend(
                    [-(source_base + color), -(target_base + color)]
                    for color in colors
                )

    return nvars, clauses, var_map
