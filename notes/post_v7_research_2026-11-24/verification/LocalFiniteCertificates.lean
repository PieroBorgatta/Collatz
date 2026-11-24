import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Data.Nat.Prime.Basic

/-! Finite weighted bounds for observed-terminal groups and band conflicts. -/

namespace PostV7.Nov24.LocalFiniteCertificates

theorem grouped_gain_upper {ι α : Type*} {I : Finset ι} {S : ι → Finset α}
    {actual : α → ℚ} {localGain : ι → α → ℚ} {scale bound : ι → ℚ}
    (hscale : ∀ i ∈ I, 0 ≤ scale i)
    (hactual : ∀ i ∈ I, ∀ a ∈ S i, actual a ≤ scale i * localGain i a)
    (hbound : ∀ i ∈ I, ∑ a ∈ S i, localGain i a ≤ bound i) :
    (∑ i ∈ I, ∑ a ∈ S i, actual a) ≤ ∑ i ∈ I, scale i * bound i := by
  apply Finset.sum_le_sum
  intro i hi
  calc
    (∑ a ∈ S i, actual a) ≤ ∑ a ∈ S i, scale i * localGain i a :=
      Finset.sum_le_sum (hactual i hi)
    _ = scale i * ∑ a ∈ S i, localGain i a := (Finset.mul_sum ..).symm
    _ ≤ scale i * bound i := mul_le_mul_of_nonneg_left (hbound i hi) (hscale i hi)

theorem conflict_cover_card {α : Type*} [DecidableEq α]
    {edges : Finset (α × α)} {removed : Finset α} {degree : ℕ}
    (hcover : ∀ e ∈ edges, e.1 ∈ removed ∨ e.2 ∈ removed)
    (hdegree : ∀ v ∈ removed, (edges.filter fun e ↦ e.1 = v ∨ e.2 = v).card ≤ degree) :
    edges.card ≤ removed.card * degree := by
  let incident (v : α) := edges.filter fun e ↦ e.1 = v ∨ e.2 = v
  have hincl : edges ⊆ removed.biUnion incident := by
    intro e he
    rcases hcover e he with h | h
    · exact Finset.mem_biUnion.mpr ⟨e.1, h, Finset.mem_filter.mpr ⟨he, Or.inl rfl⟩⟩
    · exact Finset.mem_biUnion.mpr ⟨e.2, h, Finset.mem_filter.mpr ⟨he, Or.inr rfl⟩⟩
  exact (Finset.card_le_card hincl).trans (Finset.card_biUnion_le_card_mul removed incident degree hdegree)

theorem no_dyadic_gain_tie {ι : Type*} {I : Finset ι} {numerator : ι → ℕ} (power : ℕ)
    (hthree : ∀ i ∈ I, 3 ∣ numerator i) : (∑ i ∈ I, numerator i) ≠ 2 ^ power := by
  intro h
  have hdvd : 3 ∣ (2 : ℕ) ^ power := by
    rw [← h]
    exact Finset.dvd_sum hthree
  exact (by decide : ¬ 3 ∣ (2 : ℕ)) (Nat.prime_three.dvd_of_dvd_pow hdvd)

#print axioms grouped_gain_upper
#print axioms conflict_cover_card
#print axioms no_dyadic_gain_tie

end PostV7.Nov24.LocalFiniteCertificates
