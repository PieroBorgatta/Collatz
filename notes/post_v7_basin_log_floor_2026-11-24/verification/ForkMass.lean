import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Int.Interval
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace CollatzShadowing.ForkMass

/-- A shifted backbone consumes one ternary digit per exponent-one edge. -/
theorem backbone_height {k L : ℕ} {t : ℤ} {y : ℕ → ℤ}
    (initial : y 0 + 1 = 3 ^ (k + L) * t)
    (step : ∀ i < L, 3 * (y (i + 1) + 1) = 2 * (y i + 1))
    {i : ℕ} (hi : i ≤ L) :
    y i + 1 = 2 ^ i * 3 ^ (k + L - i) * t := by
  induction i with
  | zero => simpa using initial
  | succ i ih =>
    have hprior := ih (by omega)
    have hedge := step i (by omega)
    have hdigit : k + L - i = (k + L - (i + 1)) + 1 := by omega
    rw [hdigit, pow_succ] at hprior
    have hmul : 3 * (y (i + 1) + 1) = 3 * (2 ^ (i + 1) * 3 ^ (k + L - (i + 1)) * t) := by
      rw [pow_succ (2 : ℤ)]
      linear_combination hedge + 2 * hprior
    linarith only [hmul]

/-- Exact affine formula for a side source, with the offset kept integral. -/
theorem side_progression {k L i f : ℕ} {t z : ℤ} {y : ℕ → ℤ}
    (initial : y 0 + 1 = 3 ^ (k + L) * t)
    (step : ∀ j < L, 3 * (y (j + 1) + 1) = 2 * (y j + 1))
    (hi : i < L) (edge : 3 * z + 1 = 2 ^ f * y i) :
    3 * z + (2 ^ f + 1) = 3 * (2 ^ (f + i) * 3 ^ (k + L - i - 1) * t) := by
  have hheight := backbone_height initial step hi.le
  have hdigit : k + L - i = (k + L - i - 1) + 1 := by omega
  rw [hdigit, pow_succ] at hheight
  rw [pow_add]
  linear_combination edge + 2 ^ f * hheight

/-- Reciprocal contribution of a finite subset of a progression in one binade. -/
theorem progression_reciprocal_bound (s : Finset ℤ) {A c X : ℚ}
    (hA : 0 < A) (hX : 0 < X)
    (band : ∀ t ∈ s, X ≤ A * (t : ℚ) - c ∧ A * (t : ℚ) - c < 2 * X)
    (from_spacing : ∀ t ∈ s, 5 * A ≤ 6 * (A * (t : ℚ) - c)) :
    ∑ t ∈ s, 1 / (A * (t : ℚ) - c) ≤ 4 / A := by
  by_cases hs : s.Nonempty
  · let m := s.min' hs
    let n := s.max' hs
    have hm : m ∈ s := s.min'_mem hs
    have hn : n ∈ s := s.max'_mem hs
    have hmn : m ≤ n := s.min'_le n hn
    have hsubset : s ⊆ Finset.Icc m n := by
      intro t ht
      exact Finset.mem_Icc.mpr ⟨s.min'_le t ht, s.le_max' t ht⟩
    have hcardZ : (s.card : ℤ) ≤ n + 1 - m := by
      rw [← Int.card_Icc_of_le m n (by omega : m ≤ n + 1)]
      exact_mod_cast Finset.card_le_card hsubset
    have hcardQ : (s.card : ℚ) ≤ (n : ℚ) + 1 - (m : ℚ) := by
      exact_mod_cast hcardZ
    have hspacing := mul_le_mul_of_nonneg_right hcardQ hA.le
    have hgap := (band n hn).2
    have hstart := (band m hm).1
    have hsmall := from_spacing n hn
    calc
      (∑ t ∈ s, 1 / (A * (t : ℚ) - c)) ≤ ∑ _t ∈ s, 1 / X := by
        exact Finset.sum_le_sum fun t ht ↦ one_div_le_one_div_of_le hX (band t ht).1
      _ = (s.card : ℚ) / X := by simp [div_eq_mul_inv]
      _ ≤ 4 / A := by
        apply (div_le_div_iff₀ hX hA).2
        nlinarith only [hspacing, hgap, hstart, hsmall, hX]
  · rw [Finset.not_nonempty_iff_eq_empty.mp hs, Finset.sum_empty]
    exact div_nonneg (by decide) hA.le

