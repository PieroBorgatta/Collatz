/- Post-v7 standalone extension. Frozen v7 sources and entrypoint unchanged.
The general Collatz input is the existing finite dyadic band estimate. -/
import CollatzShadowing.OrbitReciprocal
namespace CollatzShadowing.PostV7
open scoped BigOperators
open ShortcutCoverage OrbitReciprocal
abbrev rho : ℚ := 51 / 50

def discountedHeavy (n : ℕ) : ℚ := rho ^ n * heavyEnvelope n
def discountedLight (n : ℕ) : ℚ := rho ^ n * lightEnvelope n

theorem weighted_depth_certificate : (11 / 7 : ℚ) < rho ^ 23 := by norm_num

theorem heavy_ratio_certificate : rho ^ 5 * (3125 / 3456 : ℚ) < 1 := by norm_num

theorem light_ratio_certificate : rho ^ 5 * (27 / 32 : ℚ) < 1 := by norm_num

theorem discountedHeavy_block (r s : ℕ) :
    discountedHeavy (5 * r + s) =
      (rho ^ 5 * (3125 / 3456 : ℚ)) ^ r * discountedHeavy s := by
  have he : 3 * (5 * r + s) / 5 = 3 * r + 3 * s / 5 := by omega
  simp only [discountedHeavy, heavyEnvelope, he, pow_add, pow_mul]
  have hb : (5 / 4 : ℚ) ^ 5 * (2 / 3 : ℚ) ^ 3 = 3125 / 3456 := by norm_num
  rw [← hb, mul_pow, mul_pow]
  ring

theorem discountedLight_block (r s : ℕ) :
    discountedLight (5 * r + s) =
      (rho ^ 5 * (27 / 32 : ℚ)) ^ r * discountedLight s := by
  have hbase : lightEnvelope (5 * r + s) =
      (27 / 32 : ℚ) ^ r * lightEnvelope s := by
    have he : 3 * (5 * r + s) / 5 = 3 * r + 3 * s / 5 := by omega
    simp only [lightEnvelope, he, pow_add, pow_mul]
    have hb : (3 : ℚ) ^ 3 / 2 ^ 5 = 27 / 32 := by norm_num
    rw [← hb, div_pow]
    ring
  simp only [discountedLight, hbase, pow_add, pow_mul, mul_pow]
  ring

theorem block_sum (f : ℕ → ℚ) (q : ℚ)
    (hf : ∀ r s, f (5 * r + s) = q ^ r * f s) (R : ℕ) :
    ∑ j ∈ Finset.range (5 * R), f j =
      (∑ s ∈ Finset.range 5, f s) * ∑ r ∈ Finset.range R, q ^ r := by
  induction R with
  | zero => simp
  | succ R ih =>
      rw [show 5 * (R + 1) = 5 * R + 5 by omega, Finset.sum_range_add, ih]
      simp_rw [hf]
      rw [← Finset.mul_sum, Finset.sum_range_succ (f := fun r => q ^ r)]
      ring

theorem finite_geom_bound {q : ℚ} (hq0 : 0 ≤ q) (hq1 : q < 1) (R : ℕ) :
    ∑ r ∈ Finset.range R, q ^ r ≤ 1 / (1 - q) := by
  apply (le_div_iff₀ (sub_pos.mpr hq1)).mpr
  rw [geom_sum_mul_neg]
  exact sub_le_self _ (pow_nonneg hq0 R)

theorem discountedHeavy_sum (R : ℕ) :
    ∑ n ∈ Finset.range (5 * R), discountedHeavy n ≤ (75712580 / 21287 : ℚ) := by
  rw [block_sum discountedHeavy _ discountedHeavy_block R]
  have h := mul_le_mul_of_nonneg_left
    (finite_geom_bound (q := rho ^ 5 * (3125 / 3456)) (by norm_num)
      heavy_ratio_certificate R)
    (show (0 : ℚ) ≤ ∑ s ∈ Finset.range 5, discountedHeavy s by
      apply Finset.sum_nonneg; intro s _;
      dsimp [discountedHeavy, heavyEnvelope]; positivity)
  norm_num [discountedHeavy, heavyEnvelope, Finset.sum_range_succ] at h ⊢
  exact h

theorem discountedLight_sum (R : ℕ) :
    ∑ n ∈ Finset.range (5 * R), discountedLight n ≤ (32971210900 / 684318223 : ℚ) := by
  rw [block_sum discountedLight _ discountedLight_block R]
  have h := mul_le_mul_of_nonneg_left
    (finite_geom_bound (q := rho ^ 5 * (27 / 32)) (by norm_num)
      light_ratio_certificate R)
    (show (0 : ℚ) ≤ ∑ s ∈ Finset.range 5, discountedLight s by
      apply Finset.sum_nonneg; intro s _;
      dsimp [discountedLight, lightEnvelope]; positivity)
  norm_num [discountedLight, lightEnvelope, Finset.sum_range_succ] at h ⊢
  exact h

