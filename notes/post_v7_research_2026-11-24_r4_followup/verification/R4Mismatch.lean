/-
Close backward-aligned branch words admit a small finite codebook.
The common end can be arbitrary and the arrival times can differ.
-/
import CollatzShadowing.ShortcutCoverage
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Prod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

open scoped BigOperators

namespace CollatzShadowing.R4Mismatch

open ShortcutCoverage

private theorem step_inj_of_parity {x y : ℕ} (parity : x % 2 = y % 2)
    (same : T x = T y) : x = y := by
  unfold T at same
  rw [← parity] at same
  split_ifs at same <;> omega

/-- A parity word and the terminal value determine the source. -/
theorem iterate_inj_of_parity {x y d : ℕ}
    (parity : ∀ i < d, T^[i] x % 2 = T^[i] y % 2)
    (same : T^[d] x = T^[d] y) : x = y := by
  induction d generalizing x y with
  | zero => simpa using same
  | succ d ih =>
      apply step_inj_of_parity (by simpa using parity 0 (by omega))
      apply ih
      · intro i hi
        simpa only [Function.iterate_succ_apply] using parity (i + 1) (by omega)
      · simpa only [Function.iterate_succ_apply] using same

/-- Compare departures so that the two clocks end at the same tick. -/
def defect (x y longer shorter : ℕ) : Finset ℕ :=
  (Finset.range shorter).filter (fun i =>
      T^[i + (longer - shorter)] x % 2 ≠ T^[i] y % 2)

theorem equal_word_of_equal_defect {x y z longer shorter : ℕ}
    (same : defect x y longer shorter = defect x z longer shorter) :
    ∀ i < shorter, T^[i] y % 2 = T^[i] z % 2 := by
  intro i hi
  have mem : i ∈ defect x y longer shorter ↔ i ∈ defect x z longer shorter := by
    rw [same]
  simp only [defect, Finset.mem_filter, Finset.mem_range, hi, true_and] at mem
  by_cases h : T^[i + (longer - shorter)] x % 2 = T^[i] y % 2
  · have h' : T^[i + (longer - shorter)] x % 2 = T^[i] z % 2 := by
      by_contra difference
      exact (mem.mpr difference) h
    exact h.symm.trans h'
  · have h' := mem.mp h
    omega

private def masks (clock budget : ℕ) : Finset (Finset ℕ) :=
  (Finset.range (budget + 1)).biUnion (fun j => (Finset.range clock).powersetCard j)

private theorem defect_mem_masks {x y d e clock budget : ℕ}
    (short : e ≤ clock) (few : (defect x y d e).card ≤ budget) :
    defect x y d e ∈ masks clock budget := by
  unfold masks
  apply Finset.mem_biUnion.mpr
  refine ⟨(defect x y d e).card, by simp; omega, ?_⟩
  apply Finset.mem_powersetCard.mpr
  refine ⟨?_, rfl⟩
  intro i hi
  unfold defect at hi
  exact Finset.mem_range.mpr (lt_of_lt_of_le
    (Finset.mem_range.mp (Finset.mem_filter.mp hi).1) short)

private theorem card_masks_le (clock budget : ℕ) :
    (masks clock budget).card ≤ ∑ j ∈ Finset.range (budget + 1), clock.choose j := by
  unfold masks
  simpa using Finset.card_biUnion_le (s := Finset.range (budget + 1))
    (t := fun j => (Finset.range clock).powersetCard j)

/-- Keep the clocks in the witness to avoid any uniqueness hypothesis on
the witness itself. Projection recovers the distinct ordered pairs. -/
def longerFirstWitnesses (sources : Finset ℕ) (clock budget : ℕ) :
    Finset ((ℕ × ℕ) × (ℕ × ℕ)) :=
  (((sources ×ˢ Finset.range (clock + 1)) ×ˢ
      (sources ×ˢ Finset.range (clock + 1)))).filter (fun p =>
    p.2.2 ≤ p.1.2 ∧ T^[p.1.2] p.1.1 = T^[p.2.2] p.2.1 ∧
      (defect p.1.1 p.2.1 p.1.2 p.2.2).card ≤ budget)

