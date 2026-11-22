import AffineReleaseClock
import Mathlib.Data.Nat.Factorization.Basic

/-!
Arithmetic bridges for the all-clock companion obstruction and the
uniform signed even-departure bound. The residual comparisons use the
same signed shortcut trace as the earlier affine release check.
-/

namespace PostV7.SignedCompanionBudgets

open PostV7.AffineReleaseClock

private theorem odd_count_le (denominator : ℤ) (clock : ℕ) (numerator : ℤ) :
    (trace denominator clock numerator).2 ≤ clock := by
  induction clock generalizing numerator with
  | zero => simp [trace]
  | succ clock ih =>
    by_cases he : numerator % 2 = 0
    · simp only [trace, he, if_true]
      exact Nat.le_succ_of_le (ih _)
    · simp only [trace, he, if_false]
      exact Nat.succ_le_succ (ih _)

/-- If the signed reference reaches minus one, its initial magnitude is
at most two to the number of even departures. The calculation is in a
fixed odd-denominator numerator representation. -/
theorem signed_return_even_budget (denominator : ℤ) (hden : 0 < denominator)
    (hodd : denominator % 2 = 1) (clock : ℕ) (numerator : ℤ)
    (hfinal : (trace denominator clock numerator).1 = -denominator) :
    numerator ≤ -denominator ∧
      -numerator ≤ denominator * 2 ^ (clock - (trace denominator clock numerator).2) := by
  induction clock generalizing numerator with
  | zero =>
    change numerator = -denominator at hfinal
    simp [trace, hfinal]
  | succ clock ih =>
    by_cases he : numerator % 2 = 0
    · simp only [trace, he, if_true] at hfinal ⊢
      let next := numerator / 2
      obtain ⟨hnext, hbudget⟩ := ih next hfinal
      have hn : 2 * next = numerator := by dsimp [next]; omega
      have hclock := odd_count_le denominator clock next
      have hsub : clock + 1 - (trace denominator clock next).2 =
          clock - (trace denominator clock next).2 + 1 := by omega
      change numerator ≤ -denominator ∧
        -numerator ≤ denominator * 2 ^ (clock + 1 - (trace denominator clock next).2)
      refine ⟨by omega, ?_⟩
      rw [hsub, pow_succ]
      calc
        -numerator ≤ 2 * (denominator * 2 ^ (clock - (trace denominator clock next).2)) := by
          omega
        _ = _ := by ring
    · simp only [trace, he, if_false] at hfinal ⊢
      let next := (3 * numerator + denominator) / 2
      obtain ⟨hnext, hbudget⟩ := ih next hfinal
      have hn : 2 * next = 3 * numerator + denominator := by
        dsimp [next]
        omega
      have hsource : numerator ≤ -denominator := by omega
      have hcontract : -numerator ≤ -next := by omega
      refine ⟨hsource, ?_⟩
      change -numerator ≤ denominator * 2 ^
        (clock + 1 - ((trace denominator clock next).2 + 1))
      simpa only [Nat.add_sub_add_right] using hcontract.trans hbudget

/-- The exact signed affine lift, starting from a scaled integer shadow. -/
theorem scaled_anchor_lift (denominator : ℤ) (hodd : denominator % 2 = 1)
    (clock : ℕ) (anchor delta : ℤ) :
    (trace denominator clock (denominator * anchor + 2 ^ clock * delta)).2 =
      (trace 1 clock anchor).2 ∧
    (trace denominator clock (denominator * anchor + 2 ^ clock * delta)).1 =
      denominator * (trace 1 clock anchor).1 + 3 ^ (trace 1 clock anchor).2 * delta := by
  obtain ⟨hcount, hvalue⟩ := scale_trace 1 denominator (by decide) hodd clock anchor
  simp only [mul_one] at hcount hvalue
  obtain ⟨hliftCount, hliftValue⟩ := signed_lift denominator clock (denominator * anchor) delta
  exact ⟨hliftCount.trans hcount, by simpa only [hcount, hvalue] using hliftValue⟩

/-- Equality of two shortcut slopes forces both the odd count and the
shortcut clock. -/
theorem shortcut_slope_unique (i j clock alternateClock : ℕ)
    (h : 3 ^ i * 2 ^ alternateClock = 3 ^ j * 2 ^ clock) :
    i = j ∧ clock = alternateClock := by
  have p2 : Nat.Prime 2 := by decide
  have p3 : Nat.Prime 3 := by decide
  have hf := congrArg Nat.factorization h
  rw [Nat.factorization_mul (pow_ne_zero i (by decide : (3 : ℕ) ≠ 0))
      (pow_ne_zero alternateClock (by decide : (2 : ℕ) ≠ 0)),
    Nat.factorization_mul (pow_ne_zero j (by decide : (3 : ℕ) ≠ 0))
      (pow_ne_zero clock (by decide : (2 : ℕ) ≠ 0)),
    p3.factorization_pow, p2.factorization_pow, p3.factorization_pow, p2.factorization_pow] at hf
  constructor
  · simpa using congrArg (fun profile : ℕ →₀ ℕ => profile 3) hf
  · simpa using (congrArg (fun profile : ℕ →₀ ℕ => profile 2) hf).symm

-- The finite residue cases of the late critical cancellation.
theorem late_release_even_ticks :
    8 ≤ 19 - (trace 9 19 (-264)).2 ∧
    7 ≤ 19 - (trace 27 19 (-282)).2 ∧
    6 ≤ 10 - (trace 81 10 (-336)).2 ∧
    5 ≤ 10 - (trace 243 10 (-498)).2 ∧
    4 ≤ 5 - (trace 729 5 (-984)).2 ∧
    3 ≤ 5 - (trace 2187 5 (-2442)).2 ∧
    2 ≤ 2 - (trace 6561 2 (-6816)).2 ∧
    1 ≤ 1 - (trace 19683 1 (-19938)).2 := by decide

open Lean Elab Command in
run_cmd do
  let names := #[
    `PostV7.SignedCompanionBudgets.signed_return_even_budget,
    `PostV7.SignedCompanionBudgets.scaled_anchor_lift,
    `PostV7.SignedCompanionBudgets.shortcut_slope_unique,
    `PostV7.SignedCompanionBudgets.late_release_even_ticks]
  let env ← getEnv
  for name in names do
    match env.find? name with
    | none => throwError "Missing audit root {name}"
    | some ci =>
      unless ci matches .thmInfo _ do
        throwError "Audit root is not a theorem: {name}"
      let axioms ← collectAxioms name
      for ax in axioms do
        unless #[`propext, `Classical.choice, `Quot.sound].contains ax do
          throwError "Forbidden transitive axiom {ax} in {name}"
      logInfo m!"SIGNED_COMPANION_ROOT_OK|{name}|{axioms}"

end PostV7.SignedCompanionBudgets
