import TriangularPackingCerts.LowerBoundLRAT

namespace TriangularPackingCerts

set_option maxRecDepth 8192

private def pairs (xs : List α) (ys : List β) : List (α × β) :=
  xs.flatMap fun x => ys.map fun y => (x, y)

private theorem mem_pairs {xs : List α} {ys : List β} {x : α} {y : β} :
    (x, y) ∈ pairs xs ys ↔ x ∈ xs ∧ y ∈ ys := by
  simp [pairs, List.mem_flatMap, List.mem_map, and_left_comm, eq_comm]

private theorem length_pairs (xs : List α) (ys : List β) :
    (pairs xs ys).length = xs.length * ys.length := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    change ((ys.map fun y => (x, y)) ++ pairs xs ys).length = _
    simp only [List.length_append, List.length_map, ih, List.length_cons, Nat.succ_mul]
    omega

private theorem nodup_image {xs : List α} {f : α → β} (hd : xs.Nodup)
    (hi : ∀ x ∈ xs, ∀ y ∈ xs, f x = f y → x = y) : (xs.map f).Nodup := by
  induction xs with
  | nil => exact List.nodup_nil
  | cons x xs ih =>
    rw [List.nodup_cons] at hd
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hd.2 (fun a ha b hb => hi a (.tail _ ha) b (.tail _ hb))⟩
    intro hm
    obtain ⟨y, hy, hye⟩ := List.mem_map.mp hm
    exact hd.1 ((hi y (.tail _ hy) x List.mem_cons_self hye) ▸ hy)

private theorem nodup_pairs {xs : List α} {ys : List β}
    (hx : xs.Nodup) (hy : ys.Nodup) : (pairs xs ys).Nodup := by
  induction xs with
  | nil => exact List.nodup_nil
  | cons x xs ih =>
    rw [List.nodup_cons] at hx
    change ((ys.map fun y => (x, y)) ++ pairs xs ys).Nodup
    apply List.nodup_append.mpr
    refine ⟨nodup_image hy (fun a _ b _ h => congrArg Prod.snd h), ih hx.2, ?_⟩
    intro v hv w hw he
    obtain ⟨y, _, rfl⟩ := List.mem_map.mp hv
    subst w
    exact hx.1 (mem_pairs.mp hw).1

private def box (R : Nat) := pairs (intRange R) (intRange R)

private theorem mem_box {R : Nat} {p : TriVert} :
    p ∈ box R ↔ p.1.natAbs ≤ R ∧ p.2.natAbs ≤ R := by
  cases p
  simp only [box, mem_pairs, mem_intRange]

private theorem nodup_box (R : Nat) : (box R).Nodup := by
  have h : (intRange R).Nodup := nodup_image List.nodup_range (by
    intro x _ y _ he
    omega)
  exact nodup_pairs h h

private theorem length_box (R : Nat) : (box R).length = (2 * R + 1) * (2 * R + 1) := by
  simp [box, length_pairs, intRange]

private def plus (p q : TriVert) : TriVert := (p.1 + q.1, p.2 + q.2)
private def minus (p q : TriVert) : TriVert := (p.1 - q.1, p.2 - q.2)

private theorem plus_minus (p t : TriVert) : plus (minus p t) t = p := by
  apply Prod.ext <;> simp [plus, minus]

private theorem plus_isometry (p q z : TriVert) : triDist (plus z p) (plus z q) = triDist p q := by
  unfold triDist plus
  congr 2 <;> omega

private def colorClass (R : Nat) (c : TriVert → Nat) (i : Nat) :=
  (box R).filter fun p => c p == i

private def hit (R : Nat) (c : TriVert → Nat) (i : Nat) (tile : List TriVert) (z : TriVert) :=
  tile.any fun t => decide (plus z t ∈ box R ∧ c (plus z t) = i)

private def misses (R U : Nat) (c : TriVert → Nat) (i : Nat) (tile : List TriVert) :=
  (box U).filter fun z => decide (¬ hit R c i tile z = true)

