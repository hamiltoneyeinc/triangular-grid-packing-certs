#!/usr/bin/env python3
"""Phase 1: Periodic triangular-torus SAT witness searcher & independent infinite-lift verifier.

Exact math on the infinite triangular grid T = Z^2 with metric:
    d((x1,y1), (x2,y2)) = (|dx| + |dy| + |dx+dy|) // 2 = max(|dx|, |dy|, |dx+dy|).

A 2D integer sublattice Lambda = Z*v1 + Z*v2 (det = |v1_x*v2_y - v1_y*v2_x| > 0) defines
a finite torus T/Lambda with N = det vertices (representatives via Hermite Normal Form!).

Hermite Normal Form (HNF) canonicalization:
  Every 2D integer lattice Lambda has a unique HNF basis:
      b1 = (a, 0),  b2 = (s, b)  with a > 0, b > 0, 0 <= s < a, det = a * b = N.
  Every vertex (x, y) in Z^2 reduces uniquely mod Lambda to a representative (rx, ry) with:
      q = y // b;  ry = y - q * b  (in 0..b-1)
      rx = (x - q * s) % a         (in 0..a-1).

Exact shortest-vector & torus-distance computation (100% exact integer arithmetic):
  To guarantee finding the true minimum of d_T(u, v + c1*b1 + c2*b2) over ALL (c1, c2) in Z^2:
  Notice d_T((dx, dy), (0, 0)) >= max(|dx|, |dy|).
  For any upper bound U = d_T(u, v) (or initial bound):
    |dy + c2*b| <= U  ==>  |c2| <= (U + b) // b + 1
    |dx + c1*a + c2*s| <= U  ==>  for each c2, c1 is bounded cleanly by exact integer inequalities!
  So checking all integer (c1, c2) inside those exact bounds is 100% provably exhaustive for Z^2!
"""
import argparse
import json
import math
import pathlib
import subprocess
import time
from typing import Callable


def tri_dist(dx: int, dy: int) -> int:
    return max(abs(dx), abs(dy), abs(dx + dy))


def hnf_2d(v1: tuple[int, int], v2: tuple[int, int]) -> tuple[int, int, int]:
    """Compute canonical HNF (a, s, b) for lattice Z*v1 + Z*v2: basis (a, 0) and (s, b)."""
    # Extended Euclidean on y-coordinates to zero out first y-coord
    x1, y1 = v1
    x2, y2 = v2
    while y2 != 0:
        q = y1 // y2
        x1, y1, x2, y2 = x2, y2, x1 - q * x2, y1 - q * y2
    # Now (x1, y1) has gcd(y) = |y1| and (x2, 0) has y=0
    if y1 < 0:
        x1, y1 = -x1, -y1
    b = y1
    a = abs(x2)
    if a == 0 or b == 0:
        raise ValueError("Degenerate lattice (det == 0)")
    s = x1 % a
    return a, s, b


