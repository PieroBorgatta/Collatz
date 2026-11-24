/- Exponential clock decay for a stopped inverse flow with recurring splits. -/
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic

namespace CollatzShadowing.R4CutClock

/-- Either of two positive arm numerators has a uniform probability gap
from one when both numerators have fixed finite upper and positive lower bounds. -/
theorem two_arm_probability_le {a b lower upper : ℝ}
    (ha : 0 < a) (hb : lower ≤ b) (hl : 0 < lower) (hu : a ≤ upper) :
    a / (a + b) ≤ upper / (upper + lower) := by
  have hbPos := hl.trans_le hb
  have huPos := ha.trans_le hu
  apply (div_le_div_iff₀ (add_pos ha hbPos) (add_pos huPos hl)).2
  have cross := (mul_le_mul_of_nonneg_right hu hl.le).trans
    (mul_le_mul_of_nonneg_left hb huPos.le)
  nlinarith

/-- The one-arm residue is followed by a two-arm residue. -/
theorem after_one_arm {z : ℕ} (one : z % 9 = 5) : (4 * z) % 9 = 2 := by
  omega

private theorem paired_product_le {p : ℕ → ℝ} {q : ℝ}
    (hq : 0 ≤ q) (nonneg : ∀ i, 0 ≤ p i) (unit : ∀ i, p i ≤ 1)
    (contract : ∀ k, p (2 * k) ≤ q ∨ p (2 * k + 1) ≤ q) (n : ℕ) :
    (∏ i ∈ Finset.range (2 * n), p i) ≤ q ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
      have pair : p (2 * n) * p (2 * n + 1) ≤ q := by
        rcases contract n with left | right
        · exact (mul_le_of_le_one_right (nonneg _) (unit _)).trans left
        · exact (mul_le_of_le_one_left (nonneg _) (unit _)).trans right
      rw [show 2 * (n + 1) = (2 * n + 1) + 1 by omega,
        Finset.prod_range_succ, Finset.prod_range_succ, mul_assoc, pow_succ]
      exact mul_le_mul ih pair (mul_nonneg (nonneg _) (nonneg _)) (pow_nonneg hq _)

theorem path_probability_le {p : ℕ → ℝ} {q : ℝ}
    (hq : 0 ≤ q) (nonneg : ∀ i, 0 ≤ p i) (unit : ∀ i, p i ≤ 1)
    (contract : ∀ k, p (2 * k) ≤ q ∨ p (2 * k + 1) ≤ q) (n : ℕ) :
    (∏ i ∈ Finset.range n, p i) ≤ q ^ (n / 2) := by
  have main := paired_product_le hq nonneg unit contract (n / 2)
  have parity : n = 2 * (n / 2) ∨ n = 2 * (n / 2) + 1 := by omega
  rcases parity with even | odd
  · calc
      _ = ∏ i ∈ Finset.range (2 * (n / 2)), p i :=
        congrArg (fun k => ∏ i ∈ Finset.range k, p i) even
      _ ≤ _ := main
  · calc
      _ = ∏ i ∈ Finset.range (2 * (n / 2) + 1), p i :=
        congrArg (fun k => ∏ i ∈ Finset.range k, p i) odd
      _ = (∏ i ∈ Finset.range (2 * (n / 2)), p i) * p (2 * (n / 2)) :=
        Finset.prod_range_succ _ _
      _ ≤ ∏ i ∈ Finset.range (2 * (n / 2)), p i :=
        mul_le_of_le_one_right (Finset.prod_nonneg fun i _ => nonneg i) (unit _)
      _ ≤ _ := main

/-- The total weight of boundedly many surviving endpoints decays with
the same rate as the bound for each individual path. -/
theorem surviving_mass_le (s : Finset ℕ) (weights : ℕ → ℝ) {q : ℝ} {n H : ℕ}
    (bounded : s.card ≤ H) (hq : 0 ≤ q)
    (each : ∀ a ∈ s, weights a ≤ q ^ (n / 2)) :
    ∑ a ∈ s, weights a ≤ (H : ℝ) * q ^ (n / 2) := by
  calc
    _ ≤ ∑ _a ∈ s, q ^ (n / 2) := Finset.sum_le_sum each
    _ = (s.card : ℝ) * q ^ (n / 2) := by simp
    _ ≤ _ := mul_le_mul_of_nonneg_right (by exact_mod_cast bounded) (pow_nonneg hq _)

end CollatzShadowing.R4CutClock

#print axioms CollatzShadowing.R4CutClock.two_arm_probability_le
#print axioms CollatzShadowing.R4CutClock.after_one_arm
#print axioms CollatzShadowing.R4CutClock.path_probability_le
#print axioms CollatzShadowing.R4CutClock.surviving_mass_le
