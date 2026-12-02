import TriangularPackingCerts.BallWitness

namespace TriangularPackingCerts

set_option maxRecDepth 8192
set_option maxHeartbeats 0

-- tri_23_packing_k21_H14_0_28.json, 5 bits per color in q-major order.
private def witness23 (i : Nat) : Nat := 
  if i < 392 then (0x814464846e509a908e45111211b5427242308df51116119a82610237d44658464a09864102329853884655090608ca414e21195427098d08ce51216119da2638233944858467199424242323c464846450a0908ccf11121584722098608dc411561199026102369845150a11c142a9423998542847250aa508e6449c46584693898808d27111611a4e26202308dee1110119942244237b44640464508d1610232984d584722898608ca4139611c0a25092708e84124e11d54249c23a18493847519a626442383c46584649899108e4f1116168464508a608c88115c11994229023320451496119d026142339850584674098508ce4 >>> (5 * i)) % 32 else 0

private def witness23Table := Array.ofFn (fun i : Fin 392 => witness23 i)

private theorem witness23Lookup : (fun i => witness23Table[i]!) = witness23 := by
  funext i
  by_cases hi : i < 392
  · rw [getElem!_pos _ _ (by simpa [witness23Table] using hi)]
    simp [witness23Table]
  · rw [getElem!_neg _ _ (by simpa [witness23Table] using hi)]
    simp [witness23, hi]

private theorem witness23Row0 : checkPeriodicRowWith witness23 14 28 dist23 0 = true := by rfl
private theorem witness23Row1 : checkPeriodicRowWith witness23 14 28 dist23 1 = true := by rfl
private theorem witness23Row2 : checkPeriodicRowWith witness23 14 28 dist23 2 = true := by rfl
private theorem witness23Row3 : checkPeriodicRowWith witness23 14 28 dist23 3 = true := by rfl
private theorem witness23Row4 : checkPeriodicRowWith witness23 14 28 dist23 4 = true := by rfl
private theorem witness23Row5 : checkPeriodicRowWith witness23 14 28 dist23 5 = true := by rfl
private theorem witness23Row6 : checkPeriodicRowWith witness23 14 28 dist23 6 = true := by rfl
private theorem witness23Row7 : checkPeriodicRowWith witness23 14 28 dist23 7 = true := by rfl
private theorem witness23Row8 : checkPeriodicRowWith witness23 14 28 dist23 8 = true := by rfl
private theorem witness23Row9 : checkPeriodicRowWith witness23 14 28 dist23 9 = true := by rfl
private theorem witness23Row10 : checkPeriodicRowWith witness23 14 28 dist23 10 = true := by rfl
private theorem witness23Row11 : checkPeriodicRowWith witness23 14 28 dist23 11 = true := by rfl
private theorem witness23Row12 : checkPeriodicRowWith witness23 14 28 dist23 12 = true := by rfl
private theorem witness23Row13 : checkPeriodicRowWith witness23 14 28 dist23 13 = true := by rfl

theorem chi_23_tri_le_21 : ∃ c : TriVert → Nat, IsPackingColoring dist23 21 c := by
  refine ⟨_, periodic_lift_sound (a := 14) (b := 28) (tbl := witness23Table)
    (by decide) (by decide) (by simp [witness23Table]) ?_ ?_⟩
  · rw [show witness23Table.size = 392 by simp [witness23Table]]
    have h : (List.range 392).all (fun i => decide (1 ≤ witness23 i ∧ witness23 i ≤ 21)) = true := by rfl
    intro i hi
    change 1 ≤ (fun j => witness23Table[j]!) i ∧ (fun j => witness23Table[j]!) i ≤ 21
    rw [witness23Lookup]
    exact of_decide_eq_true (List.all_eq_true.mp h _ (List.mem_range.mpr hi))
  · unfold checkPeriodic
    rw [witness23Lookup]
    change ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13] : List Nat).all (checkPeriodicRowWith witness23 14 28 dist23) = true
    simp only [List.all_cons, List.all_nil, Bool.and_self, witness23Row0, witness23Row1, witness23Row2, witness23Row3, witness23Row4, witness23Row5, witness23Row6, witness23Row7, witness23Row8, witness23Row9, witness23Row10, witness23Row11, witness23Row12, witness23Row13]

-- tri_s2_packing_k18_H24_0_48.json, 5 bits per color in q-major order.
private def witnessS2 (i : Nat) : Nat := 
  if i < 1152 then (0x2844408941110221844408a41110222844408921110225844408a211102210c22284430890112c22304430890110c22284430890110c22304430890108a01110222844408941110226044408a01110222844408921110226044468443088e110c2228443088e110c2268443088e110c2228443088e110c221102230444088c11102228444088c11102230444088c11102228444088c10890110c22604430890110c22284430890110c22604430890110c22284432844408a211102248444089c1110222844408a411102250444089c11102210c2228443088e110c2278443088e110c2228443088e110c2278443088e1089611102228444088c11102248444089411102228444088c11102250444484430890110c22284430890110c22584430890110c22284430890110c22110223044408a011102228444088c1110223044408a011102228444088c1088e110c2268443088e110c2228443088e110c2248443088e110c22284432844408941110225844408a211102228444089a1110225844408a411102210c22284430890110c22304430890110c22284430890110c223044308901089c11102228444089411102260444089c1110222844408921110226044478443088e110c2228443088e110c2278443088e110c2228443088e110c221102230444088c11102228444088c11102230444088c11102228444088c10890110c22604430890110c22284430890110c22604430890110c22284432844408a41110224844408a01110222844408a21110225044408a011102210c2228443088e110c2230443088e110c2228443088e110c2230443088e1089211102228444089a11102248444089411102228444089a11102250444584430890110c22284430890110c22584430890110c22284430890110c221102230444088c11102228444088c11102230444088c11102228444088c1088e110c227844e088e110c2228443088e110c2278443088e110c2228443 >>> (5 * i)) % 32 else 0

