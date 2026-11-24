import R4ExitCompression
import R4Correction
import R4WeightedRows
import R4BranchPointWeights

/-!
Attach the exact first-arrival correction to the compressed predecessor
generations. The geometric branchpoint sum for one free trunk closes
the public predecessor bound.
-/

namespace CollatzShadowing.R4PredecessorBound

open ShortcutCoverage R4ExitCompression R4Correction R4WeightedRows
open scoped BigOperators

noncomputable def correctedWeight (cap root source : Nat) : ℝ :=
  squareRootWeight cap source / Real.sqrt (correction source (arrivalDepth root source))

theorem correctedWeight_nonneg (cap root source : Nat) : 0 ≤ correctedWeight cap root source := by
  exact div_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)

private theorem correction_positive (source d : Nat) : 0 < correction source d :=
  zero_lt_one.trans_le (one_le_correction source d)

private theorem correction_zero (source : Nat) : correction source 0 = 1 := by
  simp [correction]

private theorem correction_one (source : Nat) : correction source 1 = stepFactor source := by
  simp [correction]

theorem correctedWeight_at_root {cap root : Nat} (rootInCap : InCap cap root)
    (escape : Escapes cap root) : correctedWeight cap root root = squareRootWeight cap root := by
  have rootDepth : arrivalDepth root root = 0 := by
    apply arrivalDepth_eq (cap := cap) (d := 0) rfl _ escape
    intro i before
    have zero : i = 0 := by omega
    subst i
    exact rootInCap
  simp [correctedWeight, rootDepth, correction_zero]

theorem endpoint_weight_floor {cap root source k : Nat} (rootInCap : InCap cap root)
    (escape : Escapes cap root) (route : Route cap root source k) :
    1 / Real.sqrt (Real.exp 27) ≤ correctedWeight cap root source := by
  obtain ⟨d, arrives, underCap, _⟩ := route_forward rootInCap route
  have depth := arrivalDepth_eq arrives underCap escape
  obtain ⟨positive, bounded⟩ := route_in_cap rootInCap route
  have simple := forward_simple_if_escape underCap (escapes_predecessor arrives escape)
  have productBound := correction_le_exp27 positive
    (fun i hi j hj equal => simple hi.le hj.le equal)
  unfold correctedWeight
  rw [depth]
  exact corrected_weight_floor (by exact_mod_cast positive) (by exact_mod_cast bounded)
    (correction_positive source d) productBound

private theorem low_edge_correction_factors {cap root parent branchpoint child k : Nat}
    (rootInCap : InCap cap root) (escape : Escapes cap root)
    (parentRoute : Route cap root parent k)
    (free : FreeReach cap parent branchpoint) (low : LowEdge cap branchpoint child) :
    correction child (arrivalDepth root child) =
      stepFactor child * correction branchpoint (arrivalDepth parent branchpoint) *
        correction parent (arrivalDepth root parent) := by
  obtain ⟨q, d, lastLow, _, arrival, underCap, depth⟩ :=
    lowJump_arrivalDepth rootInCap escape parentRoute ⟨branchpoint, free, low⟩
  have edge := (low_edge_capped_reverse low).2
  have sameBranchpoint : q = branchpoint :=
    (low_edge_capped_reverse lastLow).2.symm.trans edge
  subst q
  have parentEscape := route_escapes rootInCap parentRoute escape
  have branchDepth := arrivalDepth_eq arrival underCap parentEscape
  rw [depth, branchDepth, Nat.add_assoc, correction_add child 1,
    Function.iterate_one, edge, correction_add branchpoint d, arrival, correction_one, mul_assoc]

