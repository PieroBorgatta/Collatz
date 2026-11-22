import Mathlib.Tactic

/-!
Arithmetic checks for the balanced exit source clock.
The finite factor collision, balanced rotation, and source bound are paper arguments.
-/

namespace PostV7.BalancedExitArithmetic

def E (x : ℚ) : ℚ := (9 * x + 5) / 8

def D (x : ℚ) : ℚ := (27 * x + 31) / 32

def P (x : ℚ) : ℚ := D (E x)

def Q (x : ℚ) : ℚ := P (E x)

theorem two_template_commutator (x : ℚ) :
    Q (P x) - P (Q x) = 7 * 3 ^ 5 / 2 ^ 13 := by
  unfold Q P E D
  ring

theorem contracting_template_fixed (x : ℚ) (h : P x = x) :
    x = 383 / 13 := by
  unfold P E D at h
  linarith

theorem expanding_template_grows (x : ℚ) (hx : 0 < x) :
    x < Q x := by
  unfold Q P E D
  linarith

private theorem three_pow_mod_eight (k : ℕ) :
    3 ^ k % 8 = 3 ^ (k % 2) := by
  have hrep : 3 ^ k = 3 ^ (k % 2) * (3 ^ 2) ^ (k / 2) := by
    rw [← pow_mul, ← pow_add, Nat.mod_add_div]
  rw [hrep, Nat.mul_mod, Nat.pow_mod (3 ^ 2)]
  norm_num
  have hk := Nat.mod_lt k (by decide : 0 < 2)
  interval_cases k % 2 <;> decide

private theorem two_pow_mod_three (a : ℕ) :
    2 ^ a % 3 = 2 ^ (a % 2) := by
  have hrep : 2 ^ a = 2 ^ (a % 2) * (2 ^ 2) ^ (a / 2) := by
    rw [← pow_mul, ← pow_add, Nat.mod_add_div]
  rw [hrep, Nat.mul_mod, Nat.pow_mod (2 ^ 2)]
  norm_num
  have ha := Nat.mod_lt a (by decide : 0 < 2)
  interval_cases a % 2 <;> decide

/-- The positive return denominator in the macro-cycle argument cannot divide seven. -/
theorem positive_gap_not_dvd_seven {a k delta : ℕ} (ha : 8 ≤ a) (hk : 0 < k)
    (hgap : 2 ^ a = 3 ^ k + delta) : ¬ delta ∣ 7 := by
  intro hdvd
  have hprime : Nat.Prime 7 := by norm_num
  rcases (Nat.dvd_prime hprime).mp hdvd with hdelta | hdelta
  · subst delta
    have hTwo : 2 ^ a % 8 = 0 := by
      rw [show a = 3 + (a - 3) by omega, pow_add]
      norm_num
    have hmod := congrArg (fun x : ℕ => x % 8) hgap
    change 2 ^ a % 8 = (3 ^ k + 1) % 8 at hmod
    rw [hTwo, Nat.add_mod, three_pow_mod_eight] at hmod
    have hlt := Nat.mod_lt k (by decide : 0 < 2)
    interval_cases h : k % 2 <;> norm_num [h] at hmod
  · subst delta
    have hTwo : 2 ^ a % 8 = 0 := by
      rw [show a = 3 + (a - 3) by omega, pow_add]
      norm_num
    have hkmod : k % 2 = 0 := by
      have hmod := congrArg (fun x : ℕ => x % 8) hgap
      change 2 ^ a % 8 = (3 ^ k + 7) % 8 at hmod
      rw [hTwo, Nat.add_mod, three_pow_mod_eight] at hmod
      have hlt := Nat.mod_lt k (by decide : 0 < 2)
      interval_cases h : k % 2 <;> norm_num [h] at *
    have hthree : 3 ^ k % 3 = 0 := by
      rw [show k = 1 + (k - 1) by omega, pow_add]
      norm_num
    have hamod : a % 2 = 0 := by
      have hmod := congrArg (fun x : ℕ => x % 3) hgap
      change 2 ^ a % 3 = (3 ^ k + 7) % 3 at hmod
      rw [two_pow_mod_three, Nat.add_mod, hthree] at hmod
      have hlt := Nat.mod_lt a (by decide : 0 < 2)
      interval_cases h : a % 2 <;> norm_num [h] at *
    have ha2 : a = (a / 2) * 2 := by omega
    have hk2 : k = (k / 2) * 2 := by omega
    have h2 : (2 ^ (a / 2)) ^ 2 = (3 ^ (k / 2)) ^ 2 + 7 := by
      simpa only [← pow_mul, ← ha2, ← hk2] using hgap
    have hpow : 16 ≤ 2 ^ (a / 2) := by
      calc
        16 = 2 ^ (4 : ℕ) := by norm_num
        _ ≤ _ := Nat.pow_le_pow_right (by norm_num) (by omega)
    have hlt : 3 ^ (k / 2) < 2 ^ (a / 2) := by
      by_contra! hle
      nlinarith only [h2, sq_nonneg (3 ^ (k / 2) - 2 ^ (a / 2) : ℕ),
        Nat.mul_le_mul hle hle]
    let X := 2 ^ (a / 2)
    let Y := 3 ^ (k / 2)
    change X ^ 2 = Y ^ 2 + 7 at h2
    change 16 ≤ X at hpow
    change Y < X at hlt
    have heq : (X - Y) * (X + Y) + Y * Y + X * Y = X * X + X * Y := by
      calc
        _ = ((X - Y) + Y) * (X + Y) := by ring
        _ = X * (X + Y) := by rw [Nat.sub_add_cancel (Nat.le_of_lt hlt)]
        _ = _ := by ring
    rw [pow_two, pow_two] at h2
    have hfac : (X - Y) * (X + Y) = 7 := by omega
    have hbig : 16 ≤ (X - Y) * (X + Y) := by
      calc
        16 = 1 * 16 := by norm_num
        _ ≤ _ := Nat.mul_le_mul (by omega : 1 ≤ X - Y)
          (hpow.trans (Nat.le_add_right X Y))
    omega

#print axioms two_template_commutator
#print axioms contracting_template_fixed
#print axioms expanding_template_grows
#print axioms positive_gap_not_dvd_seven

end PostV7.BalancedExitArithmetic