private def witnessS2Table := Array.ofFn (fun i : Fin 1152 => witnessS2 i)

private theorem witnessS2Lookup : (fun i => witnessS2Table[i]!) = witnessS2 := by
  funext i
  by_cases hi : i < 1152
  · rw [getElem!_pos _ _ (by simpa [witnessS2Table] using hi)]
    simp [witnessS2Table]
  · rw [getElem!_neg _ _ (by simpa [witnessS2Table] using hi)]
    simp [witnessS2, hi]

private theorem witnessS2Row0 : checkPeriodicRowWith witnessS2 24 48 distS2 0 = true := by rfl
private theorem witnessS2Row1 : checkPeriodicRowWith witnessS2 24 48 distS2 1 = true := by rfl
private theorem witnessS2Row2 : checkPeriodicRowWith witnessS2 24 48 distS2 2 = true := by rfl
private theorem witnessS2Row3 : checkPeriodicRowWith witnessS2 24 48 distS2 3 = true := by rfl
private theorem witnessS2Row4 : checkPeriodicRowWith witnessS2 24 48 distS2 4 = true := by rfl
private theorem witnessS2Row5 : checkPeriodicRowWith witnessS2 24 48 distS2 5 = true := by rfl
private theorem witnessS2Row6 : checkPeriodicRowWith witnessS2 24 48 distS2 6 = true := by rfl
private theorem witnessS2Row7 : checkPeriodicRowWith witnessS2 24 48 distS2 7 = true := by rfl
private theorem witnessS2Row8 : checkPeriodicRowWith witnessS2 24 48 distS2 8 = true := by rfl
private theorem witnessS2Row9 : checkPeriodicRowWith witnessS2 24 48 distS2 9 = true := by rfl
private theorem witnessS2Row10 : checkPeriodicRowWith witnessS2 24 48 distS2 10 = true := by rfl
private theorem witnessS2Row11 : checkPeriodicRowWith witnessS2 24 48 distS2 11 = true := by rfl
private theorem witnessS2Row12 : checkPeriodicRowWith witnessS2 24 48 distS2 12 = true := by rfl
private theorem witnessS2Row13 : checkPeriodicRowWith witnessS2 24 48 distS2 13 = true := by rfl
private theorem witnessS2Row14 : checkPeriodicRowWith witnessS2 24 48 distS2 14 = true := by rfl
private theorem witnessS2Row15 : checkPeriodicRowWith witnessS2 24 48 distS2 15 = true := by rfl
private theorem witnessS2Row16 : checkPeriodicRowWith witnessS2 24 48 distS2 16 = true := by rfl
private theorem witnessS2Row17 : checkPeriodicRowWith witnessS2 24 48 distS2 17 = true := by rfl
private theorem witnessS2Row18 : checkPeriodicRowWith witnessS2 24 48 distS2 18 = true := by rfl
private theorem witnessS2Row19 : checkPeriodicRowWith witnessS2 24 48 distS2 19 = true := by rfl
private theorem witnessS2Row20 : checkPeriodicRowWith witnessS2 24 48 distS2 20 = true := by rfl
private theorem witnessS2Row21 : checkPeriodicRowWith witnessS2 24 48 distS2 21 = true := by rfl
private theorem witnessS2Row22 : checkPeriodicRowWith witnessS2 24 48 distS2 22 = true := by rfl
private theorem witnessS2Row23 : checkPeriodicRowWith witnessS2 24 48 distS2 23 = true := by rfl

theorem chi_S2_tri_le_18 : ∃ c : TriVert → Nat, IsPackingColoring distS2 18 c := by
  refine ⟨_, periodic_lift_sound (a := 24) (b := 48) (tbl := witnessS2Table)
    (by decide) (by decide) (by simp [witnessS2Table]) ?_ ?_⟩
  · rw [show witnessS2Table.size = 1152 by simp [witnessS2Table]]
    have h : (List.range 1152).all (fun i => decide (1 ≤ witnessS2 i ∧ witnessS2 i ≤ 18)) = true := by rfl
    intro i hi
    change 1 ≤ (fun j => witnessS2Table[j]!) i ∧ (fun j => witnessS2Table[j]!) i ≤ 18
    rw [witnessS2Lookup]
    exact of_decide_eq_true (List.all_eq_true.mp h _ (List.mem_range.mpr hi))
  · unfold checkPeriodic
    rw [witnessS2Lookup]
    change ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23] : List Nat).all (checkPeriodicRowWith witnessS2 24 48 distS2) = true
    simp only [List.all_cons, List.all_nil, Bool.and_self, witnessS2Row0, witnessS2Row1, witnessS2Row2, witnessS2Row3, witnessS2Row4, witnessS2Row5, witnessS2Row6, witnessS2Row7, witnessS2Row8, witnessS2Row9, witnessS2Row10, witnessS2Row11, witnessS2Row12, witnessS2Row13, witnessS2Row14, witnessS2Row15, witnessS2Row16, witnessS2Row17, witnessS2Row18, witnessS2Row19, witnessS2Row20, witnessS2Row21, witnessS2Row22, witnessS2Row23]

