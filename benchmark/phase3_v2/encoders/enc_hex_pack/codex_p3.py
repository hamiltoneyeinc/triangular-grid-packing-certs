from bisect import bisect_left
from itertools import combinations


def generate_cnf(family: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    """Encode packing coloring on a finite brick-wall honeycomb graph."""
    if family != "hex_pack":
        raise ValueError("Expected family 'hex_pack'")
    rows, cols = params["rows"], params["cols"]
    if any(type(value) is not int or value < 1 for value in (rows, cols, k)):
        raise ValueError("rows, cols, and k must be positive integers")

    size = rows * cols
    nvars = size * k
    clauses = []

    def variable(vertex, color):
        return vertex * k + color

    def fresh_variable():
        nonlocal nvars
        nvars += 1
        return nvars

    var_map = {
        (r, c, color): variable(r * cols + c, color)
        for r in range(rows)
        for c in range(cols)
        for color in range(1, k + 1)
    }

    edges = []
    for r in range(rows):
        for c in range(cols):
            u = r * cols + c
            if c + 1 < cols:
                edges.append((u, u + 1))
            if r + 1 < rows and (r + c) % 2 == 0:
                edges.append((u, u + cols))

    adjacency = [set() for _ in range(size)]
    for u, v in edges:
        adjacency[u].add(v)
        adjacency[v].add(u)
        clauses.append([-variable(u, 1), -variable(v, 1)])

    # One parity class can use color 1 and the smaller class can use distinct
    # colors. A single column consists of isolated vertices and disjoint edges.
    active = min(k, size // 2 + 1)
    if cols == 1:
        active = min(active, 2)

    for u in range(size):
        clauses.append([variable(u, color) for color in range(1, active + 1)])
        for color in range(active + 1, k + 1):
            clauses.append([-variable(u, color)])
        if active > 1:
            # Recoloring any vertex with no nearby 1 can saturate color 1.
            clauses.append(
                [variable(u, 1)] + [variable(v, 1) for v in sorted(adjacency[u])]
            )

    def encode_cliques(color, cliques):
        representatives = {}
        exclusions = set()

        def exclude(left, right):
            pair = (min(left, right), max(left, right))
            if pair not in exclusions:
                exclusions.add(pair)
                clauses.append([-pair[0], -pair[1]])

        def split(vertices):
            # Split at an aligned vertex-ID boundary so overlapping cliques
            # can reuse the same subsets.
            bit = 1 << ((vertices[0] ^ vertices[-1]).bit_length() - 1)
            middle = bisect_left(vertices, vertices[-1] & -bit)
            return represent(vertices[:middle]), represent(vertices[middle:])

        def represent(vertices):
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

        for vertices in dict.fromkeys(tuple(sorted(clique)) for clique in cliques):
            if len(vertices) <= 5:
                for u, v in combinations(vertices, 2):
                    exclude(variable(u, color), variable(v, color))
            else:
                exclude(*split(vertices))

    if active >= 2:
        radius_limit = max(active // 2, 2 if active >= 3 else 1)
        layers = []
        for u in range(size):
            frontier = {u}
            seen = {u}
            levels = [frontier]
            for _ in range(radius_limit):
                frontier = {w for v in frontier for w in adjacency[v]} - seen
                if not frontier:
                    break
                levels.append(frontier)
                seen.update(frontier)
            layers.append(levels)

            if active >= 3:
                # After saturating 1, recolor a vertex to 2 whenever it has
                # neither color and its distance-two ball contains no 2.
                nearby = sorted(w for level in levels[:3] for w in level)
                clauses.append([variable(u, 1)] + [variable(w, 2) for w in nearby])

        balls = [{u} for u in range(size)]
        for color in range(2, active + 1):
            radius = color // 2
            if color % 2 == 0:
                for ball, levels in zip(balls, layers):
                    if radius < len(levels):
                        ball.update(levels[radius])
                # Even thresholds use vertex-centered balls. For color 2
                # each ball contains the center and its opposite-parity neighbors.
                encode_cliques(color, balls)
            else:
                # Odd thresholds use the two balls around a central edge.
                # A vertex-centered midpoint also fits in an incident edge's union.
                encode_cliques(color, (balls[u] | balls[v] for u, v in edges))

    used_permutations = {tuple(range(size))}
    for flip_rows, flip_cols in ((True, False), (False, True), (True, True)):
        permutation = tuple(
            (rows - 1 - r if flip_rows else r) * cols
            + (cols - 1 - c if flip_cols else c)
            for r in range(rows)
            for c in range(cols)
        )
        if permutation in used_permutations:
            continue
        # Each candidate is a bijection, so mapping every edge to an edge
        # suffices to establish exact adjacency preservation.
        if any(permutation[v] not in adjacency[permutation[u]] for u, v in edges):
            continue
        used_permutations.add(permutation)

        # These permutations are involutions. Each swapped pair first
        # appears at its smaller endpoint in the color-major ordering.
        swaps = [(u, v) for u, v in enumerate(permutation) if u < v]
        remaining = active * len(swaps)
        guard = []
        for color in range(1, active + 1):
            for u, v in swaps:
                left, right = variable(u, color), variable(v, color)
                clauses.append(guard + [left, -right])
                remaining -= 1
                if remaining:
                    equal_prefix = fresh_variable()
                    clauses.append(guard + [left, right, equal_prefix])
                    clauses.append(guard + [-left, -right, equal_prefix])
                    guard = [-equal_prefix]

    return nvars, clauses, var_map
