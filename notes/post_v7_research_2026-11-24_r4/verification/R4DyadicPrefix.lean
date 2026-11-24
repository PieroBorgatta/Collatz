/-
The dyadic prefix of a free inverse path. The modulo-three test
selects alternate doublings, and a branched upper continuation can
only replace the first missed choice and its tail.
-/
import Mathlib.Data.Nat.Log
import Mathlib.Tactic

namespace R4DyadicPrefix

def firstIndex (y : ℕ) : ℕ := if y % 3 = 2 then 0 else 1

private theorem two_pow_mod_three (d : ℕ) :
    2 ^ d % 3 = if d % 2 = 0 then 1 else 2 := by
  induction d with
  | zero => decide
  | succ d ih =>
      rw [pow_succ, Nat.mul_mod, ih]
      by_cases hd : d % 2 = 0
      · have hs : (d + 1) % 2 ≠ 0 := by omega
        simp [hd, hs]
      · have hs : (d + 1) % 2 = 0 := by omega
        simp [hd, hs]

theorem branch_residue_iff {y : ℕ} (hy : y % 3 ≠ 0) (i : ℕ) :
    (2 ^ i * y) % 3 = 2 ↔ i % 2 = firstIndex y := by
  have hm := Nat.mod_lt y (by decide : 0 < 3)
  rcases (show y % 3 = 1 ∨ y % 3 = 2 by omega) with h1 | h2
  · rw [firstIndex, if_neg (by omega), Nat.mul_mod, two_pow_mod_three, h1]
    by_cases hi : i % 2 = 0
    · simp [hi]
    · have hi' : i % 2 = 1 := by omega
      simp [hi']
  · rw [firstIndex, if_pos h2, Nat.mul_mod, two_pow_mod_three, h2]
    by_cases hi : i % 2 = 0 <;> simp [hi]

def choiceCount (y d : ℕ) : ℕ := (d + 1 - firstIndex y) / 2

theorem early_choice_index {y d i : ℕ} (hy : y % 3 ≠ 0)
    (hi : i < d) (hchoice : (2 ^ i * y) % 3 = 2) :
    ∃ j < choiceCount y d, 2 ^ i * y = 4 ^ j * (2 ^ firstIndex y * y) := by
  have hpar := (branch_residue_iff hy i).1 hchoice
  have hindex : i = 2 * (i / 2) + firstIndex y := by omega
  have hsmall : i / 2 < choiceCount y d := by unfold choiceCount; omega
  refine ⟨i / 2, hsmall, ?_⟩
  conv_lhs => rw [hindex]
  rw [pow_add, pow_mul]
  norm_num
  ac_rfl

theorem missed_choice_is_high {y d : ℕ} (hy : y % 3 ≠ 0)
    (hchoice : (2 ^ d * y) % 3 = 2) :
    2 ^ d * y = 4 ^ choiceCount y d * (2 ^ firstIndex y * y) := by
  have hpar := (branch_residue_iff hy d).1 hchoice
  have hindex : d = 2 * choiceCount y d + firstIndex y := by unfold choiceCount; omega
  conv_lhs => rw [hindex]
  rw [pow_add, pow_mul]
  norm_num
  ac_rfl

#print axioms early_choice_index
#print axioms missed_choice_is_high

end R4DyadicPrefix