-- B0_k1_witness.json, in lexicographic order.
private def witnessB0Block0 : List Entry := [((0, 0), 1)]
private def witnessB0 := witnessB0Block0
private theorem witnessB0Block0Ok : witnessB0Block0.all (checkBallEntry witnessB0 distS2 1) = true := by rfl

theorem chi_S2_B0_le_1 : ∃ c, IsBallColoring 0 distS2 1 c := by
  apply ball_witness_sound (entries := witnessB0) (by rfl)
  exact witnessB0Block0Ok

-- B1_k3_witness.json, in lexicographic order.
private def witnessB1Block0 : List Entry := [((-1, 0), 1), ((-1, 1), 2), ((0, -1), 2), ((0, 0), 3), ((0, 1), 1), ((1, -1), 1), ((1, 0), 2)]
private def witnessB1 := witnessB1Block0
private theorem witnessB1Block0Ok : witnessB1Block0.all (checkBallEntry witnessB1 distS2 3) = true := by rfl

theorem chi_S2_B1_le_3 : ∃ c, IsBallColoring 1 distS2 3 c := by
  apply ball_witness_sound (entries := witnessB1) (by rfl)
  exact witnessB1Block0Ok

-- B2_k6_witness.json, in lexicographic order.
private def witnessB2Block0 : List Entry := [((-2, 0), 1), ((-2, 1), 2), ((-2, 2), 3), ((-1, -1), 2), ((-1, 0), 6), ((-1, 1), 1), ((-1, 2), 2), ((0, -2), 3)]
private def witnessB2Block1 : List Entry := [((0, -1), 1), ((0, 0), 2), ((0, 1), 5), ((0, 2), 1), ((1, -2), 2), ((1, -1), 4), ((1, 0), 3), ((1, 1), 2)]
private def witnessB2Block2 : List Entry := [((2, -2), 1), ((2, -1), 2), ((2, 0), 1)]
private def witnessB2 := witnessB2Block0 ++ witnessB2Block1 ++ witnessB2Block2
private theorem witnessB2Block0Ok : witnessB2Block0.all (checkBallEntry witnessB2 distS2 6) = true := by rfl
private theorem witnessB2Block1Ok : witnessB2Block1.all (checkBallEntry witnessB2 distS2 6) = true := by rfl
private theorem witnessB2Block2Ok : witnessB2Block2.all (checkBallEntry witnessB2 distS2 6) = true := by rfl

theorem chi_S2_B2_le_6 : ∃ c, IsBallColoring 2 distS2 6 c := by
  apply ball_witness_sound (entries := witnessB2) (by rfl)
  change (witnessB2Block0 ++ witnessB2Block1 ++ witnessB2Block2).all (checkBallEntry witnessB2 distS2 6) = true
  simp only [List.all_append, Bool.and_self, witnessB2Block0Ok, witnessB2Block1Ok, witnessB2Block2Ok]

-- B3_k8_witness.json, in lexicographic order.
private def witnessB3Block0 : List Entry := [((-3, 0), 6), ((-3, 1), 2), ((-3, 2), 1), ((-3, 3), 3), ((-2, -1), 2), ((-2, 0), 1), ((-2, 1), 4), ((-2, 2), 2)]
private def witnessB3Block1 : List Entry := [((-2, 3), 1), ((-1, -2), 1), ((-1, -1), 3), ((-1, 0), 2), ((-1, 1), 1), ((-1, 2), 5), ((-1, 3), 2), ((0, -3), 5)]
private def witnessB3Block2 : List Entry := [((0, -2), 2), ((0, -1), 1), ((0, 0), 7), ((0, 1), 2), ((0, 2), 1), ((0, 3), 4), ((1, -3), 1), ((1, -2), 8)]
private def witnessB3Block3 : List Entry := [((1, -1), 2), ((1, 0), 1), ((1, 1), 3), ((1, 2), 2), ((2, -3), 2), ((2, -2), 1), ((2, -1), 4), ((2, 0), 2)]
private def witnessB3Block4 : List Entry := [((2, 1), 1), ((3, -3), 3), ((3, -2), 2), ((3, -1), 1), ((3, 0), 6)]
private def witnessB3 := witnessB3Block0 ++ witnessB3Block1 ++ witnessB3Block2 ++ witnessB3Block3 ++ witnessB3Block4
private theorem witnessB3Block0Ok : witnessB3Block0.all (checkBallEntry witnessB3 distS2 8) = true := by rfl
private theorem witnessB3Block1Ok : witnessB3Block1.all (checkBallEntry witnessB3 distS2 8) = true := by rfl
private theorem witnessB3Block2Ok : witnessB3Block2.all (checkBallEntry witnessB3 distS2 8) = true := by rfl
private theorem witnessB3Block3Ok : witnessB3Block3.all (checkBallEntry witnessB3 distS2 8) = true := by rfl
private theorem witnessB3Block4Ok : witnessB3Block4.all (checkBallEntry witnessB3 distS2 8) = true := by rfl