theorem discounted_terminal_identity (N : ℕ) :
    (∑ j ∈ Finset.range N, (j : ℚ) * (51 / 100 : ℚ) ^ j) +
      (51 / 100 : ℚ) ^ N * ((100 / 49 : ℚ) * N + 5100 / 2401) =
      (5100 / 2401 : ℚ) := by
  induction N with
  | zero => norm_num
  | succ N ih =>
      rw [Finset.sum_range_succ, pow_succ]
      push_cast
      nlinarith

theorem discounted_terminal_sum (N : ℕ) :
    ∑ j ∈ Finset.range N, (j : ℚ) * (51 / 100 : ℚ) ^ j ≤ (5100 / 2401 : ℚ) := by
  have h := discounted_terminal_identity N
  have hp : (0 : ℚ) ≤ (51 / 100 : ℚ) ^ N *
      ((100 / 49 : ℚ) * N + 5100 / 2401) := by positivity
  linarith

theorem discounted_band_sum (u length R : ℕ)
    (hinj : ∀ i < length, ∀ j < length, T^[i] u = T^[j] u → i = j) :
    (∑ N ∈ Finset.range (5 * R), rho ^ N *
      (((FiniteOrbitTransfer.segment T u length).filter
        (fun n => n ∈ Finset.Ico (2 ^ N) (2 ^ (N + 1)))).card : ℚ) / 2 ^ N) <
      (3608 : ℚ) := by
  have hb (N : ℕ) := mul_le_mul_of_nonneg_left
    (finite_orbit_dyadic_card_bound u length N (3 * N / 5) hinj)
    (show (0 : ℚ) ≤ rho ^ N by positivity)
  have hs := Finset.sum_le_sum (s := Finset.range (5 * R)) (fun N _ => hb N)
  have hid (N : ℕ) : rho ^ N *
      ((N : ℚ) / 2 ^ N + (5 / 4 : ℚ) ^ N * (2 / 3 : ℚ) ^ (3 * N / 5) +
        3 ^ (3 * N / 5) / 2 ^ N) =
      (N : ℚ) * (51 / 100 : ℚ) ^ N + discountedHeavy N + discountedLight N := by
    have hr : rho ^ N / 2 ^ N = (51 / 100 : ℚ) ^ N := by
      rw [← div_pow]; norm_num
    simp only [discountedHeavy, discountedLight, heavyEnvelope, lightEnvelope]
    rw [mul_add, mul_add]
    have ht : rho ^ N * ((N : ℚ) / 2 ^ N) =
        (N : ℚ) * (51 / 100 : ℚ) ^ N := by rw [← hr]; ring
    rw [ht]
  simp_rw [hid, Finset.sum_add_distrib] at hs
  have ht := discounted_terminal_sum (5 * R)
  have hh := discountedHeavy_sum R
  have hl := discountedLight_sum R
  have hnorm : (5100 / 2401 : ℚ) + 75712580 / 21287 +
      32971210900 / 684318223 < 3608 := by norm_num
  have hleft : (∑ N ∈ Finset.range (5 * R), rho ^ N *
      (((FiniteOrbitTransfer.segment T u length).filter
        (fun n => n ∈ Finset.Ico (2 ^ N) (2 ^ (N + 1)))).card : ℚ) / 2 ^ N) =
      ∑ N ∈ Finset.range (5 * R), rho ^ N *
      ((((FiniteOrbitTransfer.segment T u length).filter
        (fun n => n ∈ Finset.Ico (2 ^ N) (2 ^ (N + 1)))).card : ℚ) / 2 ^ N) := by
    apply Finset.sum_congr rfl; intro N _; ring
  rw [hleft]
  linarith