private theorem tile_cap {R : Nat} {c : TriVert → Nat} (hc : IsPackingColoring dist23 14 c)
    (i : Nat) (tile : List TriVert) (nodup : tile.Nodup)
    (inside : ∀ t ∈ tile, t ∈ box 3)
    (diam : ∀ t ∈ tile, ∀ s ∈ tile, triDist t s ≤ dist23 i) :
    (colorClass R c i).length * tile.length + (misses R (R + 3) c i tile).length ≤
      (box (R + 3)).length := by
  classical
  let src := pairs (colorClass R c i) tile
  let anchor : TriVert × TriVert → TriVert := fun p => minus p.1 p.2
  have hnd : src.Nodup := nodup_pairs ((nodup_box R).filter _) nodup
  have hinj (p : TriVert × TriVert) (hp : p ∈ src)
      (q : TriVert × TriVert) (hq : q ∈ src) (h : anchor p = anchor q) : p = q := by
    rcases p with ⟨p,t⟩
    rcases q with ⟨q,s⟩
    have ⟨hp, ht⟩ := mem_pairs.mp hp
    have ⟨hq, hs⟩ := mem_pairs.mp hq
    have ep : c p = i := eq_of_beq (List.mem_filter.mp hp).2
    have eq : c q = i := eq_of_beq (List.mem_filter.mp hq).2
    have hh : triDist p q = triDist t s := by
      rw [← plus_minus p t, ← plus_minus q s]
      change minus p t = minus q s at h
      rw [h, plus_isometry]
    have e : p = q := by
      by_cases h' : p = q
      · exact h'
      have hd := hc.2 p q h' (ep.trans eq.symm)
      have hd' := diam t ht s hs
      rw [ep, hh] at hd
      omega
    subst q
    have hx := congrArg Prod.fst h
    have hy := congrArg Prod.snd h
    have ets : t = s := by
      apply Prod.ext <;> simp [anchor, minus] at hx hy <;> omega
    subst s
    rfl
  have hsub : src.map anchor ⊆ (box (R + 3)).filter (hit R c i tile) := by
    intro z hz
    obtain ⟨⟨p,t⟩, hp, rfl⟩ := List.mem_map.mp hz
    obtain ⟨hp, ht⟩ := mem_pairs.mp hp
    have ⟨hp, hcolor⟩ := List.mem_filter.mp hp
    have ht' := mem_box.mp (inside t ht)
    have hp' := mem_box.mp hp
    apply List.mem_filter.mpr
    constructor
    · apply mem_box.mpr
      simp only [anchor, minus]
      omega
    · exact List.any_eq_true.mpr ⟨t, ht,
        by simpa [anchor, plus_minus] using And.intro hp (eq_of_beq hcolor)⟩
  have hb := (nodup_image hnd hinj).length_le_of_subset hsub
  rw [List.length_map, length_pairs] at hb
  have hs := List.length_eq_countP_add_countP (hit R c i tile) (l := box (R + 3))
  simp only [List.countP_eq_length_filter] at hs
  change (box (R + 3)).length = _ + (misses R (R + 3) c i tile).length at hs
  omega

