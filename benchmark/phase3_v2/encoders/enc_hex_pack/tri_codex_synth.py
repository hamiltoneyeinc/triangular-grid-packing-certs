"""SAT encoder for packing coloring of finite brick-wall honeycomb graphs."""

from __future__ import annotations

from itertools import chain, combinations, islice, product


def _bfs_layers(adjacency, source, limit):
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
    return layers, len(seen)


def _automorphisms(rows, cols, vertices, adjacency):
    neighbors = [set(star) for star in adjacency]
    size = len(vertices)
    seen = {tuple(range(size))}
    transposes = (False, True) if rows == cols else (False,)

    for transpose, flip_rows, flip_cols in product(
        transposes, (False, True), (False, True)
    ):
        coordinates = ((c, r) if transpose else (r, c) for r, c in vertices)
        image = tuple(
            (rows - 1 - r if flip_rows else r) * cols
            + (cols - 1 - c if flip_cols else c)
            for r, c in coordinates
        )
        if image in seen:
            continue
        seen.add(image)
        if len(set(image)) == size and all(
            {image[v] for v in adjacency[u]} == neighbors[image[u]]
            for u in range(size)
        ):
            yield image


def _cover_cliques(candidates, uncovered):
    """Yield profitable cliques and remove their pairs from the residual graph."""
    groups = dict.fromkeys(group for group in candidates if len(group) >= 6)
    for group in sorted(groups, key=len, reverse=True):
        while len(group) >= 6:
            degrees = [(u, len(uncovered[u] & group)) for u in group]
            core = frozenset(u for u, degree in degrees if degree > 3)
            if len(core) < len(group):
                # Dropping such a vertex costs at most three covered pairs.
                group = core
                continue

            covered = sum(degree for _, degree in degrees) // 2
            if covered > 3 * len(group) - 5:
                for u in group:
                    uncovered[u].difference_update(group)
                yield sorted(group)
            break


