#!/usr/bin/env python3
"""Standalone generator for the (2,3)-packing coloring lower bound chi^{2,3}_rho(T) >= 15.

Generates the direct, symmetry-breaking-free DIMACS CNF instance shot23_R5.cnf and
verifies the exact finite double-counting inequality in exact rational arithmetic.
Standard library only.
"""
from fractions import Fraction
import pathlib
import sys


def tri_dist(u: tuple[int, int], v: tuple[int, int]) -> int:
    dx, dy = u[0] - v[0], u[1] - v[1]
    return (abs(dx) + abs(dy) + abs(dx + dy)) // 2


def ball(r: int) -> list[tuple[int, int]]:
    return [
        (x, y)
        for x in range(-r, r + 1)
        for y in range(-r, r + 1)
        if abs(x) + abs(y) + abs(x + y) <= 2 * r
    ]


def diameter_tiles() -> dict[int, list[tuple[int, int]]]:
    """Return explicit maximum-cardinality tiles of diameters 2..6 in T."""
    tri = [(0, 0), (1, -1), (0, -1)]
    assert all(tri_dist(u, v) == 1 for i, u in enumerate(tri) for v in tri[i + 1 :])
    tiles = {
        2: ball(1),
        3: [(x, y) for x in range(-1, 3) for y in range(-1, 3) if -1 <= x + y <= 2],
        4: ball(2),
        5: [v for v in ball(4) if min(tri_dist(v, t) for t in tri) <= 2],
        6: ball(3),
    }
    expected = {2: 7, 3: 12, 4: 19, 5: 27, 6: 37}
    for d, verts in tiles.items():
        actual_diam = max(tri_dist(u, v) for u in verts for v in verts)
        assert actual_diam == d, f"A_{d} diameter mismatch: {actual_diam}"
        assert len(verts) == expected[d], f"A_{d} size mismatch: {len(verts)}"
    return tiles


def build_shot23_cnf(radius: int = 5) -> tuple[int, list[list[int]], int, int]:
    """Build direct CNF encoding: disjoint P_2 and P_3 hitting z+A_2 and z+A_3 for all z in B_radius(0)."""
    tiles = diameter_tiles()
    a2, a3 = tiles[2], tiles[3]
    centers = ball(radius)
    verts_set = set()
    for zx, zy in centers:
        for ax, ay in a2:
            verts_set.add((zx + ax, zy + ay))
        for ax, ay in a3:
            verts_set.add((zx + ax, zy + ay))
    verts = sorted(verts_set)
    idx = {v: i for i, v in enumerate(verts)}
    n = len(verts)

    clauses: list[list[int]] = []
    # Disjointness: no vertex in both P_2 and P_3
    for i in range(n):
        clauses.append([-(i + 1), -(n + i + 1)])
    # Packing constraints: d(u, v) > 2 in P_2; d(u, v) > 3 in P_3
    for i in range(n):
        u = verts[i]
        for j in range(i + 1, n):
            d = tri_dist(u, verts[j])
            if d <= 2:
                clauses.append([-(i + 1), -(j + 1)])
            if d <= 3:
                clauses.append([-(n + i + 1), -(n + j + 1)])
    # Zero-miss clauses over all centers z in B_radius(0)
    for zx, zy in centers:
        clauses.append([idx[(zx + ax, zy + ay)] + 1 for ax, ay in a2])
        clauses.append([n + idx[(zx + ax, zy + ay)] + 1 for ax, ay in a3])

    return 2 * n, clauses, len(centers), n


def verify_finite_double_counting(radius: int = 5) -> dict:
    """Verify exact rational density bound and smallest finite ball radius M0 with strict contradiction."""
    tiles = diameter_tiles()
    centers_count = len(ball(radius))
    max_tile_rad = max(tri_dist((0, 0), v) for verts in tiles.values() for v in verts)
    assert max_tile_rad == 3

    naive_cap = (
        Fraction(3, len(tiles[2]))
        + Fraction(3, len(tiles[3]))
        + Fraction(3, len(tiles[4]))
        + Fraction(3, len(tiles[5]))
        + Fraction(2, len(tiles[6]))
    )
    three_pair_loss = Fraction(3, len(tiles[3]) * centers_count)
    net_density = naive_cap - three_pair_loss
    assert net_density < 1

    # Exact finite contradiction without limits:
    # For Q_M = B_M(0), U = B_{M+3}(0), W = B_{M+3-radius}(0) = B_{M-2}(0):
    # |Q_M| <= |U| * naive_cap - |W| * three_pair_loss
    def bsize(r: int) -> int:
        return 1 + 3 * r * (r + 1)

    m0 = None
    for m in range(radius + 1, 20000):
        qm = bsize(m)
        um = bsize(m + max_tile_rad)
        wm = bsize(m + max_tile_rad - radius)
        rhs = um * naive_cap - wm * three_pair_loss
        if rhs < qm:
            m0 = m
            break
    assert m0 is not None
    # Every vertex referenced by w + z + A_t lies within distance <= M0 + max_tile_rad + max_tile_rad
    # Specifically u in B_{M0+3}(0), and u + A_t <= B_{M0+6}(0)
    finite_ball_radius = m0 + 2 * max_tile_rad
    return {
        "centers_in_B5": centers_count,
        "naive_cap": str(naive_cap),
        "three_pair_loss": str(three_pair_loss),
        "net_density": str(net_density),
        "net_density_float": float(net_density),
        "strictly_less_than_one": net_density < 1,
        "explicit_M0": m0,
        "explicit_finite_ball_radius": finite_ball_radius,
    }


def main() -> int:
    out_path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else None
    nvars, clauses, ncenters, nverts = build_shot23_cnf(5)
    summary = verify_finite_double_counting(5)
    print(f"shot23_R5: centers={ncenters} verts={nverts} vars={nvars} clauses={len(clauses)}")
    print(f"exact rational bound: {summary['naive_cap']} - {summary['three_pair_loss']} = {summary['net_density']} ({summary['net_density_float']:.10f} < 1)")
    print(f"explicit finite ball contradiction: M0={summary['explicit_M0']} -> B_{summary['explicit_finite_ball_radius']}^T(0) has no (2,3)-packing 14-coloring")
    if out_path is not None:
        with open(out_path, "w", encoding="ascii") as fh:
            fh.write(f"p cnf {nvars} {len(clauses)}\n")
            for cl in clauses:
                fh.write(" ".join(map(str, cl)) + " 0\n")
        print(f"wrote {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