private theorem pair_miss {R : Nat} {c : TriVert → Nat} (hc : IsPackingColoring dist23 14 c)
    (hR : 2 ≤ R)
    {i j : Nat} (hi : dist23 i = 2) (hj : dist23 j = 3) (hne : i ≠ j) :
    (box (R - 2)).length ≤ (triBall 5).length *
      ((misses R (R + 3) c i (shotTile 0)).length + (misses R (R + 3) c j (shotTile 1)).length) := by
  classical
  let label := fun a : Nat => if a = 0 then i else j
  let select := fun (w : TriVert) (a : Nat) (v : TriVert) =>
    decide (a < 2 ∧ plus w v ∈ box R ∧ c (plus w v) = label a)
  have hp (w : TriVert) : shot23_R5Encoding.IsPacking (select w) := by
    constructor
    · intro p a b hab ha
      apply Bool.eq_false_iff.mpr
      intro hb
      have ha' := of_decide_eq_true ha
      have hb' := of_decide_eq_true hb
      have hlabel := ha'.2.2.symm.trans hb'.2.2
      have hcases : (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0) := by omega
      rcases hcases with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact hne (by simpa [label] using hlabel)
      · exact hne (by simpa [label] using hlabel.symm)
    · intro a p q hpq hdist ha
      apply Bool.eq_false_iff.mpr
      intro hb
      have ha' := of_decide_eq_true ha
      have hb' := of_decide_eq_true hb
      have hne' : plus w p ≠ plus w q := by
        intro h
        apply hpq
        have hx := congrArg Prod.fst h
        have hy := congrArg Prod.snd h
        apply Prod.ext <;> simp only [plus] at hx hy <;> omega
      have hsep := hc.2 _ _ hne' (ha'.2.2.trans hb'.2.2.symm)
      have he : shot23_R5Encoding.threshold a = dist23 (label a) := by
        change (if a = 0 then 2 else 3) = dist23 (label a)
        by_cases h : a = 0 <;> simp [label, h, hi, hj]
      rw [he, ← ha'.2.2] at hdist
      change triDist p q ≤ _ at hdist
      rw [← plus_isometry p q w] at hdist
      omega
  let missed0 := misses R (R + 3) c i (shotTile 0)
  let missed1 := misses R (R + 3) c j (shotTile 1)
  let slots := pairs (triBall 5) ((missed0.map fun u => (false, u)) ++
    (missed1.map fun u => (true, u)))
  let recover := fun t : TriVert × Bool × TriVert => minus t.2.2 t.1
  have hasSlot (w : TriVert) (hw : w ∈ box (R - 2)) :
      ∃ t ∈ slots, recover t = w := by
    obtain ⟨z, hz, a, ha, hm⟩ := shot23_R5_missed_translate (hp w)
    have hz' := mem_triBall.mp hz
    simp [triDist] at hz'
    have hwu := mem_box.mp hw
    have hu : plus w z ∈ box (R + 3) := by
      apply mem_box.mpr
      simp only [plus]
      omega
    have hmiss : plus w z ∈ misses R (R + 3) c (label a) (shotTile a) := by
      apply List.mem_filter.mpr
      refine ⟨hu, ?_⟩
      simp only [decide_eq_true_eq, hit, List.any_eq_true]
      rintro ⟨t, ht, hhit⟩
      have ht' := hm t ht
      change select w a (plus z t) = false at ht'
      have e : plus w (plus z t) = plus (plus w z) t := by
        apply Prod.ext <;> simp only [plus] <;> omega
      simp only [select, decide_eq_false_iff_not, e] at ht'
      exact ht' ⟨ha, hhit⟩
    have hrec : minus (plus w z) z = w := by
      apply Prod.ext <;> simp [plus, minus]
    by_cases h : a = 0
    · subst a
      exact ⟨(z, false, plus w z), mem_pairs.mpr ⟨hz, List.mem_append_left _
        (List.mem_map.mpr ⟨_, hmiss, rfl⟩)⟩, hrec⟩
    · have e : a = 1 := by omega
      subst a
      exact ⟨(z, true, plus w z), mem_pairs.mpr ⟨hz, List.mem_append_right _
        (List.mem_map.mpr ⟨_, hmiss, rfl⟩)⟩, hrec⟩
  let f := fun w => if h : w ∈ box (R - 2) then Classical.choose (hasSlot w h) else default
  have hf (w : TriVert) (hw : w ∈ box (R - 2)) : f w ∈ slots ∧ recover (f w) = w := by
    simp only [f, dif_pos hw]
    exact Classical.choose_spec (hasSlot w hw)
  have nd := nodup_image (f := f) (nodup_box (R - 2)) (fun w hw v hv he =>
    (hf w hw).2.symm.trans ((congrArg recover he).trans (hf v hv).2))
  have hsub : (box (R - 2)).map f ⊆ slots := by
    intro x hx
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hx
    exact (hf w hw).1
  simpa only [List.length_map, slots, length_pairs, List.length_append, List.length_map]
    using nd.length_le_of_subset hsub

private def tileCheck (d : Nat) (tile : List TriVert) : Bool :=
  tile.all fun t => decide (t.1.natAbs ≤ 3 ∧ t.2.natAbs ≤ 3) &&
    tile.all (fun s => decide (triDist t s ≤ d))

private theorem tile_cap_checked {R i : Nat} {c : TriVert → Nat}
    (hc : IsPackingColoring dist23 14 c) (tile : List TriVert)
    (hn : tile.Nodup) (hv : tileCheck (dist23 i) tile = true) :
    (colorClass R c i).length * tile.length + (misses R (R + 3) c i tile).length ≤
      (box (R + 3)).length :=
  tile_cap hc i tile hn
    (fun t ht => mem_box.mpr (of_decide_eq_true
      (Bool.and_eq_true_iff.mp (List.all_eq_true.mp hv t ht)).1))
    (fun t ht s hs => of_decide_eq_true
      (List.all_eq_true.mp (Bool.and_eq_true_iff.mp (List.all_eq_true.mp hv t ht)).2 s hs))

private def colorCounts {V : Type} (ball : List V) (k : Nat) (color : V → Nat) : List Nat :=
  (List.range' 1 k).map fun i => ball.countP fun v => color v == i

private theorem sum_add_map (is : List Nat) (f g : Nat → Nat) :
    (is.map fun i => f i + g i).sum = (is.map f).sum + (is.map g).sum := by
  induction is with
  | nil => rfl
  | cons i is ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    omega

private theorem sum_indicator (is : List Nat) (i : Nat) :
    (is.map fun j => if i == j then 1 else 0).sum = is.count i := by
  induction is with
  | nil => rfl
  | cons j js ih =>
    simp only [List.map_cons, List.sum_cons, List.count_cons, beq_iff_eq] at ih ⊢
    rw [ih]
    by_cases h : i = j
    · subst j; simp [Nat.add_comm]
    · simp [h, Ne.symm h]

private theorem sum_colorCounts {V : Type} (ball : List V) (k : Nat) (color : V → Nat)
    (h : ∀ v ∈ ball, 1 ≤ color v ∧ color v ≤ k) :
    (colorCounts ball k color).sum = ball.length := by
  induction ball with
  | nil =>
    unfold colorCounts
    have hzero (is : List Nat) : (is.map fun _ => 0).sum = 0 := by
      induction is <;> simp_all
    exact hzero _
  | cons v vs ih =>
    have hv := h v List.mem_cons_self
    have hm : color v ∈ List.range' 1 k := List.mem_range'_1.mpr ⟨hv.1, by omega⟩
    unfold colorCounts at *
    simp only [List.countP_cons, sum_add_map, sum_indicator,
      (List.nodup_range' (s := 1) (n := k)).count, if_pos hm,
      ih (fun x hx => h x (List.mem_cons_of_mem _ hx)), List.length_cons]

private def tile2 := shotTile 0
private def tile3 := shotTile 1
private def tile4 : List TriVert := [(-2, 0), (-2, 1), (-2, 2), (-1, -1), (-1, 0), (-1, 1), (-1, 2), (0, -2), (0, -1), (0, 0), (0, 1), (0, 2), (1, -2), (1, -1), (1, 0), (1, 1), (2, -2), (2, -1), (2, 0)]
private def tile5 : List TriVert := [(-2, -1), (-2, 0), (-2, 1), (-2, 2), (-1, -2), (-1, -1), (-1, 0), (-1, 1), (-1, 2), (0, -3), (0, -2), (0, -1), (0, 0), (0, 1), (0, 2), (1, -3), (1, -2), (1, -1), (1, 0), (1, 1), (2, -3), (2, -2), (2, -1), (2, 0), (3, -3), (3, -2), (3, -1)]
private def tile6 : List TriVert := [(-3, 0), (-3, 1), (-3, 2), (-3, 3), (-2, -1), (-2, 0), (-2, 1), (-2, 2), (-2, 3), (-1, -2), (-1, -1), (-1, 0), (-1, 1), (-1, 2), (-1, 3), (0, -3), (0, -2), (0, -1), (0, 0), (0, 1), (0, 2), (0, 3), (1, -3), (1, -2), (1, -1), (1, 0), (1, 1), (1, 2), (2, -3), (2, -2), (2, -1), (2, 0), (2, 1), (3, -3), (3, -2), (3, -1), (3, 0)]

set_option maxHeartbeats 0 in
theorem chi_23_tri_ge_15 : ¬ ∃ c, IsPackingColoring dist23 14 c := by
  rintro ⟨c, hc⟩
  let R := 100000
  have total := sum_colorCounts (box R) 14 c (fun v _ => hc.1 v)
  simp only [colorCounts, List.countP_eq_length_filter] at total
  rw [show List.range' 1 14 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14] by rfl] at total
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero] at total
  change (colorClass R c 1).length + ((colorClass R c 2).length + ((colorClass R c 3).length + ((colorClass R c 4).length + ((colorClass R c 5).length + ((colorClass R c 6).length + ((colorClass R c 7).length + ((colorClass R c 8).length + ((colorClass R c 9).length + ((colorClass R c 10).length + ((colorClass R c 11).length + ((colorClass R c 12).length + ((colorClass R c 13).length + ((colorClass R c 14).length))))))))))))) = (box R).length at total
  have h1 := tile_cap_checked (R := R) (i := 1) hc tile2 (by decide) (by rfl)
  change (colorClass R c 1).length * 7 + (misses R (R + 3) c 1 tile2).length ≤ (box (R + 3)).length at h1
  have h2 := tile_cap_checked (R := R) (i := 2) hc tile2 (by decide) (by rfl)
  change (colorClass R c 2).length * 7 + (misses R (R + 3) c 2 tile2).length ≤ (box (R + 3)).length at h2
  have h3 := tile_cap_checked (R := R) (i := 3) hc tile2 (by decide) (by rfl)
  change (colorClass R c 3).length * 7 + (misses R (R + 3) c 3 tile2).length ≤ (box (R + 3)).length at h3
  have h4 := tile_cap_checked (R := R) (i := 4) hc tile3 (by decide) (by rfl)
  change (colorClass R c 4).length * 12 + (misses R (R + 3) c 4 tile3).length ≤ (box (R + 3)).length at h4
  have h5 := tile_cap_checked (R := R) (i := 5) hc tile3 (by decide) (by rfl)
  change (colorClass R c 5).length * 12 + (misses R (R + 3) c 5 tile3).length ≤ (box (R + 3)).length at h5
  have h6 := tile_cap_checked (R := R) (i := 6) hc tile3 (by decide) (by rfl)
  change (colorClass R c 6).length * 12 + (misses R (R + 3) c 6 tile3).length ≤ (box (R + 3)).length at h6
  have h7 := tile_cap_checked (R := R) (i := 7) hc tile4 (by decide) (by rfl)
  change (colorClass R c 7).length * 19 + (misses R (R + 3) c 7 tile4).length ≤ (box (R + 3)).length at h7
  have h8 := tile_cap_checked (R := R) (i := 8) hc tile4 (by decide) (by rfl)
  change (colorClass R c 8).length * 19 + (misses R (R + 3) c 8 tile4).length ≤ (box (R + 3)).length at h8
  have h9 := tile_cap_checked (R := R) (i := 9) hc tile4 (by decide) (by rfl)
  change (colorClass R c 9).length * 19 + (misses R (R + 3) c 9 tile4).length ≤ (box (R + 3)).length at h9
  have h10 := tile_cap_checked (R := R) (i := 10) hc tile5 (by decide) (by rfl)
  change (colorClass R c 10).length * 27 + (misses R (R + 3) c 10 tile5).length ≤ (box (R + 3)).length at h10
  have h11 := tile_cap_checked (R := R) (i := 11) hc tile5 (by decide) (by rfl)
  change (colorClass R c 11).length * 27 + (misses R (R + 3) c 11 tile5).length ≤ (box (R + 3)).length at h11
  have h12 := tile_cap_checked (R := R) (i := 12) hc tile5 (by decide) (by rfl)
  change (colorClass R c 12).length * 27 + (misses R (R + 3) c 12 tile5).length ≤ (box (R + 3)).length at h12
  have h13 := tile_cap_checked (R := R) (i := 13) hc tile6 (by decide) (by rfl)
  change (colorClass R c 13).length * 37 + (misses R (R + 3) c 13 tile6).length ≤ (box (R + 3)).length at h13
  have h14 := tile_cap_checked (R := R) (i := 14) hc tile6 (by decide) (by rfl)
  change (colorClass R c 14).length * 37 + (misses R (R + 3) c 14 tile6).length ≤ (box (R + 3)).length at h14
  have p1 := pair_miss (R := R) hc (by decide) (i := 1) (j := 4) (by decide) (by decide) (by decide)
  change (box (R - 2)).length ≤ 91 * ((misses R (R + 3) c 1 tile2).length + (misses R (R + 3) c 4 tile3).length) at p1
  have p2 := pair_miss (R := R) hc (by decide) (i := 2) (j := 5) (by decide) (by decide) (by decide)
  change (box (R - 2)).length ≤ 91 * ((misses R (R + 3) c 2 tile2).length + (misses R (R + 3) c 5 tile3).length) at p2
  have p3 := pair_miss (R := R) hc (by decide) (i := 3) (j := 6) (by decide) (by decide) (by decide)
  change (box (R - 2)).length ≤ 91 * ((misses R (R + 3) c 3 tile2).length + (misses R (R + 3) c 6 tile3).length) at p3
  simp only [length_box, R] at total h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13 h14 p1 p2 p3
  omega

end TriangularPackingCerts
