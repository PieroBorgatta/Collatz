/-
Exact scalar arithmetic for the common-clock height window.
The orbit packing, target existence, atom floor, and itinerary
realization are supplied separately by the paper arguments.
-/
import Mathlib

namespace PostV7.Continuation.ClockHeightArithmetic

private theorem corrected_source_bounds
    {X v P : ℚ} (hX : 0 < X) (hv₁ : X ≤ v) (hv₂ : v ≤ 2 * X)
    (hP₁ : 1 ≤ P) (hP₂ : P ≤ 17 / 16) :
    X ≤ v * P ∧ v * P ≤ (17 / 8) * X := by
  have hv : 0 ≤ v := by linarith
  have hP : 0 ≤ P := by linarith
  constructor
  · calc
      X ≤ v := hv₁
      _ = v * 1 := by ring
      _ ≤ v * P := mul_le_mul_of_nonneg_left hP₁ hv
  · calc
      v * P ≤ (2 * X) * P := mul_le_mul_of_nonneg_right hv₂ hP
      _ ≤ (2 * X) * (17 / 16) := mul_le_mul_of_nonneg_left hP₂ (by positivity)
      _ = (17 / 8) * X := by ring

/-- Incompatible target ratio for ordinary equal-clock affine products in one octave. -/
theorem octave_no_common_clock
    {X y z v w P Q : ℚ} {t j k : ℕ}
    (hX : 0 < X) (hy : 0 < y)
    (hz₁ : (9 / 4) * y ≤ z) (hz₂ : z ≤ (5 / 2) * y)
    (hv₁ : X ≤ v) (hv₂ : v ≤ 2 * X)
    (hw₁ : X ≤ w) (hw₂ : w ≤ 2 * X)
    (hP₁ : 1 ≤ P) (hP₂ : P ≤ 17 / 16)
    (hQ₁ : 1 ≤ Q) (hQ₂ : Q ≤ 17 / 16)
    (hY : 2 ^ t * y = 6 ^ j * (v * P))
    (hZ : 2 ^ t * z = 6 ^ k * (w * Q)) : False := by
  have htwo : 0 < (2 : ℚ) ^ t := by positivity
  have hsixj : 0 ≤ (6 : ℚ) ^ j := by positivity
  have hsixk : 0 ≤ (6 : ℚ) ^ k := by positivity
  have hvP := corrected_source_bounds hX hv₁ hv₂ hP₁ hP₂
  have hwQ := corrected_source_bounds hX hw₁ hw₂ hQ₁ hQ₂
  by_cases hkj : k ≤ j
  · have hpow : (6 : ℚ) ^ k ≤ 6 ^ j :=
      pow_le_pow_right₀ (by norm_num) hkj
    have hl : (6 : ℚ) ^ j * X ≤ 2 ^ t * y := by
      rw [hY]
      exact mul_le_mul_of_nonneg_left hvP.1 hsixj
    have hu : (2 : ℚ) ^ t * z ≤ ((17 / 8 : ℚ) * ((6 : ℚ) ^ j * X)) := by
      rw [hZ]
      calc
        (6 : ℚ) ^ k * (w * Q) ≤ (6 : ℚ) ^ j * (w * Q) :=
          mul_le_mul_of_nonneg_right hpow (by linarith [hwQ.1])
        _ ≤ (6 : ℚ) ^ j * ((17 / 8) * X) :=
          mul_le_mul_of_nonneg_left hwQ.2 hsixj
        _ = _ := by ring
    have hmul : (2 : ℚ) ^ t * z ≤ 2 ^ t * ((17 / 8) * y) := by
      calc
        (2 : ℚ) ^ t * z ≤ (17 / 8) * ((6 : ℚ) ^ j * X) := hu
        _ ≤ (17 / 8) * (2 ^ t * y) := mul_le_mul_of_nonneg_left hl (by norm_num)
        _ = _ := by ring
    have hratio : z ≤ (17 / 8) * y := le_of_mul_le_mul_left hmul htwo
    linarith
  · have hjk : j + 1 ≤ k := by omega
    have hpow : (6 : ℚ) ^ (j + 1) ≤ 6 ^ k :=
      pow_le_pow_right₀ (by norm_num) hjk
    have hl : 6 * ((6 : ℚ) ^ j * X) ≤ 2 ^ t * z := by
      rw [hZ]
      calc
        6 * ((6 : ℚ) ^ j * X) = (6 : ℚ) ^ (j + 1) * X := by rw [pow_succ]; ring
        _ ≤ (6 : ℚ) ^ k * X := mul_le_mul_of_nonneg_right hpow hX.le
        _ ≤ (6 : ℚ) ^ k * (w * Q) := mul_le_mul_of_nonneg_left hwQ.1 hsixk
    have hu : (2 : ℚ) ^ t * y ≤ (17 / 8) * ((6 : ℚ) ^ j * X) := by
      rw [hY]
      calc
        (6 : ℚ) ^ j * (v * P) ≤ (6 : ℚ) ^ j * ((17 / 8) * X) :=
          mul_le_mul_of_nonneg_left hvP.2 hsixj
        _ = _ := by ring
    have hmul : (2 : ℚ) ^ t * (6 * y) ≤ 2 ^ t * ((17 / 8) * z) := by
      calc
        (2 : ℚ) ^ t * (6 * y) = 6 * (2 ^ t * y) := by ring
        _ ≤ 6 * ((17 / 8) * ((6 : ℚ) ^ j * X)) :=
          mul_le_mul_of_nonneg_left hu (by norm_num)
        _ = (17 / 8) * (6 * ((6 : ℚ) ^ j * X)) := by ring
        _ ≤ (17 / 8) * (2 ^ t * z) := mul_le_mul_of_nonneg_left hl (by norm_num)
        _ = _ := by ring
    have hratio : 6 * y ≤ (17 / 8) * z := le_of_mul_le_mul_left hmul htwo
    linarith

/-- One of the two loss ranges reaches the half-open band at the exact ratio six. -/
theorem exact_six_band_selection
    {X R delta vSmall vLarge : ℚ}
    (hR₁ : X ≤ R) (hR₂ : R < 6 * X)
    (hdelta : 0 ≤ delta)
    (hSmall₁ : (1 - delta / 2) * R ≤ vSmall) (hSmall₂ : vSmall < R)
    (hLarge₁ : (3 / 4) * (6 * R) ≤ vLarge)
    (hLarge₂ : vLarge ≤ (1 - delta) * (6 * R)) :
    (X ≤ vSmall ∧ vSmall < 6 * X) ∨ (X ≤ vLarge ∧ vLarge < 6 * X) := by
  by_cases h : X ≤ (1 - delta / 2) * R
  · exact Or.inl ⟨h.trans hSmall₁, hSmall₂.trans hR₂⟩
  · right
    have hR : 0 ≤ R := by linarith
    have hloss : 0 ≤ delta * R := mul_nonneg hdelta hR
    constructor
    · linarith
    · nlinarith

#print axioms octave_no_common_clock
#print axioms exact_six_band_selection

end PostV7.Continuation.ClockHeightArithmetic