theorem corrected_low_row_le {cap root parent k : Nat} (rootInCap : InCap cap root)
    (escape : Escapes cap root) (route : Route cap root parent k)
    (rawRow : (∑ q ∈ lowBranchpoints cap parent, squareRootWeight cap q) ≤
      2 * squareRootWeight cap parent) :
    (∑ child ∈ nextLow cap parent, correctedWeight cap root child) ≤
      Real.sqrt 6 * correctedWeight cap root parent := by
  let oddParent (q : Nat) := (2 * q - 1) / 3
  have lowFor (q : Nat) (member : q ∈ lowBranchpoints cap parent) :
      LowEdge cap q (oddParent q) := by
    obtain ⟨_, _, capGate, residue⟩ := mem_lowBranchpoints_iff.mp member
    exact ⟨capGate, residue, rfl⟩
  have positiveFor (q : Nat) (member : q ∈ lowBranchpoints cap parent) :
      0 < oddParent q := ((low_edge_capped_reverse (lowFor q member)).1).1
  have oddFor (q : Nat) (member : q ∈ lowBranchpoints cap parent) :
      oddParent q % 2 = 1 := (low_is_low_departure (lowFor q member)).1
  have edgeEq (q : Nat) (member : q ∈ lowBranchpoints cap parent) :
      (q : ℝ) = (3 / 2) * (oddParent q : ℝ) * stepFactor (oddParent q) := by
    have value := odd_step_factor (positiveFor q member) (oddFor q member)
    have next := (low_edge_capped_reverse (lowFor q member)).2
    simpa only [next] using value
  have edgePositive (q : Nat) (member : q ∈ lowBranchpoints cap parent) :
      0 < stepFactor (oddParent q) := by
    rw [stepFactor, oddFor q member, if_neg (by decide : (1 : Nat) ≠ 0)]
    have positiveQ : (0 : ℝ) < (oddParent q : ℝ) := by exact_mod_cast positiveFor q member
    positivity
  rw [nextLow_eq_branchpoint_image (route_in_cap rootInCap route)]
  rw [Finset.sum_image (low_inverse_inj_on_branchpoints cap parent)]
  calc
    (∑ q ∈ lowBranchpoints cap parent, correctedWeight cap root (oddParent q)) =
        ∑ q ∈ lowBranchpoints cap parent,
          squareRootWeight cap (oddParent q) /
            Real.sqrt (stepFactor (oddParent q) * correction q (arrivalDepth parent q) *
              correction parent (arrivalDepth root parent)) := by
      refine Finset.sum_congr rfl ?_
      intro q member
      unfold correctedWeight
      rw [low_edge_correction_factors rootInCap escape route
        (mem_lowBranchpoints_iff.mp member).2.1 (lowFor q member)]
    _ ≤ Real.sqrt 6 * correctedWeight cap root parent :=
      corrected_row_le (lowBranchpoints cap parent) (fun q => (oddParent q : ℝ)) (· : Nat → ℝ)
        (fun q => stepFactor (oddParent q)) (fun q => correction q (arrivalDepth parent q))
        (by positivity) (correction_positive parent (arrivalDepth root parent))
        (fun q member => by
          change (0 : ℝ) < (oddParent q : ℝ)
          exact_mod_cast positiveFor q member) edgePositive
        (fun q _ => one_le_correction q (arrivalDepth parent q)) edgeEq rawRow

theorem card_predecessorsAtMost_bound_of_raw_rows {cap root k : Nat}
    (large : 16 ≤ cap) (rootInCap : InCap cap root) (escape : Escapes cap root)
    (rawRow : ∀ j parent, parent ∈ R4ExitCompression.generation cap root j →
      (∑ q ∈ lowBranchpoints cap parent, squareRootWeight cap q) ≤
        2 * squareRootWeight cap parent) :
    ((predecessorsAtMost cap root k).card : ℝ) ≤
      ((3 * Nat.log 2 cap + 10 : Nat) : ℝ) *
        (2 * (Real.sqrt 6) ^ k) * (squareRootWeight cap root * Real.sqrt (Real.exp 27)) := by
  let weight := correctedWeight cap root
  let factor := Real.sqrt (6 : ℝ)
  let floor := 1 / Real.sqrt (Real.exp 27)
  have floorPositive : 0 < floor := one_div_pos.mpr (Real.sqrt_pos.2 (Real.exp_pos _))
  have rowBound (j parent : Nat) (member : parent ∈ R4ExitCompression.generation cap root j) :
      (∑ child ∈ nextLow cap parent, weight child) ≤ factor * weight parent :=
    corrected_low_row_le rootInCap escape (generation_route member) (rawRow j parent member)
  have floorBound (j source : Nat) (member : source ∈ R4ExitCompression.generation cap root j) :
      floor ≤ weight source :=
    endpoint_weight_floor rootInCap escape (generation_route member)
  have generalBound := card_predecessorsAtMost_le_weighted (k := k) large rootInCap escape
    weight factor floor (correctedWeight_nonneg cap root) (Real.sqrt_nonneg _)
    floorPositive rowBound floorBound
  have factorLarge : 2 ≤ factor := by
    change (2 : ℝ) ≤ Real.sqrt 6
    exact Real.le_sqrt_of_sq_le (by norm_num)
  have sumBound := geometric_sum_le_two_mul_last factorLarge k
  have rootNonneg : 0 ≤ weight root / floor :=
    div_nonneg (correctedWeight_nonneg cap root root) floorPositive.le
  have scalarBound := mul_le_mul_of_nonneg_right sumBound rootNonneg
  have rootWeight : weight root / floor = squareRootWeight cap root * Real.sqrt (Real.exp 27) := by
    dsimp [weight, floor]
    rw [correctedWeight_at_root rootInCap escape]
    simp [div_eq_mul_inv]
  calc
    _ ≤ ((3 * Nat.log 2 cap + 10 : Nat) : ℝ) *
        ((∑ j ∈ Finset.range (k + 1), factor ^ j) * (weight root / floor)) := generalBound
    _ ≤ ((3 * Nat.log 2 cap + 10 : Nat) : ℝ) * ((2 * factor ^ k) * (weight root / floor)) :=
      mul_le_mul_of_nonneg_left scalarBound (by positivity)
    _ = _ := by rw [rootWeight]; dsimp [factor]; ring

