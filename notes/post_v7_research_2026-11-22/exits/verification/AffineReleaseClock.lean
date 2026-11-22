import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Ring

/-!
Exact shortcut lifting and the zero-anchor merger equivalence. An odd
denominator stays fixed in the representation, so only its signed
numerator and the odd-departure count have to be updated.
-/

namespace PostV7.AffineReleaseClock

/-- Final signed numerator and number of odd departures in `clock` ticks.
For denominator one, the first component is the signed shortcut iterate. -/
def trace (denominator : ℤ) : (clock : ℕ) → ℤ → ℤ × ℕ
  | 0, numerator => (numerator, 0)
  | clock + 1, numerator =>
    if numerator % 2 = 0 then
      trace denominator clock (numerator / 2)
    else
      let suffix := trace denominator clock ((3 * numerator + denominator) / 2)
      (suffix.1, suffix.2 + 1)

/-- A perturbation divisible by two to the full shortcut clock preserves
the odd-departure count and transports the remaining dyadic factor exactly. -/
theorem signed_lift (denominator : ℤ) (clock : ℕ) (anchor delta : ℤ) :
    (trace denominator clock (anchor + 2 ^ clock * delta)).2 =
      (trace denominator clock anchor).2 ∧
    (trace denominator clock (anchor + 2 ^ clock * delta)).1 =
      (trace denominator clock anchor).1 +
        3 ^ (trace denominator clock anchor).2 * delta := by
  induction clock generalizing anchor delta with
  | zero => simp [trace]
  | succ clock ih =>
    have hpow : (2 : ℤ) ^ (clock + 1) * delta = 2 * (2 ^ clock * delta) := by
      rw [pow_succ]
      ring
    rw [hpow]
    have hpar : (anchor + 2 * (2 ^ clock * delta)) % 2 = anchor % 2 := by omega
    by_cases he : anchor % 2 = 0
    · have hnext : (anchor + 2 * (2 ^ clock * delta)) / 2 =
          anchor / 2 + 2 ^ clock * delta := Int.add_mul_ediv_left _ _ (by decide)
      simp only [trace, hpar, he, if_true, hnext]
      exact ih _ _
    · have hnext : (3 * (anchor + 2 * (2 ^ clock * delta)) + denominator) / 2 =
          (3 * anchor + denominator) / 2 + 2 ^ clock * (3 * delta) := by
        rw [show 3 * (anchor + 2 * (2 ^ clock * delta)) + denominator =
            (3 * anchor + denominator) + 2 * (2 ^ clock * (3 * delta)) by ring]
        exact Int.add_mul_ediv_left _ _ (by decide)
      simp only [trace, hpar, he, if_false, hnext, pow_succ, mul_assoc]
      obtain ⟨hcount, hvalue⟩ := ih ((3 * anchor + denominator) / 2) (3 * delta)
      exact ⟨congrArg (· + 1) hcount, hvalue⟩

/-- Multiplying both numerator and denominator by an odd factor
keeps the odd count and scales the final numerator by that factor. -/
theorem scale_trace (denominator factor : ℤ)
    (hden : denominator % 2 = 1) (hodd : factor % 2 = 1)
    (clock : ℕ) (source : ℤ) :
    (trace (factor * denominator) clock (factor * source)).2 =
      (trace denominator clock source).2 ∧
    (trace (factor * denominator) clock (factor * source)).1 =
      factor * (trace denominator clock source).1 := by
  induction clock generalizing source with
  | zero => simp [trace]
  | succ clock ih =>
    have hpar : (factor * source) % 2 = source % 2 := by
      rw [Int.mul_emod, hodd, one_mul, Int.emod_emod]
    by_cases he : source % 2 = 0
    · have hnext : (factor * source) / 2 = factor * (source / 2) :=
        Int.mul_ediv_assoc _ (Int.dvd_iff_emod_eq_zero.mpr he)
      simp only [trace, hpar, he, if_true, hnext]
      exact ih _
    · have hdiv : (2 : ℤ) ∣ 3 * source + denominator := by
        apply Int.dvd_iff_emod_eq_zero.mpr
        omega
      have hnext : (3 * (factor * source) + factor * denominator) / 2 =
          factor * ((3 * source + denominator) / 2) := by
        rw [show 3 * (factor * source) + factor * denominator =
            factor * (3 * source + denominator) by ring]
        exact Int.mul_ediv_assoc _ hdiv
      simp only [trace, hpar, he, if_false, hnext]
      obtain ⟨hcount, hvalue⟩ := ih ((3 * source + denominator) / 2)
      exact ⟨congrArg (· + 1) hcount, hvalue⟩