/-- Sum of reciprocal spacings across backbone positions. -/
theorem reciprocal_spacing_sum (k L : ℕ) (hk : 1 ≤ k) :
    (∑ i ∈ Finset.range L, (1 : ℚ) / (2 ^ i * 3 ^ (k + L - i - 1))) ≤
      6 / ((3 : ℚ) ^ k * 2 ^ L) := by
  induction L with
  | zero =>
    simp only [Finset.range_zero, Finset.sum_empty, pow_zero, mul_one]
    exact div_nonneg (by decide) (pow_nonneg (by decide) k)
  | succ L ih =>
    have hrewrite :
        (∑ i ∈ Finset.range L, (1 : ℚ) / (2 ^ i * 3 ^ (k + (L + 1) - i - 1))) =
          (∑ i ∈ Finset.range L, (1 : ℚ) / (2 ^ i * 3 ^ (k + L - i - 1))) / 3 := by
      rw [Finset.sum_div]
      apply Finset.sum_congr rfl
      intro i hi
      have hil := Finset.mem_range.mp hi
      have hdigit : k + (L + 1) - i - 1 = (k + L - i - 1) + 1 := by omega
      rw [hdigit, pow_succ]
      ring
    have hlast : k + (L + 1) - L - 1 = k := by omega
    rw [Finset.sum_range_succ, hrewrite, hlast]
    calc
      _ ≤ (6 / ((3 : ℚ) ^ k * 2 ^ L)) / 3 + 1 / ((2 : ℚ) ^ L * 3 ^ k) := by
        exact add_le_add_left (div_le_div_of_nonneg_right ih (by decide : (0 : ℚ) ≤ 3)) _
      _ = _ := by rw [pow_succ (2 : ℚ) L]; ring

/-- Finite truncations of the odd exponent weights have total at most two thirds. -/
theorem odd_exponent_weight_sum (F : ℕ) :
    (∑ f ∈ Finset.range F, (1 : ℚ) / 2 ^ (2 * f + 1)) ≤ 2 / 3 := by
  have hterm (f : ℕ) : (1 : ℚ) / 2 ^ (2 * f + 1) = (1 / 2) * (1 / 4) ^ f := by
    rw [pow_add, pow_mul, pow_one, div_pow, one_pow]
    norm_num
  simp_rw [hterm, ← Finset.mul_sum]
  have hgeom := geom_sum_mul_neg (1 / 4 : ℚ) F
  have hpos : 0 ≤ (1 / 4 : ℚ) ^ F := pow_nonneg (by norm_num) F
  linarith only [hgeom, hpos]

/-- Combining the progressions preserves the explicit binade constant
    for every finite exponent truncation. -/
theorem finite_fork_band_budget (k L F : ℕ) (hk : 1 ≤ k) (charge : ℕ → ℕ → ℚ)
    (bound : ∀ f ∈ Finset.range F, ∀ i ∈ Finset.range L,
      charge f i ≤ 4 / (2 ^ (2 * f + 1 + i) * 3 ^ (k + L - i - 1))) :
    (∑ f ∈ Finset.range F, ∑ i ∈ Finset.range L, charge f i) ≤
      16 / ((3 : ℚ) ^ k * 2 ^ L) := by
  let M : ℚ := 3 ^ k * 2 ^ L
  have hM : 0 < M := mul_pos (pow_pos (by decide) _) (pow_pos (by decide) _)
  change _ ≤ 16 / M
  calc
    _ ≤ ∑ f ∈ Finset.range F, (4 / (2 : ℚ) ^ (2 * f + 1)) * (6 / M) := by
      apply Finset.sum_le_sum
      intro f hf
      calc
        _ ≤ ∑ i ∈ Finset.range L, (4 / (2 : ℚ) ^ (2 * f + 1)) *
            (1 / (2 ^ i * 3 ^ (k + L - i - 1))) := by
          apply Finset.sum_le_sum
          intro i hi
          convert bound f hf i hi using 1
          rw [pow_add (2 : ℚ) (2 * f + 1) i]
          ring
        _ ≤ _ := by
          rw [← Finset.mul_sum]
          exact mul_le_mul_of_nonneg_left (reciprocal_spacing_sum k L hk)
            (div_nonneg (by decide) (pow_nonneg (by decide) _))
    _ = (24 / M) * ∑ f ∈ Finset.range F, 1 / (2 : ℚ) ^ (2 * f + 1) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro f _
      ring
    _ ≤ (24 / M) * (2 / 3) :=
      mul_le_mul_of_nonneg_left (odd_exponent_weight_sum F) (div_nonneg (by decide) hM.le)
    _ = _ := by ring

end CollatzShadowing.ForkMass

#print axioms CollatzShadowing.ForkMass.backbone_height
#print axioms CollatzShadowing.ForkMass.side_progression
#print axioms CollatzShadowing.ForkMass.progression_reciprocal_bound
#print axioms CollatzShadowing.ForkMass.reciprocal_spacing_sum
#print axioms CollatzShadowing.ForkMass.odd_exponent_weight_sum
#print axioms CollatzShadowing.ForkMass.finite_fork_band_budget
