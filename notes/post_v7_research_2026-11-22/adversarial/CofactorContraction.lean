import Mathlib.Tactic

/-! Integer contraction behind the short unit-cofactor window. -/

namespace PostV7.CofactorContraction

private theorem contraction_identity (x : ℕ → ℤ) (c : ℤ) (h : ℕ)
    (hstep : ∀ n < h, 9 * x (n + 1) = x n + 8 * c) :
    ∀ n ≤ h, 9 ^ n * (x n - c) = x 0 - c := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    intro hn
    have hs : 9 * (x (n + 1) - c) = x n - c := by
      linarith [hstep n (by omega)]
    rw [pow_succ, mul_assoc, hs]
    exact ih (by omega)

/-- The integer sequence cannot approach a distinct fixed point closer than
one. The bound is on the initial difference, before all driven updates. -/
theorem fixed_of_short_integer_contraction (x : ℕ → ℤ) (c : ℤ) (h : ℕ)
    (hstep : ∀ n < h, 9 * x (n + 1) = x n + 8 * c)
    (hbound : |x 0 - c| < 9 ^ h) : x 0 = c := by
  have hmul := contraction_identity x c h hstep h le_rfl
  have hp : 0 < (9 : ℤ) ^ h := by positivity
  have hlast : x h - c = 0 := by
    by_contra hne
    have hu : 1 ≤ |x h - c| := by
      have := abs_pos.mpr hne
      omega
    have hv := mul_le_mul_of_nonneg_left hu (le_of_lt hp)
    have heq := congrArg abs hmul
    rw [abs_mul, abs_of_pos hp] at heq
    linarith only [heq, hv, hbound]
  rw [hlast, mul_zero] at hmul
  omega

/-- Alternating nonzero base-three digits in the short dyadic cofactor
recurrence force the cofactor to be a multiple of the high dyadic scale. -/
theorem alternating_forces_high_precision (h d : ℕ) (hh : 3 ≤ h)
    (hd : d = 1 ∨ d = 2) (x : ℕ → ℕ) (hx : x 0 < 2 ^ h)
    (hstep : ∀ i < 2 * h, 3 * x (i + 1) = x i +
      (if i % 2 = 0 then d else 3 - d) * 2 ^ h) :
    2 ^ (h - 3) ∣ x 0 := by
  let y (n : ℕ) : ℤ := x (2 * n)
  let C : ℕ := d + 3 * (3 - d)
  let c : ℤ := (C * 2 ^ (h - 3) : ℕ)
  have hC : C ≤ 7 := by
    rcases hd with rfl | rfl <;> decide
  have hpow : (2 : ℕ) ^ h = 8 * 2 ^ (h - 3) := by
    calc
      2 ^ h = 2 ^ (3 + (h - 3)) := by
        congr 1
        omega
      _ = _ := by rw [pow_add]; norm_num
  have hfixed : 0 ≤ c ∧ c < (2 : ℤ) ^ h := by
    constructor
    · dsimp [c]; positivity
    · have hnat : C * 2 ^ (h - 3) < 2 ^ h := by
        rw [hpow]
        exact Nat.mul_lt_mul_of_pos_right (by omega) (by positivity)
      dsimp [c]
      exact_mod_cast hnat
  have hnext : ∀ n < h, 9 * y (n + 1) = y n + 8 * c := by
    intro n hn
    have hA := hstep (2 * n) (by omega)
    have hB := hstep (2 * n + 1) (by omega)
    rw [if_pos (by omega)] at hA
    rw [if_neg (by omega)] at hB
    have hm : 9 * x (2 * (n + 1)) = x (2 * n) + C * 2 ^ h := by
      rw [show 2 * (n + 1) = 2 * n + 1 + 1 by omega]
      dsimp [C]
      rw [add_mul, mul_assoc]
      omega
    have hmul : C * 2 ^ h = 8 * (C * 2 ^ (h - 3)) := by rw [hpow]; ring
    rw [hmul] at hm
    dsimp [y, c]
    exact_mod_cast hm
  have hy0 : y 0 = (x 0 : ℤ) := by simp [y]
  have hx' : (x 0 : ℤ) < 2 ^ h := by exact_mod_cast hx
  have hbound : |y 0 - c| < (9 : ℤ) ^ h := by
    have htwo : (2 : ℤ) ^ h ≤ 9 ^ h := by
      exact pow_le_pow_left₀ (by norm_num) (by norm_num) _
    apply lt_of_lt_of_le _ htwo
    rw [hy0, abs_lt]
    obtain ⟨hc0, hc⟩ := hfixed
    have hx0 : (0 : ℤ) ≤ x 0 := by positivity
    omega
  have hfix := fixed_of_short_integer_contraction y c h hnext hbound
  rw [hy0] at hfix
  have hnat : x 0 = C * 2 ^ (h - 3) := by
    dsimp [c] at hfix
    exact_mod_cast hfix
  exact ⟨C, hnat.trans (Nat.mul_comm _ _)⟩

#print axioms fixed_of_short_integer_contraction
#print axioms alternating_forces_high_precision

end PostV7.CofactorContraction