theorem chi_S2_B3_le_8 : ∃ c, IsBallColoring 3 distS2 8 c := by
  apply ball_witness_sound (entries := witnessB3) (by rfl)
  change (witnessB3Block0 ++ witnessB3Block1 ++ witnessB3Block2 ++ witnessB3Block3 ++ witnessB3Block4).all (checkBallEntry witnessB3 distS2 8) = true
  simp only [List.all_append, Bool.and_self, witnessB3Block0Ok, witnessB3Block1Ok, witnessB3Block2Ok, witnessB3Block3Ok, witnessB3Block4Ok]

-- B4_k9_witness.json, in lexicographic order.
private def witnessB4Block0 : List Entry := [((-4, 0), 1), ((-4, 1), 8), ((-4, 2), 2), ((-4, 3), 1), ((-4, 4), 4), ((-3, -1), 3), ((-3, 0), 2), ((-3, 1), 1)]
private def witnessB4Block1 : List Entry := [((-3, 2), 3), ((-3, 3), 2), ((-3, 4), 1), ((-2, -2), 2), ((-2, -1), 1), ((-2, 0), 4), ((-2, 1), 2), ((-2, 2), 1)]
private def witnessB4Block2 : List Entry := [((-2, 3), 5), ((-2, 4), 2), ((-1, -3), 1), ((-1, -2), 5), ((-1, -1), 2), ((-1, 0), 1), ((-1, 1), 9), ((-1, 2), 2)]
private def witnessB4Block3 : List Entry := [((-1, 3), 1), ((-1, 4), 3), ((0, -4), 3), ((0, -3), 2), ((0, -2), 1), ((0, -1), 3), ((0, 0), 2), ((0, 1), 1)]
private def witnessB4Block4 : List Entry := [((0, 2), 4), ((0, 3), 2), ((0, 4), 1), ((1, -4), 1), ((1, -3), 6), ((1, -2), 2), ((1, -1), 1), ((1, 0), 7)]
private def witnessB4Block5 : List Entry := [((1, 1), 2), ((1, 2), 1), ((1, 3), 6), ((2, -4), 2), ((2, -3), 1), ((2, -2), 4), ((2, -1), 2), ((2, 0), 1)]
private def witnessB4Block6 : List Entry := [((2, 1), 3), ((2, 2), 2), ((3, -4), 3), ((3, -3), 2), ((3, -2), 1), ((3, -1), 5), ((3, 0), 2), ((3, 1), 1)]
private def witnessB4Block7 : List Entry := [((4, -4), 1), ((4, -3), 8), ((4, -2), 2), ((4, -1), 1), ((4, 0), 4)]
private def witnessB4 := witnessB4Block0 ++ witnessB4Block1 ++ witnessB4Block2 ++ witnessB4Block3 ++ witnessB4Block4 ++ witnessB4Block5 ++ witnessB4Block6 ++ witnessB4Block7
private theorem witnessB4Block0Ok : witnessB4Block0.all (checkBallEntry witnessB4 distS2 9) = true := by rfl
private theorem witnessB4Block1Ok : witnessB4Block1.all (checkBallEntry witnessB4 distS2 9) = true := by rfl
private theorem witnessB4Block2Ok : witnessB4Block2.all (checkBallEntry witnessB4 distS2 9) = true := by rfl
private theorem witnessB4Block3Ok : witnessB4Block3.all (checkBallEntry witnessB4 distS2 9) = true := by rfl
private theorem witnessB4Block4Ok : witnessB4Block4.all (checkBallEntry witnessB4 distS2 9) = true := by rfl
private theorem witnessB4Block5Ok : witnessB4Block5.all (checkBallEntry witnessB4 distS2 9) = true := by rfl
private theorem witnessB4Block6Ok : witnessB4Block6.all (checkBallEntry witnessB4 distS2 9) = true := by rfl
private theorem witnessB4Block7Ok : witnessB4Block7.all (checkBallEntry witnessB4 distS2 9) = true := by rfl

theorem chi_S2_B4_le_9 : ∃ c, IsBallColoring 4 distS2 9 c := by
  apply ball_witness_sound (entries := witnessB4) (by rfl)
  change (witnessB4Block0 ++ witnessB4Block1 ++ witnessB4Block2 ++ witnessB4Block3 ++ witnessB4Block4 ++ witnessB4Block5 ++ witnessB4Block6 ++ witnessB4Block7).all (checkBallEntry witnessB4 distS2 9) = true
  simp only [List.all_append, Bool.and_self, witnessB4Block0Ok, witnessB4Block1Ok, witnessB4Block2Ok, witnessB4Block3Ok, witnessB4Block4Ok, witnessB4Block5Ok, witnessB4Block6Ok, witnessB4Block7Ok]

