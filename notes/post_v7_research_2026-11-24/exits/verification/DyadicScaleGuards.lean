import FormalShiftGuards

/-! Affine ingredients of the dyadic-scale companion construction.
The live-path steering and the simultaneous terminal are paper steps. -/

namespace PostV7.DyadicScaleGuards

open PostV7.FormalShiftGuards

def oddCount : List Bool → ℕ
  | [] => 0
  | false :: tail => oddCount tail
  | true :: tail => oddCount tail + 1

/-- The real additive offset is bounded by the number of odd
departures, regardless of how many even departures are inserted. -/
theorem normalized_offset_by_odd_count (word : List Bool) (x : ℚ)
    (hx : 0 ≤ x) : run word x + 1 ≤ (3 / 2 : ℚ)^oddCount word * (x + 1) := by
  induction word generalizing x with
  | nil => simp [run, oddCount]
  | cons bit tail ih =>
    cases bit
    · change run tail (x / 2) + 1 ≤ (3 / 2 : ℚ)^oddCount tail * (x + 1)
      calc
        run tail (x / 2) + 1 ≤ (3 / 2 : ℚ)^oddCount tail * (x / 2 + 1) :=
          ih _ (by linarith)
        _ ≤ (3 / 2 : ℚ)^oddCount tail * (x + 1) :=
          mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    · change run tail ((3 * x + 1) / 2) + 1 ≤
          (3 / 2 : ℚ)^(oddCount tail + 1) * (x + 1)
      calc
        run tail ((3 * x + 1) / 2) + 1 ≤
            (3 / 2 : ℚ)^oddCount tail * ((3 * x + 1) / 2 + 1) :=
          ih _ (by linarith)
        _ = (3 / 2 : ℚ)^(oddCount tail + 1) * (x + 1) := by
          rw [pow_succ]
          ring

/-- The canonical offset after the alternate's first odd departure
is independent of the free lift of the original source. -/
theorem first_departure_companion_offset
    (b residue subtract correction countGain denominator : ℚ) :
    (3 * countGain * b + correction) / denominator =
      countGain * ((3 * ((b - residue) * 2 / denominator - subtract) + 1) / 2) +
        (correction / denominator +
          countGain * (3 * residue / denominator + (3 * subtract - 1) / 2)) := by
  ring

/-- Equal odd counts and a shorter actual shortcut clock give the
exact dyadic multiplier on the homogeneous gain. -/
theorem clock_shift_gain (k A s : ℕ) (h : s ≤ A) :
    (3 : ℚ)^k / 2^(A - s) = 2^s * ((3 : ℚ)^k / 2^A) := by
  have hpow : (2 : ℚ)^A = 2^(A - s) * 2^s := by
    calc
      (2 : ℚ)^A = 2^(A - s + s) := by rw [Nat.sub_add_cancel h]
      _ = 2^(A - s) * 2^s := pow_add _ _ _
  rw [← mul_div_assoc, hpow]
  apply (div_eq_div_iff (by positivity) (by positivity)).2
  ring

end PostV7.DyadicScaleGuards

#print axioms PostV7.DyadicScaleGuards.normalized_offset_by_odd_count
#print axioms PostV7.DyadicScaleGuards.first_departure_companion_offset
#print axioms PostV7.DyadicScaleGuards.clock_shift_gain
