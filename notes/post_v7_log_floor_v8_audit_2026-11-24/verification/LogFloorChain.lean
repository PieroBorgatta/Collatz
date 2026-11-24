/- Finite connector and chain inequalities for the critical inverse weight. -/
import CollatzShadowing.CollatzBridge
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace CollatzShadowing.LogFloorChain

/-- At the critical normalization the backbone has coefficient one. -/
theorem chain_side_sum (h side : ℕ → ℝ) (n : ℕ)
    (step : ∀ i < n, h (i + 1) + side i ≤ h i) :
    h n + ∑ i ∈ Finset.range n, side i ≤ h 0 := by
  induction n with
  | zero => simp
  | succ n shorter =>
    have prefix_bound := shorter (fun i hi => step i (by omega))
    have last_bound := step n (by omega)
    rw [Finset.sum_range_succ]
    linarith only [prefix_bound, last_bound]

/-- The portal multiplies the complete finite accumulation. -/
theorem portal_chain_side_sum (h side : ℕ → ℝ) (n : ℕ) {w outside : ℝ}
    (hw : 0 ≤ w) (portal : w * h 0 ≤ outside)
    (step : ∀ i < n, h (i + 1) + side i ≤ h i) :
    w * (h n + ∑ i ∈ Finset.range n, side i) ≤ outside :=
  (mul_le_mul_of_nonneg_left (chain_side_sum h side n step) hw).trans portal

/-- Passing through a portal or a backbone edge uses one ternary digit. -/
theorem portal_parent_dvd {m a n y : ℤ} (edge : 3 * y + 1 = a * n)
    (portal : 3 * m ∣ a * n + 2) :
    m ∣ y + 1 := by
  obtain ⟨u, hu⟩ := portal
  refine ⟨u, ?_⟩
  have equation : 3 * (y + 1) = 3 * (m * u) := by
    calc
      3 * (y + 1) = (3 * y + 1) + 2 := by ring
      _ = a * n + 2 := by rw [edge]
      _ = 3 * (m * u) := by rw [hu]; ring
  linarith only [equation]

/-- The side parent falls in the prescribed residue modulo the smaller power. -/
theorem side_parent_dvd {m a y r z : ℤ} (edge : 3 * z + 1 = a * y)
    (backbone : 3 * m ∣ y + 1) (selection : 3 * m ∣ a + 3 * r + 1) :
    m ∣ z - r := by
  obtain ⟨u, hu⟩ := backbone
  obtain ⟨v, hv⟩ := selection
  refine ⟨a * u - v, ?_⟩
  have equation : 3 * (z - r) = 3 * (m * (a * u - v)) := by
    calc
      3 * (z - r) = (3 * z + 1) + a - (a + 3 * r + 1) := by ring
      _ = a * (y + 1) - (a + 3 * r + 1) := by rw [edge]; ring
      _ = 3 * (m * (a * u - v)) := by rw [hu, hv]; ring
  linarith only [equation]

/-- An affine connector with positive exponent and odd image is a Syracuse edge. -/
theorem actual_connector {a x y : ℕ} (ha : 0 < a) (hy : Odd y)
    (edge : 3 * x + 1 = 2 ^ a * y) :
    Odd x ∧ 0 < x ∧ syracuseExponent x = a ∧ S x = y := by
  obtain ⟨b, rfl⟩ := Nat.exists_eq_succ_of_ne_zero ha.ne'
  have twice : 3 * x + 1 = 2 * (2 ^ b * y) := by rw [edge, pow_succ]; ring
  have hodd : Odd x := ⟨x / 2, by omega⟩
  exact ⟨hodd, by omega, syracuseStep_of_num_eq_two_pow_mul_odd edge hy⟩

end CollatzShadowing.LogFloorChain

#print axioms CollatzShadowing.LogFloorChain.chain_side_sum
#print axioms CollatzShadowing.LogFloorChain.portal_chain_side_sum
#print axioms CollatzShadowing.LogFloorChain.portal_parent_dvd
#print axioms CollatzShadowing.LogFloorChain.side_parent_dvd
#print axioms CollatzShadowing.LogFloorChain.actual_connector