-- B5_k10_witness.json, in lexicographic order.
private def witnessB5Block0 : List Entry := [((-5, 0), 2), ((-5, 1), 1), ((-5, 2), 3), ((-5, 3), 2), ((-5, 4), 1), ((-5, 5), 3), ((-4, -1), 1), ((-4, 0), 5)]
private def witnessB5Block1 : List Entry := [((-4, 1), 2), ((-4, 2), 1), ((-4, 3), 4), ((-4, 4), 2), ((-4, 5), 1), ((-3, -2), 7), ((-3, -1), 2), ((-3, 0), 1)]
private def witnessB5Block2 : List Entry := [((-3, 1), 6), ((-3, 2), 2), ((-3, 3), 1), ((-3, 4), 5), ((-3, 5), 2), ((-2, -3), 2), ((-2, -2), 1), ((-2, -1), 4)]
private def witnessB5Block3 : List Entry := [((-2, 0), 2), ((-2, 1), 1), ((-2, 2), 3), ((-2, 3), 2), ((-2, 4), 1), ((-2, 5), 3), ((-1, -4), 1), ((-1, -3), 3)]
private def witnessB5Block4 : List Entry := [((-1, -2), 2), ((-1, -1), 1), ((-1, 0), 8), ((-1, 1), 2), ((-1, 2), 1), ((-1, 3), 7), ((-1, 4), 2), ((-1, 5), 1)]
private def witnessB5Block5 : List Entry := [((0, -5), 4), ((0, -4), 2), ((0, -3), 1), ((0, -2), 10), ((0, -1), 2), ((0, 0), 1), ((0, 1), 4), ((0, 2), 2)]
private def witnessB5Block6 : List Entry := [((0, 3), 1), ((0, 4), 6), ((0, 5), 2), ((1, -5), 1), ((1, -4), 5), ((1, -3), 2), ((1, -2), 1), ((1, -1), 3)]
private def witnessB5Block7 : List Entry := [((1, 0), 2), ((1, 1), 1), ((1, 2), 3), ((1, 3), 2), ((1, 4), 1), ((2, -5), 2), ((2, -4), 1), ((2, -3), 4)]
private def witnessB5Block8 : List Entry := [((2, -2), 2), ((2, -1), 1), ((2, 0), 5), ((2, 1), 2), ((2, 2), 1), ((2, 3), 4), ((3, -5), 3), ((3, -4), 2)]
private def witnessB5Block9 : List Entry := [((3, -3), 1), ((3, -2), 6), ((3, -1), 2), ((3, 0), 1), ((3, 1), 9), ((3, 2), 2), ((4, -5), 1), ((4, -4), 7)]
private def witnessB5Block10 : List Entry := [((4, -3), 2), ((4, -2), 1), ((4, -1), 4), ((4, 0), 2), ((4, 1), 1), ((5, -5), 2), ((5, -4), 1), ((5, -3), 3)]
private def witnessB5Block11 : List Entry := [((5, -2), 2), ((5, -1), 1), ((5, 0), 3)]
private def witnessB5 := witnessB5Block0 ++ witnessB5Block1 ++ witnessB5Block2 ++ witnessB5Block3 ++ witnessB5Block4 ++ witnessB5Block5 ++ witnessB5Block6 ++ witnessB5Block7 ++ witnessB5Block8 ++ witnessB5Block9 ++ witnessB5Block10 ++ witnessB5Block11
private theorem witnessB5Block0Ok : witnessB5Block0.all (checkBallEntry witnessB5 distS2 10) = true := by rfl
private theorem witnessB5Block1Ok : witnessB5Block1.all (checkBallEntry witnessB5 distS2 10) = true := by rfl
private theorem witnessB5Block2Ok : witnessB5Block2.all (checkBallEntry witnessB5 distS2 10) = true := by rfl
private theorem witnessB5Block3Ok : witnessB5Block3.all (checkBallEntry witnessB5 distS2 10) = true := by rfl
private theorem witnessB5Block4Ok : witnessB5Block4.all (checkBallEntry witnessB5 distS2 10) = true := by rfl
private theorem witnessB5Block5Ok : witnessB5Block5.all (checkBallEntry witnessB5 distS2 10) = true := by rfl
private theorem witnessB5Block6Ok : witnessB5Block6.all (checkBallEntry witnessB5 distS2 10) = true := by rfl
private theorem witnessB5Block7Ok : witnessB5Block7.all (checkBallEntry witnessB5 distS2 10) = true := by rfl
private theorem witnessB5Block8Ok : witnessB5Block8.all (checkBallEntry witnessB5 distS2 10) = true := by rfl
private theorem witnessB5Block9Ok : witnessB5Block9.all (checkBallEntry witnessB5 distS2 10) = true := by rfl
private theorem witnessB5Block10Ok : witnessB5Block10.all (checkBallEntry witnessB5 distS2 10) = true := by rfl
private theorem witnessB5Block11Ok : witnessB5Block11.all (checkBallEntry witnessB5 distS2 10) = true := by rfl

theorem chi_S2_B5_le_10 : ∃ c, IsBallColoring 5 distS2 10 c := by
  apply ball_witness_sound (entries := witnessB5) (by rfl)
  change (witnessB5Block0 ++ witnessB5Block1 ++ witnessB5Block2 ++ witnessB5Block3 ++ witnessB5Block4 ++ witnessB5Block5 ++ witnessB5Block6 ++ witnessB5Block7 ++ witnessB5Block8 ++ witnessB5Block9 ++ witnessB5Block10 ++ witnessB5Block11).all (checkBallEntry witnessB5 distS2 10) = true
  simp only [List.all_append, Bool.and_self, witnessB5Block0Ok, witnessB5Block1Ok, witnessB5Block2Ok, witnessB5Block3Ok, witnessB5Block4Ok, witnessB5Block5Ok, witnessB5Block6Ok, witnessB5Block7Ok, witnessB5Block8Ok, witnessB5Block9Ok, witnessB5Block10Ok, witnessB5Block11Ok]

