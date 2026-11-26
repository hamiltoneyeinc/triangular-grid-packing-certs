from __future__ import annotations

from typing import Dict, List, Tuple

Point = Tuple[int, int]
VarKey = Tuple[int, int, int]
Automorphism = Tuple[int, int, int, int, int, int]

# All 12 linear isometries of (Z^2, d_T), where d_T(p, 0) = max(|x|, |y|, |x + y|).
_D6_MATRICES: Tuple[Tuple[int, int, int, int], ...] = (
    (1, 0, 0, 1),
    (0, 1, 1, 0),
    (1, 0, -1, -1),
    (-1, -1, 0, 1),
    (0, 1, -1, -1),
    (-1, -1, 1, 0),
    (-1, 0, 0, -1),
    (0, -1, -1, 0),
    (-1, 0, 1, 1),
    (1, 1, 0, -1),
    (0, -1, 1, 1),
    (1, 1, -1, 0),
)


def tri_dist(p: Point, q: Point) -> int:
    dx = p[0] - q[0]
    dy = p[1] - q[1]
    return max(abs(dx), abs(dy), abs(dx + dy))


def _hex_ball(radius: int) -> List[Point]:
    return [
        (x, y)
        for x in range(-radius, radius + 1)
        for y in range(-radius, radius + 1)
        if max(abs(x), abs(y), abs(x + y)) <= radius
    ]


def _build_templates() -> Dict[int, Tuple[Point, ...]]:
    e1 = ((0, 0), (1, 0), (0, 1))
    e2 = tuple(_hex_ball(1))
    e3 = tuple(
        (x, y)
        for x in range(-1, 3)
        for y in range(-1, 3)
        if -1 <= x + y <= 2
    )
    e4 = tuple(_hex_ball(2))
    return {1: e1, 2: e2, 3: e3, 4: e4}


_TEMPLATES: Dict[int, Tuple[Point, ...]] = _build_templates()

# Lexicographically positive half-ball offsets for each color c (visits each conflict pair once).
_HALF_BALL_OFFSETS: Dict[int, Tuple[Point, ...]] = {
    c: tuple(
        (dx, dy)
        for dx in range(0, c + 1)
        for dy in range(-c, c + 1)
        if (dx > 0 or dy > 0) and max(abs(dx), abs(dy), abs(dx + dy)) <= c
    )
    for c in (1, 2, 3, 4)
}


def _find_verified_automorphisms(
    u_verts: List[Point],
    sorted_colors: List[int],
    templates_by_color: Dict[int, List[Tuple[Point, ...]]],
) -> List[Automorphism]:
    u_set = set(u_verts)
    n_u = len(u_verts)
    sx = sum(p[0] for p in u_verts)
    sy = sum(p[1] for p in u_verts)
    template_sets = {
        c: {frozenset(t) for t in templates_by_color[c]} for c in sorted_colors
    }

    automorphisms: List[Automorphism] = []
    for a, b, c, d in _D6_MATRICES:
        # Any affine bijection preserving U must preserve its centroid.
        num_tx = sx - (a * sx + b * sy)
        num_ty = sy - (c * sx + d * sy)
        if num_tx % n_u != 0 or num_ty % n_u != 0:
            continue
        tx = num_tx // n_u
        ty = num_ty // n_u
        if (a, b, c, d, tx, ty) == (1, 0, 0, 1, 0, 0):
            continue

        # Explicitly verify U invariance (injective map on finite set => bijection).
        if not all((a * x + b * y + tx, c * x + d * y + ty) in u_set for x, y in u_verts):
            continue

        # Explicitly verify exact template-family invariance for every color.
        valid = True
        for col in sorted_colors:
            tset = template_sets[col]
            for tmpl in templates_by_color[col]:
                mapped = frozenset((a * x + b * y + tx, c * x + d * y + ty) for x, y in tmpl)
                if mapped not in tset:
                    valid = False
                    break
            if not valid:
                break

        if valid:
            automorphisms.append((a, b, c, d, tx, ty))

    return automorphisms


