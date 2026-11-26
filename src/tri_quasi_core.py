#!/usr/bin/env python3
"""Independent ground-truth encoders and verifiers for packing colorings.

Zero third-party solver dependencies: pure Python DIMACS CNF generator and
independent graph-distance coloring checker.

Definitions:
1. Triangular grid T: axial hex coords (x, y) in Z^2.
   Graph shortest-path distance: d((x1,y1),(x2,y2)) = (|dx| + |dy| + |dx+dy|) // 2.
   Radius-r ball B_r^T(0): all (x, y) with d((0,0), (x,y)) <= r (size 1 + 3r(r+1)).
   2-quasi-packing k-coloring: c: V -> {1..k} such that for all distinct u, v:
       c(u) == c(v) == t  ==>  d(u, v) > max(1, t - 1).
   (i.e. S_2 = (1, 1, 2, 3, 4, ...)).

2. Rectangular grid P_m x P_n: coords (x, y) in [0..m-1] x [0..n-1].
   Graph shortest-path distance: d((x1,y1),(x2,y2)) = |x1-x2| + |y1-y2|.
   Standard packing k-coloring: c: V -> {1..k} such that for all distinct u, v:
       c(u) == c(v) == t  ==>  d(u, v) > t.
"""
import argparse
import json
import pathlib
import sys


def tri_dist(u: tuple[int, int], v: tuple[int, int]) -> int:
    dx = u[0] - v[0]
    dy = u[1] - v[1]
    return (abs(dx) + abs(dy) + abs(dx + dy)) // 2


def tri_ball_vertices(radius: int) -> list[tuple[int, int]]:
    verts = []
    for x in range(-radius, radius + 1):
        for y in range(-radius, radius + 1):
            if abs(x) + abs(y) + abs(x + y) <= 2 * radius:
                verts.append((x, y))
    return verts


def s2_threshold(color: int) -> int:
    return 1 if color <= 2 else color - 1


def rect_vertices(m: int, n: int) -> list[tuple[int, int]]:
    return [(x, y) for x in range(m) for y in range(n)]


def rect_dist(u: tuple[int, int], v: tuple[int, int]) -> int:
    return abs(u[0] - v[0]) + abs(u[1] - v[1])


def encode_direct(
    kind: str,
    vertices: list[tuple[int, int]],
    k: int,
    origin_color: int | None = None,
    sym_d6: bool = False,
) -> tuple[int, list[list[int]]]:
    """Direct ground-truth CNF encoding (with optional sound origin/D6 breaking)."""
    n_verts = len(vertices)
    idx_of = {v: i for i, v in enumerate(vertices)}

    def var(vi: int, c: int) -> int:
        return vi * k + c

    clauses: list[list[int]] = []

    # At-least-one color per vertex (at-most-one is unnecessary for distance constraints:
    # if a vertex gets multiple colors, taking the minimum/any valid color preserves validity,
    # unless origin_color is fixed, where we pin the exact color at origin).
    for vi in range(n_verts):
        clauses.append([var(vi, c) for c in range(1, k + 1)])

    if origin_color is not None:
        if (0, 0) not in idx_of:
            raise ValueError("origin (0,0) not in vertex set")
        oi = idx_of[(0, 0)]
        clauses.append([var(oi, origin_color)])
        for c in range(1, k + 1):
            if c != origin_color:
                clauses.append([-var(oi, c)])

    dist_fn = tri_dist if kind == "tri2q" else rect_dist
    thresh_fn = s2_threshold if kind == "tri2q" else (lambda c: c)

    # Distance exclusion clauses
    for i in range(n_verts):
        u = vertices[i]
        for j in range(i + 1, n_verts):
            d = dist_fn(u, vertices[j])
            for c in range(1, k + 1):
                if d <= thresh_fn(c):
                    clauses.append([-var(i, c), -var(j, c)])

    # Optional sound D6 symmetry breaking for triangular ball around (0,0):
    # Among all colors t in {k, k-1, ...} that appear in the ball of radius floor(s2(t)/2)
    # around (0,0), at most ONE vertex can have color t (since any two vertices in that ball
    # are at distance <= 2*floor(s2(t)/2) <= s2(t)). By D6 symmetry of the ball around (0,0),
    # the highest color appearing in its central uniqueness ball can be mapped into the
    # canonical 1/12 wedge: x >= 0 and y >= x.
    if sym_d6 and kind == "tri2q":
        def in_wedge(v: tuple[int, int]) -> bool:
            return v[0] >= 0 and v[1] >= v[0]

        for t in range(k, 2, -1):
            rad = s2_threshold(t) // 2
            if rad == 0:
                continue
            higher_lits = []
            for hc in range(t + 1, k + 1):
                hrad = s2_threshold(hc) // 2
                for v in vertices:
                    if in_wedge(v) and tri_dist((0, 0), v) <= hrad:
                        higher_lits.append(var(idx_of[v], hc))
            for v in vertices:
                if tri_dist((0, 0), v) <= rad and not in_wedge(v):
                    clauses.append([-var(idx_of[v], t)] + higher_lits)

    return n_verts * k, clauses