-- B6_k11_witness.json, in lexicographic order.
private def witnessB6Block0 : List Entry := [((-6, 0), 2), ((-6, 1), 3), ((-6, 2), 1), ((-6, 3), 2), ((-6, 4), 3), ((-6, 5), 1), ((-6, 6), 2), ((-5, -1), 4)]
private def witnessB6Block1 : List Entry := [((-5, 0), 1), ((-5, 1), 2), ((-5, 2), 7), ((-5, 3), 1), ((-5, 4), 2), ((-5, 5), 4), ((-5, 6), 3), ((-4, -2), 1)]
private def witnessB6Block2 : List Entry := [((-4, -1), 2), ((-4, 0), 5), ((-4, 1), 1), ((-4, 2), 2), ((-4, 3), 6), ((-4, 4), 1), ((-4, 5), 2), ((-4, 6), 5)]
private def witnessB6Block3 : List Entry := [((-3, -3), 2), ((-3, -2), 3), ((-3, -1), 1), ((-3, 0), 2), ((-3, 1), 4), ((-3, 2), 1), ((-3, 3), 2), ((-3, 4), 9)]
private def witnessB6Block4 : List Entry := [((-3, 5), 1), ((-3, 6), 2), ((-2, -4), 6), ((-2, -3), 1), ((-2, -2), 2), ((-2, -1), 8), ((-2, 0), 1), ((-2, 1), 2)]
private def witnessB6Block5 : List Entry := [((-2, 2), 3), ((-2, 3), 1), ((-2, 4), 2), ((-2, 5), 3), ((-2, 6), 1), ((-1, -5), 1), ((-1, -4), 2), ((-1, -3), 4)]
private def witnessB6Block6 : List Entry := [((-1, -2), 1), ((-1, -1), 2), ((-1, 0), 10), ((-1, 1), 1), ((-1, 2), 2), ((-1, 3), 4), ((-1, 4), 1), ((-1, 5), 2)]
private def witnessB6Block7 : List Entry := [((-1, 6), 6), ((0, -6), 2), ((0, -5), 9), ((0, -4), 1), ((0, -3), 2), ((0, -2), 3), ((0, -1), 1), ((0, 0), 2)]
private def witnessB6Block8 : List Entry := [((0, 1), 5), ((0, 2), 1), ((0, 3), 2), ((0, 4), 7), ((0, 5), 1), ((0, 6), 2), ((1, -6), 1), ((1, -5), 2)]
private def witnessB6Block9 : List Entry := [((1, -4), 5), ((1, -3), 1), ((1, -2), 2), ((1, -1), 4), ((1, 0), 1), ((1, 1), 2), ((1, 2), 3), ((1, 3), 1)]
private def witnessB6Block10 : List Entry := [((1, 4), 2), ((1, 5), 3), ((2, -6), 3), ((2, -5), 1), ((2, -4), 2), ((2, -3), 7), ((2, -2), 1), ((2, -1), 2)]
private def witnessB6Block11 : List Entry := [((2, 0), 6), ((2, 1), 1), ((2, 2), 2), ((2, 3), 8), ((2, 4), 1), ((3, -6), 2), ((3, -5), 4), ((3, -4), 1)]
private def witnessB6Block12 : List Entry := [((3, -3), 2), ((3, -2), 11), ((3, -1), 1), ((3, 0), 2), ((3, 1), 4), ((3, 2), 1), ((3, 3), 2), ((4, -6), 1)]
private def witnessB6Block13 : List Entry := [((4, -5), 2), ((4, -4), 3), ((4, -3), 1), ((4, -2), 2), ((4, -1), 3), ((4, 0), 1), ((4, 1), 2), ((4, 2), 3)]
private def witnessB6Block14 : List Entry := [((5, -6), 6), ((5, -5), 1), ((5, -4), 2), ((5, -3), 4), ((5, -2), 1), ((5, -1), 2), ((5, 0), 5), ((5, 1), 1)]
private def witnessB6Block15 : List Entry := [((6, -6), 2), ((6, -5), 5), ((6, -4), 1), ((6, -3), 2), ((6, -2), 9), ((6, -1), 1), ((6, 0), 2)]
private def witnessB6 := witnessB6Block0 ++ witnessB6Block1 ++ witnessB6Block2 ++ witnessB6Block3 ++ witnessB6Block4 ++ witnessB6Block5 ++ witnessB6Block6 ++ witnessB6Block7 ++ witnessB6Block8 ++ witnessB6Block9 ++ witnessB6Block10 ++ witnessB6Block11 ++ witnessB6Block12 ++ witnessB6Block13 ++ witnessB6Block14 ++ witnessB6Block15
private theorem witnessB6Block0Ok : witnessB6Block0.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block1Ok : witnessB6Block1.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block2Ok : witnessB6Block2.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block3Ok : witnessB6Block3.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block4Ok : witnessB6Block4.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block5Ok : witnessB6Block5.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block6Ok : witnessB6Block6.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block7Ok : witnessB6Block7.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block8Ok : witnessB6Block8.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block9Ok : witnessB6Block9.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block10Ok : witnessB6Block10.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block11Ok : witnessB6Block11.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block12Ok : witnessB6Block12.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block13Ok : witnessB6Block13.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block14Ok : witnessB6Block14.all (checkBallEntry witnessB6 distS2 11) = true := by rfl
private theorem witnessB6Block15Ok : witnessB6Block15.all (checkBallEntry witnessB6 distS2 11) = true := by rfl

