from __future__ import annotations

from itertools import combinations


def generate_cnf(family: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    if family != "hex_pack":
        raise ValueError(f"Unsupported family {family!r}")
    rows, cols = params["rows"], params["cols"]
    if any(type(value) is not int or value < 1 for value in (rows, cols, k)):
        raise ValueError("rows, cols and k must be positive integers")

    n = rows * cols
    coordinates = [divmod(v, cols) for v in range(n)]
    edges = []
    for v, (r, c) in enumerate(coordinates):
        if c + 1 < cols:
            edges.append((v, v + 1))
        if r + 1 < rows and (r + c) % 2 == 0:
            edges.append((v, v + cols))

    adjacency = [set() for _ in range(n)]
    for u, v in edges:
        adjacency[u].add(v)
        adjacency[v].add(u)

    def variable(v, color):
        return v * k + color

    nvars = n * k
    var_map = {
        (r, c, color): variable(v, color)
        for v, (r, c) in enumerate(coordinates)
        for color in range(1, k + 1)
    }
    clauses = [
        [variable(v, color) for color in range(1, k + 1)]
        for v in range(n)
    ]

    def fresh_variable():
        nonlocal nvars
        nvars += 1
        return nvars

    def add_amo(vertices, color):
        literals = [variable(v, color) for v in vertices]
        if len(literals) < 6:
            clauses.extend([-a, -b] for a, b in combinations(literals, 2))
            return

        # A true literal sets its prefix flag and excludes earlier true literals.
        previous = fresh_variable()
        clauses.append([-literals[0], previous])
        for literal in literals[1:-1]:
            current = fresh_variable()
            clauses.extend(
                ([-literal, current], [-previous, current], [-literal, -previous])
            )
            previous = current
        clauses.append([-literals[-1], -previous])

    # Each BFS layer contains precisely the vertices at that finite distance.
    layers_by_vertex = []
    for source in range(n):
        seen = {source}
        layers = [[source]]
        for _ in range(min(k, n - 1)):
            frontier = []
            for v in layers[-1]:
                for u in adjacency[v]:
                    if u not in seen:
                        seen.add(u)
                        frontier.append(u)
            if not frontier:
                break
            layers.append(frontier)
        layers_by_vertex.append(layers)

    for u, v in edges:
        clauses.append([-variable(u, 1), -variable(v, 1)])
        if k >= 2:
            clauses.append([-variable(u, 2), -variable(v, 2)])

    # Distance-two pairs lie on the same side of the bipartition. Together
    # with the edges, they enforce color 2 AMO on each closed neighborhood.
    for v, layers in enumerate(layers_by_vertex):
        if k >= 2:
            if len(layers) > 2:
                clauses.extend(
                    [-variable(v, 2), -variable(u, 2)] for u in layers[2] if v < u
                )
            clauses.append([variable(u, 1) for layer in layers[:2] for u in layer])
        if k >= 3:
            clauses.append(
                [variable(v, 1)]
                + [variable(u, 2) for layer in layers[:3] for u in layer]
            )

    max_distance = max(len(layers) - 1 for layers in layers_by_vertex)
    components = []
    if k >= 3 and max_distance < k:
        # Every BFS exhausted its component before reaching the cutoff.
        assigned = set()
        for v, layers in enumerate(layers_by_vertex):
            if v in assigned:
                continue
            component = sorted(u for layer in layers for u in layer)
            assigned.update(component)
            if len(component) > 1:
                components.append(component)

    balls = [{v} for v in range(n)]
    radius = 0
    for color in range(3, k + 1):
        if max_distance < k and color >= max_distance:
            for component in components:
                add_amo(component, color)
            continue

        if color // 2 > radius:
            radius = color // 2
            for ball, layers in zip(balls, layers_by_vertex):
                if radius < len(layers):
                    ball.update(layers[radius])

        remaining = [
            {u for layer in layers[1 : color + 1] for u in layer if v < u}
            for v, layers in enumerate(layers_by_vertex)
        ]

        # A radius-r ball has diameter at most 2r. The union of two such
        # balls at adjacent centers has diameter at most 2r + 1.
        candidates = (balls[u] | balls[v] for u, v in edges) if color % 2 else balls
        groups = {tuple(sorted(ball)) for ball in candidates if len(ball) >= 6}
        for group in sorted(groups, key=lambda group: (-len(group), group)):
            members = set(group)
            covered = [(v, remaining[v] & members) for v in group]
            if sum(len(others) for _, others in covered) <= 3 * len(group) - 4:
                continue
            add_amo(group, color)
            for v, others in covered:
                remaining[v].difference_update(others)

        for v, others in enumerate(remaining):
            clauses.extend(
                [-variable(v, color), -variable(u, color)] for u in sorted(others)
            )

    seen_permutations = {tuple(range(n))}
    for flip_rows, flip_cols in ((True, False), (False, True), (True, True)):
        permutation = tuple(
            (rows - 1 - r if flip_rows else r) * cols
            + (cols - 1 - c if flip_cols else c)
            for r, c in coordinates
        )
        if permutation in seen_permutations:
            continue
        seen_permutations.add(permutation)
        if any(
            {permutation[u] for u in adjacency[v]} != adjacency[permutation[v]]
            for v in range(n)
        ):
            continue

        # Use the same color-major order for every verified symmetry.
        # Each swap needs only its earlier coordinate in the lex comparison.
        comparisons = [
            (variable(v, color), variable(u, color))
            for color in range(1, min(k, 2) + 1)
            for v, u in enumerate(permutation)
            if v < u
        ]
        guard = []
        for index, (left, right) in enumerate(comparisons, start=1):
            clauses.append(guard + [left, -right])
            if index < len(comparisons):
                equal_prefix = fresh_variable()
                clauses.append(guard + [-left, -right, equal_prefix])
                clauses.append(guard + [left, right, equal_prefix])
                guard = [-equal_prefix]

    return nvars, clauses, var_map
