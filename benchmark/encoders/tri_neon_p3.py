"""Blind Neon Proposal (tri_neon_p3.py):
Block/hexagon indicator compression + exact-one AMO + dual maximal-dominance (ALOD-1, ALOD-2)
+ sound finite-graph D6/D2/D4 central-uniqueness symmetry breaking.

Soundness proof sketch for any finite graph G:
1. From any valid coloring c, greedily recolor any v with c(v)>1 and no color-1 neighbor to 1.
   Then (for tri2q where s_2=1) greedily recolor any v with c(v)>2 and no color-2 neighbor to 2.
   Neither step violates distance constraints or destroys color-1 maximality.
2. Apply an automorphism in Aut(G) (D6 for B_r^T(0); D2 or D4 for P_m x P_n) to place the unique
   occurrence of the highest color t appearing in its central uniqueness ball B_{floor(s(t)/2)}
   into the canonical fundamental wedge/quadrant. Automorphisms preserve ALOD-1 and ALOD-2.
3. Disjoint diameter-2 blocks (7-vertex hexagons in tri2q for c>=3; 2x2 squares in rect for c>=3)
   satisfy max_dist <= 2 <= s(c), so block indicator E_{B,c} <-> OR_{u in B} x_{u,c} replaces
   |B1|*|B2| pairwise clauses with 1 clause whenever max_{u in B1, v in B2} d(u,v) <= s(c).
"""


def _tri_dist(u: tuple[int, int], v: tuple[int, int]) -> int:
    dx = u[0] - v[0]
    dy = u[1] - v[1]
    return (abs(dx) + abs(dy) + abs(dx + dy)) // 2


def _rect_dist(u: tuple[int, int], v: tuple[int, int]) -> int:
    return abs(u[0] - v[0]) + abs(u[1] - v[1])


def _tri_vertices(radius: int) -> list[tuple[int, int]]:
    return [
        (x, y)
        for x in range(-radius, radius + 1)
        for y in range(-radius, radius + 1)
        if abs(x) + abs(y) + abs(x + y) <= 2 * radius
    ]


def _rect_vertices(rows: int, cols: int) -> list[tuple[int, int]]:
    return [(x, y) for x in range(rows) for y in range(cols)]


def _build_tri_blocks(vertices: list[tuple[int, int]]) -> tuple[list[list[int]], list[int]]:
    """Greedily pack disjoint radius-1 hexagonal blocks (diameter <= 2) of size >= 4."""
    idx_of = {v: i for i, v in enumerate(vertices)}
    dirs = [(1, 0), (-1, 0), (0, 1), (0, -1), (1, -1), (-1, 1)]
    covered: set[int] = set()
    blocks: list[list[int]] = []

    # First pass: full 7-vertex hexagons centered on grid lattice spacing that packs tightly
    candidates = []
    for x, y in vertices:
        pts = [(x, y)] + [(x + dx, y + dy) for dx, dy in dirs]
        if all(p in idx_of for p in pts):
            candidates.append((abs(x) + abs(y) + abs(x + y), [idx_of[p] for p in pts]))
    candidates.sort(key=lambda item: item[0])
    for _, grp in candidates:
        if all(vi not in covered for vi in grp):
            blocks.append(grp)
            covered.update(grp)

    # Second pass: remaining cliques/clusters of diameter <= 2 with >= 4 uncovered vertices
    for x, y in vertices:
        pts = [(x, y)] + [(x + dx, y + dy) for dx, dy in dirs]
        unc = [idx_of[p] for p in pts if p in idx_of and idx_of[p] not in covered]
        if len(unc) >= 4:
            blocks.append(unc)
            covered.update(unc)

    unblocked = [i for i in range(len(vertices)) if i not in covered]
    return blocks, unblocked


