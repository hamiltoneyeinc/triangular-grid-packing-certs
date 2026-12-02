import Std

namespace TriangularPackingCerts

abbrev TriVert := Int × Int

def triDist (p q : TriVert) : Nat :=
  max (p.1 - q.1).natAbs
    (max (p.2 - q.2).natAbs ((p.1 + p.2) - (q.1 + q.2)).natAbs)

@[simp] theorem triDist_self (p : TriVert) : triDist p p = 0 := by simp [triDist]

private theorem absSubComm (a b : Int) : (a - b).natAbs = (b - a).natAbs := by
  rw [show a - b = -(b - a) by omega, Int.natAbs_neg]

theorem triDist_symm (p q : TriVert) : triDist p q = triDist q p := by
  simp only [triDist, absSubComm p.1 q.1, absSubComm p.2 q.2,
    absSubComm (p.1 + p.2) (q.1 + q.2)]

theorem triDist_eq_zero_iff {p q : TriVert} : triDist p q = 0 ↔ p = q := by
  constructor
  · intro h
    have hx : (p.1 - q.1).natAbs = 0 := by unfold triDist at h; omega
    have hy : (p.2 - q.2).natAbs = 0 := by unfold triDist at h; omega
    exact Prod.ext (Int.sub_eq_zero.mp (Int.natAbs_eq_zero.mp hx))
      (Int.sub_eq_zero.mp (Int.natAbs_eq_zero.mp hy))
  · rintro rfl
    exact triDist_self p

private theorem absSubTriangle (a b c : Int) :
    (a - c).natAbs ≤ (a - b).natAbs + (b - c).natAbs := by
  simpa only [show a - b + (b - c) = a - c by omega] using
    Int.natAbs_add_le (a - b) (b - c)

theorem triDist_triangle (p q r : TriVert) : triDist p r ≤ triDist p q + triDist q r := by
  have hx := absSubTriangle p.1 q.1 r.1
  have hy := absSubTriangle p.2 q.2 r.2
  have hz := absSubTriangle (p.1 + p.2) (q.1 + q.2) (r.1 + r.2)
  unfold triDist
  omega

theorem triDist_neighbors (p q : TriVert) :
    triDist p q = 1 ↔ (q.1 - p.1, q.2 - p.2) ∈
      ([(1, 0), (-1, 0), (0, 1), (0, -1), (1, -1), (-1, 1)] : List TriVert) := by
  have hsum : q.1 + q.2 - (p.1 + p.2) = (q.1 - p.1) + (q.2 - p.2) := by omega
  rw [triDist_symm p q]
  unfold triDist
  rw [hsum]
  simp only [List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq]
  omega

def IsPackingColoringOn (s : TriVert → Prop) (d : Nat → Nat) (k : Nat)
    (c : TriVert → Nat) : Prop :=
  (∀ v, s v → 1 ≤ c v ∧ c v ≤ k) ∧
  (∀ u v, s u → s v → u ≠ v → c u = c v → triDist u v > d (c u))

def IsPackingColoring (d : Nat → Nat) (k : Nat) (c : TriVert → Nat) : Prop :=
  (∀ v, 1 ≤ c v ∧ c v ≤ k) ∧
  (∀ u v, u ≠ v → c u = c v → triDist u v > d (c u))

def IsBallColoring (R : Nat) := IsPackingColoringOn (fun v => triDist (0, 0) v ≤ R)

theorem exists_coloring_ball_of_lattice {d k} (R : Nat)
    (h : ∃ c, IsPackingColoring d k c) : ∃ c, IsBallColoring R d k c := by
  obtain ⟨c, hcolors, hsep⟩ := h
  exact ⟨c, fun v _ => hcolors v, fun u v _ _ => hsep u v⟩

def dist23 (c : Nat) : Nat := 2 + (c - 1) / 3

def distS2 (c : Nat) : Nat := max 1 (c - 1)

def intRange (R : Nat) : List Int :=
  (List.range (2 * R + 1)).map fun (i : Nat) => (i : Int) - R

theorem mem_intRange {x : Int} {R : Nat} : x ∈ intRange R ↔ x.natAbs ≤ R := by
  simp only [intRange, List.mem_map, List.mem_range]
  constructor
  · rintro ⟨i, hi, rfl⟩
    omega
  · intro h
    exact ⟨(x + R).toNat, by omega, by omega⟩

def triBall (R : Nat) : List TriVert :=
  (intRange R).flatMap fun x =>
    (intRange R).filterMap fun y =>
      if triDist (0, 0) (x, y) ≤ R then some (x, y) else none

