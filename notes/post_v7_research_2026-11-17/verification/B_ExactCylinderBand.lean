/-
Actual exact-word cylinders give reciprocal source-band bounds.

This file retains the arithmetic-progression +1 and the final odd bit.
The full code/moving-target mass theorem is not asserted here.
-/
import CollatzShadowing.ExactCylinders
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Cast.Order.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic

namespace PostV7.ExactCylinderBand

open scoped BigOperators
open CollatzShadowing

/-- A finite interval intersected with one congruence class, with its +1. -/
theorem card_le_div_add_one
    (s : Finset ℕ) (lo len q : ℕ)
    (hband : ∀ n ∈ s, lo ≤ n ∧ n < lo + len)
    (hclass : ∀ n ∈ s, ∀ m ∈ s, Nat.ModEq q n m) :
    s.card ≤ len / q + 1 := by
  classical
  have hmap : Set.MapsTo (fun n : ℕ => (n-lo)/q)
      (s : Set ℕ) (Finset.range (len/q+1) : Set ℕ) := by
    intro n hn
    have hn' := hband n hn
    have hd : n-lo ≤ len := by omega
    exact Finset.mem_range.mpr (Nat.lt_succ_iff.mpr (Nat.div_le_div_right hd))
  have hinj : (s : Set ℕ).InjOn (fun n : ℕ => (n-lo)/q) := by
    intro n hn m hm hquot
    have hnlo := (hband n hn).1
    have hmlo := (hband m hm).1
    have hshift : Nat.ModEq q (n-lo) (m-lo) :=
      Nat.ModEq.sub_right hnlo hmlo (hclass n hn m hm)
    have hsub : n-lo = m-lo := Nat.ext_div_modEq hquot hshift
    omega
  simpa using Finset.card_le_card_of_injOn (fun n : ℕ => (n-lo)/q) hmap hinj

/-- The reciprocal estimate from the genuine finite interval/cardinality bound. -/
theorem reciprocal_sum_le
    (s : Finset ℕ) (lo len q : ℕ) (hlo : 0 < lo) (hq : 0 < q)
    (hband : ∀ n ∈ s, lo ≤ n ∧ n < lo + len)
    (hclass : ∀ n ∈ s, ∀ m ∈ s, Nat.ModEq q n m) :
    ∑ n ∈ s, (1 / (n : ℝ)) ≤
      (len : ℝ) / ((q : ℝ)*(lo : ℝ)) + 1/(lo : ℝ) := by
  have hlop : 0 < (lo : ℝ) := by exact_mod_cast hlo
  have hqp : 0 < (q : ℝ) := by exact_mod_cast hq
  have hcard := card_le_div_add_one s lo len q hband hclass
  have hcast : (s.card : ℝ) ≤ (len : ℝ)/(q : ℝ)+1 := by
    calc
      (s.card : ℝ) ≤ ((len/q+1 : ℕ) : ℝ) := by exact_mod_cast hcard
      _ ≤ (len : ℝ)/(q : ℝ)+1 := by
        push_cast
        have hd : ((len/q : ℕ) : ℝ) ≤ (len : ℝ)/(q : ℝ) := Nat.cast_div_le
        linarith
  calc
    ∑ n ∈ s, (1/(n : ℝ)) ≤ ∑ _n ∈ s, (1/(lo : ℝ)) := by
      exact Finset.sum_le_sum fun n hn =>
        one_div_le_one_div_of_le hlop (by exact_mod_cast (hband n hn).1)
    _ = (s.card : ℝ)/(lo : ℝ) := by simp [div_eq_mul_inv]
    _ ≤ ((len : ℝ)/(q : ℝ)+1)/(lo : ℝ) :=
      div_le_div_of_nonneg_right hcast hlop.le
    _ = (len : ℝ)/((q : ℝ)*(lo : ℝ))+1/(lo : ℝ) := by
      field_simp [ne_of_gt hqp, ne_of_gt hlop] <;> ring