theorem chi_S2_B6_le_11 : ∃ c, IsBallColoring 6 distS2 11 c := by
  apply ball_witness_sound (entries := witnessB6) (by rfl)
  change (witnessB6Block0 ++ witnessB6Block1 ++ witnessB6Block2 ++ witnessB6Block3 ++ witnessB6Block4 ++ witnessB6Block5 ++ witnessB6Block6 ++ witnessB6Block7 ++ witnessB6Block8 ++ witnessB6Block9 ++ witnessB6Block10 ++ witnessB6Block11 ++ witnessB6Block12 ++ witnessB6Block13 ++ witnessB6Block14 ++ witnessB6Block15).all (checkBallEntry witnessB6 distS2 11) = true
  simp only [List.all_append, Bool.and_self, witnessB6Block0Ok, witnessB6Block1Ok, witnessB6Block2Ok, witnessB6Block3Ok, witnessB6Block4Ok, witnessB6Block5Ok, witnessB6Block6Ok, witnessB6Block7Ok, witnessB6Block8Ok, witnessB6Block9Ok, witnessB6Block10Ok, witnessB6Block11Ok, witnessB6Block12Ok, witnessB6Block13Ok, witnessB6Block14Ok, witnessB6Block15Ok]

-- B7_k12_witness.json, in lexicographic order.
private def witnessB7Block0 : List Entry := [((-7, 0), 2), ((-7, 1), 5), ((-7, 2), 1), ((-7, 3), 2), ((-7, 4), 6), ((-7, 5), 1), ((-7, 6), 2), ((-7, 7), 1)]
private def witnessB7Block1 : List Entry := [((-6, -1), 3), ((-6, 0), 1), ((-6, 1), 2), ((-6, 2), 3), ((-6, 3), 1), ((-6, 4), 2), ((-6, 5), 4), ((-6, 6), 5)]
private def witnessB7Block2 : List Entry := [((-6, 7), 2), ((-5, -2), 1), ((-5, -1), 2), ((-5, 0), 4), ((-5, 1), 1), ((-5, 2), 2), ((-5, 3), 7), ((-5, 4), 1)]
private def witnessB7Block3 : List Entry := [((-5, 5), 2), ((-5, 6), 3), ((-5, 7), 1), ((-4, -3), 2), ((-4, -2), 6), ((-4, -1), 1), ((-4, 0), 2), ((-4, 1), 11)]
private def witnessB7Block4 : List Entry := [((-4, 2), 1), ((-4, 3), 2), ((-4, 4), 10), ((-4, 5), 1), ((-4, 6), 2), ((-4, 7), 4), ((-3, -4), 3), ((-3, -3), 1)]
private def witnessB7Block5 : List Entry := [((-3, -2), 2), ((-3, -1), 3), ((-3, 0), 1), ((-3, 1), 2), ((-3, 2), 3), ((-3, 3), 1), ((-3, 4), 2), ((-3, 5), 8)]
private def witnessB7Block6 : List Entry := [((-3, 6), 1), ((-3, 7), 2), ((-2, -5), 1), ((-2, -4), 2), ((-2, -3), 9), ((-2, -2), 1), ((-2, -1), 2), ((-2, 0), 5)]
private def witnessB7Block7 : List Entry := [((-2, 1), 1), ((-2, 2), 2), ((-2, 3), 4), ((-2, 4), 1), ((-2, 5), 2), ((-2, 6), 3), ((-2, 7), 1), ((-1, -6), 2)]
private def witnessB7Block8 : List Entry := [((-1, -5), 5), ((-1, -4), 1), ((-1, -3), 2), ((-1, -2), 4), ((-1, -1), 1), ((-1, 0), 2), ((-1, 1), 6), ((-1, 2), 1)]
private def witnessB7Block9 : List Entry := [((-1, 3), 2), ((-1, 4), 5), ((-1, 5), 1), ((-1, 6), 2), ((-1, 7), 7), ((0, -7), 3), ((0, -6), 1), ((0, -5), 2)]
private def witnessB7Block10 : List Entry := [((0, -4), 3), ((0, -3), 1), ((0, -2), 2), ((0, -1), 3), ((0, 0), 1), ((0, 1), 2), ((0, 2), 3), ((0, 3), 1)]
private def witnessB7Block11 : List Entry := [((0, 4), 2), ((0, 5), 4), ((0, 6), 1), ((0, 7), 2), ((1, -7), 2), ((1, -6), 4), ((1, -5), 1), ((1, -4), 2)]
private def witnessB7Block12 : List Entry := [((1, -3), 8), ((1, -2), 1), ((1, -1), 2), ((1, 0), 12), ((1, 1), 1), ((1, 2), 2), ((1, 3), 9), ((1, 4), 1)]
private def witnessB7Block13 : List Entry := [((1, 5), 2), ((1, 6), 3), ((2, -7), 1), ((2, -6), 2), ((2, -5), 6), ((2, -4), 1), ((2, -3), 2), ((2, -2), 7)]
private def witnessB7Block14 : List Entry := [((2, -1), 1), ((2, 0), 2), ((2, 1), 4), ((2, 2), 1), ((2, 3), 2), ((2, 4), 6), ((2, 5), 1), ((3, -7), 3)]
private def witnessB7Block15 : List Entry := [((3, -6), 1), ((3, -5), 2), ((3, -4), 3), ((3, -3), 1), ((3, -2), 2), ((3, -1), 3), ((3, 0), 1), ((3, 1), 2)]
private def witnessB7Block16 : List Entry := [((3, 2), 3), ((3, 3), 1), ((3, 4), 2), ((4, -7), 2), ((4, -6), 10), ((4, -5), 1), ((4, -4), 2), ((4, -3), 4)]
private def witnessB7Block17 : List Entry := [((4, -2), 1), ((4, -1), 2), ((4, 0), 5), ((4, 1), 1), ((4, 2), 2), ((4, 3), 4), ((5, -7), 1), ((5, -6), 2)]
private def witnessB7Block18 : List Entry := [((5, -5), 5), ((5, -4), 1), ((5, -3), 2), ((5, -2), 6), ((5, -1), 1), ((5, 0), 2), ((5, 1), 8), ((5, 2), 1)]
private def witnessB7Block19 : List Entry := [((6, -7), 4), ((6, -6), 1), ((6, -5), 2), ((6, -4), 3), ((6, -3), 1), ((6, -2), 2), ((6, -1), 4), ((6, 0), 1)]
private def witnessB7Block20 : List Entry := [((6, 1), 2), ((7, -7), 2), ((7, -6), 9), ((7, -5), 1), ((7, -4), 2), ((7, -3), 11), ((7, -2), 1), ((7, -1), 2)]
private def witnessB7Block21 : List Entry := [((7, 0), 3)]
private def witnessB7 := witnessB7Block0 ++ witnessB7Block1 ++ witnessB7Block2 ++ witnessB7Block3 ++ witnessB7Block4 ++ witnessB7Block5 ++ witnessB7Block6 ++ witnessB7Block7 ++ witnessB7Block8 ++ witnessB7Block9 ++ witnessB7Block10 ++ witnessB7Block11 ++ witnessB7Block12 ++ witnessB7Block13 ++ witnessB7Block14 ++ witnessB7Block15 ++ witnessB7Block16 ++ witnessB7Block17 ++ witnessB7Block18 ++ witnessB7Block19 ++ witnessB7Block20 ++ witnessB7Block21
private theorem witnessB7Block0Ok : witnessB7Block0.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block1Ok : witnessB7Block1.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block2Ok : witnessB7Block2.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block3Ok : witnessB7Block3.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block4Ok : witnessB7Block4.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block5Ok : witnessB7Block5.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block6Ok : witnessB7Block6.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block7Ok : witnessB7Block7.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block8Ok : witnessB7Block8.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block9Ok : witnessB7Block9.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block10Ok : witnessB7Block10.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block11Ok : witnessB7Block11.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block12Ok : witnessB7Block12.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block13Ok : witnessB7Block13.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block14Ok : witnessB7Block14.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block15Ok : witnessB7Block15.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block16Ok : witnessB7Block16.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block17Ok : witnessB7Block17.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block18Ok : witnessB7Block18.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block19Ok : witnessB7Block19.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block20Ok : witnessB7Block20.all (checkBallEntry witnessB7 distS2 12) = true := by rfl
private theorem witnessB7Block21Ok : witnessB7Block21.all (checkBallEntry witnessB7 distS2 12) = true := by rfl

