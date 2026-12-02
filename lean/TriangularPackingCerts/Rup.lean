import Std

namespace TriangularPackingCerts

open Std.Sat

private def complement (l : Nat × Bool) : Nat × Bool := (l.1, !l.2)

private def code (l : Nat × Bool) : Nat := 2 * l.1 + l.2.toNat

private theorem code_injective {a b : Nat × Bool} (h : code a = code b) : a = b := by
  cases a with | mk a p =>
  cases b with | mk b q =>
  cases p <;> cases q <;> simp [code, Bool.toNat] at h ⊢ <;> omega

private def mark (m : Nat) (l : Nat × Bool) : Nat := m ||| (1 <<< code l)

private theorem mark_sound {m : Nat} {l : Nat × Bool} {a : Nat → Bool}
    (hm : ∀ x, m.testBit (code x) = true → a x.1 ≠ x.2)
    (hl : a l.1 ≠ l.2) :
    ∀ x, (mark m l).testBit (code x) = true → a x.1 ≠ x.2 := by
  intro x hx
  rw [mark, Nat.testBit_or, Bool.or_eq_true] at hx
  rcases hx with hx | hx
  · exact hm _ hx
  · have hshift : 1 <<< code l = 2 ^ code l := by simp [Nat.shiftLeft_eq]
    rw [hshift, Nat.testBit_two_pow, decide_eq_true_eq] at hx
    rwa [← code_injective hx]

private def rupCheckFrom (pending : Nat) : List (CNF.Clause Nat) → Bool
  | [] => false
  | c :: cs =>
    match c.filter (fun l => !pending.testBit (code l)) with
    | [] => true
    | [l] => rupCheckFrom (mark pending (complement l)) cs
    | _ => false

def rupCheck (goal : CNF.Clause Nat) (hints : List (CNF.Clause Nat)) : Bool :=
  rupCheckFrom (goal.foldl mark 0) hints

inductive TrueClauses (a : Nat → Bool) : List (CNF.Clause Nat) → Prop
  | nil : TrueClauses a []
  | cons : c.eval a = true → TrueClauses a cs → TrueClauses a (c :: cs)

private theorem rupContradiction {a : Nat → Bool} {cs : List (CNF.Clause Nat)}
    (hs : TrueClauses a cs) (pending : Nat)
    (hf : ∀ l, pending.testBit (code l) = true → a l.1 ≠ l.2)
    (hc : rupCheckFrom pending cs = true) : False := by
  induction hs generalizing pending with
  | nil => simp [rupCheckFrom] at hc
  | @cons cs c ht _ ih =>
    obtain ⟨l, hl, hltrue⟩ := List.any_eq_true.mp ht
    have htrue : a l.1 = l.2 := eq_of_beq hltrue
    have hmem : l ∈ c.filter (fun l => !pending.testBit (code l)) := by
      apply List.mem_filter.mpr
      exact ⟨hl, by simpa using fun hm => hf l hm htrue⟩
    unfold rupCheckFrom at hc
    split at hc
    next hzero => rw [hzero] at hmem; exact List.not_mem_nil hmem
    next unit hone =>
      rw [hone, List.mem_singleton] at hmem
      subst unit
      exact ih _ (mark_sound hf (by simp [complement, htrue])) hc
    next => contradiction

theorem rup_sound {a : Nat → Bool} {goal : CNF.Clause Nat}
    {hints : List (CNF.Clause Nat)} (h : rupCheck goal hints = true)
    (hs : TrueClauses a hints) : goal.eval a = true := by
  by_cases htrue : goal.eval a = true
  · exact htrue
  exfalso
  have hfalse : ∀ l ∈ goal, a l.1 ≠ l.2 := by
    intro l hl heq
    exact htrue (List.any_eq_true.mpr ⟨l, hl, by simp [heq]⟩)
  have foldSound (g : CNF.Clause Nat) (m : Nat)
      (hg : ∀ l ∈ g, a l.1 ≠ l.2)
      (hm : ∀ l, m.testBit (code l) = true → a l.1 ≠ l.2) :
      ∀ l, (g.foldl mark m).testBit (code l) = true → a l.1 ≠ l.2 := by
    induction g generalizing m with
    | nil => exact hm
    | cons l ls ih =>
      exact ih _ (fun x hx => hg x (List.mem_cons_of_mem _ hx))
        (mark_sound hm (hg l List.mem_cons_self))
  exact rupContradiction hs _ (foldSound goal 0 hfalse (by simp)) h

end TriangularPackingCerts