def generate_cnf(
    family: str, params: dict, k: int
) -> tuple[int, list[list[int]], dict]:
    if family != "density_miss":
        raise ValueError(f"Unsupported family: {family!r}")
    if not isinstance(params, dict) or "colors" not in params or "radius" not in params:
        raise ValueError("params must be a dict containing 'colors' and 'radius'")
    if isinstance(k, bool) or not isinstance(k, int) or k < 0:
        raise ValueError(f"k (max_misses) must be a non-negative integer, got {k!r}")

    raw_colors = params["colors"]
    radius = params["radius"]
    if isinstance(radius, bool) or not isinstance(radius, int) or radius < 0:
        raise ValueError(f"radius must be a non-negative integer, got {radius!r}")
    if not isinstance(raw_colors, (list, tuple)) or len(raw_colors) == 0:
        raise ValueError("params['colors'] must be a non-empty list of distinct ints in {1,2,3,4}")
    for col in raw_colors:
        if isinstance(col, bool) or not isinstance(col, int) or col not in _TEMPLATES:
            raise ValueError(f"Invalid color {col!r}; must be in {{1, 2, 3, 4}}")
    if len(set(raw_colors)) != len(raw_colors):
        raise ValueError("params['colors'] must contain distinct integers")

    sorted_colors = sorted(raw_colors)
    centers = _hex_ball(radius)

    templates_by_color: Dict[int, List[Tuple[Point, ...]]] = {}
    u_by_color: Dict[int, set[Point]] = {}
    u_all_set: set[Point] = set()
    for col in sorted_colors:
        base = _TEMPLATES[col]
        col_templates = [
            tuple((zx + ex, zy + ey) for ex, ey in base) for zx, zy in centers
        ]
        templates_by_color[col] = col_templates
        cset: set[Point] = set()
        for tmpl in col_templates:
            cset.update(tmpl)
        u_by_color[col] = cset
        u_all_set.update(cset)

    # Order vertices closest-to-origin first so central variables get low DIMACS IDs
    # and anchor lex-leader symmetry breaking on E_1 / ring-1 cliques.
    u_verts = sorted(u_all_set, key=lambda p: (tri_dist(p, (0, 0)), -p[0], -p[1]))

    nvars = 0

    def new_var() -> int:
        nonlocal nvars
        nvars += 1
        return nvars

    var_map: Dict[VarKey, int] = {}
    for vx, vy in u_verts:
        for col in sorted_colors:
            var_map[(vx, vy, col)] = new_var()

    clauses: List[List[int]] = []
    forced_false: set[int] = set()

    # 1. Pure dominance pruning: (v, c) not covered by any translate z + E_c is forced False.
    for vx, vy in u_verts:
        pt = (vx, vy)
        for col in sorted_colors:
            if pt not in u_by_color[col]:
                vid = var_map[(vx, vy, col)]
                clauses.append([-vid])
                forced_false.add(vid)

    # 2. Vertex at-most-one constraints across active colors at each vertex.
    for vx, vy in u_verts:
        pt = (vx, vy)
        act_cols = [col for col in sorted_colors if pt in u_by_color[col]]
        n_act = len(act_cols)
        for i in range(n_act):
            v_i = var_map[(vx, vy, act_cols[i])]
            for j in range(i + 1, n_act):
                clauses.append([-v_i, -var_map[(vx, vy, act_cols[j])]])

    # 3. Color distance constraints: distinct u, v with color c require d_T(u, v) > c.
    for col in sorted_colors:
        cset = u_by_color[col]
        offsets = _HALF_BALL_OFFSETS[col]
        for vx, vy in u_verts:
            if (vx, vy) not in cset:
                continue
            v_u = var_map[(vx, vy, col)]
            for dx, dy in offsets:
                nx, ny = vx + dx, vy + dy
                if (nx, ny) in cset:
                    clauses.append([-v_u, -var_map[(nx, ny, col)]])

    # 4. Template miss definitions and spatially-clustered bounded Totalizer.
    total_templates = len(sorted_colors) * len(centers)

    if k == 0:
        for col in sorted_colors:
            for tmpl in templates_by_color[col]:
                clauses.append([var_map[(vx, vy, col)] for vx, vy in tmpl])
    elif k < total_templates:
        miss_var: Dict[Tuple[Point, int], int] = {}
        for col in sorted_colors:
            for z, tmpl in zip(centers, templates_by_color[col]):
                mv = new_var()
                miss_var[(z, col)] = mv
                lits = [var_map[(vx, vy, col)] for vx, vy in tmpl]
                # ALO-or-miss: if no vertex in z + E_c has color c, mv must be True.
                clauses.append([mv] + lits)
                # Exact backward link: any hit forces mv False; mv True clears all vertices.
                for lit in lits:
                    clauses.append([-lit, -mv])

        if total_templates - k == 1:
            # At least 1 hit across all templates (equivalently <= N - 1 misses).
            clauses.append([-miss_var[(z, col)] for z in centers for col in sorted_colors])
        else:
            use_upward = k <= total_templates // 2
            bound = k if use_upward else (total_templates - k)

            def merge_up(
                left: Tuple[List[int], int],
                right: Tuple[List[int], int],
                is_root: bool,
            ) -> Tuple[List[int], int]:
                a_vars, s_a = left
                b_vars, s_b = right
                m_a = len(a_vars)
                m_b = len(b_vars)
                total_s = s_a + s_b

                if is_root:
                    for i in range(1, m_a + 1):
                        j = bound + 1 - i
                        if 1 <= j <= m_b:
                            clauses.append([-a_vars[i - 1], -b_vars[j - 1]])
                    return ([], total_s)

                m_o = min(total_s, bound)
                o_vars = [new_var() for _ in range(m_o)]
                for i in range(1, m_a + 1):
                    clauses.append([-a_vars[i - 1], o_vars[i - 1]])
                for j in range(1, m_b + 1):
                    clauses.append([-b_vars[j - 1], o_vars[j - 1]])
                for i in range(1, m_a + 1):
                    ai = -a_vars[i - 1]
                    for j in range(1, m_b + 1):
                        s = i + j
                        if s <= m_o:
                            clauses.append([ai, -b_vars[j - 1], o_vars[s - 1]])
                        elif s == bound + 1:
                            clauses.append([ai, -b_vars[j - 1]])
                            break
                        else:
                            break
                for t in range(1, m_o):
                    clauses.append([-o_vars[t], o_vars[t - 1]])
                return (o_vars, total_s)

            def merge_down(
                left: Tuple[List[int], int],
                right: Tuple[List[int], int],
                is_root: bool,
            ) -> Tuple[List[int], int]:
                a_vars, s_a = left
                b_vars, s_b = right
                m_a = len(a_vars)
                m_b = len(b_vars)
                total_s = s_a + s_b

                if is_root:
                    for i in range(max(0, bound - 1 - m_b), min(m_a, bound - 1) + 1):
                        j = bound - 1 - i
                        if i == m_a:
                            clauses.append([b_vars[j]])
                        elif j == m_b:
                            clauses.append([a_vars[i]])
                        else:
                            clauses.append([a_vars[i], b_vars[j]])
                    return ([], total_s)

                m_o = min(total_s, bound)
                o_vars = [new_var() for _ in range(m_o)]
                for t in range(1, m_o + 1):
                    neg_o = -o_vars[t - 1]
                    for i in range(max(0, t - 1 - m_b), min(m_a, t - 1) + 1):
                        j = t - 1 - i
                        if i == m_a:
                            clauses.append([b_vars[j], neg_o])
                        elif j == m_b:
                            clauses.append([a_vars[i], neg_o])
                        else:
                            clauses.append([a_vars[i], b_vars[j], neg_o])
                for t in range(1, m_o):
                    clauses.append([-o_vars[t], o_vars[t - 1]])
                return (o_vars, total_s)

            merge_fn = merge_up if use_upward else merge_down

            def build_lits_tree(lits: List[int], is_root: bool) -> Tuple[List[int], int]:
                if len(lits) == 1:
                    return (lits, 1)
                mid = len(lits) // 2
                left = build_lits_tree(lits[:mid], False)
                right = build_lits_tree(lits[mid:], False)
                return merge_fn(left, right, is_root)

            def build_spatial_tree(
                patch: List[Point], is_root: bool
            ) -> Tuple[List[int], int]:
                if len(patch) == 1:
                    z = patch[0]
                    if use_upward:
                        lits = [miss_var[(z, col)] for col in sorted_colors]
                    else:
                        lits = [-miss_var[(z, col)] for col in sorted_colors]
                    return build_lits_tree(lits, is_root)

                min_x = min(p[0] for p in patch)
                max_x = max(p[0] for p in patch)
                min_y = min(p[1] for p in patch)
                max_y = max(p[1] for p in patch)
                min_s = min(p[0] + p[1] for p in patch)
                max_s = max(p[0] + p[1] for p in patch)
                span_x = max_x - min_x
                span_y = max_y - min_y
                span_s = max_s - min_s

                if span_x >= span_y and span_x >= span_s:
                    ordered = sorted(patch, key=lambda p: (p[0], p[1]))
                elif span_y >= span_s:
                    ordered = sorted(patch, key=lambda p: (p[1], p[0]))
                else:
                    ordered = sorted(patch, key=lambda p: (p[0] + p[1], p[0], p[1]))

                mid = len(ordered) // 2
                left = build_spatial_tree(ordered[:mid], False)
                right = build_spatial_tree(ordered[mid:], False)
                return merge_fn(left, right, is_root)

            build_spatial_tree(centers, True)

    # 5. Exact verified lex-leader symmetry breaking on active (v, c) variables.
    automorphisms = _find_verified_automorphisms(
        u_verts, sorted_colors, templates_by_color
    )
    if automorphisms:
        active_vars: List[Tuple[Point, int]] = [
            ((vx, vy), col)
            for vx, vy in u_verts
            for col in sorted_colors
            if (vx, vy) in u_by_color[col]
        ]
        max_lex_len = 24 if len(automorphisms) == 1 else 16

        for a_m, b_m, c_m, d_m, tx, ty in automorphisms:
            parent: Dict[Tuple[Point, int], Tuple[Point, int]] = {}

            def find(node: Tuple[Point, int]) -> Tuple[Point, int]:
                while parent.get(node, node) != node:
                    parent[node] = parent.get(parent[node], parent[node])
                    node = parent[node]
                return node

            pairs: List[Tuple[Tuple[Point, int], Tuple[Point, int]]] = []
            for vc in active_vars:
                (vx, vy), col = vc
                gvc = ((a_m * vx + b_m * vy + tx, c_m * vx + d_m * vy + ty), col)
                if vc == gvc:
                    continue
                r1, r2 = find(vc), find(gvc)
                if r1 == r2:
                    continue
                parent[r1] = r2
                pairs.append((vc, gvc))
                if len(pairs) >= max_lex_len:
                    break

            m = len(pairs)
            prev_e = 0
            for idx, (vc, gvc) in enumerate(pairs):
                (vx, vy), col = vc
                (gx, gy), _ = gvc
                va = var_map[(vx, vy, col)]
                vb = var_map[(gx, gy, col)]
                conflict = tri_dist((vx, vy), (gx, gy)) <= col
                is_last = idx == m - 1
                next_e = 0 if is_last else new_var()

                if idx == 0:
                    if conflict:
                        if vb not in forced_false:
                            clauses.append([-vb])
                            forced_false.add(vb)
                        if not is_last:
                            clauses.append([va, next_e])
                    else:
                        clauses.append([va, -vb])
                        if not is_last:
                            clauses.append([va, next_e])
                            clauses.append([-vb, next_e])
                else:
                    if conflict:
                        clauses.append([-prev_e, -vb])
                        if not is_last:
                            clauses.append([-prev_e, va, next_e])
                    else:
                        clauses.append([-prev_e, va, -vb])
                        if not is_last:
                            clauses.append([-prev_e, va, next_e])
                            clauses.append([-prev_e, -vb, next_e])
                prev_e = next_e

    return nvars, clauses, var_map