def write_dimacs(path: pathlib.Path, nvars: int, clauses: list[list[int]]) -> None:
    with open(path, "w", encoding="ascii") as fh:
        fh.write(f"p cnf {nvars} {len(clauses)}\n")
        for cl in clauses:
            fh.write(" ".join(map(str, cl)) + " 0\n")


def parse_cadical_model(log_path: pathlib.Path, nvars: int) -> list[int] | None:
    sat = False
    assign = [0] * (nvars + 1)
    with open(log_path, "r", encoding="utf-8", errors="replace") as fh:
        for line in fh:
            if line.startswith("s SATISFIABLE"):
                sat = True
            elif line.startswith("v "):
                for tok in line.split()[1:]:
                    lit = int(tok)
                    if lit == 0:
                        continue
                    v = abs(lit)
                    if 1 <= v <= nvars:
                        assign[v] = 1 if lit > 0 else -1
    return assign if sat else None


def verify_coloring(
    kind: str,
    vertices: list[tuple[int, int]],
    k: int,
    assign: list[int],
    origin_color: int | None = None,
) -> tuple[bool, str]:
    coloring: dict[tuple[int, int], int] = {}
    for i, v in enumerate(vertices):
        trues = [c for c in range(1, k + 1) if assign[i * k + c] == 1]
        if not trues:
            return False, f"vertex {v} has no assigned color"
        if origin_color is not None and v == (0, 0):
            if origin_color not in trues:
                return False, f"origin missing forced color {origin_color}"
            coloring[v] = origin_color
        else:
            coloring[v] = min(trues)

    dist_fn = tri_dist if kind == "tri2q" else rect_dist
    thresh_fn = s2_threshold if kind == "tri2q" else (lambda c: c)
    for i, u in enumerate(vertices):
        cu = coloring[u]
        th = thresh_fn(cu)
        for v in vertices[i + 1 :]:
            if coloring[v] == cu and dist_fn(u, v) <= th:
                return False, f"violation: color {cu} at {u} and {v} dist={dist_fn(u, v)} <= {th}"
    return True, f"VALID {kind} coloring ({len(vertices)} verts, k={k})"


def main() -> int:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)

    g = sub.add_parser("gen")
    g.add_argument("--kind", choices=("tri2q", "rect"), required=True)
    g.add_argument("--radius", type=int, default=4)
    g.add_argument("--rows", type=int, default=6)
    g.add_argument("--cols", type=int, default=6)
    g.add_argument("--colors", type=int, required=True)
    g.add_argument("--origin-color", type=int, default=None)
    g.add_argument("--sym-d6", action="store_true")
    g.add_argument("--out", required=True)

    v = sub.add_parser("verify")
    v.add_argument("--kind", choices=("tri2q", "rect"), required=True)
    v.add_argument("--radius", type=int, default=4)
    v.add_argument("--rows", type=int, default=6)
    v.add_argument("--cols", type=int, default=6)
    v.add_argument("--colors", type=int, required=True)
    v.add_argument("--origin-color", type=int, default=None)
    v.add_argument("--log", required=True)

    args = ap.parse_args()
    verts = tri_ball_vertices(args.radius) if args.kind == "tri2q" else rect_vertices(args.rows, args.cols)

    if args.cmd == "gen":
        nvars, clauses = encode_direct(args.kind, verts, args.colors, args.origin_color, args.sym_d6)
        write_dimacs(pathlib.Path(args.out), nvars, clauses)
        print(json.dumps({"kind": args.kind, "verts": len(verts), "k": args.colors, "vars": nvars, "clauses": len(clauses)}))
        return 0

    nvars = len(verts) * args.colors
    assign = parse_cadical_model(pathlib.Path(args.log), nvars)
    if assign is None:
        print("NO SAT MODEL FOUND", file=sys.stderr)
        return 1
    ok, msg = verify_coloring(args.kind, verts, args.colors, assign, args.origin_color)
    print(msg)
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
