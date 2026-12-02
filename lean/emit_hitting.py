#!/usr/bin/env python3
"""Transcribe the geometry of the archived tile-hitting CNFs."""

import argparse
import json
from pathlib import Path
import sys

from emit_lrat import dimacs


def vec(p):
    return "(" + ", ".join(str(x) for x in p[:2]) + (
        ", " + ("true" if p[2] else "false") if len(p) == 3 else "") + ")"


def packed_sites(out, name, vertices, hexagonal=False):
    shift = max(abs(x) for v in vertices for x in v[:2])
    bits = (2 * shift).bit_length() or 1
    width = 2 * bits + hexagonal
    words = []
    for x, y, *part in vertices:
        words.append((x + shift) | ((y + shift) << bits) | ((part[0] if part else 0) << (2 * bits)))
    number = sum(word << (width * i) for i, word in enumerate(words))
    typ = "HexVert" if hexagonal else "TriVert"
    print(f"private def {name} (i : Nat) : {typ} :=", file=out)
    print(f"  let w := (0x{number:x} : Nat) >>> ({width} * i)", file=out)
    print(f"  let x := ((w % {1 << bits} : Nat) : Int) - {shift}", file=out)
    print(f"  let y := ((((w >>> {bits}) % {1 << bits} : Nat)) : Int) - {shift}", file=out)
    print(f"  (x, y{f', (w >>> {2*bits}) % 2 == 1' if hexagonal else ''})\n", file=out)