/-- A weighted positive-state sum is bounded by its finitely many dyadic bands. -/
theorem discounted_sum_le_band_sum (A : Finset ℕ) (K : ℕ)
    (hpos : ∀ n ∈ A, 0 < n) (hcut : ∀ n ∈ A, n < 2 ^ K) :
    ∑ n ∈ A, rho ^ Nat.log 2 n / n ≤
      ∑ j ∈ Finset.range K, rho ^ j *
        ((A.filter (fun n => n ∈ Finset.Ico (2 ^ j) (2 ^ (j + 1)))).card : ℚ) / 2 ^ j := by
  have hmap : ∀ n ∈ A, Nat.log 2 n ∈ Finset.range K := by
    intro n hn
    exact Finset.mem_range.mpr
      ((Nat.log_lt_iff_lt_pow (by decide : 1 < 2) (ne_of_gt (hpos n hn))).mpr (hcut n hn))
  have hpoint : (∑ n ∈ A, rho ^ Nat.log 2 n / n) ≤
      ∑ n ∈ A, rho ^ Nat.log 2 n / 2 ^ Nat.log 2 n := by
    apply Finset.sum_le_sum
    intro n hn
    have hden : (2 ^ Nat.log 2 n : ℚ) ≤ n := by
      exact_mod_cast Nat.pow_log_le_self 2 (ne_of_gt (hpos n hn))
    have hr := one_div_le_one_div_of_le
      (by positivity : (0 : ℚ) < 2 ^ Nat.log 2 n) hden
    have hw := mul_le_mul_of_nonneg_left hr
      (by positivity : (0 : ℚ) ≤ rho ^ Nat.log 2 n)
    simpa only [div_eq_mul_inv, one_mul] using hw
  have hfilter (j : ℕ) : A.filter (fun n => Nat.log 2 n = j) =
      A.filter (fun n => n ∈ Finset.Ico (2 ^ j) (2 ^ (j + 1))) := by
    ext n
    simp only [Finset.mem_filter, Finset.mem_Ico]
    constructor
    · rintro ⟨hn, hj⟩
      refine ⟨hn, ?_⟩
      rw [← hj]
      exact ⟨Nat.pow_log_le_self 2 (ne_of_gt (hpos n hn)),
        Nat.lt_pow_succ_log_self (by decide : 1 < 2) n⟩
    · rintro ⟨hn, hlo, hhi⟩
      exact ⟨hn, Nat.log_eq_of_pow_le_of_lt_pow hlo hhi⟩
  have hsum : (∑ n ∈ A, rho ^ Nat.log 2 n / 2 ^ Nat.log 2 n) =
      ∑ j ∈ Finset.range K, rho ^ j *
        ((A.filter (fun n => n ∈ Finset.Ico (2 ^ j) (2 ^ (j + 1)))).card : ℚ) / 2 ^ j := by
    rw [← Finset.sum_fiberwise_of_maps_to' hmap (fun j => rho ^ j / 2 ^ j)]
    apply Finset.sum_congr rfl
    intro j _
    rw [hfilter j]
    simp only [Finset.sum_const, nsmul_eq_mul]
    ring
  exact hpoint.trans_eq hsum

/-- Uniform rational discounted occupation for every finite injective shortcut segment.
No asymptotic, density, atom-floor or mixing premise occurs in this statement. -/
theorem finite_orbit_discounted_reciprocal_sum_lt (u length : ℕ) (hu : 0 < u)
    (hinj : ∀ i < length, ∀ j < length, T^[i] u = T^[j] u → i = j) :
    ∑ n ∈ FiniteOrbitTransfer.segment T u length,
      rho ^ Nat.log 2 n / n < (3608 : ℚ) := by
  let A := FiniteOrbitTransfer.segment T u length
  let R := A.sup id + 1
  let K := 5 * R
  have hcut : ∀ n ∈ A, n < 2 ^ K := by
    intro n hn
    have hnle : n ≤ A.sup id := Finset.le_sup (f := id) hn
    have hnK : n ≤ K := by dsimp [K, R]; omega
    exact lt_of_le_of_lt hnK (Nat.lt_two_pow_self (n := K))
  have hs := discounted_sum_le_band_sum A K (segment_pos hu length) hcut
  exact hs.trans_lt (discounted_band_sum u length R hinj)

end CollatzShadowing.PostV7


open Lean Elab Command in
run_cmd do
  let roots := #[
    `CollatzShadowing.PostV7.weighted_depth_certificate,
    `CollatzShadowing.PostV7.discounted_band_sum,
    `CollatzShadowing.PostV7.finite_orbit_discounted_reciprocal_sum_lt]
  let env ← getEnv
  for name in roots do
    match env.find? name with
    | none => throwError "Missing audit root {name}"
    | some ci =>
      unless ci matches .thmInfo _ do
        throwError "Audit root is not a theorem: {name}"
      let axs ← collectAxioms name
      for ax in axs do
        unless #[`propext, `Classical.choice, `Quot.sound].contains ax do
          throwError "Forbidden transitive axiom {ax} in {name}"
      logInfo m!"POST_V7_ROOT_AUDIT_OK|{name}|{axs}"