/-- Two actual matches of one nonempty word share its exact odd cylinder. -/
theorem matches_modEq_exact
    (w : List ℕ) (hw : w ≠ []) (hpos : ∀ a ∈ w, 0 < a)
    {n m : ℕ} (hn : SyracuseWordMatchesFrom w n)
    (hm : SyracuseWordMatchesFrom w m) :
    Nat.ModEq (2^(w.sum+1)) n m := by
  have hnres := (syracuseWordMatches_iff_exactResidue w n hw hpos).mp hn
  have hmres := (syracuseWordMatches_iff_exactResidue w m hw hpos).mp hm
  have hnum : Nat.ModEq (2^(w.sum+1))
      (3^w.length*n+syracuseWordConst w)
      (3^w.length*m+syracuseWordConst w) := by
    change _ % _ = _ % _
    simpa [syracuseWordAffineNumerator, syracuseWordExactResidueModulus] using
      hnres.trans hmres.symm
  have hmul : Nat.ModEq (2^(w.sum+1)) (3^w.length*n) (3^w.length*m) :=
    Nat.ModEq.add_right_cancel' (syracuseWordConst w) hnum
  have hcop : Nat.Coprime (2^(w.sum+1)) (3^w.length) :=
    Nat.Coprime.pow_left (w.sum+1)
      (Nat.Coprime.pow_right w.length (by norm_num : Nat.Coprime 2 3))
  exact Nat.ModEq.cancel_left_of_coprime hcop.gcd_eq_one hmul

/-- Any lower dyadic precision inherits the actual exact cylinder. -/
theorem matches_modEq_of_le
    (w : List ℕ) (hw : w ≠ []) (hpos : ∀ a ∈ w, 0 < a)
    {n m r : ℕ} (hr : r ≤ w.sum+1)
    (hn : SyracuseWordMatchesFrom w n) (hm : SyracuseWordMatchesFrom w m) :
    Nat.ModEq (2^r) n m :=
  (matches_modEq_exact w hw hpos hn hm).of_dvd (pow_dvd_pow 2 hr)

/-- Exact matching sources in one dyadic band satisfy the desired envelope. -/
theorem actual_word_band_reciprocal
    (w : List ℕ) (hw : w ≠ []) (hpos : ∀ a ∈ w, 0 < a)
    (s : Finset ℕ) (M r : ℕ) (hr : r ≤ w.sum+1)
    (hband : ∀ n ∈ s, 2^M ≤ n ∧ n < 2^(M+1))
    (hmatch : ∀ n ∈ s, SyracuseWordMatchesFrom w n) :
    ∑ n ∈ s, (1/(n : ℝ)) ≤ 1/(2 : ℝ)^r+1/(2 : ℝ)^M := by
  have hbound := reciprocal_sum_le s (2^M) (2^M) (2^r)
    (pow_pos (by norm_num) _) (pow_pos (by norm_num) _)
    (by
      intro n hn
      have hh := hband n hn
      constructor
      · exact hh.1
      · simpa [pow_succ, Nat.mul_two] using hh.2)
    (by
      intro n hn m hm
      exact matches_modEq_of_le w hw hpos hr (hmatch n hn) (hmatch m hm))
  calc
    ∑ n ∈ s, (1/(n : ℝ)) ≤
        ((2^M : ℕ) : ℝ)/(((2^r : ℕ) : ℝ)*((2^M : ℕ) : ℝ)) +
          1/((2^M : ℕ) : ℝ) := hbound
    _ = 1/(2 : ℝ)^r+1/(2 : ℝ)^M := by
      push_cast
      field_simp

/-- Strict deep-word source precision includes the final odd bit. -/
theorem precision_of_deep {M p A : ℕ} (hp : 0 < p) (hdeep : M < p*A) :
    M/p+2 ≤ A+1 := by
  have hh : M/p < A := (Nat.div_lt_iff_lt_mul hp).mpr (by
    simpa [Nat.mul_comm] using hdeep)
  omega

/-- Positivity of the actual exponent letters pays at least one bit per step. -/
theorem length_le_sum (w : List ℕ) (hpos : ∀ a ∈ w, 0 < a) :
    w.length ≤ w.sum := by
  revert hpos
  induction w with
  | nil => intro _; simp
  | cons a rest ih =>
      intro hpos
      have ha : 0 < a := hpos a (by simp)
      have hh : rest.length ≤ rest.sum := ih (by
        intro b hb
        exact hpos b (by simp [hb]))
      simp only [List.length_cons, List.sum_cons]
      omega