def emit(root, module, stem, dists, centers, tiles, covers, checked, r4):
    ns = "LatticePackingR4Certs" if r4 else "TriangularPackingCerts"
    is_hex = covers is not None
    if is_hex:
        verts = sorted(set().union(*map(set, covers)))
        cover_count = len(covers)
    else:
        verts = sorted({(x+a, y+b) for x, y in centers for tile in tiles for a, b in tile})
        cover_count = len(centers) * len(tiles)
    path = root / "proofs" / f"{stem}.cnf"
    n = len(verts)
    clauses = len(dimacs(path))
    cutoff = clauses - cover_count
    mod = stem + "Geometry" if r4 else "LowerBoundLRAT"

    with (root / "lean" / ns / (mod + ".lean")).open("w") as out:
        print(f"import {ns}.{module}\nimport {ns}.Hitting\nimport {ns}.Lattice\n", file=out)
        print(f"namespace {ns}\n\nopen Std.Sat\n", file=out)
        print("set_option maxRecDepth 8192\nset_option maxHeartbeats 0\n", file=out)
        packed_sites(out, "sites", verts, is_hex)
        packed_sites(out, "anchors", centers, is_hex)
        if is_hex:
            print("private def cover (i : Nat) : List HexVert :=", file=out)
            print(f"  hexBallAt {dists[0] // 2} (anchors i)\n", file=out)
        else:
            for j, tile in enumerate(tiles):
                print(f"private def tile{j} : List TriVert := [{', '.join(map(vec, tile))}]", file=out)
            print("private def cover (i : Nat) : List TriVert :=", file=out)
            print("  let z := anchors (i / 2)", file=out)
            print("  (if i % 2 = 0 then tile0 else tile1).map (fun p => (z.1 + p.1, z.2 + p.2))\n", file=out)
        typ = "HexVert" if is_hex else "TriVert"
        print(f"def {stem}Encoding : HittingEncoding {typ} where", file=out)
        print(f"  dist := {'hexDist' if is_hex else 'triDist'}", file=out)
        print(f"  site := fun i => sites (i % {n})", file=out)
        print(f"  group := fun i => i / {n}", file=out)
        threshold = str(dists[0]) if is_hex else f"if i = 0 then {dists[0]} else {dists[1]}"
        print(f"  threshold := fun {'_' if is_hex else 'i'} => {threshold}", file=out)
        target_group = "0" if is_hex else "(j % 2)"
        print(f"  target := fun i => if i < {cutoff} ∨ i ≥ {clauses} then none", file=out)
        print(f"    else let j := i - {cutoff}; some ({target_group}, cover j)\n", file=out)
        blocks = (clauses + 63) // 64
        checker = f"checkClauseBlock {stem}Encoding {stem}Clause {clauses}"
        for i in range(blocks):
            print(f"private theorem block{i} : {checker} {i} = true := by rfl", file=out)
        print(f"\nprivate theorem valid : ∀ i < {clauses}, {stem}Encoding.validClause i ({stem}Clause i) = true := by", file=out)
        print(f"  apply valid_of_blocks {stem}Encoding {stem}Clause {clauses}", file=out)
        print(f"  change ([{', '.join(map(str, range(blocks)))}] : List Nat).all ({checker}) = true", file=out)
        print("  simp only [List.all_cons, List.all_nil, Bool.and_self,", file=out)
        for start in range(0, blocks, 16):
            chunk = range(start, min(start + 16, blocks))
            print("    " + ", ".join(f"block{i}" for i in chunk) + ("]" if chunk[-1] == blocks - 1 else ","), file=out)
        print(f"""
theorem {stem}_cnf_sound {{selected : Nat → {typ} → Bool}}
    (pack : {stem}Encoding.IsPacking selected) (hits : {stem}Encoding.Hits selected) :
    {stem}Cnf.Sat (fun j => selected ({stem}Encoding.group j) ({stem}Encoding.site j)) :=
  hitting_encoding_sound {stem}Clause valid pack hits

theorem {stem}_forces_miss {{selected : Nat → {typ} → Bool}}""", file=out)
        if not checked:
            print(f"    (unsat : {stem}Cnf.Unsat)", file=out)
        print(f"""    (pack : {stem}Encoding.IsPacking selected) :
    ∃ i a sites, {stem}Encoding.target i = some (a, sites) ∧ ∀ v ∈ sites, selected a v = false :=
  hitting_encoding_forces_miss {stem}Clause valid {'(' + stem + '_cnf_unsat)' if checked else 'unsat'} pack
""", file=out)
        if not is_hex and checked:
            tile_name = stem + "Tile" if r4 else "shotTile"
            print(f"""def {tile_name} (a : Nat) : List TriVert := if a = 0 then tile0 else tile1

theorem {stem}_missed_translate {{selected : Nat → TriVert → Bool}}
    (pack : {stem}Encoding.IsPacking selected) :
    ∃ z ∈ triBall 5, ∃ a < 2, ∀ p ∈ {tile_name} a,
      selected a (z.1 + p.1, z.2 + p.2) = false := by
  obtain ⟨i, a, sites, hi, hm⟩ := {stem}_forces_miss pack
  change (if i < {cutoff} ∨ i ≥ {clauses} then none
    else let j := i - {cutoff}; some (j % 2, cover j)) = some (a, sites) at hi
  split at hi <;> rename_i hr
  · contradiction
  · have he : ((i - {cutoff}) % 2, cover (i - {cutoff})) = (a, sites) :=
      Option.some.inj hi
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    let z := anchors ((i - {cutoff}) / 2)
    have hanchors : (List.range {len(centers)}).all
        (fun j => decide (triDist (0, 0) (anchors j) ≤ 5)) = true := by rfl
    have hz : z ∈ triBall 5 := mem_triBall.mpr
      (of_decide_eq_true (List.all_eq_true.mp hanchors _ (List.mem_range.mpr (by omega))))
    refine ⟨z, hz, (i - {cutoff}) % 2, by omega, ?_⟩
    intro p hp
    apply hm
    change (z.1 + p.1, z.2 + p.2) ∈
      ({tile_name} ((i - {cutoff}) % 2)).map (fun w => (z.1 + w.1, z.2 + w.2))
    exact List.mem_map.mpr ⟨p, hp, rfl⟩
""", file=out)
        print(f"end {ns}", file=out)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("r4", nargs="?", type=Path)
    args = parser.parse_args()
    root = Path(__file__).resolve().parent.parent
    if args.r4:
        root = args.r4.resolve()
        sys.path.insert(0, str(root))
        import verify_r4_all as src

        summary = json.loads((root / "proofs/r4_sharp_summary.json").read_text())
        for r in summary["shrunk"]:
            if r["lat"] == "H" and r["verified"]:
                tag, d = r["tag"], r["ds"][0]
                patch = [tuple(v) for v in r["patch_verts"]]
                covers = [sorted(src.hex_bfs([u], d // 2)) for u in patch]
                emit(root, tag, tag, [d], patch, None, covers, d <= 8, True)
        for a,b,R in [(2,3,5), (2,4,6), (3,4,8)]:
            tag = f"R4s_T_{a}_{b}_R{R}"
            emit(root, tag, tag, [a,b], src.tri_ball(R), [src.tri_tile(a),src.tri_tile(b)], None, R == 5, True)
    else:
        sys.path.insert(0, str(root / "src"))
        import generate_shot23 as src

        tiles = src.diameter_tiles()
        emit(root, "Shot23Data", "shot23_R5", [2,3], src.ball(5), [tiles[2],tiles[3]], None, True, False)


if __name__ == "__main__":
    main()
