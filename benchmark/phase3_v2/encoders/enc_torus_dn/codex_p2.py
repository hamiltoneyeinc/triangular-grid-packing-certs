"""CNF encoding for periodic triangular-torus packing coloring."""

from __future__ import annotations

from collections import deque


_STEPS = ((1, 0), (-1, 0), (0, 1), (0, -1), (1, -1), (-1, 1))


def _shortest_period(a: int, s: int, b: int) -> int:
    shortest = a
    c2 = 1
    while c2 * b < shortest:
        y = c2 * b
        x = (c2 * s) % a
        # For y > 0, the norm is y plus the distance from x to [-y, 0].
        # Among representatives modulo a, x and x - a suffice.
        shortest = min(shortest, y + min(x, max(0, a - x - y)))
        c2 += 1
    return shortest


def _quotient_distances(a: int, s: int, b: int, radius: int) -> list[int]:
    """Find the distances from the origin up to radius."""
    distances = [-1] * (a * b)
    distances[0] = 0
    queue = deque([0])
    while queue:
        vertex = queue.popleft()
        next_distance = distances[vertex] + 1
        if next_distance > radius:
            break
        y, x = divmod(vertex, a)
        for dx, dy in _STEPS:
            wrap, ry = divmod(y + dy, b)
            rx = (x + dx - wrap * s) % a
            neighbor = ry * a + rx
            if distances[neighbor] == -1:
                distances[neighbor] = next_distance
                queue.append(neighbor)
    return distances


def generate_cnf(
    family: str, params: dict, k: int
) -> tuple[int, list[list[int]], dict]:
    if family != "torus_dn":
        raise ValueError(f"Unsupported family {family!r}")

    a, s, b = params["a"], params["s"], params["b"]
    d, n = params["d"], params["n"]
    if a <= 0 or b <= 0 or not 0 <= s < a or d < 1 or n < 1 or k < 0:
        raise ValueError("Invalid torus_dn parameters")
    if k == 0:
        return 0, [[]], {}

    size = a * b
    nvars = size * k
    var_map = {
        (x, y, color): (y * a + x) * k + color
        for y in range(b)
        for x in range(a)
        for color in range(1, k + 1)
    }

    usable = min(k, max(0, _shortest_period(a, s, b) - d) * n)
    if usable == 0:
        return nvars, [[]], var_map

    clauses = [
        [vertex * k + color for color in range(1, usable + 1)]
        for vertex in range(size)
    ]
    clauses.extend(
        [-(vertex * k + color)]
        for vertex in range(size)
        for color in range(usable + 1, k + 1)
    )

    # If color 1 is unused, rename a used color to 1. Its threshold can
    # only decrease. Then translate a vertex of color 1 to the origin.
    clauses.append([1])

    distances = _quotient_distances(a, s, b, d + (usable - 1) // n)
    pairwise_limit = usable
    if -1 not in distances:
        diameter = max(distances)
        pairwise_limit = min(usable, max(0, diameter - d) * n)

    for offset, distance in enumerate(distances):
        if distance <= 0:
            continue
        first_color = 1 + max(0, distance - d) * n
        if first_color > pairwise_limit:
            continue

        dy, dx = divmod(offset, a)
        wrap, inverse_y = divmod(-dy, b)
        inverse_x = (-dx - wrap * s) % a
        inverse = inverse_y * a + inverse_x
        if offset > inverse:
            continue

        self_inverse = offset == inverse
        colors = range(first_color, pairwise_limit + 1)
        for y in range(b):
            wrap, target_y = divmod(y + dy, b)
            shift = dx - wrap * s
            source_row = y * a
            target_row = target_y * a
            for x in range(a):
                source = (source_row + x) * k
                target = (target_row + (x + shift) % a) * k
                if self_inverse and source >= target:
                    continue
                clauses.extend(
                    [-(source + color), -(target + color)] for color in colors
                )

    # A prefix variable records whether this color has already appeared.
    # It enforces first-use order and, at the diameter, at most one use.
    for color in range(1, usable + 1):
        has_successor = color < usable and color % n != 0
        single_use = color > pairwise_limit
        if not (has_successor or single_use):
            continue

        if has_successor:
            clauses.append([-(color + 1)])
        seen = color
        for vertex in range(1, size):
            current = vertex * k + color
            if has_successor:
                clauses.append([-(current + 1), seen])
            if single_use:
                clauses.append([-current, -seen])
            if vertex + 1 < size:
                nvars += 1
                clauses.extend(([-seen, nvars], [-current, nvars],
                                [-nvars, seen, current]))
                seen = nvars

    return nvars, clauses, var_map