theorem chi_S2_B7_le_12 : ∃ c, IsBallColoring 7 distS2 12 c := by
  apply ball_witness_sound (entries := witnessB7) (by rfl)
  change (witnessB7Block0 ++ witnessB7Block1 ++ witnessB7Block2 ++ witnessB7Block3 ++ witnessB7Block4 ++ witnessB7Block5 ++ witnessB7Block6 ++ witnessB7Block7 ++ witnessB7Block8 ++ witnessB7Block9 ++ witnessB7Block10 ++ witnessB7Block11 ++ witnessB7Block12 ++ witnessB7Block13 ++ witnessB7Block14 ++ witnessB7Block15 ++ witnessB7Block16 ++ witnessB7Block17 ++ witnessB7Block18 ++ witnessB7Block19 ++ witnessB7Block20 ++ witnessB7Block21).all (checkBallEntry witnessB7 distS2 12) = true
  simp only [List.all_append, Bool.and_self, witnessB7Block0Ok, witnessB7Block1Ok, witnessB7Block2Ok, witnessB7Block3Ok, witnessB7Block4Ok, witnessB7Block5Ok, witnessB7Block6Ok, witnessB7Block7Ok, witnessB7Block8Ok, witnessB7Block9Ok, witnessB7Block10Ok, witnessB7Block11Ok, witnessB7Block12Ok, witnessB7Block13Ok, witnessB7Block14Ok, witnessB7Block15Ok, witnessB7Block16Ok, witnessB7Block17Ok, witnessB7Block18Ok, witnessB7Block19Ok, witnessB7Block20Ok, witnessB7Block21Ok]

end TriangularPackingCerts
