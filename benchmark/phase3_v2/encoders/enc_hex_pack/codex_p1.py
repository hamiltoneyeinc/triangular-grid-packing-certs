from __future__ import annotations

from itertools import combinations, product


def _bfs_layers(adjacency: list[list[int]], source: int, limit: int) -> list[list[int]]:
    """Return the vertices at each distance from source, up to limit."""
    seen = {source}
    layers = [[source]]
    for _ in range(limit):
        next_layer = []
        for u in layers[-1]:
            for v in adjacency[u]:
                if v not in seen:
                    seen.add(v)
                    next_layer.append(v)
        if not next_layer:
            break
        layers.append(next_layer)
    return layers


def generate_cnf(family: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    if family != "hex_pack":
        raise ValueError(f"Unsupported family {family!r}")
    rows, cols = params["rows"], params["cols"]
    if min(rows, cols, k) < 1:
        raise ValueError("rows, cols, and k must be positive")

    size = rows * cols
    vertices = [divmod(u, cols) for u in range(size)]
    edges = []
    for u, (r, c) in enumerate(vertices):
        if c + 1 < cols:
            edges.append((u, u + 1))
        if r + 1 < rows and (r + c) % 2 == 0:
            edges.append((u, u + cols))

    adjacency = [[] for _ in vertices]
    for u, v in edges:
        adjacency[u].append(v)
        adjacency[v].append(u)

    def color_var(u: int, color: int) -> int:
        return u * k + color

    var_map = {
        (r, c, color): color_var(u, color)
        for u, (r, c) in enumerate(vertices)
        for color in range(1, k + 1)
    }
    nvars = size * k
    clauses = [
        [color_var(u, color) for color in range(1, k + 1)]
        for u in range(size)
    ]

    def fresh_var() -> int:
        nonlocal nvars
        nvars += 1
        return nvars

    def add_amo(literals: list[int]) -> None:
        count = len(literals)
        if count <= 5:
            clauses.extend([-x, -y] for x, y in combinations(literals, 2))
            return

        # A sequential AMO uses 3 * count - 4 clauses.
        prefix = fresh_var()
        clauses.append([-literals[0], prefix])
        for literal in literals[1:-1]:
            next_prefix = fresh_var()
            clauses.extend((
                [-literal, -prefix],
                [-literal, next_prefix],
                [-prefix, next_prefix],
            ))
            prefix = next_prefix
        clauses.append([-literals[-1], -prefix])

    clauses.extend([-color_var(u, 1), -color_var(v, 1)] for u, v in edges)
    if k == 1:
        return nvars, clauses, var_map

    for u, (r, c) in enumerate(vertices):
        neighbors = adjacency[u]

        # Every edge crosses the bipartition. Closed stars on one side
        # cover all edges, and open stars on both sides cover distance two.
        star = [color_var(v, 2) for v in neighbors]
        if (r + c) % 2 == 0:
            star.append(color_var(u, 2))
        add_amo(star)

        # Starting from a coloring, greedily extend color 1, then extend
        # color 2 among vertices outside color 1. Neither step undoes the first.
        one = color_var(u, 1)
        clauses.append([one] + [color_var(v, 1) for v in neighbors])
        if neighbors:
            clauses.append([one] + [
                color_var(v, 2)
                for layer in _bfs_layers(adjacency, u, 2)
                for v in layer
            ])

    if k >= 3:
        visited = set()
        for root in range(size):
            if root in visited:
                continue
            root_layers = _bfs_layers(adjacency, root, size - 1)
            component = sorted(v for layer in root_layers for v in layer)
            visited.update(component)
            if len(component) == 1:
                continue

            layers = {
                u: root_layers[:k + 1] if u == root else _bfs_layers(adjacency, u, k)
                for u in component
            }
            diameter = max(
                len(shells) - 1
                if sum(map(len, shells)) == len(component)
                else k + 1
                for shells in layers.values()
            )

            for color in range(3, k + 1):
                if color >= diameter:
                    add_amo([color_var(u, color) for u in component])
                    continue

                uncovered = {
                    u: {
                        v for layer in layers[u][1:color + 1]
                        for v in layer if u < v
                    }
                    for u in component
                }

                radius = color // 2
                balls = {
                    u: {v for layer in layers[u][:radius + 1] for v in layer}
                    for u in component
                }

                # Within a radius-r ball, distances are at most 2r.
                # The union of two such balls across an edge has diameter at most 2r+1.
                if color % 2 == 0:
                    candidates = balls.values()
                else:
                    candidates = (
                        balls[u] | balls[v]
                        for u in component for v in adjacency[u] if u < v
                    )

                for group in sorted(candidates, key=len, reverse=True):
                    count = len(group)
                    if count < 6:
                        break
                    covered = sum(len(uncovered[u] & group) for u in group)
                    if covered > 3 * count - 4:
                        add_amo([color_var(u, color) for u in sorted(group)])
                        for u in group:
                            uncovered[u].difference_update(group)

                clauses.extend(
                    [-color_var(u, color), -color_var(v, color)]
                    for u in component for v in sorted(uncovered[u])
                )

    neighbor_sets = [set(neighbors) for neighbors in adjacency]
    seen_permutations = {tuple(range(size))}
    axis_choices = (False, True) if rows == cols else (False,)
    for transpose, flip_rows, flip_cols in product(
        axis_choices, (False, True), (False, True)
    ):
        positions = ((c, r) if transpose else (r, c) for r, c in vertices)
        image = tuple(
            (rows - 1 - r if flip_rows else r) * cols
            + (cols - 1 - c if flip_cols else c)
            for r, c in positions
        )
        if image in seen_permutations:
            continue
        seen_permutations.add(image)
        if len(set(image)) != size or any(
            {image[v] for v in adjacency[u]} != neighbor_sets[image[u]]
            for u in range(size)
        ):
            continue

        # One lexicographic maximum over the orbit satisfies all these leaders.
        # For an involution, its first comparison already handles the reverse pair.
        involution = all(image[v] == u for u, v in enumerate(image))
        pairs = [
            (color_var(u, color), color_var(v, color))
            for color in (1, 2)
            for u, v in enumerate(image)
            if u != v and (not involution or u < v)
        ]
        guard = []
        for index, (x, y) in enumerate(pairs):
            clauses.append(guard + [x, -y])
            if index + 1 < len(pairs):
                equal_prefix = fresh_var()
                clauses.append(guard + [x, equal_prefix])
                clauses.append(guard + [-y, equal_prefix])
                guard = [-equal_prefix]

    return nvars, clauses, var_map