private theorem three_pow_odd (count : ℕ) : ((3 : ℤ) ^ count) % 2 = 1 := by
  induction count with
  | zero => decide
  | succ count ih => rw [pow_succ, Int.mul_emod, ih]; decide

private theorem trace_zero (denominator : ℤ) (clock : ℕ) :
    trace denominator clock 0 = (0, 0) := by
  induction clock with
  | zero => rfl
  | succ clock ih => simpa [trace] using ih

private theorem integer_trace_zero_iff (clock : ℕ) (source : ℤ) :
    (trace 1 clock source).1 = 0 ↔ source = 0 := by
  induction clock generalizing source with
  | zero => rfl
  | succ clock ih =>
    by_cases he : source % 2 = 0
    · simp only [trace, he, if_true]
      rw [ih]
      omega
    · simp only [trace, he, if_false]
      rw [ih]
      omega

private theorem reduced_zero_count (clock power : ℕ) (source : ℤ)
    (hred : power = 0 ∨ source % 3 ≠ 0) (hzero : (trace (3 ^ power) clock source).1 = 0) :
    (trace (3 ^ power) clock source).2 = power := by
  induction clock generalizing power source with
  | zero =>
    change source = 0 at hzero
    subst source
    exact (hred.resolve_right (by decide)).symm
  | succ clock ih =>
    cases power with
    | zero =>
      simp only [pow_zero] at hzero ⊢
      rw [(integer_trace_zero_iff _ _).mp hzero, trace_zero]
    | succ power =>
      have hunit := hred.resolve_left (Nat.succ_ne_zero _)
      by_cases he : source % 2 = 0
      · simp only [trace, he, if_true] at hzero ⊢
        have hnext : (source / 2) % 3 ≠ 0 := by omega
        exact ih _ _ (Or.inr hnext) hzero
      · let next : ℤ := (source + 3 ^ power) / 2
        have hpow : (3 : ℤ) ^ (power + 1) = 3 * 3 ^ power := by
          rw [pow_succ, mul_comm]
        have hdiv : (2 : ℤ) ∣ source + 3 ^ power := by
          apply Int.dvd_iff_emod_eq_zero.mpr
          have := three_pow_odd power
          omega
        have hstep : (3 * source + 3 ^ (power + 1)) / 2 = 3 * next := by
          rw [hpow, ← mul_add]
          exact Int.mul_ediv_assoc _ hdiv
        simp only [trace, he, if_false, hstep] at hzero ⊢
        obtain ⟨hcount, hvalue⟩ := scale_trace (3 ^ power) 3 (three_pow_odd power)
          (by decide) clock next
        rw [hpow, hvalue] at hzero
        rw [hpow, hcount]
        have hnext : power = 0 ∨ next % 3 ≠ 0 := by
          cases power with
          | zero => exact Or.inl rfl
          | succ power =>
            apply Or.inr
            have hp : ((3 : ℤ) ^ (power + 1)) % 3 = 0 := by
              simp [pow_succ]
            have ht := Int.mul_ediv_cancel_of_emod_eq_zero
              (Int.dvd_iff_emod_eq_zero.mp hdiv)
            change 2 * next = source + 3 ^ (power + 1) at ht
            omega
        have hrec := ih _ _ hnext (by omega : (trace (3 ^ power) clock next).1 = 0)
        rw [hrec]

