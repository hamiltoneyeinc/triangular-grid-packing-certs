from itertools import combinations


def generate_cnf(
    family: str, params: dict, k: int
) -> tuple[int, list[list[int]], dict]:
    """Encode standard packing coloring of the cylindrical strip."""
    if family != "cyl_strip":
        raise ValueError(f"Unsupported family: {family!r}")

    m, n = params["rows"], params["cols"]
    if any(type(value) is not int for value in (m, n, k)):
        raise ValueError("rows, cols, and k must be integers")
    if m < 3 or n < 1 or k < 1:
        raise ValueError("Expected rows >= 3, cols >= 1, and k >= 1")

    var_map = {
        (r, c, t): (c * m + r) * k + t
        for c in range(n)
        for r in range(m)
        for t in range(1, k + 1)
    }
    nvars = m * n * k
    clauses: list[list[int]] = []

    def new_var() -> int:
        nonlocal nvars
        nvars += 1
        return nvars

    def prefix_amo(literals):
        """Enforce AMO and return flags for the nonempty proper prefixes."""
        prefixes = [new_var() for _ in range(len(literals) - 1)]
        for literal, prefix in zip(literals, prefixes):
            clauses.append([-literal, prefix])
        for previous, prefix in zip(prefixes, prefixes[1:]):
            clauses.append([-previous, prefix])
        for previous, literal in zip(prefixes, literals[1:]):
            clauses.append([-previous, -literal])
        return prefixes

    def at_most_one(literals):
        if len(literals) <= 5:
            for a, b in combinations(literals, 2):
                clauses.append([-a, -b])
        else:
            prefix_amo(literals)

    def separate_columns(occupied, width):
        """Forbid two occupied columns whose indices differ by less than width."""
        if width <= 5:
            for i, left in enumerate(occupied):
                for j in range(i + 1, min(len(occupied), i + width)):
                    clauses.append([-left, -occupied[j]])
            return

        # Place any short block first so every right-hand block is full.
        first_size = len(occupied) % width or width
        left = occupied[:first_size]
        at_most_one(left)
        for start in range(first_size, len(occupied), width):
            right = occupied[start:start + width]
            prefixes = prefix_amo(right)
            for i, literal in enumerate(left):
                # The gap to right[j] is len(left) + j - i.
                forbidden_count = width - len(left) + i
                if forbidden_count:
                    clauses.append([-literal, -prefixes[forbidden_count - 1]])
            left = right

    def lex_at_least(left, right):
        """Require the left Boolean sequence to be lexicographically at least right."""
        pairs = [(a, b) for a, b in zip(left, right) if a != b]
        guard = []
        for i, (a, b) in enumerate(pairs):
            clauses.append(guard + [a, -b])
            if i + 1 < len(pairs):
                equal = new_var()
                clauses.append(guard + [a, equal])
                clauses.append(guard + [-b, equal])
                guard = [-equal]

    half = m // 2
    diameter = half + n - 1

    for c in range(n):
        for r in range(m):
            base = var_map[r, c, 1]
            clauses.append(list(range(base, base + k)))

            # If a vertex has color above t and its radius-t ball lacks t,
            # changing that vertex to t improves the sum of colors.
            for t in range(1, min(2, k - 1) + 1):
                support = list(range(base, base + t - 1))
                for other_c in range(max(0, c - t), min(n, c + t + 1)):
                    radius = t - abs(other_c - c)
                    low = -min(radius, (m - 1) // 2)
                    high = min(radius, half)
                    for offset in range(low, high + 1):
                        support.append(var_map[(r + offset) % m, other_c, t])
                clauses.append(support)

    for t in range(1, k + 1):
        columns = [
            range(c * m * k + t, (c + 1) * m * k + t, k)
            for c in range(n)
        ]
        if t >= diameter:
            at_most_one([literal for column in columns for literal in column])
            continue

        full_gap = t - half
        if full_gap >= 0:
            for column in columns:
                at_most_one(column)
            if full_gap > 0:
                occupied = [new_var() for _ in columns]
                for column, flag in zip(columns, occupied):
                    for literal in column:
                        clauses.append([-literal, flag])
                separate_columns(occupied, full_gap + 1)
        else:
            # Positive offsets below half the cycle visit each pair once.
            for column in columns:
                for offset in range(1, t + 1):
                    for r in range(m):
                        clauses.append([-column[r], -column[(r + offset) % m]])

        for gap in range(max(1, full_gap + 1), min(n - 1, t) + 1):
            radius = t - gap
            for c in range(n - gap):
                left, right = columns[c], columns[c + gap]
                for r in range(m):
                    for offset in range(-radius, radius + 1):
                        clauses.append([-left[r], -right[(r + offset) % m]])

    # Color 1 dominates each end column in a minimum-sum coloring. If an end
    # column were empty of color 1, every row would need color 1 in its sole
    # inward neighbor, which is impossible for a cycle. For n = 1, domination
    # alone gives a color-1 vertex. The maximal prefix therefore starts with 1.
    clauses.append([var_map[0, 0, 1]])
    prefix_length = min(m, 8)
    first = [var_map[r, 0, 1] for r in range(prefix_length)]
    for c in ((0,) if n == 1 else (0, n - 1)):
        for shift in range(m):
            for direction in (1, -1):
                image = [
                    var_map[(shift + direction * r) % m, c, 1]
                    for r in range(prefix_length)
                ]
                lex_at_least(first, image)

    return nvars, clauses, var_map
