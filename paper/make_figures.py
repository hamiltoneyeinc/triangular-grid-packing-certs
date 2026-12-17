#!/usr/bin/env python3
"""Generate Figures 1 and 2 of paper/main.tex as vector PDFs.

Run from the repository root:

    python3 paper/make_figures.py          # writes paper/figures/*.pdf
    python3 paper/make_figures.py --png    # also writes 300-DPI PNG previews

Every plotted value is read from the witnesses, leaf manifests and summary under proofs/. The check
functions compare these files with proofs/MANIFEST.sha256 and with Python constants matching
paper/main.tex (the script does not parse the LaTeX source), and stop the run on any disagreement.
Figures are drawn at their placed width (6.50 in), so font sizes print at true size.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import math
from collections import Counter
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
from matplotlib import font_manager  # noqa: E402
from matplotlib.collections import PolyCollection  # noqa: E402
from matplotlib.patches import Patch  # noqa: E402
from matplotlib.ticker import NullFormatter, NullLocator  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "paper" / "figures"
PROOFS = ROOT / "proofs"
BALLS = PROOFS / "finite_balls_s2"
B7_DIR = BALLS / "B7_k11_exact"
B9_DIR = PROOFS / "b9_k12_pin7"

WIDTH = 6.50  # inches: US Letter with 1 in side margins

BLACK = "#000000"
GRID = "#5a6772"
# Okabe-Ito colors
BLUE = "#0072B2"
SKY = "#56B4E9"
ORANGE = "#E69F00"
VERMILLION = "#D55E00"
GREEN = "#009E73"
YELLOW = "#F0E442"
PURPLE = "#CC79A7"
LIGHT_GREY = "#E8E8E8"
MID_GREY = "#BFBFBF"

# Numbers printed in paper/main.tex for the two periodic colorings.
PAPER_WITNESSES = {
    "23": {
        "file": "tri_23_packing_k21_H14_0_28.json",
        "lattice": (14, 0, 28),
        "k": 21,
        "offsets": 22_236,
        "counts": [56, 56, 56, 26, 24, 26, 16, 14, 16, 14, 14, 14, 8, 8, 8, 6, 6, 6, 6, 6, 6],
    },
    "S2": {
        "file": "tri_s2_packing_k18_H24_0_48.json",
        "lattice": (24, 0, 48),
        "k": 18,
        "offsets": 53_652,
        "counts": [384, 384, 95, 96, 48, 30, 24, 24, 10, 10, 8, 8, 6, 5, 6, 6, 4, 4],
    },
}
# Formulas: path below proofs/ -> (variables, clauses)
PAPER_FORMULAS = {
    "shot23_R5.cnf": (294, 3_518),
    "cert_B7_k11_pin6_tri.cnf": (6_375, 32_188),
    "b9_k12_pin7/base_B9_k12_pin7.cnf": (9_692, 55_647),
    "b9_k12_pin7/cover_tautology.cnf": (9_692, 55_811),
    "finite_balls_s2/B1_k2_pure_direct.cnf": (14, 31),
    "finite_balls_s2/B2_k5_pure_direct.cnf": (95, 520),
    "finite_balls_s2/B3_k7_pure_direct.cnf": (259, 2_647),
    "finite_balls_s2/B4_k8_pure_direct.cnf": (488, 7_315),
    "finite_balls_s2/B5_k9_triharness.cnf": (3_371, 16_976),
    "finite_balls_s2/B6_k10_triharness.cnf": (4_201, 24_336),
    "finite_balls_s2/B7_k11_exact/base_B7_k11_unpinned.cnf": (6_375, 32_190),
    "finite_balls_s2/B7_k11_exact/cover_tautology.cnf": (6_375, 32_227),
}
# In-repository proofs: path below proofs/ -> size in bytes
PAPER_PROOF_BYTES = {
    "shot23_R5_v31.blrat": 24_073,
    "shot23_R5_v31.lrat": 55_747,
    "b9_k12_pin7/cover_tautology.blrat": 71_060,
    "finite_balls_s2/B1_k2_pure_direct.blrat": 73,
    "finite_balls_s2/B2_k5_pure_direct.blrat": 10_254,
    "finite_balls_s2/B7_k11_exact/cover_tautology.blrat": 17_448,
}
# Finite balls: radius -> (exact value, solve s, check s, proof bytes)
PAPER_BALLS = {
    1: (3, 0.004, 0.001, 73),
    2: (6, 0.002, 0.002, 10_254),
    3: (8, 0.33, 0.116, 3_417_316),
    4: (9, 6.97, 1.887, 63_430_979),
    5: (10, 3.233, 0.733, 24_092_928),
    6: (11, 51.398, 6.915, 277_763_291),
    7: (12, 1237.65, 179.09, 6_947_410_517),
}

plt.rcParams.update({
    "font.family": "sans-serif",
    "font.sans-serif": ["Liberation Sans", "DejaVu Sans"],
    "mathtext.fontset": "custom",
    "mathtext.rm": "Liberation Sans",
    "mathtext.it": "Liberation Sans:italic",
    "mathtext.bf": "Liberation Sans:bold",
    "mathtext.cal": "Liberation Sans",
    "mathtext.sf": "Liberation Sans",
    "mathtext.tt": "DejaVu Sans",
    "mathtext.fallback": None,
    "font.size": 8.5,
    "axes.titlesize": 9,
    "axes.titlepad": 5,
    "axes.labelsize": 8.5,
    "xtick.labelsize": 8.5,
    "ytick.labelsize": 8.5,
    "legend.fontsize": 8.5,
    "text.color": BLACK,
    "axes.edgecolor": BLACK,
    "axes.labelcolor": BLACK,
    "xtick.color": BLACK,
    "ytick.color": BLACK,
    "axes.linewidth": 0.6,
    "xtick.major.width": 0.6,
    "ytick.major.width": 0.6,
    "xtick.major.size": 3,
    "ytick.major.size": 3,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "axes.axisbelow": True,
    "pdf.fonttype": 42,
    "ps.fonttype": 42,
})


def require(condition: bool, message: str) -> None:
    if not condition:
        raise SystemExit(f"Receipt check failed: {message}")


def close(a: float, b: float, tolerance: float) -> bool:
    return abs(a - b) <= tolerance + 1e-9


def load(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8"))


def grid_distance(dx: int, dy: int) -> int:
    return max(abs(dx), abs(dy), abs(dx + dy))


def threshold(problem: str, color: int) -> int:
    if problem == "23":
        return 2 + (color - 1) // 3
    return 1 if color <= 2 else color - 1


def dimacs_header(path: Path) -> tuple[int, int]:
    with path.open(encoding="ascii") as handle:
        for line in handle:
            if line.startswith("p cnf"):
                _, _, variables, clauses = line.split()
                return int(variables), int(clauses)
    raise SystemExit(f"Receipt check failed: no DIMACS header in {path}")


def check_files() -> None:
    """Check every digest in the manifest, and the printed formula and proof sizes."""
    entries = 0
    for line in (PROOFS / "MANIFEST.sha256").read_text(encoding="utf-8").splitlines():
        if not line or line.startswith("#"):
            continue
        digest, name = line.split(maxsplit=1)
        actual = hashlib.sha256((ROOT / name).read_bytes()).hexdigest()
        require(actual == digest, f"SHA-256 of {name}")
        entries += 1
    require(entries == 32, "32 files in MANIFEST.sha256")
    for name, expected in PAPER_FORMULAS.items():
        require(dimacs_header(PROOFS / name) == expected, f"DIMACS header of {name}")
    for name, size in PAPER_PROOF_BYTES.items():
        require((PROOFS / name).stat().st_size == size, f"byte size of {name}")


def check_witness(problem: str) -> dict[tuple[int, int], int]:
    """Check one periodic coloring against every vertex within its forbidden radius."""
    paper = PAPER_WITNESSES[problem]
    data = load(PROOFS / "witnesses" / paper["file"])
    a, shift, b = paper["lattice"]
    k = paper["k"]
    lattice = data["lattice"]
    require((lattice["a"], lattice["s"], lattice["b"]) == (a, shift, b), f"{problem}: lattice")
    require(lattice["N"] == a * b and lattice["lambda1"] == a, f"{problem}: index and shortest vector")
    require(data["k"] == k, f"{problem}: number of colors")

    coloring = {(x, y): color for x, y, color in data["coloring"]}
    require(len(data["coloring"]) == len(coloring) == a * b, f"{problem}: one color per vertex")
    require(set(coloring) == {(x, y) for x in range(a) for y in range(b)}, f"{problem}: fundamental domain")
    counts = Counter(coloring.values())
    require([counts[c] for c in range(1, k + 1)] == paper["counts"], f"{problem}: class sizes")
    require(sum(paper["counts"]) == a * b, f"{problem}: class sizes add up")

    radius = threshold(problem, k)
    require(radius < a, f"{problem}: largest threshold is below the shortest lattice vector")
    ball = [
        (dx, dy, grid_distance(dx, dy))
        for dx in range(-radius, radius + 1) for dy in range(-radius, radius + 1)
        if 0 < grid_distance(dx, dy) <= radius
    ]
    checked = 0
    for (x, y), color in coloring.items():
        limit = threshold(problem, color)
        for dx, dy, distance in ball:
            if distance <= limit:
                require(coloring[(x + dx) % a, (y + dy) % b] != color, f"{problem}: conflict at ({x},{y})")
                checked += 1
    require(checked == paper["offsets"], f"{problem}: number of checked offsets")
    if problem == "S2":
        for (x, y), color in coloring.items():
            residue = (x - y) % 3
            require((color == 1) == (residue == 1) and (color == 2) == (residue == 2), "S2: coset structure")
    return coloring


def check_b9(data: dict) -> list[tuple[float, int]]:
    """Recompute the totals of the 164-leaf proof. Returns (solve seconds, proof bytes) per leaf."""
    leaves = data["leaves"]
    require(len(leaves) == data["verified_leaf_count"] == 164, "B9: 164 leaves")
    require(all(leaf["cake_out"] == "s VERIFIED UNSAT" for leaf in leaves), "B9: every leaf is verified")
    require(len({leaf["cid"] for leaf in leaves}) == 164, "B9: distinct cubes")
    require(Counter(leaf["batch"] for leaf in leaves) == {"b1": 126, "b2": 38}, "B9: batches")
    depths = Counter(len(leaf["cube"]) for leaf in leaves)
    require(depths == {2: 108, 3: 18, 4: 18, 5: 20}, "B9: cube depths")
    raw = sum(leaf["blrat_bytes"] for leaf in leaves)
    require(raw == data["total_raw_blrat_bytes"] == 13_433_954_150, "B9: raw bytes")
    packed = sum(leaf["gz_bytes"] for leaf in leaves)
    require(packed == data["total_gz_blrat_bytes"] == 5_200_698_432, "B9: compressed bytes")
    require(data["sum_leaf_solve_wall_sec"] == 3076.9, "B9: reported solve time")
    require(close(sum(leaf["solve_wall_sec"] for leaf in leaves), 3076.9, 0.05), "B9: solve time")
    require(data["sum_leaf_check_wall_sec"] == 389.94, "B9: reported check time")
    require(close(sum(leaf["check_wall_sec"] for leaf in leaves), 389.94, 0.05), "B9: check time")
    require(sum(leaf["blrat_bytes"] < 25_000 for leaf in leaves) == 42, "B9: 42 near-trivial leaves")
    require(max(leaf["blrat_bytes"] for leaf in leaves) == 909_485_703, "B9: largest leaf proof")
    require(max(leaf["solve_wall_sec"] for leaf in leaves) == 207.052, "B9: slowest leaf")
    cover = data["cover_tautology"]
    require((cover["solve_sec"], cover["check_sec"]) == (0.019, 0.036), "B9: cover times")
    require(cover["cake_out"] == "s VERIFIED UNSAT", "B9: cover is verified")
    return [(leaf["solve_wall_sec"], leaf["blrat_bytes"]) for leaf in leaves]


def check_b7(data: dict) -> list[tuple[float, int]]:
    """Recompute the totals of the 37-leaf proof. Returns (solve seconds, proof bytes) per leaf."""
    leaves = data["leaves"]
    require(len(leaves) == data["leaf_count"] == 37, "B7: 37 leaves")
    require(all(leaf["cake_out"] == "s VERIFIED UNSAT" for leaf in leaves), "B7: every leaf is verified")
    require(len({leaf["cid"] for leaf in leaves}) == 37, "B7: distinct cubes")
    require(Counter(len(leaf["cube"]) for leaf in leaves) == {1: 9, 2: 19, 3: 9}, "B7: cube depths")
    raw = sum(leaf["raw_blrat_bytes"] for leaf in leaves)
    require(raw == data["total_raw_blrat_bytes"] == 6_947_410_517, "B7: raw bytes")
    packed = sum(leaf["gz_bytes"] for leaf in leaves)
    require(packed == data["total_gz_bytes"] == 2_630_361_209, "B7: compressed bytes")
    # Leaf times are stored with two decimals, so their sums differ slightly from the stored totals.
    require(data["total_solve_sec"] == 1237.65, "B7: reported solve time")
    require(close(sum(leaf["solve_sec"] for leaf in leaves), 1237.65, 0.05), "B7: solve time")
    require(data["total_cake_check_sec"] == 179.09, "B7: reported check time")
    require(close(sum(leaf["check_sec"] for leaf in leaves), 179.09, 0.05), "B7: check time")
    require(sum(leaf["raw_blrat_bytes"] < 25_000 for leaf in leaves) == 4, "B7: four near-trivial leaves")
    require(max(leaf["raw_blrat_bytes"] for leaf in leaves) == 515_161_730, "B7: largest leaf proof")
    require(max(leaf["solve_sec"] for leaf in leaves) == 113.31, "B7: slowest leaf")
    cover = data["cover_tautology"]
    require((cover["solve_sec"], cover["check_sec"]) == (0.008, 0.02), "B7: cover times")
    require(cover["cake_out"] == "s VERIFIED UNSAT", "B7: cover is verified")
    return [(leaf["solve_sec"], leaf["raw_blrat_bytes"]) for leaf in leaves]


def check_balls(data: dict) -> list[dict]:
    """Check the finite-ball summary. Returns one row per radius 1 to 7."""
    table = data["exact_table"]
    require([row["radius"] for row in table] == list(range(8)), "balls: radii 0 to 7")
    require(table[0]["exact_chi_s2"] == 1 and table[0]["unsat_cert"] is None, "balls: radius 0")
    rows = []
    for row in table:
        radius = row["radius"]
        require(row["vertices"] == 1 + 3 * radius * (radius + 1), f"r = {radius}: vertices")
        if radius == 0:
            continue
        value, solve, check, size = PAPER_BALLS[radius]
        cert = row["unsat_cert"]
        split = cert["mode"] == "triharness_cnc"
        require(row["exact_chi_s2"] == value and row["unsat_k"] == value - 1, f"r = {radius}: exact value")
        require(cert["verified"] is True and cert["cake_out"] == "s VERIFIED UNSAT", f"r = {radius}: verified")
        require(cert["total_solve_sec" if split else "solve_sec"] == solve, f"r = {radius}: solve time")
        require(cert["total_cake_check_sec" if split else "check_sec"] == check, f"r = {radius}: check time")
        stored = cert["total_raw_blrat_bytes" if split else "blrat_bytes"]
        require(stored == size, f"r = {radius}: proof bytes")
        rows.append({"radius": radius, "value": value, "bytes": size, "mode": cert["mode"]})
    modes = ["pure_direct"] * 4 + ["triharness"] * 2 + ["triharness_cnc"]
    require([row["mode"] for row in rows] == modes, "balls: encodings")
    return rows


def add_axes_inches(fig, left: float, bottom: float, width: float, height: float):
    """Add axes at a position given in inches."""
    fig_w, fig_h = fig.get_size_inches()
    return fig.add_axes([left / fig_w, bottom / fig_h, width / fig_w, height / fig_h])


def add_grid(ax, axis: str = "y") -> None:
    ax.grid(axis=axis, linestyle="--", linewidth=0.5, color=GRID, alpha=0.35)


def save(fig, name: str, png: bool) -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    pdf_path = OUT / f"{name}.pdf"
    fig.savefig(pdf_path, metadata={"CreationDate": None})
    print(f"Generated {pdf_path.relative_to(ROOT)}")
    if png:
        png_path = OUT / f"{name}.png"
        fig.savefig(png_path, dpi=300)
        print(f"Generated {png_path.relative_to(ROOT)}")
    plt.close(fig)


def draw_hexagon_map(ax, coloring: dict[tuple[int, int], int], fill, title: str) -> None:
    """Draw one fundamental domain with a hexagon per vertex. The y coordinate runs to the right."""
    row_step = math.sqrt(3) / 2
    corner = 1 / math.sqrt(3)
    corners = [
        (corner * math.cos(math.radians(90 + 60 * i)), corner * math.sin(math.radians(90 + 60 * i)))
        for i in range(6)
    ]
    centers = {(x, y): (y + x / 2, x * row_step) for x, y in coloring}
    hexagons = [[(px + cx, py + cy) for cx, cy in corners] for px, py in centers.values()]
    ax.add_collection(PolyCollection(
        hexagons, facecolors=[fill(coloring[v]) for v in centers], edgecolors=BLACK, linewidths=0.15,
    ))
    ax.set_xlim(-0.6, max(px for px, _ in centers.values()) + 0.6)
    ax.set_ylim(-corner - 0.1, max(py for _, py in centers.values()) + corner + 0.1)
    ax.set_aspect("equal")
    ax.set_axis_off()
    ax.set_title(title)


def fig1_periodic_witnesses(colorings: dict[str, dict], png: bool) -> None:
    height = 3.95
    fig = plt.figure(figsize=(WIDTH, height))

    # Palette of the (2,3)-packing coloring: one color per threshold.
    palette_23 = dict(zip(range(2, 9), (SKY, ORANGE, GREEN, YELLOW, BLUE, VERMILLION, PURPLE)))

    # Palette of the 2-quasi-packing coloring: colors are grouped, because classes become small.
    groups_s2 = [
        (1, 1, LIGHT_GREY, "Color 1"), (2, 2, MID_GREY, "Color 2"), (3, 3, SKY, "Color 3"),
        (4, 4, ORANGE, "Color 4"), (5, 6, GREEN, "5 to 6"), (7, 8, YELLOW, "7 to 8"),
        (9, 12, BLUE, "9 to 12"), (13, 18, VERMILLION, "13 to 18"),
    ]
    palette_s2 = {c: shade for low, high, shade, _ in groups_s2 for c in range(low, high + 1)}

    def fill_23(color: int) -> str:
        return palette_23[threshold("23", color)]

    map_bottom, map_height = 2.45, 1.15
    ax = add_axes_inches(fig, 0.05, map_bottom, 3.10, map_height)
    draw_hexagon_map(ax, colorings["23"], fill_23, "(a) (2,3)-packing, 21 colors, 14 × 28")
    ax = add_axes_inches(fig, 3.35, map_bottom, 3.10, map_height)
    draw_hexagon_map(ax, colorings["S2"], palette_s2.get, "(b) 2-quasi-packing, 18 colors, 24 × 48")

    handles_23 = [
        Patch(facecolor=shade, edgecolor=BLACK, linewidth=0.5, label=f"s = {s}")
        for s, shade in palette_23.items()
    ]
    handles_s2 = [
        Patch(facecolor=shade, edgecolor=BLACK, linewidth=0.5, label=label) for _, _, shade, label in groups_s2
    ]
    for handles, center in ((handles_23, 1.60), (handles_s2, 4.90)):
        fig.legend(
            handles=handles, loc="center", bbox_to_anchor=(center / WIDTH, 2.20 / height), ncol=4, frameon=False,
            handlelength=1.0, handleheight=0.8, handletextpad=0.4, columnspacing=1.0, labelspacing=0.3, borderpad=0,
        )

    # Class sizes, recomputed from the colorings.
    counts = Counter(colorings["23"].values())
    colors = range(1, 22)
    ax = add_axes_inches(fig, 0.50, 0.45, 2.60, 1.20)
    ax.bar(colors, [counts[c] for c in colors], width=0.78, color=[fill_23(c) for c in colors], edgecolor=BLACK,
           linewidth=0.5, zorder=2)
    ax.set_xlim(0.3, 21.7)
    ax.set_xticks(range(1, 22, 3))
    ax.set_ylim(0, 64)
    ax.set_yticks(range(0, 61, 20))
    ax.tick_params(axis="x", length=0)
    ax.set_xlabel("Color i")
    ax.set_ylabel("Vertices")
    ax.set_title("(c) Class sizes of (a)")
    add_grid(ax)

    counts = Counter(colorings["S2"].values())
    colors = range(3, 19)
    ax = add_axes_inches(fig, 3.85, 0.45, 2.60, 1.20)
    ax.bar(colors, [counts[c] for c in colors], width=0.78, color=[palette_s2[c] for c in colors],
           edgecolor=BLACK, linewidth=0.5, zorder=2)
    for c in colors:
        ax.text(c, counts[c] + 2, str(counts[c]), ha="center", va="bottom")
    ax.text(18.6, 92, f"Colors 1 and 2: {counts[1]} vertices each", ha="right", va="center")
    ax.set_xlim(2.3, 18.7)
    ax.set_xticks(range(3, 19, 3))
    ax.set_ylim(0, 115)
    ax.set_yticks(range(0, 101, 25))
    ax.tick_params(axis="x", length=0)
    ax.set_xlabel("Color i")
    ax.set_ylabel("Vertices")
    ax.set_title("(d) Class sizes of (b), colors 3 to 18")
    add_grid(ax)
    save(fig, "fig1_periodic_witnesses", png)


def fig2_certificates(b9: list[tuple[float, int]], b7: list[tuple[float, int]], balls: list[dict], png: bool) -> None:
    fig = plt.figure(figsize=(WIDTH, 2.75))

    # (a) One marker per cube-and-conquer leaf.
    ax = add_axes_inches(fig, 0.72, 0.48, 2.70, 1.95)
    ax.set_xscale("log")
    ax.set_yscale("log")
    for leaves, marker, color, name, zorder in (
        (b9, "o", SKY, "$B_9$, k = 12", 3), (b7, "D", VERMILLION, "$B_7$, k = 11", 4),
    ):
        ax.plot([seconds for seconds, _ in leaves], [size for _, size in leaves], linestyle="none", marker=marker,
                markersize=4.0, markerfacecolor=color, markeredgecolor=BLACK, markeredgewidth=0.4,
                label=f"{name} ({len(leaves)} leaves)", zorder=zorder)
    ax.set_xlim(5e-3, 5e2)
    ax.set_xticks([1e-2, 1e-1, 1, 1e1, 1e2])
    ax.set_xticklabels(["0.01", "0.1", "1", "10", "100"])
    ax.set_ylim(5e3, 3e9)
    ax.set_yticks([1e4, 1e5, 1e6, 1e7, 1e8, 1e9])
    ax.set_yticklabels(["10 kB", "100 kB", "1 MB", "10 MB", "100 MB", "1 GB"])
    for axis in (ax.xaxis, ax.yaxis):
        axis.set_minor_locator(NullLocator())
        axis.set_minor_formatter(NullFormatter())
    ax.set_xlabel("Solve time per leaf (s)")
    ax.set_ylabel("Binary LRAT proof size")
    ax.set_title(f"(a) All {len(b9) + len(b7)} cube-and-conquer leaves")
    add_grid(ax, "both")
    ax.legend(loc="lower right", frameon=False, handlelength=0.8, handletextpad=0.4, labelspacing=0.35,
              borderaxespad=0.3, borderpad=0)

    # (b) Total proof size behind each exact finite-ball value.
    ax = add_axes_inches(fig, 4.12, 0.48, 2.30, 1.95)
    ax.set_yscale("log")
    for mode, marker, color, label in (
        ("pure_direct", "o", SKY, "Direct formula"),
        ("triharness", "s", ORANGE, "Optimized formula"),
        ("triharness_cnc", "D", VERMILLION, "Optimized, 37 leaves"),
    ):
        rows = [row for row in balls if row["mode"] == mode]
        ax.plot([row["radius"] for row in rows], [row["bytes"] for row in rows], linestyle="none", marker=marker,
                markersize=5.5, markerfacecolor=color, markeredgecolor=BLACK, markeredgewidth=0.6, label=label, zorder=3)
    for row in balls:
        ax.annotate(str(row["value"]), (row["radius"], row["bytes"]), xytext=(0, 5), textcoords="offset points",
                    ha="center", va="bottom")
    ax.set_xlim(0.5, 7.5)
    ax.set_xticks(range(1, 8))
    ax.set_ylim(1e1, 2e11)
    ax.set_yticks([1e2, 1e4, 1e6, 1e8, 1e10])
    ax.set_yticklabels(["100 B", "10 kB", "1 MB", "100 MB", "10 GB"])
    ax.yaxis.set_minor_locator(NullLocator())
    ax.yaxis.set_minor_formatter(NullFormatter())
    ax.set_xlabel("Ball radius r")
    ax.set_title("(b) Proof size, with exact value")
    add_grid(ax)
    ax.legend(loc="lower right", frameon=False, handlelength=0.8, handletextpad=0.4, labelspacing=0.35,
              borderaxespad=0.3, borderpad=0)
    save(fig, "fig2_certificates", png)


def main() -> None:
    parser = argparse.ArgumentParser(description="Generate the vector figures of paper/main.tex")
    parser.add_argument("--png", action="store_true", help="also write 300-DPI PNG previews")
    args = parser.parse_args()

    for family in ("Liberation Sans", "DejaVu Sans"):
        font_manager.findfont(family, fallback_to_default=False)  # raises ValueError if absent

    check_files()
    colorings = {problem: check_witness(problem) for problem in PAPER_WITNESSES}
    b9 = check_b9(load(B9_DIR / "b9_k12_164leaf_manifest.json"))
    b7 = check_b7(load(B7_DIR / "manifest_B7_k11_exact.json"))
    balls = check_balls(load(BALLS / "finite_balls_summary.json"))
    print("Receipt checks passed: 32 digests, 2 periodic colorings, 164 + 37 leaves, 8 finite balls")
    fig1_periodic_witnesses(colorings, args.png)
    fig2_certificates(b9, b7, balls, args.png)


if __name__ == "__main__":
    main()