private theorem zero_count_le (clock power : ℕ) (source : ℤ)
    (hzero : (trace (3 ^ power) clock source).1 = 0) :
    (trace (3 ^ power) clock source).2 ≤ power := by
  induction power generalizing source with
  | zero => exact (reduced_zero_count _ _ _ (Or.inl rfl) hzero).le
  | succ power ih =>
    by_cases hunit : source % 3 ≠ 0
    · exact (reduced_zero_count _ _ _ (Or.inr hunit) hzero).le
    · have hdiv : 3 * (source / 3) = source := by omega
      obtain ⟨hcount, hvalue⟩ := scale_trace (3 ^ power) 3 (three_pow_odd power)
        (by decide) clock (source / 3)
      rw [← pow_succ', hdiv] at hcount hvalue
      rw [hvalue] at hzero
      rw [hcount]
      exact Nat.le_succ_of_le (ih _ (by omega))

/-- A zero arrival spends exactly the initial reduced ternary denominator.
In the fixed denominator representation `3^power`, it uses `power` odd
departures exactly when the numerator starts in lowest terms. -/
theorem zero_anchor_count_iff (clock power : ℕ) (source : ℤ)
    (hzero : (trace (3 ^ power) clock source).1 = 0) :
    (trace (3 ^ power) clock source).2 = power ↔ power = 0 ∨ source % 3 ≠ 0 := by
  refine ⟨?_, fun hred => reduced_zero_count _ _ _ hred hzero⟩
  intro hcount
  cases power with
  | zero => exact Or.inl rfl
  | succ power =>
    apply Or.inr
    intro hdvd
    have hdiv : 3 * (source / 3) = source := by omega
    obtain ⟨hscale, hvalue⟩ := scale_trace (3 ^ power) 3 (three_pow_odd power)
      (by decide) clock (source / 3)
    rw [← pow_succ', hdiv] at hscale hvalue
    rw [hvalue] at hzero
    rw [hscale] at hcount
    have hbound := zero_count_le clock power (source / 3) (by omega)
    omega

/-- The exact endpoint and odd-count test for a signed rational anchor
represented over denominator `3^count`. The hypothesis is the affine
relation in common-denominator numerators. -/
theorem merger_iff_zero_anchor (clock count : ℕ) (source target anchor : ℤ)
    (h : 3 ^ count * source = anchor + 2 ^ clock * target) :
    ((trace 1 clock source).1 = target ∧ (trace 1 clock source).2 = count) ↔
    ((trace (3 ^ count) clock anchor).1 = 0 ∧
      (trace (3 ^ count) clock anchor).2 = count) := by
  obtain ⟨hscaleCount, hscaleValue⟩ :=
    scale_trace 1 (3 ^ count) (by decide) (three_pow_odd count) clock source
  rw [mul_one] at hscaleCount hscaleValue
  obtain ⟨hliftCount, hliftValue⟩ := signed_lift (3 ^ count) clock anchor target
  rw [← h] at hliftCount hliftValue
  have hcounts := hscaleCount.symm.trans hliftCount
  rw [hscaleValue] at hliftValue
  constructor
  · rintro ⟨hvalue, hcount⟩
    have hanchorCount := hcounts.symm.trans hcount
    rw [hanchorCount, hvalue] at hliftValue
    exact ⟨by omega, hanchorCount⟩
  · rintro ⟨hvalue, hcount⟩
    rw [hcount, hvalue, zero_add] at hliftValue
    have hnonzero : (3 : ℤ) ^ count ≠ 0 := pow_ne_zero _ (by decide)
    exact ⟨mul_left_cancel₀ hnonzero hliftValue, hcounts.trans hcount⟩

open Lean Elab Command in
run_cmd do
  let roots := #[
    `PostV7.AffineReleaseClock.signed_lift,
    `PostV7.AffineReleaseClock.scale_trace,
    `PostV7.AffineReleaseClock.zero_anchor_count_iff,
    `PostV7.AffineReleaseClock.merger_iff_zero_anchor]
  let env ← getEnv
  for name in roots do
    match env.find? name with
    | none => throwError "Missing audit root {name}"
    | some ci =>
      unless ci matches .thmInfo _ do
        throwError "Audit root is not a theorem: {name}"
      let axioms ← collectAxioms name
      for ax in axioms do
        unless #[`propext, `Classical.choice, `Quot.sound].contains ax do
          throwError "Forbidden transitive axiom {ax} in {name}"
      logInfo m!"AFFINE_RELEASE_ROOT_OK|{name}|{axioms}"

end PostV7.AffineReleaseClock