def generate_cnf(family: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    if family != "hex_pack":
        raise ValueError(f"Unsupported family {family!r}")
    rows, cols = params["rows"], params["cols"]
    if min(rows, cols, k) < 1:
        raise ValueError("rows, cols, and k must be positive")

    size = rows * cols
    vertices = [divmod(u, cols) for u in range(size)]
    adjacency = [[] for _ in vertices]
    edges = []
    faces = []
    for u, (r, c) in enumerate(vertices):
        if c + 1 < cols:
            edges.append((u, u + 1))
        if r + 1 < rows and (r + c) % 2 == 0:
            edges.append((u, u + cols))
            if c + 2 < cols:
                faces.append((u, u + 1, u + 2, u + cols + 2, u + cols + 1, u + cols))
    for u, v in edges:
        adjacency[u].append(v)
        adjacency[v].append(u)

    def x(u, color):
        return u * k + color

    var_map = {
        (r, c, color): x(u, color)
        for u, (r, c) in enumerate(vertices)
        for color in range(1, k + 1)
    }
    nvars = size * k
    clauses = [[-x(u, 1), -x(v, 1)] for u, v in edges]
    if k == 1:
        clauses.extend([x(u, 1)] for u in range(size))
        return nvars, clauses, var_map

    def fresh_var():
        nonlocal nvars
        nvars += 1
        return nvars

    def add_amo(literals):
        if len(literals) <= 5:
            clauses.extend([-a, -b] for a, b in combinations(literals, 2))
            return

        # Sequential AMO with 3m - 5 clauses and m - 2 auxiliary variables.
        prefix = literals[0]
        for literal in literals[1:-1]:
            next_prefix = fresh_var()
            clauses.extend((
                [-literal, -prefix],
                [-literal, next_prefix],
                [-prefix, next_prefix],
            ))
            prefix = next_prefix
        clauses.append([-literals[-1], -prefix])

    # low[u][t - 1] represents the event that u has a color at most t.
    prefix_limit = min(k - 1, 3)
    low = []
    for u, (r, c) in enumerate(vertices):
        thresholds = [x(u, 1)]
        for color in range(2, prefix_limit + 1):
            previous = thresholds[-1]
            literal = x(u, color)
            current = fresh_var()
            clauses.extend((
                [-previous, current],
                [-literal, current],
                [-current, previous, literal],
                [-previous, -literal],
            ))
            thresholds.append(current)
        low.append(thresholds)

        tail = [thresholds[-1]] + [x(u, t) for t in range(prefix_limit + 1, k + 1)]
        clauses.append(tail)
        add_amo(tail)

        # Open stars cover distance two. Closing stars on one side covers all edges.
        star = [x(v, 2) for v in adjacency[u]]
        if (r + c) % 2 == 0:
            star.append(x(u, 2))
        add_amo(star)

    limit = min(size - 1, k if k >= 3 else 1)
    layers, reached = zip(*(_bfs_layers(adjacency, u, limit) for u in range(size)))

    # With at least two columns, each row is connected to the next row.
    # With one column, the vertical edges form consecutive pairs.
    components = (
        [range(size)] if cols > 1
        else [range(u, min(u + 2, size)) for u in range(0, size, 2)]
    )
    if k >= 3:
        for component in components:
            count = len(component)
            if count == 1:
                continue
            diameter = max(
                len(layers[u]) - 1 if reached[u] == count else k + 1
                for u in component
            )
            for color in range(3, k + 1):
                if color >= diameter:
                    add_amo([x(u, color) for u in component])
                    continue

                uncovered = {
                    u: set(chain.from_iterable(layers[u][1:color + 1]))
                    for u in component
                }
                radius = color // 2
                balls = {
                    u: frozenset(chain.from_iterable(layers[u][:radius + 1]))
                    for u in component
                }
                if color % 2 == 0:
                    # Two vertices in a ball are at distance at most 2 * radius.
                    candidates = balls.values()
                else:
                    # Edge-centered and face-centered groups have diameter
                    # at most 2 * radius + 1. Faces occur in the connected case.
                    candidates = [
                        balls[u] | balls[v]
                        for u in component for v in adjacency[u] if u < v
                    ]
                    if faces:
                        inner = {
                            u: frozenset(chain.from_iterable(layers[u][:radius]))
                            for u in component
                        }
                        candidates.extend(
                            frozenset().union(*(inner[u] for u in face))
                            for face in faces
                        )

                for clique in _cover_cliques(candidates, uncovered):
                    add_amo([x(u, color) for u in clique])
                clauses.extend(
                    [-x(u, color), -x(v, color)]
                    for u in component for v in sorted(uncovered[u]) if u < v
                )

    # A violation would permit recoloring u to t and decreasing the color sum.
    for u in range(size):
        for t in range(1, min(k - 1, 7) + 1):
            prefix = min(t, prefix_limit)
            clause = [low[u][prefix - 1]]
            clause.extend(x(u, color) for color in range(prefix + 1, t + 1))
            clause.extend(x(v, t) for v in chain.from_iterable(layers[u][1:t + 1]))
            clauses.append(clause)

    if k >= 3:
        # A color-1 center leaves each neighbor with a different color above 1.
        for u, star in enumerate(adjacency):
            center = -x(u, 1)
            clauses.extend(
                [center, -low[v][1], -low[w][1]] for v, w in combinations(star, 2)
            )
            if len(star) == 3:
                clauses.append(
                    [center] if k == 3 else [center] + [-low[v][2] for v in star]
                )

        # Three color-1 vertices must alternate around a face, leaving room
        # for only one color-2 vertex. With fewer color-1 vertices, color 2
        # can occur at most twice. The entire face holds at most one color 3.
        for face in faces:
            clauses.extend(
                [-low[v][1] for v in subset] for subset in combinations(face, 5)
            )
            clauses.append([] if k == 3 else [-low[v][2] for v in face])

    order = sorted(
        range(size),
        key=lambda u: (
            (2 * vertices[u][0] - rows + 1) ** 2
            + (2 * vertices[u][1] - cols + 1) ** 2,
            u,
        ),
    )
    rank = {u: i for i, u in enumerate(order)}
    for image in _automorphisms(rows, cols, vertices, adjacency):
        involution = all(image[image[u]] == u for u in range(size))
        # For an involution, the reverse of a comparison occurs later in
        # the shared order and cannot be the first difference.
        comparisons = (
            (x(u, t), x(image[u], t))
            for u in order
            if image[u] != u and (not involution or rank[u] < rank[image[u]])
            for t in (1, 2)
        )
        pairs = list(islice(comparisons, 64))
        guard = []
        for i, (a, b) in enumerate(pairs):
            clauses.append(guard + [a, -b])
            if i + 1 < len(pairs):
                # An active comparison forces the next guard on a tie.
                next_guard = fresh_var()
                clauses.append(guard + [a, next_guard])
                clauses.append(guard + [-b, next_guard])
                guard = [-next_guard]

    return nvars, clauses, var_map
