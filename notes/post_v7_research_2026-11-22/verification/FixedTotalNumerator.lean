import CollatzShadowing.JointAtomDictionary
import Mathlib.Data.Finset.Max

/-!
The finite arithmetic used in the quadratic inverse-row proof.
Fixed odd depth and fixed total make the numerator injective. Distinct
numerators in the same congruence class have a quadratic spacing charge.
The classical numerator mechanism predates its formalization here.
-/

namespace PostV7.FixedTotalNumerator

open CollatzShadowing
open scoped BigOperators

private theorem wordConst_odd {w : List ℕ} (hw : w ≠ [])
    (hpos : ∀ e ∈ w, 0 < e) : Odd (syracuseWordConst w) := by
  cases w with
  | nil => exact False.elim (hw rfl)
  | cons a w =>
      have ha := hpos a (by simp)
      have hpow : 2 ^ a % 2 = 0 :=
        Nat.mod_eq_zero_of_dvd (dvd_pow_self 2 (ne_of_gt ha))
      apply Nat.odd_iff.mpr
      simp [syracuseWordConst, Nat.add_mod, Nat.mul_mod, Nat.pow_mod, hpow]

private theorem no_odd_shift {a b x y : ℕ} (h : a < b) (hodd : Odd x)
    (he : 2 ^ a * x = 2 ^ b * y) : False := by
  have hb : b = a + (b - a) := by omega
  have hprod : 2 ^ a * x = 2 ^ a * (2 ^ (b - a) * y) := by
    calc
      _ = 2 ^ b * y := he
      _ = _ := by
        conv_lhs => rw [hb, pow_add, mul_assoc]
  have hx := Nat.mul_left_cancel (by positivity : 0 < 2 ^ a) hprod
  have hdvd : 2 ∣ x := by
    rw [hx]
    exact dvd_mul_of_dvd_left (dvd_pow_self 2 (by omega : b - a ≠ 0)) _
  have hzero := Nat.mod_eq_zero_of_dvd hdvd
  have hone := Nat.odd_iff.mp hodd
  omega

/-- A positive exponent word is determined by length, total, and numerator.
The fixed total determines the final exponent, which does not occur by
itself in the numerator. -/
theorem wordConst_inj_of_same_profile
    (w u : List ℕ) (hw : ∀ e ∈ w, 0 < e) (hu : ∀ e ∈ u, 0 < e)
    (hlen : w.length = u.length) (hsum : w.sum = u.sum)
    (hconst : syracuseWordConst w = syracuseWordConst u) : w = u := by
  induction w generalizing u with
  | nil =>
      have hzero : u.length = 0 := by simpa using hlen.symm
      exact (List.eq_nil_of_length_eq_zero hzero).symm
  | cons a w ih =>
      cases u with
      | nil => simp at hlen
      | cons b u =>
          have htailLen : w.length = u.length := by simpa using hlen
          have hwTail : ∀ e ∈ w, 0 < e := fun e he => hw e (List.mem_cons_of_mem _ he)
          have huTail : ∀ e ∈ u, 0 < e := fun e he => hu e (List.mem_cons_of_mem _ he)
          by_cases hempty : w = []
          · have huempty : u = [] := by
              apply List.eq_nil_of_length_eq_zero
              simpa [hempty] using htailLen.symm
            have hab : a = b := by simpa [hempty, huempty] using hsum
            simp [hempty, huempty, hab]
          · have hune : u ≠ [] := by
              intro he
              subst u
              exact hempty (List.eq_nil_of_length_eq_zero (by simpa using htailLen))
            have hmul : 2 ^ a * syracuseWordConst w = 2 ^ b * syracuseWordConst u := by
              simpa [syracuseWordConst, htailLen] using hconst
            have hab : a = b := by
              rcases lt_trichotomy a b with hlt | heq | hgt
              · exact False.elim (no_odd_shift hlt (wordConst_odd hempty hwTail) hmul)
              · exact heq
              · exact False.elim (no_odd_shift hgt (wordConst_odd hune huTail) hmul.symm)
            subst b
            have htailSum : w.sum = u.sum := by simpa using hsum
            have htailConst := Nat.mul_left_cancel (by positivity : 0 < 2 ^ a) hmul
            exact congrArg (List.cons a) (ih _ hwTail huTail htailLen htailSum htailConst)