theorem mem_triBall {p : TriVert} {R : Nat} :
    p ∈ triBall R ↔ triDist (0, 0) p ≤ R := by
  obtain ⟨x, y⟩ := p
  simp only [triBall, List.mem_flatMap, List.mem_filterMap, mem_intRange]
  constructor
  · rintro ⟨u, _, v, _, h⟩
    split at h <;> simp_all
  · intro h
    have hx : x.natAbs ≤ R := by unfold triDist at h; simp at h; omega
    have hy : y.natAbs ≤ R := by unfold triDist at h; simp at h; omega
    exact ⟨x, hx, y, hy, by simp [h]⟩

def periodicColorWith (lookup : Nat → Nat) (a b : Nat) (p : TriVert) : Nat :=
  lookup ((p.1 % (a : Int)).toNat * b + (p.2 % (b : Int)).toNat)

def periodicColor (tbl : Array Nat) := periodicColorWith (fun i => tbl[i]!)

def checkCellWith (lookup : Nat → Nat) (a b : Nat) (d : Nat → Nat) (q r : Nat) : Bool :=
  let c := lookup (q * b + r)
  (triBall (d c)).all fun (dx, dy) =>
    (dx == 0 && dy == 0) ||
      periodicColorWith lookup a b ((q : Int) + dx, (r : Int) + dy) != c

def checkPeriodicRowWith (lookup : Nat → Nat) (a b : Nat) (d : Nat → Nat) (q : Nat) : Bool :=
  (List.range b).all (checkCellWith lookup a b d q)

def checkPeriodic (tbl : Array Nat) (a b : Nat) (d : Nat → Nat) : Bool :=
  (List.range a).all (checkPeriodicRowWith (fun i => tbl[i]!) a b d)

private theorem modToNatLt (x : Int) {a : Nat} (ha : 0 < a) :
    (x % (a : Int)).toNat < a := by
  have := Int.emod_lt_of_pos x (show 0 < (a : Int) by omega)
  omega

private theorem ofModToNat (x : Int) {a : Nat} (ha : 0 < a) :
    ((x % (a : Int)).toNat : Int) = x % (a : Int) := by
  have := Int.emod_nonneg x (show (a : Int) ≠ 0 by omega)
  omega

theorem periodic_lift_sound {tbl : Array Nat} {a b k : Nat} {d : Nat → Nat}
    (ha : 0 < a) (hb : 0 < b) (hlen : tbl.size = a * b)
    (hcolors : ∀ i < tbl.size, 1 ≤ tbl[i]! ∧ tbl[i]! ≤ k)
    (hcheck : checkPeriodic tbl a b d = true) :
    IsPackingColoring d k (periodicColor tbl a b) := by
  constructor
  · intro v
    have hx := modToNatLt v.1 ha
    have hy := modToNatLt v.2 hb
    apply hcolors
    rw [hlen]
    calc
      _ < (v.1 % (a : Int)).toNat * b + b := Nat.add_lt_add_left hy _
      _ ≤ a * b := by rw [← Nat.succ_mul]; exact Nat.mul_le_mul_right b hx
  · intro u v hne heq
    apply Nat.lt_of_not_ge
    intro hclose
    let q := (u.1 % (a : Int)).toNat
    let r := (u.2 % (b : Int)).toNat
    have hrow := List.all_eq_true.mp hcheck q (List.mem_range.mpr (modToNatLt u.1 ha))
    have hcell := List.all_eq_true.mp hrow r (List.mem_range.mpr (modToNatLt u.2 hb))
    have hd : triDist (0, 0) (v.1 - u.1, v.2 - u.2) = triDist u v := by
      unfold triDist
      simp only [Int.zero_add]
      congr 2 <;> omega
    have hmem : (v.1 - u.1, v.2 - u.2) ∈ triBall (d tbl[q * b + r]!) :=
      mem_triBall.mpr (by rw [hd]; exact hclose)
    have hoff := List.all_eq_true.mp hcell _ hmem
    change (((v.1 - u.1 == 0) && (v.2 - u.2 == 0)) ||
      periodicColor tbl a b ((q : Int) + (v.1 - u.1), (r : Int) + (v.2 - u.2)) !=
        periodicColor tbl a b u) = true at hoff
    have hwrap : periodicColor tbl a b ((q : Int) + (v.1 - u.1), (r : Int) + (v.2 - u.2)) =
        periodicColor tbl a b v := by
      simp only [periodicColor, periodicColorWith, q, r, ofModToNat _ ha, ofModToNat _ hb,
        Int.emod_add_emod]
      rw [show u.1 + (v.1 - u.1) = v.1 by omega, show u.2 + (v.2 - u.2) = v.2 by omega]
    rw [hwrap, ← heq] at hoff
    simp at hoff
    exact hne (Prod.ext (by omega) (by omega))

end TriangularPackingCerts
