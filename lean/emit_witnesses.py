#!/usr/bin/env python3
"""Transcribe the archived periodic and finite triangular packing witnesses."""

import json
from pathlib import Path


def periodic(out, source, name, distance, theorem):
    w = json.loads(source.read_text())
    a, b, s = (w["lattice"][key] for key in ("a", "b", "s"))
    k = w["k"]
    colors = {(x, y): c for x, y, c in w["coloring"]}
    assert not s and len(colors) == a * b
    data = sum(colors[x, y] << (5 * (x * b + y)) for x in range(a) for y in range(b))
    assert all(0 < c < 32 for c in colors.values())
    print(f"-- {source.name}, 5 bits per color in q-major order.", file=out)
    print(f"private def {name} (i : Nat) : Nat :=",
          f"\n  if i < {a*b} then (0x{data:x} >>> (5 * i)) % 32 else 0\n", file=out)
    print(f"private def {name}Table := Array.ofFn (fun i : Fin {a*b} => {name} i)\n", file=out)
    print(f"private theorem {name}Lookup : (fun i => {name}Table[i]!) = {name} := by", file=out)
    print(f"  funext i\n  by_cases hi : i < {a*b}", file=out)
    print(f"  · rw [getElem!_pos _ _ (by simpa [{name}Table] using hi)]", file=out)
    print(f"    simp [{name}Table]", file=out)
    print(f"  · rw [getElem!_neg _ _ (by simpa [{name}Table] using hi)]", file=out)
    print(f"    simp [{name}, hi]\n", file=out)
    checker = f"checkPeriodicRowWith {name} {a} {b} {distance}"
    for i in range(a):
        print(f"private theorem {name}Row{i} : {checker} {i} = true := by rfl", file=out)
    print(f"\ntheorem {theorem} : ∃ c : TriVert → Nat, IsPackingColoring {distance} {k} c := by", file=out)
    print(f"  refine ⟨_, periodic_lift_sound (a := {a}) (b := {b}) (tbl := {name}Table)", file=out)
    print("    (by decide) (by decide) (by simp [" + name + "Table]) ?_ ?_⟩", file=out)
    print(f"  · rw [show {name}Table.size = {a*b} by simp [{name}Table]]", file=out)
    print(f"    have h : (List.range {a*b}).all (fun i => decide (1 ≤ {name} i ∧ {name} i ≤ {k})) = true := by rfl", file=out)
    print("    intro i hi", file=out)
    print(f"    change 1 ≤ (fun j => {name}Table[j]!) i ∧ (fun j => {name}Table[j]!) i ≤ {k}", file=out)
    print(f"    rw [{name}Lookup]", file=out)
    print("    exact of_decide_eq_true (List.all_eq_true.mp h _ (List.mem_range.mpr hi))", file=out)
    print(f"  · unfold checkPeriodic\n    rw [{name}Lookup]", file=out)
    print(f"    change ([{', '.join(map(str, range(a)))}] : List Nat).all ({checker}) = true", file=out)
    print("    simp only [List.all_cons, List.all_nil, Bool.and_self,",
          ", ".join(f"{name}Row{i}" for i in range(a)) + "]\n", file=out)


def finite(out, source):
    w = json.loads(source.read_text())
    r, k = w["radius"], w["k"]
    name = f"witnessB{r}"
    data = sorted(w["coloring"])
    assert [(x, y) for x, y, _ in data] == [
        (x, y) for x in range(-r, r+1) for y in range(-r, r+1) if abs(x+y) <= r
    ]
    print(f"-- {source.name}, in lexicographic order.", file=out)
    blocks = []
    for i in range(0, len(data), 8):
        block = f"{name}Block{i//8}"
        blocks.append(block)
        entries = ", ".join(f"(({x}, {y}), {c})" for x, y, c in data[i:i+8])
        print(f"private def {block} : List Entry := [{entries}]", file=out)
    print(f"private def {name} := {' ++ '.join(blocks)}", file=out)
    checker = f"checkBallEntry {name} distS2 {k}"
    for block in blocks:
        print(f"private theorem {block}Ok : {block}.all ({checker}) = true := by rfl", file=out)
    print(f"\ntheorem chi_S2_B{r}_le_{k} : ∃ c, IsBallColoring {r} distS2 {k} c := by", file=out)
    print(f"  apply ball_witness_sound (entries := {name}) (by rfl)", file=out)
    if len(blocks) == 1:
        print(f"  exact {blocks[0]}Ok\n", file=out)
    else:
        print(f"  change ({' ++ '.join(blocks)}).all ({checker}) = true", file=out)
        print("  simp only [List.all_append, Bool.and_self,",
              ", ".join(f"{b}Ok" for b in blocks) + "]\n", file=out)


if __name__ == "__main__":
    root = Path(__file__).resolve().parent
    proofs = root.parent / "proofs"
    with (root / "TriangularPackingCerts/UpperBounds.lean").open("w") as out:
        print("import TriangularPackingCerts.BallWitness\n\nnamespace TriangularPackingCerts\n", file=out)
        print("set_option maxRecDepth 8192\nset_option maxHeartbeats 0\n", file=out)
        periodic(out, proofs / "witnesses/tri_23_packing_k21_H14_0_28.json",
                 "witness23", "dist23", "chi_23_tri_le_21")
        periodic(out, proofs / "witnesses/tri_s2_packing_k18_H24_0_48.json",
                 "witnessS2", "distS2", "chi_S2_tri_le_18")
        for source in sorted((proofs / "finite_balls_s2").glob("B*_witness.json")):
            finite(out, source)
        print("end TriangularPackingCerts", file=out)