private theorem card_sq_le_card_add_twice_sum (X : Finset ℕ) :
    X.card ^ 2 ≤ X.card + 2 * ∑ x ∈ X, x := by
  refine Finset.induction_on_max X (by simp) ?_
  intro a s ha ih
  have hnot : a ∉ s := fun hm => (Nat.lt_irrefl a) (ha a hm)
  have hsub : s ⊆ Finset.range a := fun x hx => Finset.mem_range.mpr (ha x hx)
  have hcard : s.card ≤ a := by simpa using Finset.card_le_card hsub
  rw [Finset.card_insert_of_notMem hnot, Finset.sum_insert hnot]
  nlinarith only [ih, hcard]

/-- Squared count of distinct integers in a single residue class. This
version retains the natural-number quotient and so has no real rounding. -/
theorem congruent_count_sq_le
    (X : Finset ℕ) (q : ℕ)
    (hclass : ∀ x ∈ X, ∀ y ∈ X, x ≡ y [MOD q]) :
    X.card ^ 2 ≤ X.card + 2 * ∑ x ∈ X, x / q := by
  have hinj : Set.InjOn (fun x : ℕ => x / q) (↑X : Set ℕ) := by
    intro x hx y hy he
    exact Nat.ext_div_modEq he (hclass x hx y hy)
  have h := card_sq_le_card_add_twice_sum (X.image (fun x : ℕ => x / q))
  rw [Finset.card_image_of_injOn hinj, Finset.sum_image hinj] at h
  exact h

/-- The fixed-total numerator spacing estimate on any finite catalogue
satisfying one target congruence. -/
theorem fixed_total_residue_count_sq_le
    (W : Finset (List ℕ)) (k D y : ℕ)
    (hlen : ∀ w ∈ W, w.length = k)
    (hsum : ∀ w ∈ W, w.sum = D)
    (hpos : ∀ w ∈ W, ∀ e ∈ w, 0 < e)
    (hres : ∀ w ∈ W, syracuseWordConst w ≡ 2 ^ D * y [MOD 3 ^ k]) :
    W.card ^ 2 ≤ W.card + 2 * ∑ w ∈ W, syracuseWordConst w / (3 ^ k) := by
  let X := W.image syracuseWordConst
  have hi : Set.InjOn syracuseWordConst (↑W : Set (List ℕ)) := by
    intro w hw u hu he
    exact wordConst_inj_of_same_profile w u (hpos w hw) (hpos u hu)
      ((hlen w hw).trans (hlen u hu).symm) ((hsum w hw).trans (hsum u hu).symm) he
  have hc : ∀ x ∈ X, ∀ z ∈ X, x ≡ z [MOD 3 ^ k] := by
    intro x hx z hz
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp hz
    exact (hres w hw).trans (hres u hu).symm
  have he := congruent_count_sq_le X (3 ^ k) hc
  change (W.image syracuseWordConst).card ^ 2 ≤ (W.image syracuseWordConst).card +
    2 * ∑ x ∈ W.image syracuseWordConst, x / (3 ^ k) at he
  rw [Finset.card_image_of_injOn hi, Finset.sum_image hi] at he
  exact he

/-- Resolve the residue premise for actual words at the same target. -/
theorem actual_fixed_total_count_sq_le
    (W : Finset (List ℕ)) (k D y : ℕ) (source : List ℕ → ℕ)
    (hlen : ∀ w ∈ W, w.length = k)
    (hsum : ∀ w ∈ W, w.sum = D)
    (hpos : ∀ w ∈ W, ∀ e ∈ w, 0 < e)
    (hsource : ∀ w ∈ W, 0 < source w)
    (hmatch : ∀ w ∈ W, SyracuseWordMatchesFrom w (source w))
    (htarget : ∀ w ∈ W, evalSyracuseWord w (source w) = y) :
    W.card ^ 2 ≤ W.card + 2 * ∑ w ∈ W, syracuseWordConst w / (3 ^ k) := by
  apply fixed_total_residue_count_sq_le W k D y hlen hsum hpos
  intro w hw
  have h := JointAtomDictionary.admissible_of_exact (hsource w hw) (hmatch w hw) (htarget w hw)
  have hres := (JointAtomDictionary.admissible_iff_residue w y).mp h.1
  simpa only [hlen w hw, hsum w hw] using hres.2

#print axioms wordConst_inj_of_same_profile
#print axioms fixed_total_residue_count_sq_le
#print axioms actual_fixed_total_count_sq_le

end PostV7.FixedTotalNumerator