def _build_rect_blocks(rows: int, cols: int, idx_of: dict[tuple[int, int], int]) -> tuple[list[list[int]], list[int]]:
    """Partition grid into disjoint 2x2 blocks (diameter <= 2)."""
    covered: set[int] = set()
    blocks: list[list[int]] = []
    for x in range(0, rows - 1, 2):
        for y in range(0, cols - 1, 2):
            grp = [idx_of[(x, y)], idx_of[(x, y + 1)], idx_of[(x + 1, y)], idx_of[(x + 1, y + 1)]]
            blocks.append(grp)
            covered.update(grp)
    unblocked = [i for i in range(rows * cols) if i not in covered]
    return blocks, unblocked


def generate_cnf(kind: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    if kind == "tri2q":
        radius = int(params["radius"])
        vertices = _tri_vertices(radius)
        dist_fn = _tri_dist
        thresh = [0] + [1 if c <= 2 else c - 1 for c in range(1, k + 1)]
        block_min_c = 3  # s_2(3) = 2 >= diameter(hex_block) = 2
    elif kind == "rect":
        rows = int(params["rows"])
        cols = int(params["cols"])
        vertices = _rect_vertices(rows, cols)
        dist_fn = _rect_dist
        thresh = [0] + list(range(1, k + 1))
        block_min_c = 2  # s(2) = 2 >= diameter(2x2 block) = 2
    else:
        raise ValueError(f"Unknown kind: {kind}")

    n = len(vertices)
    idx_of = {v: i for i, v in enumerate(vertices)}

    var_map: dict[tuple[int, int, int], int] = {}
    vid = 0
    for i, (x, y) in enumerate(vertices):
        for c in range(1, k + 1):
            vid += 1
            var_map[(x, y, c)] = vid

    def vlit(vi: int, c: int) -> int:
        x, y = vertices[vi]
        return var_map[(x, y, c)]

    clauses: list[list[int]] = []

    # 1. Exact-one color per vertex (ALO + pairwise AMO for clean unit propagation & ALOD soundness)
    for i in range(n):
        clauses.append([vlit(i, c) for c in range(1, k + 1)])
        for c1 in range(1, k + 1):
            l1 = -vlit(i, c1)
            for c2 in range(c1 + 1, k + 1):
                clauses.append([l1, -vlit(i, c2)])

    # Precompute pairwise distances once
    dists = [[0] * n for _ in range(n)]
    neighbors: list[list[int]] = [[] for _ in range(n)]
    for i in range(n):
        ui = vertices[i]
        for j in range(i + 1, n):
            d = dist_fn(ui, vertices[j])
            dists[i][j] = d
            dists[j][i] = d
            if d == 1:
                neighbors[i].append(j)
                neighbors[j].append(i)

    # 2. Sound maximal-dominance (ALOD) clauses
    # Color 1 is always an independent set (s(1) == 1): every vertex is color 1 or has a color-1 neighbor.
    for i in range(n):
        clauses.append([vlit(i, 1)] + [vlit(nb, 1) for nb in neighbors[i]])
    # For tri2q with k >= 2, color 2 also has s_2(2) == 1: greedy recolor of colors > 2 preserves color-1 maximality.
    if kind == "tri2q" and k >= 2:
        for i in range(n):
            clauses.append([vlit(i, 1), vlit(i, 2)] + [vlit(nb, 2) for nb in neighbors[i]])

    # 3. Distance constraints: direct for small colors, block-compressed for c >= block_min_c
    if kind == "tri2q":
        blocks, unblocked = _build_tri_blocks(vertices)
    else:
        blocks, unblocked = _build_rect_blocks(int(params["rows"]), int(params["cols"]), idx_of)

    # Direct distance constraints for colors below block_min_c (pure adjacency edges)
    for c in range(1, min(k + 1, block_min_c)):
        th = thresh[c]
        for i in range(n):
            for j in range(i + 1, n):
                if dists[i][j] <= th:
                    clauses.append([-vlit(i, c), -vlit(j, c)])

    # Block-compressed distance constraints for c >= block_min_c
    nb = len(blocks)
    # Precompute min/max distances between blocks and between blocks & unblocked vertices
    blk_min = [[0] * nb for _ in range(nb)]
    blk_max = [[0] * nb for _ in range(nb)]
    for b1 in range(nb):
        for b2 in range(b1 + 1, nb):
            mn = 10**9
            mx = 0
            for u in blocks[b1]:
                du = dists[u]
                for v in blocks[b2]:
                    d = du[v]
                    if d < mn:
                        mn = d
                    if d > mx:
                        mx = d
            blk_min[b1][b2] = blk_min[b2][b1] = mn
            blk_max[b1][b2] = blk_max[b2][b1] = mx

    for c in range(block_min_c, k + 1):
        th = thresh[c]
        # Allocate block indicator E_{b, c}: true if any vertex in block b has color c
        bvar = [0] * nb
        for b in range(nb):
            vid += 1
            bvar[b] = vid
            grp = blocks[b]
            # Within-block mutual exclusion (diameter <= 2 <= th) + implication v -> E
            for idx_a in range(len(grp)):
                u = grp[idx_a]
                clauses.append([-vlit(u, c), bvar[b]])
                for idx_b in range(idx_a + 1, len(grp)):
                    clauses.append([-vlit(u, c), -vlit(grp[idx_b], c)])

        # Block-to-block conflicts
        for b1 in range(nb):
            for b2 in range(b1 + 1, nb):
                if blk_min[b1][b2] > th:
                    continue
                if blk_max[b1][b2] <= th:
                    clauses.append([-bvar[b1], -bvar[b2]])
                else:
                    for u in blocks[b1]:
                        du = dists[u]
                        for v in blocks[b2]:
                            if du[v] <= th:
                                clauses.append([-vlit(u, c), -vlit(v, c)])

        # Block-to-unblocked conflicts
        for b in range(nb):
            grp = blocks[b]
            for w in unblocked:
                dw = dists[w]
                mn = min(dw[u] for u in grp)
                if mn > th:
                    continue
                mx = max(dw[u] for u in grp)
                if mx <= th:
                    clauses.append([-bvar[b], -vlit(w, c)])
                else:
                    for u in grp:
                        if dw[u] <= th:
                            clauses.append([-vlit(u, c), -vlit(w, c)])

        # Unblocked-to-unblocked conflicts
        for a in range(len(unblocked)):
            u = unblocked[a]
            du = dists[u]
            for b_idx in range(a + 1, len(unblocked)):
                v = unblocked[b_idx]
                if du[v] <= th:
                    clauses.append([-vlit(u, c), -vlit(v, c)])

    # 4. Sound finite-graph automorphism symmetry breaking (highest central color into fundamental wedge)
    if kind == "tri2q":
        def in_canon(pt: tuple[int, int]) -> bool:
            return pt[0] >= 0 and pt[1] >= pt[0]

        def in_unique_ball(pt: tuple[int, int], c: int) -> bool:
            return _tri_dist((0, 0), pt) <= thresh[c] // 2

        min_sym_c = 3
    else:
        rows = int(params["rows"])
        cols = int(params["cols"])
        cx = (rows - 1) / 2.0
        cy = (cols - 1) / 2.0
        square = (rows == cols)

        def in_canon(pt: tuple[int, int]) -> bool:
            x, y = pt
            if x > cx or y > cy:
                return False
            if square and x > y:
                return False
            return True

        def in_unique_ball(pt: tuple[int, int], c: int) -> bool:
            return (abs(pt[0] - cx) + abs(pt[1] - cy)) * 2 <= thresh[c]

        min_sym_c = 2

    higher_canon_lits: list[int] = []
    for c in range(k, min_sym_c - 1, -1):
        ball_noncanon = []
        ball_canon = []
        for i, pt in enumerate(vertices):
            if in_unique_ball(pt, c):
                if in_canon(pt):
                    ball_canon.append(vlit(i, c))
                else:
                    ball_noncanon.append(vlit(i, c))
        if ball_noncanon:
            for lit in ball_noncanon:
                clauses.append([-lit] + higher_canon_lits)
        higher_canon_lits = higher_canon_lits + ball_canon

    return vid, clauses, var_map
