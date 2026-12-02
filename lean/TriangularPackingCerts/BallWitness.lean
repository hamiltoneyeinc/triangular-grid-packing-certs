import TriangularPackingCerts.Lattice

namespace TriangularPackingCerts

abbrev Entry := TriVert × Nat

def checkBallEntry (entries : List Entry) (d : Nat → Nat) (k : Nat) (v : Entry) : Bool :=
  (decide (1 ≤ v.2 ∧ v.2 ≤ k)) && entries.all fun u =>
    v.1 == u.1 || v.2 != u.2 || decide (d v.2 < triDist v.1 u.1)

theorem ball_witness_sound {R k : Nat} {d : Nat → Nat} {entries : List Entry}
    (hcover : entries.map Prod.fst = triBall R)
    (h : entries.all (checkBallEntry entries d k) = true) :
    ∃ c, IsBallColoring R d k c := by
  let chosen := fun v => entries.find? (fun e => e.1 == v)
  let color := fun v => ((chosen v).getD ((0, 0), 0)).2
  have entry (v : TriVert) (hv : triDist (0, 0) v ≤ R) : (v, color v) ∈ entries := by
    have hm : v ∈ entries.map Prod.fst := hcover ▸ mem_triBall.mpr hv
    obtain ⟨e, he, hve⟩ := List.mem_map.mp hm
    cases hh : chosen v with
    | none =>
      have hfail := List.find?_eq_none.mp hh e he
      simp [hve] at hfail
    | some f =>
      have hf := List.mem_of_find?_eq_some hh
      have ht := List.find?_some (p := fun e : Entry => e.1 == v) (a := f) hh
      have hfv : f.1 = v := eq_of_beq ht
      simp only [color, hh, Option.getD_some]
      simpa only [← hfv, Prod.eta] using hf
  have row (v : TriVert) (hv : triDist (0, 0) v ≤ R) :=
    Bool.and_eq_true_iff.mp (List.all_eq_true.mp h _ (entry v hv))
  refine ⟨color, fun v hv => of_decide_eq_true (row v hv).1, ?_⟩
  intro u v hu hv huv heq
  have hpair := List.all_eq_true.mp (row u hu).2 _ (entry v hv)
  simpa [huv, heq] using hpair

end TriangularPackingCerts
