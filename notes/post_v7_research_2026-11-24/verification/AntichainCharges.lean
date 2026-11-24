import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Rat.Cast.Order

/-!
A charge on each vertex, together with a matching antichain,
certifies a finite weighted optimum. This checks the abstract
summation step independently of the Collatz replay.
-/

namespace PostV7.Nov24.AntichainCharges

open scoped BigOperators

variable {α β : Type*} [DecidableEq β]

theorem antichain_weight_le_charge {S : Finset α} {U : Finset β}
    {D : α → Finset β} {w : α → ℚ} {c : β → ℚ}
    (hcover : ∀ v ∈ S, w v ≤ ∑ u ∈ D v, c u)
    (hdisjoint : (↑S : Set α).PairwiseDisjoint D)
    (hcontained : ∀ v ∈ S, D v ⊆ U)
    (hnonneg : ∀ u ∈ U, 0 ≤ c u) :
    (∑ v ∈ S, w v) ≤ ∑ u ∈ U, c u := by
  calc
    (∑ v ∈ S, w v) ≤ ∑ v ∈ S, ∑ u ∈ D v, c u :=
      Finset.sum_le_sum hcover
    _ = ∑ u ∈ S.biUnion D, c u := (Finset.sum_biUnion hdisjoint).symm
    _ ≤ ∑ u ∈ U, c u := by
      apply Finset.sum_le_sum_of_subset_of_nonneg
      · intro u hu
        obtain ⟨v, hv, huv⟩ := Finset.mem_biUnion.mp hu
        exact hcontained v hv huv
      · intro u hu _
        exact hnonneg u hu

theorem truncated_charge_antitone {w a b : ℚ} (hab : a ≤ b) :
    max 0 (w - b) ≤ max 0 (w - a) :=
  max_le_max le_rfl (sub_le_sub_left hab w)

theorem positive_charge_identity (w child : ℚ) :
    max w child - child = max 0 (w - child) := by
  by_cases h : w ≤ child
  · rw [max_eq_right h, sub_self, max_eq_left (sub_nonpos.mpr h)]
  · have hm : child ≤ w := le_of_not_ge h
    rw [max_eq_left hm, max_eq_right (sub_nonneg.mpr hm)]

#print axioms antichain_weight_le_charge
#print axioms truncated_charge_antitone
#print axioms positive_charge_identity

end PostV7.Nov24.AntichainCharges