class TriTorus:
    """Exact periodic triangular torus defined by HNF basis (a, 0) and (s, b)."""

    def __init__(self, a: int, s: int, b: int):
        if a <= 0 or b <= 0:
            raise ValueError("a and b must be positive")
        self.a = a
        self.s = s % a
        self.b = b
        self.n = a * b
        self.verts = [(x, y) for y in range(b) for x in range(a)]
        self.idx = {v: i for i, v in enumerate(self.verts)}
        self.lambda1 = self._compute_lambda1()

    def reduce(self, x: int, y: int) -> tuple[int, int]:
        q, ry = divmod(y, self.b)
        rx = (x - q * self.s) % self.a
        return rx, ry

    def _compute_lambda1(self) -> int:
        """Exact shortest nonzero lattice vector length in tri_dist metric."""
        # Upper bound from basis vectors
        ub = min(tri_dist(self.a, 0), tri_dist(self.s, self.b), tri_dist(self.s - self.a, self.b))
        best = ub
        max_c2 = ub // self.b + 1
        for c2 in range(-max_c2, max_c2 + 1):
            y = c2 * self.b
            if abs(y) > best:
                continue
            # Need |c1*a + c2*s| <= best
            lo_c1 = (-best - c2 * self.s) // self.a - 1
            hi_c1 = (best - c2 * self.s) // self.a + 1
            for c1 in range(lo_c1, hi_c1 + 1):
                if c1 == 0 and c2 == 0:
                    continue
                x = c1 * self.a + c2 * self.s
                d = tri_dist(x, y)
                if d < best:
                    best = d
        return best

    def torus_dist(self, u: tuple[int, int], v: tuple[int, int]) -> int:
        """Exact shortest distance between u + Lambda and v + Lambda."""
        dx0 = u[0] - v[0]
        dy0 = u[1] - v[1]
        best = tri_dist(dx0, dy0)
        # Also try nearest shifted copy for a tight initial upper bound
        for c2 in (-1, 0, 1):
            y = dy0 + c2 * self.b
            c1_near = round((-dx0 - c2 * self.s) / self.a)
            for c1 in (c1_near - 1, c1_near, c1_near + 1):
                d = tri_dist(dx0 + c1 * self.a + c2 * self.s, y)
                if d < best:
                    best = d
        # Exhaustive exact search inside [-best, best]
        max_c2 = (best + abs(dy0)) // self.b + 1
        for c2 in range(-max_c2, max_c2 + 1):
            y = dy0 + c2 * self.b
            if abs(y) > best:
                continue
            lo_c1 = (-best - dx0 - c2 * self.s) // self.a - 1
            hi_c1 = (best - dx0 - c2 * self.s) // self.a + 1
            for c1 in range(lo_c1, hi_c1 + 1):
                d = tri_dist(dx0 + c1 * self.a + c2 * self.s, y)
                if d < best:
                    best = d
        return best

    def dist_from_origin(self) -> list[int]:
        """Since T/Lambda is vertex-transitive, d(u,v) depends only on reduce(u - v)."""
        return [self.torus_dist((0, 0), v) for v in self.verts]


def thresholds_s2(k: int) -> list[int]:
    return [0] + [1 if c <= 2 else c - 1 for c in range(1, k + 1)]


