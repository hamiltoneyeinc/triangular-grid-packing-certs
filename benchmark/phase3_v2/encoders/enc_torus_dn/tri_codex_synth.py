from __future__ import annotations

from bisect import bisect_right
from collections import deque


_STEPS = ((1, 0), (-1, 0), (0, 1), (0, -1), (1, -1), (-1, 1))

# These matrices permute the six unit steps of the triangular lattice.
_ISOMETRIES = (
    (1, 0, 0, 1), (1, 1, -1, 0), (0, 1, -1, -1),
    (-1, 0, 0, -1), (-1, -1, 1, 0), (0, -1, 1, 1),
    (0, 1, 1, 0), (1, 1, 0, -1), (1, 0, -1, -1),
    (0, -1, -1, 0), (-1, -1, 0, 1), (-1, 0, 1, 1),
)

try:
    _popcount = int.bit_count
except AttributeError:
    def _popcount(value):
        return bin(value).count("1")


def _vertex(x, y, a, s, b):
    q, ry = divmod(y, b)
    return ry * a + (x - q * s) % a


def _shortest_lattice_vector(a, s, b):
    best = a
    period = 2 * a
    multiple = 1
    # Negation handles negative vertical components. For fixed y > 0,
    # minimize |2*x + y| over x congruent to multiple*s modulo a.
    while multiple * b < best:
        y = multiple * b
        residue = (2 * multiple * s + y) % period
        centered = min(residue, period - residue)
        best = min(best, max(y, (y + centered) // 2))
        multiple += 1
    return best


def _distances(a, s, b):
    # The six steps induce the triangular norm. Quotient paths lift to
    # lattice paths, so a single BFS gives every distance from the origin.
    dist = [-1] * (a * b)
    dist[0] = 0
    queue = deque([0])
    while queue:
        u = queue.popleft()
        y, x = divmod(u, a)
        for dx, dy in _STEPS:
            v = _vertex(x + dx, y + dy, a, s, b)
            if dist[v] == -1:
                dist[v] = dist[u] + 1
                queue.append(v)
    return dist


def _tighten_bound(vertices, upper, threshold, dist, a, s, b):
    """Find a capped compatibility clique number with a bounded search."""
    coords = [divmod(v, a) for v in vertices]
    adjacency = [0] * len(coords)
    for i, (y, x) in enumerate(coords):
        for j in range(i):
            other_y, other_x = coords[j]
            offset = _vertex(x - other_x, y - other_y, a, s, b)
            if dist[offset] > threshold:
                adjacency[i] |= 1 << j
                adjacency[j] |= 1 << i

    target = upper - 1
    best = 0
    budget = 15_000

    def expand(candidates, size):
        nonlocal best, budget
        budget -= 1
        # Each greedy independent set is one color. The color numbers
        # bound the clique size in each prefix of the resulting order.
        uncolored = candidates
        order = []
        color = 0
        while uncolored:
            color += 1
            available = uncolored
            while available:
                bit = available & -available
                v = bit.bit_length() - 1
                order.append((bit, v, color))
                uncolored ^= bit
                available &= ~(adjacency[v] | bit)

        for bit, v, bound in reversed(order):
            if budget == 0 or best >= target or size + bound <= best:
                return
            candidates ^= bit
            best = max(best, size + 1)
            neighbors = candidates & adjacency[v]
            if neighbors and best < target:
                expand(neighbors, size + 1)

    expand((1 << len(coords)) - 1, 0)
    # A maximum packing can be translated to contain the origin. Its
    # other vertices form a clique in this compatibility graph.
    return min(upper, best + 1) if budget else upper


class _CNF:
    def __init__(self, nvars):
        self.nvars = nvars
        self.clauses = []

    def fresh(self):
        self.nvars += 1
        return self.nvars

    def at_most(self, lits, bound):
        size = len(lits)
        if bound >= size:
            return
        if bound == 0:
            self.clauses.extend([-lit] for lit in lits)
            return
        if bound == size - 1:
            self.clauses.append([-lit for lit in lits])
            return
        if bound == 1 and size <= 5:
            for i, lit in enumerate(lits):
                self.clauses.extend([-lit, -lits[j]] for j in range(i))
            return

        # Forward sequential count, truncated at the bound. Each row
        # records the counts that can be forced by the processed prefix.
        previous = [self.fresh()]
        self.clauses.append([-lits[0], previous[0]])
        for i in range(1, size - 1):
            lit = lits[i]
            width = min(i + 1, bound)
            row = list(range(self.nvars + 1, self.nvars + width + 1))
            self.nvars += width
            self.clauses.append([-lit, row[0]])
            self.clauses.extend([-p, q] for p, q in zip(previous, row))
            self.clauses.extend(
                [-lit, -previous[j - 1], row[j]] for j in range(1, width)
            )
            if len(previous) == bound:
                self.clauses.append([-lit, -previous[-1]])
            previous = row
        self.clauses.append([-lits[-1], -previous[-1]])


def _break_point_symmetry(cnf, a, s, b, k, order, groups, blocked):
    if len(groups) < 2:
        return

    permutations = set()
    for p, q, r, w in _ISOMETRIES:
        # These unimodular maps preserve the HNF lattice exactly when
        # both basis images reduce to zero. Inclusion then has index one.
        if _vertex(p * a, r * a, a, s, b):
            continue
        if _vertex(p * s + q * b, r * s + w * b, a, s, b):
            continue
        permutations.add(tuple(
            _vertex(p * x + q * y, r * x + w * y, a, s, b)
            for y in range(b) for x in range(a)
        ))

    at_least_group = {}
    for u in order:
        if len(permutations) <= 1:
            break
        others = sorted({perm[u] for perm in permutations} - {u})
        if not others:
            continue

        # Put a greatest group in this orbit at u, then stabilize u.
        # Subsequent maps preserve each earlier orbit and its selected vertex.
        permutations = {perm for perm in permutations if perm[u] == u}
        for v in others:
            levels = at_least_group.get(v)
            if levels is None:
                levels = [cnf.fresh() for _ in range(len(groups) - 1)]
                at_least_group[v] = levels
                for i, colors in enumerate(groups[1:]):
                    cnf.clauses.extend(
                        [-(v * k + c), levels[i]]
                        for c in colors if v not in blocked[c]
                    )
                    if i:
                        cnf.clauses.append([-levels[i], levels[i - 1]])

            for i, colors in enumerate(groups[:-1]):
                cnf.clauses.extend(
                    [-(u * k + c), -levels[i]]
                    for c in colors if u not in blocked[c]
                )


def _edges(a, s, b, moves):
    for dx, dy, self_inverse in moves:
        for y in range(b):
            carry, target_y = divmod(y + dy, b)
            shift = (dx - carry * s) % a
            source_row, target_row = y * a, target_y * a
            for x in range(a):
                u = source_row + x
                v = target_row + (x + shift) % a
                if not self_inverse or u < v:
                    yield u, v


def _mask_edges(masks):
    for u, mask in enumerate(masks):
        remaining = mask >> (u + 1)
        while remaining:
            bit = remaining & -remaining
            yield u, u + bit.bit_length()
            remaining ^= bit


def _conflict_cover(a, s, b, threshold, moves):
    """Cover the conflict graph with translated cliques and residual edges."""
    count = a * b
    edges = _edges(a, s, b, moves)
    if threshold < 3 or count * len(moves) <= 2_000 or count > 4_096:
        return [], edges

    uncovered = [0] * count
    for u, v in edges:
        uncovered[u] |= 1 << v
        uncovered[v] |= 1 << u

    lo, hi = -(threshold // 2), (threshold + 1) // 2
    clique = [
        _vertex(x, y, a, s, b)
        for x in range(lo, hi + 1)
        for y in range(max(lo, lo - x), min(hi, hi - x) + 1)
    ]
    # Extend the diameter-threshold shape using actual quotient edges.
    common = uncovered[0]
    for v in clique:
        common &= uncovered[v]
    while common:
        v = (common & -common).bit_length() - 1
        clique.append(v)
        common &= uncovered[v]

    coords = [divmod(v, a) for v in clique]
    cover = []
    for origin in range(count):
        y, x = divmod(origin, a)
        translated = [
            _vertex(x + dx, y + dy, a, s, b) for dy, dx in coords
        ]
        mask = sum(1 << v for v in translated)
        new_edges = sum(_popcount(uncovered[v] & mask) for v in translated) // 2
        if new_edges >= 4 * len(translated):
            cover.append(translated)
            for v in translated:
                uncovered[v] &= ~mask

    return cover, _mask_edges(uncovered)


def generate_cnf(
    family: str, params: dict, k: int
) -> tuple[int, list[list[int]], dict]:
    if family != "torus_dn":
        raise ValueError(f"Unsupported family {family!r}")

    a, s, b, d, n = (params[key] for key in ("a", "s", "b", "d", "n"))
    if not all(isinstance(value, int) for value in (a, s, b, d, n, k)):
        raise ValueError("The parameters and k must be integers")
    if a <= 0 or b <= 0 or not 0 <= s < a or d < 1 or n < 1 or k < 0:
        raise ValueError("Parameters are outside the torus_dn domain")

    count = a * b
    primary = count * k
    var_map = {
        (x, y, c): (y * a + x) * k + c
        for y in range(b) for x in range(a) for c in range(1, k + 1)
    }
    unsat = (max(1, primary), [[1], [-1]], var_map)
    usable = min(k, n * max(0, _shortest_lattice_vector(a, s, b) - d))
    if usable == 0:
        return unsat
    if usable >= count:
        # A different usable color at each vertex gives a valid witness.
        clauses = [
            [v * k + c if c == v + 1 else -(v * k + c)]
            for v in range(count) for c in range(1, k + 1)
        ]
        return primary, clauses, var_map

    coarse_blocks = []
    for first in range(1, usable + 1, n):
        colors = range(first, min(first + n, usable + 1))
        threshold = d + (first - 1) // n
        radius, odd = divmod(threshold, 2)
        # Bound x, y and x+y to [-radius, radius+odd]. The odd shape
        # adds one point to each old row plus a new row of radius+1.
        # The shape projects injectively since its diameter is below
        # lambda_1. A packing meets each translate in at most one point.
        clique_size = 1 + 3 * radius * (radius + 1) + odd * (3 * radius + 2)
        coarse_blocks.append((threshold, colors, count // clique_size))
    if sum(len(colors) * upper for _, colors, upper in coarse_blocks) < count:
        return unsat

    dist = _distances(a, s, b)
    order = sorted(range(count), key=dist.__getitem__)
    depths = [dist[v] for v in order]
    blocks = []
    previous_upper = count
    for threshold, colors, upper in coarse_blocks:
        split = bisect_right(depths, threshold)
        upper = min(upper, previous_upper, count - split + 1)
        if upper > 2 and count - split <= 120:
            upper = _tighten_bound(order[split:], upper, threshold, dist, a, s, b)
        blocks.append((threshold, colors, upper))
        previous_upper = upper

    slack = sum(len(colors) * upper for _, colors, upper in blocks) - count
    if slack < 0:
        return unsat

    # Closing a gap in the used colors preserves validity because moving
    # a color class down can only lower its threshold. Every such compact
    # coloring uses the prefix through the first color reaching capacity N.
    remaining = count
    for threshold, colors, upper in blocks:
        capacity = len(colors) * upper
        if remaining <= capacity:
            required = colors.start + (remaining - 1) // upper
            anchor = colors.start
            anchor_end = bisect_right(depths, threshold)
            break
        remaining -= capacity

    # Translate a use of the anchor block to zero, then name that color
    # first in its block. First-occurrence order can rename the rest.
    cnf = _CNF(primary)
    clauses = cnf.clauses
    clauses.append([anchor])
    earliest = [0] * (usable + 1)
    blocked = [set()]
    for _, colors, _ in blocks:
        start = int(colors.start != anchor)
        for position, color in enumerate(colors, start):
            earliest[color] = position
            blocked.append(set(order[:position]))
    blocked[anchor].update(order[1:anchor_end])

    for v in range(count):
        base = v * k
        choices = []
        for c in range(1, usable + 1):
            if v in blocked[c]:
                clauses.append([-(base + c)])
            else:
                choices.append(base + c)
        clauses.extend([-(base + c)] for c in range(usable + 1, k + 1))
        if v:
            if not choices:
                return unsat
            clauses.append(choices)

    def color_lits(color):
        excluded = blocked[color]
        return [v * k + color for v in order if v not in excluded]

    groups = []
    for _, colors, upper in blocks:
        # Group ranks survive the remaining color relabelings, including
        # the separate rank of the color already pinned at the origin.
        if colors.start == anchor and len(colors) > 1:
            groups.append(range(anchor + 1, colors.stop))
            groups.append(range(anchor, anchor + 1))
        else:
            groups.append(colors)

        for c in range(colors.start, colors.stop - 1):
            if c == anchor:
                continue
            first = earliest[c]
            seen = order[first] * k + c
            for i in range(first + 1, count):
                base = order[i] * k
                clauses.append([-(base + c + 1), seen])
                if i + 1 < count:
                    new_seen = cnf.fresh()
                    clauses.append([-new_seen, seen, base + c])
                    seen = new_seen

        last = colors.stop - 1
        if last < usable and last > required and upper <= slack:
            used = cnf.fresh()
            clauses.append([-used] + color_lits(last))
            clauses.extend([-lit, used] for lit in color_lits(last + 1))

    symmetry_order = order[1:] if len(blocks) > 1 else order[anchor_end:]
    _break_point_symmetry(cnf, a, s, b, k, symmetry_order, groups, blocked)

    # Keep one quotient displacement from each inverse pair. An
    # involution still needs a vertex order check to emit each edge once.
    moves, move_depths = [], []
    for v in order[1:bisect_right(depths, blocks[-1][0])]:
        y, x = divmod(v, a)
        inverse = _vertex(-x, -y, a, s, b)
        if v <= inverse:
            moves.append((x, y, v == inverse))
            move_depths.append(dist[v])

    for threshold, colors, upper in blocks:
        for c in colors:
            lits = color_lits(c)
            if c != anchor and (c <= required or upper > slack):
                if not lits:
                    return unsat
                clauses.append(lits)

            if upper == 1:
                cnf.at_most(lits, 1)
            else:
                pinned = c == anchor
                bound = upper - int(pinned)
                if pinned:
                    lits = lits[1:]
                work = len(lits) * bound
                if (bound <= 1 or (bound <= 8 and work <= 1_200)
                        or (slack <= 6 and work <= 2_500)):
                    cnf.at_most(lits, bound)

        if upper == 1:
            continue

        selected = moves[:bisect_right(move_depths, threshold)]
        cover, edges = _conflict_cover(a, s, b, threshold, selected)
        color_domains = [(c, blocked[c]) for c in colors]
        for clique in cover:
            bases = [v * k for v in clique]
            for c, excluded in color_domains:
                cnf.at_most(
                    [base + c for v, base in zip(clique, bases) if v not in excluded],
                    1,
                )
        for u, v in edges:
            left, right = u * k, v * k
            clauses.extend(
                [-(left + c), -(right + c)]
                for c, excluded in color_domains
                if u not in excluded and v not in excluded
            )

    return cnf.nvars, clauses, var_map
