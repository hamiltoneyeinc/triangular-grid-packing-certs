import TriangularPackingCerts.Lattice

namespace TriangularPackingCerts

open Std.Sat

private def var (k i c : Nat) := i * k + c

def directCNF (vs : Array TriVert) (d : Nat → Nat) (k : Nat) : CNF Nat :=
  let vertices := List.range vs.size
  let colors := List.range k
  ⟨((vertices.map fun i => colors.map fun c => (var k i c, true)) ++
    (vertices.flatMap fun i => vertices.flatMap fun j =>
      if i < j ∧ vs[i]! ≠ vs[j]! then
        colors.filterMap fun c =>
          if triDist vs[i]! vs[j]! ≤ d (c + 1) then
            some [(var k i c, false), (var k j c, false)]
          else none
      else [])).toArray⟩

theorem validBallColoring_satisfies_cnf {R d k} {color : TriVert → Nat}
    (h : IsBallColoring R d k color) :
    ∃ assignment, (directCNF (triBall R).toArray d k).Sat assignment := by
  let vs := (triBall R).toArray
  let assignment := fun x => decide (color vs[x / k]! = x % k + 1)
  have bit (i c : Nat) (hc : c < k) :
      assignment (var k i c) = decide (color vs[i]! = c + 1) := by
    simp [assignment, var, Nat.mul_comm i k, Nat.mul_add_div (show 0 < k by omega),
      Nat.div_eq_of_lt hc, Nat.mod_eq_of_lt hc]
  have inside (i : Nat) (hi : i ∈ List.range vs.size) :
      triDist (0, 0) vs[i]! ≤ R := by
    have hb := List.mem_range.mp hi
    apply mem_triBall.mp
    have hm : vs[i]! ∈ vs := by
      rw [getElem!_pos vs i hb]
      exact Array.mem_iff_getElem.mpr ⟨i, hb, rfl⟩
    simpa only [vs, List.mem_toArray] using hm
  refine ⟨assignment, ?_⟩
  change (directCNF vs d k).eval assignment = true
  simp only [directCNF, CNF.eval, Array.all_eq_true_iff_forall_mem, List.mem_toArray,
    List.mem_append]
  intro clause hclause
  rcases hclause with hclause | hclause
  · obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hclause
    obtain ⟨lo, hiColor⟩ := h.1 _ (inside i hi)
    let c := color vs[i]! - 1
    have hc : c < k := by dsimp [c]; omega
    have hcs : color vs[i]! = c + 1 := by dsimp [c]; omega
    exact List.any_eq_true.mpr ⟨(var k i c, true),
      List.mem_map.mpr ⟨c, List.mem_range.mpr hc, rfl⟩, by simp [bit i c hc, hcs]⟩
  · obtain ⟨i, hi, hclause⟩ := List.mem_flatMap.mp hclause
    obtain ⟨j, hj, hclause⟩ := List.mem_flatMap.mp hclause
    split at hclause <;> rename_i hij
    · obtain ⟨c, hc, hclause⟩ := List.mem_filterMap.mp hclause
      split at hclause <;> rename_i hdist
      · cases hclause
        have hc' := List.mem_range.mp hc
        simp [bit i c hc', bit j c hc']
        by_cases hci : color vs[i]! = c + 1
        · right
          intro hcj
          have hsep := h.2 _ _ (inside i hi) (inside j hj) hij.2 (hci.trans hcj.symm)
          rw [hci] at hsep
          omega
        · exact Or.inl hci
      · simp at hclause
    · simp at hclause

end TriangularPackingCerts
