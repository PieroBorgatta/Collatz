import FiniteEvenResiduals

/-! Algebra for the widened target interval. The signed small-shift
clock obstruction and the all-clock construction are paper steps. -/

namespace PostV7.TargetWindowGuards

open PostV7.FormalShiftGuards
open PostV7.FiniteEvenResiduals

private theorem gain_pos (word : List Bool) : 0 < gain word := by
  have hgain := even_budget_gain_lower word
  by_contra! hn
  have hp : 0 ≤ (2 : ℚ) ^ evenCount word := by positivity
  have hzero : (2 : ℚ) ^ evenCount word * gain word ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos hp hn
  linarith

/-- Signed formal evaluation has the same exact gain under translation. -/
theorem run_sub (word : List Bool) (x y : ℚ) :
    run word x - run word y = gain word * (x - y) := by
  induction word generalizing x y with
  | nil => simp [run, gain]
  | cons next rest ih =>
    cases next
    · simp only [run, gain, ih]
      ring
    · simp only [run, gain, ih]
      ring

private theorem strict_gain_bound (word : List Bool) (x : ℚ)
    (hasOdd : true ∈ word) : gain word * x < run word x := by
  induction word generalizing x with
  | nil => simp at hasOdd
  | cons next rest ih =>
    cases next
    · change (gain rest / 2) * x < run rest (x / 2)
      have hrest : true ∈ rest := by simpa using hasOdd
      rw [show (gain rest / 2) * x = gain rest * (x / 2) by ring]
      exact ih (x / 2) hrest
    · change (gain rest * (3 / 2)) * x < run rest ((3 * x + 1) / 2)
      calc
        (gain rest * (3 / 2)) * x = gain rest * (3 * x / 2) := by ring
        _ < gain rest * ((3 * x + 1) / 2) :=
          mul_lt_mul_of_pos_left (by linarith) (gain_pos rest)
        _ ≤ run rest ((3 * x + 1) / 2) := gain_bound rest _

/-- The two large shift ranges are strictly outside the whole
closed target interval at the prescribed gain. -/
theorem large_shift_outside_interval (word : List Bool)
    (b p d : ℚ) (hp : p < 0) (hasOdd : true ∈ word)
    (shift : d ≤ -6 ∨ (2 : ℚ) ^ (evenCount word + 1) ≤ d) :
    run word (b - d) < (b - p) * gain word - 2 ∨
    (b + 6) * gain word < run word (b - d) := by
  rcases shift with hlarge | hsmall
  · right
    calc
      (b + 6) * gain word ≤ (b - d) * gain word :=
        mul_le_mul_of_nonneg_right (by linarith) (le_of_lt (gain_pos word))
      _ = gain word * (b - d) := mul_comm _ _
      _ < run word (b - d) := strict_gain_bound word _ hasOdd
  · left
    let floor : ℚ := -(p - d) / 2 ^ evenCount word
    have ppos : 0 < (2 : ℚ) ^ evenCount word := by positivity
    have hfloor : 2 < floor := by
      change 2 < -(p - d) / 2 ^ evenCount word
      apply (lt_div_iff₀ ppos).2
      rw [pow_succ] at hsmall
      linarith
    have hexact : p - d = -floor * 2 ^ evenCount word := by
      dsimp only [floor]
      rw [neg_mul, div_mul_cancel₀ _ (ne_of_gt ppos), neg_neg]
    have hrun := negative_even_budget floor (by linarith) word (p - d) hexact.le
    have htrans := run_sub word (b - d) (p - d)
    calc
      run word (b - d) = (b - p) * gain word + run word (p - d) := by
        rw [sub_eq_iff_eq_add.mp htrans]
        ring
      _ < (b - p) * gain word - 2 := by linarith

/-- The observed formal mark has a positive lower and upper margin
inside the interval, uniformly in all subsequent odd departures. -/
theorem critical_mark_margins (rest : List Bool) (H : ℕ) (g p : ℚ)
    (hbudget : evenCount (true :: rest) ≤ H)
    (hgain : (2 : ℚ) ^ (H + 1) < g) (hp : -5 < p) :
    gain (true :: rest) / 4 < run (true :: rest) (-1/256) ∧
      run (true :: rest) (-1/256) + g * gain (true :: rest) / 2 <
        (p + 6) * (g * gain (true :: rest)) := by
  constructor
  · change (gain rest * (3 / 2)) / 4 <
        run rest ((3 * (-1/256) + 1) / 2)
    calc
      (gain rest * (3 / 2)) / 4 = gain rest * (3 / 8) := by ring
      _ < gain rest * ((3 * (-1/256) + 1) / 2) :=
        mul_lt_mul_of_pos_left (by norm_num) (gain_pos rest)
      _ ≤ run rest ((3 * (-1/256) + 1) / 2) := gain_bound rest _
  · let f := gain (true :: rest)
    have fpos : 0 < f := gain_pos _
    have hpow : (2 : ℚ) ^ evenCount (true :: rest) ≤ 2 ^ H :=
      pow_le_pow_right₀ (by norm_num) hbudget
    have halved : (2 : ℚ)^H < g / 2 := by
      rw [pow_succ] at hgain
      linarith
    have gpos : 0 < g := lt_trans (by positivity) hgain
    change run (true :: rest) (-1/256) + g * f / 2 < (p + 6) * (g * f)
    have hrun : run (true :: rest) (-1/256) < f * (g / 2) := by
      calc
        run (true :: rest) (-1/256) <
            f * (-1/256 + 2 ^ evenCount (true :: rest)) := formal_offset_upper _ _
        _ < f * (g / 2) := mul_lt_mul_of_pos_left (by linarith) fpos
    calc
      run (true :: rest) (-1/256) + g * f / 2 < g * f := by
        linarith only [hrun, show f * (g / 2) = g * f / 2 by ring]
      _ ≤ (p + 6) * (g * f) := le_mul_of_one_le_left (by positivity) (by linarith)

end PostV7.TargetWindowGuards

#print axioms PostV7.TargetWindowGuards.run_sub
#print axioms PostV7.TargetWindowGuards.large_shift_outside_interval
#print axioms PostV7.TargetWindowGuards.critical_mark_margins