theorem card_longerFirstWitnesses_le (sources : Finset ℕ) (clock budget : ℕ) :
    (longerFirstWitnesses sources clock budget).card ≤
      sources.card * (clock + 1)^2 * ∑ j ∈ Finset.range (budget + 1), clock.choose j := by
  let book := (sources ×ˢ Finset.range (clock + 1)) ×ˢ
    (Finset.range (clock + 1) ×ˢ masks clock budget)
  let describe (p : (ℕ × ℕ) × (ℕ × ℕ)) :=
    (p.1, p.2.2, defect p.1.1 p.2.1 p.1.2 p.2.2)
  have injection : (longerFirstWitnesses sources clock budget).card ≤ book.card := by
    apply Finset.card_le_card_of_injOn describe
    · intro p hp
      have hp := Finset.mem_filter.mp hp
      have clocks := Finset.mem_product.mp hp.1
      have right := Finset.mem_product.mp clocks.2
      exact Finset.mem_product.mpr ⟨clocks.1, Finset.mem_product.mpr ⟨right.2,
        defect_mem_masks (by have := Finset.mem_range.mp right.2; omega) hp.2.2.2⟩⟩
    · rintro ⟨⟨x,d⟩,⟨y,e⟩⟩ hp ⟨⟨x',d'⟩,⟨z,e'⟩⟩ hq descriptions
      have left : (x, d) = (x', d') := congrArg Prod.fst descriptions
      have right : e = e' := congrArg (fun p => p.2.1) descriptions
      cases Prod.mk.inj left with
      | intro xEq dEq =>
          subst x'; subst d'; subst e'
          have defects : defect x y d e = defect x z d e :=
            congrArg (fun p => p.2.2) descriptions
          have terminal := (Finset.mem_filter.mp hp).2.2.1.symm.trans
            (Finset.mem_filter.mp hq).2.2.1
          have sourceEq := iterate_inj_of_parity (equal_word_of_equal_defect defects) terminal
          simp only [sourceEq]
  calc
    _ ≤ book.card := injection
    _ = sources.card * (clock + 1)^2 * (masks clock budget).card := by
      simp [book, Finset.card_product, pow_two, Nat.mul_assoc]
    _ ≤ _ := Nat.mul_le_mul_left _ (card_masks_le clock budget)

def longerFirstPairs (sources : Finset ℕ) (clock budget : ℕ) : Finset (ℕ × ℕ) :=
  (longerFirstWitnesses sources clock budget).image (fun p => (p.1.1, p.2.1))

/-- Include both orders when the first arm is the shorter arm. -/
def pairs (sources : Finset ℕ) (clock budget : ℕ) : Finset (ℕ × ℕ) :=
  longerFirstPairs sources clock budget ∪
    (longerFirstPairs sources clock budget).image Prod.swap

theorem card_pairs_le (sources : Finset ℕ) (clock budget : ℕ) :
    (pairs sources clock budget).card ≤
      2 * (sources.card * (clock + 1)^2 * ∑ j ∈ Finset.range (budget + 1), clock.choose j) := by
  let oriented := longerFirstPairs sources clock budget
  have oneSide := Finset.card_image_le (s := longerFirstWitnesses sources clock budget)
    (f := fun p => (p.1.1, p.2.1))
  have bound := oneSide.trans (card_longerFirstWitnesses_le sources clock budget)
  have flipped := Finset.card_image_le (s := oriented) (f := Prod.swap)
  calc
    _ ≤ oriented.card + (oriented.image Prod.swap).card := Finset.card_union_le _ _
    _ ≤ 2 * oriented.card := by omega
    _ ≤ _ := Nat.mul_le_mul_left _ bound

end CollatzShadowing.R4Mismatch

#print axioms CollatzShadowing.R4Mismatch.iterate_inj_of_parity
#print axioms CollatzShadowing.R4Mismatch.card_longerFirstWitnesses_le
#print axioms CollatzShadowing.R4Mismatch.card_pairs_le