/-- Exact affine positivity bounds source height, even for a contracting word. -/
theorem source_band_le_sum_add_target_band
    (w : List ℕ) (v M N : ℕ)
    (hmatch : SyracuseWordMatchesFrom w v) (hlo : 2^M ≤ v)
    (hendpoint : evalSyracuseWord w v < 2^(N+1)) :
    M ≤ w.sum+N := by
  have haff := evalSyracuseWord_mul_pow_sum_eq_affine_of_matches w v hmatch
  have hthree : 1 ≤ 3^w.length :=
    Nat.succ_le_iff.mpr (pow_pos (by norm_num) _)
  have hpow : 2^M < 2^(w.sum+N+1) := by
    calc
      2^M ≤ v := hlo
      _ ≤ 3^w.length*v+syracuseWordConst w := by nlinarith
      _ = 2^w.sum*evalSyracuseWord w v := haff.symm
      _ < 2^w.sum*2^(N+1) :=
        Nat.mul_lt_mul_of_pos_left hendpoint (pow_pos (by norm_num) _)
      _ = 2^(w.sum+N+1) := by rw [← pow_add]; congr 1 <;> omega
  have hlog : M < w.sum+N+1 :=
    (pow_lt_pow_iff_right₀ (by norm_num : 1 < (2 : ℕ))).mp hpow
  omega

/-- The deep target-clock condition gives the source-bit precision inequality. -/
theorem source_precision_of_deep_match
    (w : List ℕ) (hpos : ∀ a ∈ w, 0 < a) (v M N d : ℕ)
    (hmatch : SyracuseWordMatchesFrom w v) (hlo : 2^M ≤ v)
    (hendpoint : evalSyracuseWord w v < 2^(N+1))
    (hdeep : N < d*w.length) :
    M < (d+1)*w.sum := by
  have hm := source_band_le_sum_add_target_band w v M N hmatch hlo hendpoint
  have hlen := Nat.mul_le_mul_left d (length_le_sum w hpos)
  nlinarith

/-- Actual logarithmic source/target bands supply the precision used by Kraft. -/
theorem actual_deep_word_precision
    (w : List ℕ) (hpos : ∀ a ∈ w, 0 < a) (v d : ℕ) (hv : 0 < v)
    (hmatch : SyracuseWordMatchesFrom w v)
    (hdeep : Nat.log 2 (evalSyracuseWord w v) < d*w.length) :
    Nat.log 2 v/(d+1)+2 ≤ w.sum+1 := by
  apply precision_of_deep (by omega : 0 < d+1)
  exact source_precision_of_deep_match w hpos v (Nat.log 2 v)
    (Nat.log 2 (evalSyracuseWord w v)) d hmatch
    (Nat.pow_log_le_self 2 (Nat.ne_of_gt hv))
    (Nat.lt_pow_succ_log_self (by norm_num) _) hdeep

/-- The paper's complete one-word source-band envelope, from actual matches. -/
theorem actual_word_band_envelope
    (w : List ℕ) (hw : w ≠ []) (hpos : ∀ a ∈ w, 0 < a)
    (s : Finset ℕ) (M p : ℕ) (hp : 0 < p) (hdeep : M < p*w.sum)
    (hband : ∀ n ∈ s, 2^M ≤ n ∧ n < 2^(M+1))
    (hmatch : ∀ n ∈ s, SyracuseWordMatchesFrom w n) :
    ∑ n ∈ s, (1/(n : ℝ)) ≤ 1/(2 : ℝ)^(M/p+2)+1/(2 : ℝ)^M :=
  actual_word_band_reciprocal w hw hpos s M (M/p+2)
    (precision_of_deep hp hdeep) hband hmatch

#print axioms card_le_div_add_one
#print axioms matches_modEq_exact
#print axioms actual_word_band_reciprocal
#print axioms actual_word_band_envelope
#print axioms source_precision_of_deep_match
#print axioms actual_deep_word_precision

end PostV7.ExactCylinderBand
