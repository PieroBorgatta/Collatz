import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
import Mathlib.Tactic

namespace CollatzShadowing.LogFloorAudit

open scoped ENNReal

/-- A nonnegative inverse operator whose weights include the depth discount. -/
noncomputable def inverseRow {α : Type*} (w : α → α → ℝ≥0∞) (f : α → ℝ≥0∞) (y : α) : ℝ≥0∞ :=
  ∑' x, w y x * f x

/-- Nonnegative summation permits exchanging the depth sum and the inverse row. -/
theorem inverseRow_tsum {α ι : Type*} (w : α → α → ℝ≥0∞) (f : ι → α → ℝ≥0∞)
    (y : α) :
    inverseRow w (fun x => ∑' i, f i x) y = ∑' i, inverseRow w (f i) y := by
  simp only [inverseRow, ← ENNReal.tsum_mul_left]
  exact ENNReal.tsum_comm

/-- Values supplied by all paths of a specified depth. -/
noncomputable def atDepth {α : Type*} (w : α → α → ℝ≥0∞) (f : α → ℝ≥0∞) :
    ℕ → α → ℝ≥0∞
  | 0 => f
  | n + 1 => inverseRow w (atDepth w f n)

/-- The positive Green sum. -/
noncomputable def green {α : Type*} (w : α → α → ℝ≥0∞) (f : α → ℝ≥0∞) (y : α) : ℝ≥0∞ :=
  ∑' n : ℕ, atDepth w f n y

/-- First-step decomposition, in nonnegative extended reals. -/
theorem green_first_step {α : Type*} (w : α → α → ℝ≥0∞) (f : α → ℝ≥0∞)
    (y : α) : green w f y = f y + inverseRow w (green w f) y := by
  unfold green
  rw [tsum_eq_zero_add' ENNReal.summable]
  change f y + (∑' n : ℕ, inverseRow w (atDepth w f n) y) =
    f y + inverseRow w (fun x => ∑' n : ℕ, atDepth w f n x) y
  rw [inverseRow_tsum]

/-- The shifted height identity along a run of exponent-one steps. -/
theorem exponent_one_run (x : ℕ → ℕ) (n : ℕ)
    (step : ∀ i < n, 2 * (x (i + 1) + 1) = 3 * (x i + 1)) :
    2 ^ n * (x n + 1) = 3 ^ n * (x 0 + 1) := by
  induction n with
  | zero => simp
  | succ n shorter =>
    have prefix_identity := shorter (fun i hi => step i (by omega))
    have last_identity := step n (by omega)
    calc
      2 ^ (n + 1) * (x (n + 1) + 1) = 2 ^ n * (2 * (x (n + 1) + 1)) := by
        rw [pow_succ]
        ring
      _ = 3 * (2 ^ n * (x n + 1)) := by rw [last_identity]; ring
      _ = 3 ^ (n + 1) * (x 0 + 1) := by rw [prefix_identity, pow_succ]; ring

/-- A run of n exponent-one steps requires n binary digits at the shifted start. -/
theorem exponent_one_run_dvd (x : ℕ → ℕ) (n : ℕ)
    (step : ∀ i < n, 2 * (x (i + 1) + 1) = 3 * (x i + 1)) :
    2 ^ n ∣ x 0 + 1 := by
  have hc : Nat.Coprime (2 ^ n) (3 ^ n) := (by decide : Nat.Coprime 2 3).pow _ _
  apply hc.dvd_of_dvd_mul_left
  exact ⟨x n + 1, (exponent_one_run x n step).symm⟩

#print axioms inverseRow_tsum
#print axioms green_first_step
#print axioms exponent_one_run
#print axioms exponent_one_run_dvd

end CollatzShadowing.LogFloorAudit