def thresholds_dn(d: int, n: int, k: int) -> list[int]:
    return [0] + [d + (c - 1) // n for c in range(1, k + 1)]


def verify_infinite_lift(
    a: int,
    s: int,
    b: int,
    coloring: dict[tuple[int, int], int],
    thresholds: list[int],
    allow_uncolored: bool = False,
) -> tuple[bool, str]:
    """100% independent brute-force infinite-lift verifier!

    Verifies BOTH:
      1. Every representative (x,y) in [0..a-1] x [0..b-1] has a valid color (or 0 if partial).
      2. Explicit brute-force check over a finite window of Z^2 wide enough to contain every
         pair within distance <= max_threshold (including same-vertex periodic copies!).
    """
    torus = TriTorus(a, s, b)
    max_t = 0
    for v in torus.verts:
        c = coloring.get(v, 0)
        if c == 0:
            if not allow_uncolored:
                return False, f"missing color at {v}"
            continue
        if c < 1 or c >= len(thresholds):
            return False, f"out-of-range color {c} at {v}"
        if thresholds[c] > max_t:
            max_t = thresholds[c]

    # Check every representative u in fundamental domain against ALL Z^2 vertices v within tri_dist <= max_t!
    # That directly verifies the lifted coloring on ALL of Z^2 by translation invariance of Lambda!
    checked_pairs = 0
    for ux, uy in torus.verts:
        cu = coloring.get((ux, uy), 0)
        if cu == 0:
            continue
        th = thresholds[cu]
        for dx in range(-th, th + 1):
            for dy in range(-th, th + 1):
                if dx == 0 and dy == 0:
                    continue
                if tri_dist(dx, dy) > th:
                    continue
                rv = torus.reduce(ux + dx, uy + dy)
                if coloring.get(rv, 0) == cu:
                    return False, (
                        f"LIFT VIOLATION: color {cu} (th={th}) at ({ux},{uy}) and "
                        f"({ux+dx},{uy+dy}) -> rep {rv}, dist={tri_dist(dx, dy)}"
                    )
                checked_pairs += 1
    colored_cnt = sum(1 for v in torus.verts if coloring.get(v, 0) > 0)
    return True, f"INFINITE_LIFT_VERIFIED (N={torus.n}, lambda1={torus.lambda1}, colored={colored_cnt}/{torus.n}, pairs={checked_pairs})"


def solve_torus_direct(
    torus: TriTorus,
    thresholds: list[int],
    timeout_s: int = 30,
    pin_origin_color: int | None = None,
    solver: str = "kissat",
    cnf_path: str = "/tmp/torus.cnf",
    log_path: str = "/tmp/torus.log",
) -> tuple[int, float, dict[tuple[int, int], int] | None]:
    """Direct SAT encoding on a single torus (all colors with th < lambda1)."""
    k = len(thresholds) - 1
    usable = [c for c in range(1, k + 1) if thresholds[c] < torus.lambda1]
    if not usable:
        return 20, 0.0, None
    n = torus.n
    d0 = torus.dist_from_origin()
    # Map (vi, c_idx) -> dimacs var
    nu = len(usable)
    nvars = n * nu

    def var(vi: int, ci: int) -> int:
        return vi * nu + ci + 1

    clauses = []
    # ALO per vertex
    for vi in range(n):
        clauses.append([var(vi, ci) for ci in range(nu)])

    # Optional vertex-transitivity symmetry break: pin (0,0) to pin_origin_color if usable
    if pin_origin_color is not None and pin_origin_color in usable:
        ci0 = usable.index(pin_origin_color)
        clauses.append([var(0, ci0)])

    # Precompute neighbor lists by exact torus distance using vertex transitivity
    for ci, c in enumerate(usable):
        th = thresholds[c]
        # Offsets (dx, dy) in torus with 0 < torus_dist <= th
        offsets = [v for vi, v in enumerate(torus.verts) if 0 < d0[vi] <= th]
        for vi, (ux, uy) in enumerate(torus.verts):
            for ox, oy in offsets:
                vj = torus.idx[torus.reduce(ux + ox, uy + oy)]
                if vj > vi:
                    clauses.append([-var(vi, ci), -var(vj, ci)])

    with open(cnf_path, "w", encoding="ascii") as fh:
        fh.write(f"p cnf {nvars} {len(clauses)}\n")
        for cl in clauses:
            fh.write(" ".join(map(str, cl)) + " 0\n")

    t0 = time.monotonic()
    cmd = ["kissat", str(cnf_path)] if solver == "kissat" else ["cadical", "--lrat=false", str(cnf_path)]
    try:
        p = subprocess.run(cmd, stdout=open(log_path, "w"), stderr=subprocess.STDOUT, timeout=timeout_s)
        rc = p.returncode
        dt = time.monotonic() - t0
    except subprocess.TimeoutExpired:
        return 124, time.monotonic() - t0, None

    if rc != 10:
        return rc, dt, None

    assign = [0] * (nvars + 1)
    with open(log_path, "r", encoding="utf-8", errors="replace") as fh:
        for line in fh:
            if line.startswith("v "):
                for tok in line.split()[1:]:
                    lit = int(tok)
                    if lit == 0:
                        continue
                    v = abs(lit)
                    if 1 <= v <= nvars:
                        assign[v] = 1 if lit > 0 else -1

    coloring = {}
    for vi, pt in enumerate(torus.verts):
        trues = [usable[ci] for ci in range(nu) if assign[var(vi, ci)] == 1]
        if not trues:
            return -1, dt, None
        coloring[pt] = min(trues)
    return 10, dt, coloring


def solve_two_stage_lift(
    base_torus: TriTorus,
    scale: int,
    thresholds: list[int],
    stage1_max_color: int,
    max_uncolored: int,
    timeout_s1: int = 20,
    timeout_s2: int = 30,
) -> tuple[bool, str, dict | None]:
    """Two-stage periodic sublattice lift:
    Stage 1: Color base_torus using colors 1..stage1_max_color leaving <= max_uncolored holes.
    Stage 2: Lift base_torus by factor `scale` (so lambda1 scales by `scale`!), keep Stage 1
             colors fixed on all lifted copies, and color ONLY the lifted holes with colors
             stage1_max_color+1 .. k using Kissat 4.0.4!
    """
    k = len(thresholds) - 1
    big_torus = TriTorus(base_torus.a * scale, base_torus.s * scale, base_torus.b * scale)
    s1_usable = [c for c in range(1, stage1_max_color + 1) if thresholds[c] < base_torus.lambda1]
    s2_usable = [c for c in range(stage1_max_color + 1, k + 1) if thresholds[c] < big_torus.lambda1]
    if not s1_usable or not s2_usable:
        return False, "unusable color split for lattice lambda1", None

    n = base_torus.n
    d0 = base_torus.dist_from_origin()
    nu1 = len(s1_usable)
    # Vars: color vars 1..n*nu1, hole indicator vars n*nu1 + 1 .. n*nu1 + n
    nvars = n * nu1 + n

    def cvar(vi, ci):
        return vi * nu1 + ci + 1

    def hvar(vi):
        return n * nu1 + vi + 1

    clauses = []
    for vi in range(n):
        clauses.append([cvar(vi, ci) for ci in range(nu1)] + [hvar(vi)])
        # AMO between hole and colors so hole is only true if genuinely uncolored
        for ci in range(nu1):
            clauses.append([-hvar(vi), -cvar(vi, ci)])

    # Distance conflicts for Stage 1 colors
    for ci, c in enumerate(s1_usable):
        th = thresholds[c]
        offsets = [v for vi, v in enumerate(base_torus.verts) if 0 < d0[vi] <= th]
        for vi, (ux, uy) in enumerate(base_torus.verts):
            for ox, oy in offsets:
                vj = base_torus.idx[base_torus.reduce(ux + ox, uy + oy)]
                if vj > vi:
                    clauses.append([-cvar(vi, ci), -cvar(vj, ci)])

    # Sequential counter: sum(hvar(vi)) <= max_uncolored
    if max_uncolored == 0:
        for vi in range(n):
            clauses.append([-hvar(vi)])
    elif max_uncolored < n:
        # Sinz sequential counter s[i][j] for i in 0..n-1, j in 1..max_uncolored
        s_id = {}
        for i in range(n - 1):
            for j in range(1, max_uncolored + 1):
                nvars += 1
                s_id[(i, j)] = nvars
        clauses.append([-hvar(0), s_id[(0, 1)]])
        for j in range(2, max_uncolored + 1):
            clauses.append([-s_id[(0, j)]])
        for i in range(1, n - 1):
            clauses.append([-hvar(i), s_id[(i, 1)]])
            clauses.append([-s_id[(i - 1, 1)], s_id[(i, 1)]])
            for j in range(2, max_uncolored + 1):
                clauses.append([-hvar(i), -s_id[(i - 1, j - 1)], s_id[(i, j)]])
                clauses.append([-s_id[(i - 1, j)], s_id[(i, j)]])
            clauses.append([-hvar(i), -s_id[(i - 1, max_uncolored)]])
        clauses.append([-hvar(n - 1), -s_id[(n - 2, max_uncolored)]])

    cnf1 = "/tmp/stage1.cnf"
    log1 = "/tmp/stage1.log"
    with open(cnf1, "w", encoding="ascii") as fh:
        fh.write(f"p cnf {nvars} {len(clauses)}\n")
        for cl in clauses:
            fh.write(" ".join(map(str, cl)) + " 0\n")

    try:
        p1 = subprocess.run(["kissat", cnf1], stdout=open(log1, "w"), stderr=subprocess.STDOUT, timeout=timeout_s1)
    except subprocess.TimeoutExpired:
        return False, "stage1 timeout", None
    if p1.returncode != 10:
        return False, f"stage1 rc={p1.returncode}", None

    assign1 = [0] * (nvars + 1)
    with open(log1, "r", encoding="utf-8", errors="replace") as fh:
        for line in fh:
            if line.startswith("v "):
                for tok in line.split()[1:]:
                    lit = int(tok)
                    if lit == 0:
                        continue
                    v = abs(lit)
                    if 1 <= v <= nvars:
                        assign1[v] = 1 if lit > 0 else -1

    base_col = {}
    for vi, pt in enumerate(base_torus.verts):
        if assign1[hvar(vi)] == 1:
            base_col[pt] = 0
        else:
            trues = [s1_usable[ci] for ci in range(nu1) if assign1[cvar(vi, ci)] == 1]
            base_col[pt] = min(trues)

    # Lift to big_torus: collect all lifted hole vertices
    full_col = {}
    holes = []
    for pt in big_torus.verts:
        bpt = base_torus.reduce(pt[0], pt[1])
        c = base_col[bpt]
        full_col[pt] = c
        if c == 0:
            holes.append(pt)

    if not holes:
        ok, msg = verify_infinite_lift(big_torus.a, big_torus.s, big_torus.b, full_col, thresholds)
        return ok, msg, {"a": big_torus.a, "s": big_torus.s, "b": big_torus.b, "coloring": [[x, y, c] for (x, y), c in sorted(full_col.items())]}

    # Stage 2: Color ONLY the `holes` on big_torus with s2_usable!
    nh = len(holes)
    nu2 = len(s2_usable)
    nv2 = nh * nu2
    cl2 = []
    for hi in range(nh):
        cl2.append([hi * nu2 + ci + 1 for ci in range(nu2)])
    for i in range(nh):
        for j in range(i + 1, nh):
            d = big_torus.torus_dist(holes[i], holes[j])
            for ci, c in enumerate(s2_usable):
                if d <= thresholds[c]:
                    cl2.append([-(i * nu2 + ci + 1), -(j * nu2 + ci + 1)])

    cnf2 = "/tmp/stage2.cnf"
    log2 = "/tmp/stage2.log"
    with open(cnf2, "w", encoding="ascii") as fh:
        fh.write(f"p cnf {nv2} {len(cl2)}\n")
        for cl in cl2:
            fh.write(" ".join(map(str, cl)) + " 0\n")

    try:
        p2 = subprocess.run(["kissat", cnf2], stdout=open(log2, "w"), stderr=subprocess.STDOUT, timeout=timeout_s2)
    except subprocess.TimeoutExpired:
        return False, f"stage2 timeout (holes={nh})", None
    if p2.returncode != 10:
        return False, f"stage2 rc={p2.returncode} (holes={nh})", None

    assign2 = [0] * (nv2 + 1)
    with open(log2, "r", encoding="utf-8", errors="replace") as fh:
        for line in fh:
            if line.startswith("v "):
                for tok in line.split()[1:]:
                    lit = int(tok)
                    if lit == 0:
                        continue
                    v = abs(lit)
                    if 1 <= v <= nv2:
                        assign2[v] = 1 if lit > 0 else -1

    for hi, pt in enumerate(holes):
        trues = [s2_usable[ci] for ci in range(nu2) if assign2[hi * nu2 + ci + 1] == 1]
        full_col[pt] = min(trues)

    ok, msg = verify_infinite_lift(big_torus.a, big_torus.s, big_torus.b, full_col, thresholds)
    if not ok:
        return False, msg, None
    return True, msg, {
        "a": big_torus.a, "s": big_torus.s, "b": big_torus.b,
        "N": big_torus.n, "lambda1": big_torus.lambda1, "k": k,
        "base_N": base_torus.n, "scale": scale, "holes": nh,
        "coloring": [[x, y, c] for (x, y), c in sorted(full_col.items())],
    }
