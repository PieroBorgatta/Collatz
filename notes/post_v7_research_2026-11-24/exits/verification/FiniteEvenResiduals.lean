import FormalShiftGuards
import Mathlib.Algebra.Ring.Parity

/-! Further arithmetic guards for a bounded number of even departures.
Formal affine words are evaluated without imposing their parity on the
signed anchor. The signed shortcut part uses an odd fixed denominator. -/

namespace PostV7.FiniteEvenResiduals

open PostV7.FormalShiftGuards

private theorem gain_pos (word : List Bool) : 0 < gain word := by
  induction word with
  | nil => norm_num [gain]
  | cons bit rest ih =>
    cases bit
    · exact div_pos ih (by norm_num)
    · exact mul_pos ih (by norm_num)

/-- The source-relative affine correction is bounded by the number
of even departures, independently of the odd length of the word. -/
theorem formal_offset_upper (word : List Bool) (x : ℚ) :
    run word x < gain word * (x + 2 ^ evenCount word) := by
  induction word generalizing x with
  | nil => norm_num [run, gain, evenCount]
  | cons bit rest ih =>
    cases bit
    · change run rest (x / 2) <
          (gain rest / 2) * (x + 2 ^ (evenCount rest + 1))
      calc
        run rest (x / 2) < gain rest * (x / 2 + 2 ^ evenCount rest) := ih _
        _ = (gain rest / 2) * (x + 2 ^ (evenCount rest + 1)) := by
          rw [pow_succ]
          ring
    · change run rest ((3 * x + 1) / 2) <
          (gain rest * (3 / 2)) * (x + 2 ^ evenCount rest)
      have hPow : (1 : ℚ) ≤ 2 ^ evenCount rest := one_le_pow₀ (by norm_num)
      calc
        run rest ((3 * x + 1) / 2) <
            gain rest * ((3 * x + 1) / 2 + 2 ^ evenCount rest) := ih _
        _ ≤ gain rest * ((3 / 2) * (x + 2 ^ evenCount rest)) :=
          mul_le_mul_of_nonneg_left (by linarith) (le_of_lt (gain_pos rest))
        _ = (gain rest * (3 / 2)) * (x + 2 ^ evenCount rest) := by ring

/-- Only even shortcut departures reduce the homogeneous gain. -/
theorem even_budget_gain_lower (word : List Bool) :
    (2 : ℚ)^evenCount word * gain word ≥ 1 := by
  induction word with
  | nil => norm_num [gain, evenCount]
  | cons bit rest ih =>
    cases bit
    · change 1 ≤ (2 : ℚ)^(evenCount rest + 1) * (gain rest / 2)
      rw [pow_succ]
      calc
        1 ≤ (2 : ℚ)^evenCount rest * gain rest := ih
        _ = ((2 : ℚ)^evenCount rest * 2) * (gain rest / 2) := by ring
    · change 1 ≤ (2 : ℚ)^evenCount rest * (gain rest * (3 / 2))
      calc
        1 ≤ ((2 : ℚ)^evenCount rest * gain rest) * (3 / 2) := by linarith
        _ = (2 : ℚ)^evenCount rest * (gain rest * (3 / 2)) := by ring

def scaledStep (den numerator : ℤ) : ℤ :=
  if numerator % 2 = 0 then numerator / 2 else (3 * numerator + den) / 2

def scaledTrace (den : ℤ) : ℕ → ℤ → ℤ
  | 0, numerator => numerator
  | clock + 1, numerator => scaledTrace den clock (scaledStep den numerator)

private theorem stays_above_minus_den (den numerator : ℤ) (qpos : 0 < den)
    (above : -den < numerator) (clock : ℕ) :
    -den < scaledTrace den clock numerator := by
  induction clock generalizing numerator with
  | zero => exact above
  | succ clock ih =>
    simp only [scaledTrace]
    apply ih
    unfold scaledStep
    split <;> omega

/-- The first half of the large residual is above the signed fixed
point, and no later signed shortcut tick can reach that fixed point. -/
theorem large_residual_avoids_minus_one (m : ℕ) (hm : 6 ≤ m) (clock : ℕ) :
    scaledTrace ((3 : ℤ)^m) clock (-((3 : ℤ)^m) - 255) ≠ -((3 : ℤ)^m) := by
  let den : ℤ := 3^m
  change scaledTrace den clock (-den - 255) ≠ -den
  have big : 729 ≤ den := by
    change 729 ≤ (3 : ℤ)^m
    calc
      729 = (3 : ℤ)^6 := by norm_num
      _ ≤ (3 : ℤ)^m := pow_le_pow_right₀ (by norm_num) hm
  have hOdd : Odd den := (show Odd (3 : ℤ) from ⟨1, by norm_num⟩).pow
  obtain ⟨u, hu⟩ := hOdd.exists_bit1
  have he : (-den - 255) % 2 = 0 := by omega
  cases clock with
  | zero =>
    change -den - 255 ≠ -den
    omega
  | succ clock =>
    change scaledTrace den clock (scaledStep den (-den - 255)) ≠ -den
    have above : -den < scaledStep den (-den - 255) := by
      simp only [scaledStep, he, if_true]
      omega
    exact ne_of_gt (stays_above_minus_den den _ (by omega) above clock)

/-- Four finite residual exits before the generic magnitude argument. -/
theorem small_residual_exits :
    scaledTrace 9 4 (-9 - 255) = -45 ∧
    scaledTrace 27 4 (-27 - 255) = -135 ∧
    scaledTrace 81 3 (-81 - 255) = -42 ∧
    scaledTrace 243 3 (-243 - 255) = -126 := by decide

end PostV7.FiniteEvenResiduals

#print axioms PostV7.FiniteEvenResiduals.formal_offset_upper
#print axioms PostV7.FiniteEvenResiduals.even_budget_gain_lower
#print axioms PostV7.FiniteEvenResiduals.large_residual_avoids_minus_one
#print axioms PostV7.FiniteEvenResiduals.small_residual_exits
