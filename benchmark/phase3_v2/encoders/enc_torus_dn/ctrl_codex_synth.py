"""SAT encoding for periodic triangular-torus (d, n)-packing coloring."""

from __future__ import annotations

from collections import deque


_STEPS = ((1, 0), (-1, 0), (0, 1), (0, -1), (1, -1), (-1, 1))


def _shortest_period(a: int, s: int, b: int) -> int:
    shortest = a
    y, residue = b, s
    while y < shortest:
        # Negation handles negative heights. At positive height, the norm
        # is minimized among the x-residues by residue or residue - a.
        shortest = min(shortest, y + residue, max(y, a - residue))
        y += b
        residue = (residue + s) % a
    return shortest


def _origin_distances(a: int, s: int, b: int, radius: int) -> list[int]:
    distances = [-1] * (a * b)
    distances[0] = 0
    queue = deque([0])
    while queue:
        vertex = queue.popleft()
        distance = distances[vertex] + 1
        if distance > radius:
            break
        y, x = divmod(vertex, a)
        for dx, dy in _STEPS:
            carry, ry = divmod(y + dy, b)
            rx = (x + dx - carry * s) % a
            neighbor = ry * a + rx
            if distances[neighbor] == -1:
                distances[neighbor] = distance
                queue.append(neighbor)
    return distances


def _enough_capacity(
    size: int, d: int, n: int, usable: int, pairwise_limit: int
) -> bool:
    capacity = usable - pairwise_limit
    for start in range(0, pairwise_limit, n):
        radius, odd = divmod(d + start // n, 2)
        clique_size = 1 + 3 * radius * (radius + 1)
        if odd:
            # Unite three radius-r balls centered at a unit triangle.
            # Their union has diameter at most 2*r+1.
            clique_size += 3 * radius + 2

        # Projection is injective below the shortest period. Each translate
        # contains at most one vertex of the color, giving this capacity.
        block_size = min(n, pairwise_limit - start)
        capacity += block_size * (size // clique_size)
        if capacity >= size:
            return True
    return capacity >= size


def generate_cnf(
    family: str, params: dict, k: int
) -> tuple[int, list[list[int]], dict]:
    if family != "torus_dn":
        raise ValueError(f"Unsupported family {family!r}")
    a, s, b, d, n = (params[key] for key in ("a", "s", "b", "d", "n"))
    if not all(isinstance(value, int) for value in (a, s, b, d, n, k)):
        raise ValueError("All parameters and k must be integers")
    if a <= 0 or b <= 0 or not 0 <= s < a or d < 1 or n < 1 or k < 0:
        raise ValueError("Invalid torus_dn parameters")
    if k == 0:
        return 0, [[]], {}

    size = a * b
    nvars = size * k
    colors = range(1, k + 1)
    var_map = {
        (x, y, color): (y * a + x) * k + color
        for y in range(b)
        for x in range(a)
        for color in colors
    }

    shortest = _shortest_period(a, s, b)
    # Compacting used colors into an initial segment only lowers thresholds.
    usable = min(k, size, max(0, shortest - d) * n)
    if usable == 0 or not _enough_capacity(size, d, n, usable, usable):
        return nvars, [[]], var_map

    radius = d + (usable - 1) // n
    distances = _origin_distances(a, s, b, radius)
    pairwise_limit = usable
    if -1 not in distances:
        diameter = max(distances)
        pairwise_limit = min(usable, max(0, diameter - d) * n)
        if pairwise_limit < usable and not _enough_capacity(
            size, d, n, usable, pairwise_limit
        ):
            return nvars, [[]], var_map

    # Translate a vertex of color 1 to the origin.
    near_origin = [0 <= distance <= d for distance in distances]
    clauses = [[1]]
    clauses.extend([-color] for color in range(2, usable + 1))
    for vertex in range(1, size):
        base = vertex * k
        first_color = 1
        if near_origin[vertex]:
            clauses.append([-(base + 1)])
            first_color = 2
        clauses.append(list(range(base + first_color, base + usable + 1)))

    # A repeated color can donate a vertex to any absent usable color.
    for color in range(2, usable + 1):
        clauses.append(list(range(k + color, size * k + color, k)))

    orient_color_one = pairwise_limit > 0
    for offset in range(1, size):
        distance = distances[offset]
        first_color = 1 + max(0, distance - d) * n
        has_conflicts = distance > 0 and first_color <= pairwise_limit
        if not (has_conflicts or orient_color_one):
            continue

        dy, dx = divmod(offset, a)
        carry, inverse_y = divmod(-dy, b)
        inverse = inverse_y * a + (-dx - carry * s) % a
        if offset > inverse:
            continue

        self_inverse = offset == inverse
        if orient_color_one and not self_inverse and not near_origin[offset]:
            # Negation swaps these vertices and fixes the origin. Order one
            # pair of color-1 literals before ordering the other colors.
            clauses.append([-(offset * k + 1), inverse * k + 1])
            orient_color_one = False
        if not has_conflicts:
            continue

        for y in range(b):
            carry, target_y = divmod(y + dy, b)
            shift = dx - carry * s
            source_row = y * a
            target_row = target_y * a
            for x in range(a):
                source = source_row + x
                target = target_row + (x + shift) % a
                if source == 0 or target == 0 or (self_inverse and source >= target):
                    continue
                start = first_color
                if start == 1 and (near_origin[source] or near_origin[target]):
                    start = 2
                left, right = source * k, target * k
                clauses.extend(
                    [-(left + color), -(right + color)]
                    for color in range(start, pairwise_limit + 1)
                )

    # Color 1 already comes first. Order the remaining colors within each
    # equal-threshold block. All usable singleton colors are interchangeable.
    for color in range(2, usable + 1):
        single_use = color > pairwise_limit
        orders_next = color < usable and (color % n != 0 or single_use)
        if not (single_use or orders_next):
            continue

        seen = k + color
        if orders_next:
            clauses.append([-(seen + 1)])
        for vertex in range(2, size):
            current = vertex * k + color
            if orders_next:
                clauses.append([-(current + 1), seen])
            if single_use:
                clauses.append([-current, -seen])

            if vertex + 1 < size:
                nvars += 1
                # First-use order needs a supported prefix. AMO needs the
                # prefix to record every earlier use. Share it when both apply.
                if orders_next:
                    clauses.append([-nvars, seen, current])
                if single_use:
                    clauses.extend(([-seen, nvars], [-current, nvars]))
                seen = nvars

    return nvars, clauses, var_map