/-- The unclocked capped predecessor estimate at any vertex whose future
leaves the cap. No restriction on the clock of the accumulated path. -/
theorem card_predecessorsAtMost_le {cap root k : Nat}
    (rootInCap : InCap cap root) (escape : Escapes cap root) :
    ((predecessorsAtMost cap root k).card : ℝ) ≤
      ((3 * Nat.log 2 cap + 10 : Nat) : ℝ) *
        (2 * (Real.sqrt 6) ^ k) * (squareRootWeight cap root * Real.sqrt (Real.exp 27)) := by
  classical
  by_cases large : 16 ≤ cap
  · apply card_predecessorsAtMost_bound_of_raw_rows large rootInCap escape
    intro j parent member
    exact R4BranchPointWeights.branchPoint_sum_le (route_in_cap rootInCap (generation_route member))
  · have belowCap : (predecessorsAtMost cap root k).card ≤ cap := by
      have allUnder : predecessorsAtMost cap root k ⊆ Finset.Icc 1 cap :=
        Finset.filter_subset _ _
      have h := Finset.card_le_card allUnder
      simpa using h
    have smallCount : ((predecessorsAtMost cap root k).card : ℝ) ≤ 16 := by
      have countTo16 : (predecessorsAtMost cap root k).card ≤ 16 := by omega
      exact_mod_cast countTo16
    have lowClock : (10 : ℝ) ≤ (↑(3 * Nat.log 2 cap + 10 : Nat) : ℝ) := by
      exact_mod_cast (show 10 ≤ 3 * Nat.log 2 cap + 10 by omega)
    have sqrtSix : 1 ≤ Real.sqrt (6 : ℝ) := Real.le_sqrt_of_sq_le (by norm_num)
    have powerAtLeast : 1 ≤ (Real.sqrt 6) ^ k := one_le_pow₀ sqrtSix
    have positiveRoot : (0 : ℝ) < (root : ℝ) := by exact_mod_cast rootInCap.1
    have capBound : (root : ℝ) ≤ (cap : ℝ) := by exact_mod_cast rootInCap.2
    have weightAtLeast : 1 ≤ squareRootWeight cap root := by
      unfold squareRootWeight
      apply Real.le_sqrt_of_sq_le
      rw [one_pow]
      exact (le_div_iff₀ positiveRoot).2 (by simpa using capBound)
    have correctionAtLeast : 1 ≤ Real.sqrt (Real.exp 27) := by
      apply Real.le_sqrt_of_sq_le
      rw [one_pow]
      exact Real.one_le_exp (by norm_num)
    have factorLarge : (16 : ℝ) ≤
        ((3 * Nat.log 2 cap + 10 : Nat) : ℝ) *
          (2 * (Real.sqrt 6) ^ k) * (squareRootWeight cap root * Real.sqrt (Real.exp 27)) := by
      calc
        (16 : ℝ) ≤ 10 * (2 * 1) * (1 * 1) := by norm_num
        _ ≤ _ := by gcongr
    exact smallCount.trans factorLarge

end CollatzShadowing.R4PredecessorBound

#print axioms CollatzShadowing.R4PredecessorBound.endpoint_weight_floor
#print axioms CollatzShadowing.R4PredecessorBound.corrected_low_row_le
#print axioms CollatzShadowing.R4PredecessorBound.card_predecessorsAtMost_bound_of_raw_rows
#print axioms CollatzShadowing.R4PredecessorBound.card_predecessorsAtMost_le
