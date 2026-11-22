import MarkedFirstHit
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic

/-!
Finite common-clock selection and two antichain interfaces.
The analytic estimates for the clock and height bounds stay
outside these declarations.
-/

namespace PostV7.Continuation.FiniteClockSelection

open MarkedFirstHit
open scoped BigOperators

variable {α ι κ : Type*}

/-- A total of normalized exclusions smaller than the number
of clocks leaves one clock that pays every target budget. -/
theorem common_clock_of_small_exclusion
    (times : Finset κ) (targets : Finset ι) (loss : ι → κ → ℝ)
    (hpos : ∀ j ∈ targets, ∀ t ∈ times, 0 ≤ loss j t)
    (hbudget : (∑ t ∈ times, ∑ j ∈ targets, loss j t) < (times.card : ℝ)) :
    ∃ t ∈ times, ∀ j ∈ targets, loss j t < 1 := by
  classical
  by_contra hnone
  have hEach : ∀ t ∈ times, (1 : ℝ) ≤ ∑ j ∈ targets, loss j t := by
    intro t ht
    have hbad : ∃ j ∈ targets, 1 ≤ loss j t := by
      by_contra hnot
      apply hnone
      refine ⟨t, ht, ?_⟩
      intro j hj
      apply lt_of_not_ge
      intro hjbad
      exact hnot ⟨j, hj, hjbad⟩
    obtain ⟨j, hj, hjbad⟩ := hbad
    exact hjbad.trans (Finset.single_le_sum (fun k hk => hpos k hk t ht) hj)
  apply (not_lt_of_ge ?_) hbudget
  calc
    (times.card : ℝ) = ∑ t ∈ times, (1 : ℝ) := by simp
    _ ≤ ∑ t ∈ times, ∑ j ∈ targets, loss j t := Finset.sum_le_sum hEach

/-- Two starts with the same nonzero exact arrival clock cannot
occur strictly before that arrival on each other's paths. -/
theorem equal_first_hit_clocks_incomparable
    (f : α → α) (x x' y : α) (t : ℕ)
    (hx : FirstAt f (· = y) x t)
    (hx' : FirstAt f (· = y) x' t) :
    ∀ i, 0 < i → i ≤ t → f^[i] x ≠ x' := by
  intro i hi hle hvisit
  have hindex : (t - i) + i = t := by omega
  have hhit : f^[t - i] x' = y := by
    rw [← hvisit, ← Function.iterate_add_apply, hindex]
    exact hx.hit
  exact hx'.before (t - i) (by omega) hhit

/-- Once each start is the last point in the high set before its
target, its reverse path belongs to the high first-exit layer. -/
theorem last_high_is_first_inverse_exit
    (f : α → α) (high : α → Prop) (x : α) (t : ℕ)
    (hx : high x)
    (hlater : ∀ i, 0 < i → i ≤ t → ¬ high (f^[i] x)) :
    high (f^[t - t] x) ∧ ∀ i < t, ¬ high (f^[t - i] x) := by
  refine ⟨?_, ?_⟩
  · simpa using hx
  · intro i hi
    exact hlater (t - i) (by omega) (by omega)

#print axioms common_clock_of_small_exclusion
#print axioms equal_first_hit_clocks_incomparable
#print axioms last_high_is_first_inverse_exit

end PostV7.Continuation.FiniteClockSelection
