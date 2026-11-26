from __future__ import annotations

from collections import deque


_STEPS = ((1, 0), (-1, 0), (0, 1), (0, -1), (1, -1), (-1, 1))


def _shortest_lattice_length(a: int, s: int, b: int) -> int:
    shortest = a
    y, residue = b, s
    while y < shortest:
        # At height y, lattice x-coordinates are congruent to residue mod a.
        # The norm is monotone away from zero on each side of the x-axis
        # coordinate, so only residue and residue - a can improve the bound.
        shortest = min(shortest, y + residue, max(y, a - residue))
        y += b
        residue = (residue + s) % a
    return shortest


def _origin_distances(a: int, s: int, b: int, limit: int) -> list[int]:
    distances = [-1] * (a * b)
    distances[0] = 0
    queue = deque([0])
    while queue:
        vertex = queue.popleft()
        next_distance = distances[vertex] + 1
        if next_distance > limit:
            break
        y, x = divmod(vertex, a)
        for dx, dy in _STEPS:
            q, ry = divmod(y + dy, b)
            rx = (x + dx - q * s) % a
            neighbor = ry * a + rx
            if distances[neighbor] == -1:
                distances[neighbor] = next_distance
                queue.append(neighbor)
    return distances


def generate_cnf(family: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    if family != "torus_dn":
        raise ValueError(f"Unsupported family {family!r}")
    a, s, b, d, n = (params[key] for key in ("a", "s", "b", "d", "n"))
    if a <= 0 or b <= 0 or not 0 <= s < a or d < 1 or n < 1 or k < 0:
        raise ValueError("Invalid torus parameters or color count")

    size = a * b
    nvars = size * k
    var_map = {
        (x, y, color): (y * a + x) * k + color
        for y in range(b)
        for x in range(a)
        for color in range(1, k + 1)
    }

    shortest = _shortest_lattice_length(a, s, b)
    usable = min(k, max(0, (shortest - d) * n))
    if usable == 0:
        return nvars, [[]], var_map

    # If color 1 is unused, recolor one vertex with it. Translate an
    # occurrence of color 1 to the origin and keep only that color there.
    clauses = [[1]]
    clauses.extend([-color] for color in range(2, k + 1))
    for vertex in range(1, size):
        base = vertex * k
        clauses.append(list(range(base + 1, base + usable + 1)))
        clauses.extend([-(base + color)] for color in range(usable + 1, k + 1))

    limit = d + (usable - 1) // n
    distances = _origin_distances(a, s, b, limit)
    for offset in range(1, size):
        distance = distances[offset]
        if distance == -1:
            continue
        oy, ox = divmod(offset, a)
        q, iy = divmod(-oy, b)
        inverse = iy * a + (-ox - q * s) % a
        if offset > inverse:
            continue
        self_inverse = offset == inverse
        first_color = 1 + max(0, distance - d) * n
        conflicting_colors = range(first_color, usable + 1)

        for y in range(b):
            q, ry = divmod(y + oy, b)
            shift = (ox - q * s) % a
            source_row = y * a
            target_row = ry * a
            for x in range(a):
                source = source_row + x
                target = target_row + (x + shift) % a
                if self_inverse and source > target:
                    continue
                left, right = source * k, target * k
                clauses.extend(
                    [-(left + color), -(right + color)]
                    for color in conflicting_colors
                )

    # Within a threshold block, require color c + 1 to have an earlier
    # occurrence of c. Color 1 already occurs at the origin. A true prefix
    # variable must be supported by an earlier occurrence of its color.
    for color in range(2, usable):
        if color % n == 0:
            continue
        prefix = k + color
        clauses.append([-(prefix + 1)])
        for vertex in range(2, size):
            base = vertex * k
            clauses.append([-(base + color + 1), prefix])
            if vertex + 1 < size:
                nvars += 1
                clauses.append([-nvars, prefix, base + color])
                prefix = nvars

    return nvars, clauses, var_map
