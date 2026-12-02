import Std

namespace TriangularPackingCerts

open Std.Sat

structure HittingEncoding (V : Type) where
  dist : V → V → Nat
  site : Nat → V
  group : Nat → Nat
  threshold : Nat → Nat
  target : Nat → Option (Nat × List V)

def HittingEncoding.IsPacking {V : Type} (e : HittingEncoding V)
    (selected : Nat → V → Bool) : Prop :=
  (∀ p a b, a ≠ b → selected a p = true → selected b p = false) ∧
  (∀ a p q, p ≠ q → e.dist p q ≤ e.threshold a →
    selected a p = true → selected a q = false)

def HittingEncoding.Hits {V : Type} (e : HittingEncoding V)
    (selected : Nat → V → Bool) : Prop :=
  ∀ i a sites, e.target i = some (a, sites) → ∃ v ∈ sites, selected a v = true

def HittingEncoding.validClause {V : Type} [DecidableEq V] (e : HittingEncoding V)
    (i : Nat) (cl : CNF.Clause Nat) : Bool :=
  match e.target i with
  | some (a, sites) =>
    decide (cl.map (fun l => (e.group l.1, e.site l.1, l.2)) =
      sites.map (fun v => (a, v, true)))
  | none => match cl with
    | [(x, false), (y, false)] =>
      decide ((e.site x = e.site y ∧ e.group x ≠ e.group y) ∨
        (e.group x = e.group y ∧ e.site x ≠ e.site y ∧
          e.dist (e.site x) (e.site y) ≤ e.threshold (e.group x)))
    | _ => false

private theorem validClause_sat {V : Type} [DecidableEq V] {e : HittingEncoding V}
    {selected : Nat → V → Bool} (pack : e.IsPacking selected) (hits : e.Hits selected)
    {i : Nat} {cl : CNF.Clause Nat} (h : e.validClause i cl = true) :
    cl.eval (fun j => selected (e.group j) (e.site j)) = true := by
  unfold HittingEncoding.validClause at h
  split at h
  next a sites heq =>
    have hm := of_decide_eq_true h
    obtain ⟨v, hv, hs⟩ := hits i a sites heq
    have hmap : (a, v, true) ∈ cl.map (fun l => (e.group l.1, e.site l.1, l.2)) :=
      hm ▸ List.mem_map.mpr ⟨v, hv, rfl⟩
    obtain ⟨⟨j, pol⟩, hj, info⟩ := List.mem_map.mp hmap
    simp only [Prod.mk.injEq] at info
    exact List.any_eq_true.mpr ⟨(j, pol), hj, by simp [info.1, info.2.1, info.2.2, hs]⟩
  next _ =>
    split at h
    next x y =>
      have hval := of_decide_eq_true h
      by_cases hx : selected (e.group x) (e.site x) = true
      · have hy : selected (e.group y) (e.site y) = false := by
          rcases hval with ⟨hp, hg⟩ | ⟨hg, hp, ht⟩
          · rw [← hp]
            exact pack.1 _ _ _ hg hx
          · rw [← hg]
            exact pack.2 _ _ _ hp ht hx
        simp [hy]
      · simp [Bool.eq_false_iff.mpr hx]
    next => contradiction

theorem hitting_encoding_sound {V : Type} [DecidableEq V]
    {e : HittingEncoding V} {selected : Nat → V → Bool} {n : Nat}
    (clause : Nat → CNF.Clause Nat)
    (valid : ∀ i < n, e.validClause i (clause i) = true)
    (pack : e.IsPacking selected) (hits : e.Hits selected) :
    (⟨Array.ofFn (fun i : Fin n => clause i)⟩ : CNF Nat).Sat
      (fun j => selected (e.group j) (e.site j)) := by
  apply Array.all_eq_true.mpr
  intro i hi
  simp only [Array.getElem_ofFn]
  exact validClause_sat pack hits (valid i (by simpa using hi))

def checkClauseBlock {V : Type} [DecidableEq V] (e : HittingEncoding V)
    (input : Nat → CNF.Clause Nat) (n block : Nat) : Bool :=
  (List.range' (64 * block) 64).all fun i => i ≥ n || e.validClause i (input i)

theorem valid_of_blocks {V : Type} [DecidableEq V] (e : HittingEncoding V)
    (input : Nat → CNF.Clause Nat) (n : Nat)
    (h : (List.range ((n + 63) / 64)).all (checkClauseBlock e input n) = true) :
    ∀ i < n, e.validClause i (input i) = true := by
  intro i hi
  have hblock : i / 64 ∈ List.range ((n + 63) / 64) := List.mem_range.mpr (by omega)
  have hloc : i ∈ List.range' (64 * (i / 64)) 64 := List.mem_range'_1.mpr (by omega)
  have hv := List.all_eq_true.mp (List.all_eq_true.mp h _ hblock) i hloc
  simpa [Nat.not_le.mpr hi] using hv

theorem hitting_encoding_forces_miss {V : Type} [DecidableEq V]
    {e : HittingEncoding V} {selected : Nat → V → Bool} {n : Nat}
    (input : Nat → CNF.Clause Nat)
    (valid : ∀ i < n, e.validClause i (input i) = true)
    (unsat : (⟨Array.ofFn (fun i : Fin n => input i)⟩ : CNF Nat).Unsat)
    (pack : e.IsPacking selected) :
    ∃ i a sites, e.target i = some (a, sites) ∧ ∀ v ∈ sites, selected a v = false := by
  classical
  by_cases ht : e.Hits selected
  · have hs := hitting_encoding_sound input valid pack ht
    have hf := unsat (fun j => selected (e.group j) (e.site j))
    exact False.elim (Bool.noConfusion (hf.symm.trans hs))
  · unfold HittingEncoding.Hits at ht
    simp only [Classical.not_forall, not_exists] at ht
    obtain ⟨i, a, sites, he, hf⟩ := ht
    exact ⟨i, a, sites, he, fun v hv => Bool.eq_false_iff.mpr (fun h => hf v ⟨hv, h⟩)⟩

end TriangularPackingCerts
