from __future__ import annotations

from bisect import bisect_left
from itertools import chain, combinations, product


def _bfs_layers(
    adjacency: list[list[int]], source: int, limit: int
) -> list[list[int]]:
    layers = [[source]]
    seen = {source}
    for _ in range(limit):
        frontier = []
        for u in layers[-1]:
            for v in adjacency[u]:
                if v not in seen:
                    seen.add(v)
                    frontier.append(v)
        if not frontier:
            break
        layers.append(frontier)
    return layers


def generate_cnf(family: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    """Encode standard packing coloring on a finite brick-wall honeycomb."""
    if family != "hex_pack":
        raise ValueError(f"Unsupported family {family!r}")
    rows, cols = params["rows"], params["cols"]
    if any(type(value) is not int or value < 1 for value in (rows, cols, k)):
        raise ValueError("rows, cols, and k must be positive integers")

    size = rows * cols
    coordinates = [divmod(u, cols) for u in range(size)]
    edges = []
    for u, (r, c) in enumerate(coordinates):
        if c + 1 < cols:
            edges.append((u, u + 1))
        if r + 1 < rows and (r + c) % 2 == 0:
            edges.append((u, u + cols))

    adjacency = [[] for _ in coordinates]
    for u, v in edges:
        adjacency[u].append(v)
        adjacency[v].append(u)

    def variable(u: int, color: int) -> int:
        return u * k + color

    nvars = size * k

    def fresh_variable() -> int:
        nonlocal nvars
        nvars += 1
        return nvars

    var_map = {
        (r, c, color): variable(u, color)
        for u, (r, c) in enumerate(coordinates)
        for color in range(1, k + 1)
    }

    # The larger parity class can use color 1 and the smaller class can use
    # distinct colors. A single column is a matching plus isolated vertices.
    active = min(k, size // 2 + 1)
    if cols == 1:
        active = min(active, 2)

    # Every vertex has a true color in the active prefix. Its minimum true
    # color is therefore independent of the values of higher color variables.
    clauses = [[variable(u, color) for color in range(1, active + 1)]
               for u in range(size)]
    clauses.extend([-variable(u, 1), -variable(v, 1)] for u, v in edges)
    if active == 1:
        return nvars, clauses, var_map

    for u, (r, c) in enumerate(coordinates):
        neighbors = adjacency[u]

        # Open stars cover distance two. Closing stars on one parity class
        # covers every edge once.
        star = neighbors + [u] if (r + c) % 2 == 0 else neighbors
        clauses.extend(
            [-variable(v, 2), -variable(w, 2)]
            for v, w in combinations(star, 2)
        )

        # Greedily recoloring vertices to 1 makes color 1 maximal.
        clauses.append([variable(u, 1)] + [variable(v, 1) for v in neighbors])

    def encode_cliques(
        color: int, groups: list[tuple[tuple[int, ...], tuple[int, ...]]]
    ) -> None:
        representatives: dict[tuple[int, ...], int] = {}
        exclusions: set[tuple[int, int]] = set()

        def exclude(left: int, right: int) -> None:
            pair = (min(left, right), max(left, right))
            if pair not in exclusions:
                exclusions.add(pair)
                clauses.append([-pair[0], -pair[1]])

        def split(vertices: tuple[int, ...]) -> tuple[int, int]:
            # Aligned splits let overlapping cliques reuse subtrees.
            bit = 1 << ((vertices[0] ^ vertices[-1]).bit_length() - 1)
            middle = bisect_left(vertices, vertices[-1] & -bit)
            return represent(vertices[:middle]), represent(vertices[middle:])

        def represent(vertices: tuple[int, ...]) -> int:
            if len(vertices) == 1:
                return variable(vertices[0], color)
            indicator = representatives.get(vertices)
            if indicator is None:
                left, right = split(vertices)
                exclude(left, right)
                indicator = fresh_variable()
                clauses.extend(([-left, indicator], [-right, indicator]))
                representatives[vertices] = indicator
            return indicator

        for left, right in groups:
            if len(left) + len(right) <= 5:
                for u, v in combinations(left + right, 2):
                    exclude(variable(u, color), variable(v, color))
            elif left and right:
                exclude(represent(left), represent(right))
            else:
                exclude(*split(left or right))

    if active >= 3:
        layers = [
            _bfs_layers(adjacency, u, max(2, active // 2))
            for u in range(size)
        ]
        for u, levels in enumerate(layers):
            # With color 1 fixed, greedily extend color 2 on the other vertices.
            clauses.append(
                [variable(u, 1)]
                + [variable(v, 2) for level in levels[:3] for v in level]
            )

        balls_by_parity = [[(u,) for u in range(size)], [()] * size]
        current_radius = 0
        whole_graph_clique = False
        all_vertices = tuple(range(size))

        for color in range(3, active + 1):
            if not whole_graph_clique:
                radius = color // 2
                outer = balls_by_parity[radius % 2]
                if radius > current_radius:
                    for u, levels in enumerate(layers):
                        if radius < len(levels):
                            outer[u] = tuple(sorted(chain(outer[u], levels[radius])))
                    current_radius = radius

                # A shortest-path midpoint gives a vertex ball for an even
                # threshold or two balls around an edge for an odd threshold.
                # Across an edge, each parity half of the union comes from
                # the center whose radius has that distance parity.
                if color % 2:
                    groups = [(outer[u], outer[v]) for u, v in edges]
                else:
                    groups = list(zip(outer, balls_by_parity[1 - radius % 2]))

                whole_graph_clique = any(
                    len(left) + len(right) == size for left, right in groups
                )

            if whole_graph_clique:
                groups = [(all_vertices, ())]
            encode_cliques(color, groups)

    neighbor_sets = [set(neighbors) for neighbors in adjacency]
    seen_permutations = {tuple(range(size))}
    transpose_choices = (False, True) if rows == cols else (False,)
    for transpose, flip_rows, flip_cols in product(
        transpose_choices, (False, True), (False, True)
    ):
        positions = ((c, r) if transpose else (r, c) for r, c in coordinates)
        image = tuple(
            (rows - 1 - r if flip_rows else r) * cols
            + (cols - 1 - c if flip_cols else c)
            for r, c in positions
        )
        if image in seen_permutations:
            continue
        seen_permutations.add(image)
        if len(set(image)) != size or any(
            {image[v] for v in neighbors} != neighbor_sets[image[u]]
            for u, neighbors in enumerate(adjacency)
        ):
            continue

        # A common color-major order admits an orbit maximum for all leaders.
        # For an involution, the earlier endpoint detects each swap's first tie break.
        involution = all(image[v] == u for u, v in enumerate(image))
        comparisons = [
            (variable(u, color), variable(v, color))
            for color in (1, 2)
            for u, v in enumerate(image)
            if u != v and (not involution or u < v)
        ]
        guard = []
        for index, (left, right) in enumerate(comparisons):
            clauses.append(guard + [left, -right])
            if index + 1 < len(comparisons):
                prefix = fresh_variable()
                clauses.extend((guard + [left, prefix], guard + [-right, prefix]))
                guard = [-prefix]

    return nvars, clauses, var_map
