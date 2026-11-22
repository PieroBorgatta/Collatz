import CollatzShadowing.PrefixOptimality

/-!
The normalized-height separation used in the dyadic merger clock.
The signed lift and asymptotic dyadic cylinder bounds remain paper deductions.
-/

namespace PostV7.DyadicMergerClock

open CollatzShadowing.PrefixOptimality CollatzShadowing.ShortcutCoverage

/-- The physical state divided by the odd-branch multiplier used to reach it. -/
def normalizedHeight (v t : ℕ) : ℚ :=
  (T^[t] v : ℚ) / 3 ^ J v t

private theorem one_step_bound (x : ℕ) :
    3 * T x ≤ 2 * x * 3 ^ (x % 2) := by
  by_cases h : x % 2 = 0
  · simp [T, h]
    omega
  · have hodd : x % 2 = 1 := by omega
    simp [T, hodd]
    omega

/-- A physical shortcut step decreases normalized height by a factor at
most two thirds. The bound includes the eventual positive cycle. -/
theorem normalized_height_succ_le (v t : ℕ) :
    normalizedHeight v (t + 1) ≤ (2 / 3 : ℚ) * normalizedHeight v t := by
  let x := T^[t] v
  unfold normalizedHeight
  rw [J_succ, Function.iterate_succ_apply']
  change (T x : ℚ) / 3 ^ (J v t + x % 2) ≤ (2 / 3 : ℚ) * ((x : ℚ) / 3 ^ J v t)
  have hcast : 3 * (T x : ℚ) ≤ 2 * (x : ℚ) * 3 ^ (x % 2) := by
    exact_mod_cast one_step_bound x
  calc
    _ = ((T x : ℚ) / 3 ^ (x % 2)) / 3 ^ J v t := by
      rw [pow_add, div_div, mul_comm (3 ^ (J v t) : ℚ)]
    _ ≤ ((2 / 3 : ℚ) * (x : ℚ)) / 3 ^ J v t := by
      apply div_le_div_of_nonneg_right _ (by positivity)
      apply (div_le_iff₀ (by positivity : 0 < (3 : ℚ) ^ (x % 2))).2
      linarith only [hcast]
    _ = _ := by ring

private theorem normalized_height_antitone (v : ℕ) :
    Antitone (normalizedHeight v) := by
  apply antitone_nat_of_succ_le
  intro t
  have hn : 0 ≤ normalizedHeight v t := by
    unfold normalizedHeight
    positivity
  exact (normalized_height_succ_le v t).trans (by linarith)

/-- If the candidate shortcut clock gives normalized heights within the
strict interval, every actual merger with matching odd counts uses that clock. -/
theorem matched_clock_of_normalized_near {b c a t tExpected : ℕ}
    (hpoint : T^[a] b = T^[t] c)
    (hcount : J b a = J c t)
    (hlow : (2 / 3 : ℚ) * normalizedHeight b a < normalizedHeight c tExpected)
    (hhigh : normalizedHeight c tExpected < (3 / 2 : ℚ) * normalizedHeight b a) :
    t = tExpected := by
  have heq : normalizedHeight b a = normalizedHeight c t := by
    unfold normalizedHeight
    rw [hpoint, hcount]
  rcases lt_trichotomy t tExpected with h | h | h
  · have hbound := (normalized_height_antitone c (Nat.succ_le_of_lt h)).trans
      (normalized_height_succ_le c t)
    rw [← heq] at hbound
    linarith only [hlow, hbound]
  · exact h
  · have hbound := (normalized_height_antitone c (Nat.succ_le_of_lt h)).trans
      (normalized_height_succ_le c tExpected)
    rw [← heq] at hbound
    linarith only [hhigh, hbound]

#print axioms normalized_height_succ_le
#print axioms matched_clock_of_normalized_near

end PostV7.DyadicMergerClock
