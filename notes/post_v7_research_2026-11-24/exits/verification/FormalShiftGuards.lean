import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Algebraic guards for a fixed formal shortcut word.
The word records the parity of an actual positive template. Its
formal evaluation at a signed rational needs no parity assumptions. -/

namespace PostV7.FormalShiftGuards

def evenCount : List Bool → ℕ
  | [] => 0
  | false :: suffix => evenCount suffix + 1
  | true :: suffix => evenCount suffix

def run : List Bool → ℚ → ℚ
  | [], x => x
  | false :: suffix, x => run suffix (x / 2)
  | true :: suffix, x => run suffix ((3 * x + 1) / 2)

def gain : List Bool → ℚ
  | [] => 1
  | false :: suffix => gain suffix / 2
  | true :: suffix => gain suffix * (3 / 2)

private theorem gain_nonnegative (word : List Bool) : 0 ≤ gain word := by
  induction word with
  | nil => simp [gain]
  | cons next suffix ih =>
    cases next
    · exact div_nonneg ih (by norm_num)
    · exact mul_nonneg ih (by norm_num)

/-- A large negative formal anchor stays negative despite the even
letters. Every odd branch increases its magnitude while it is below
minus one. -/
theorem negative_even_budget (floor : ℚ) (hFloor : 1 ≤ floor)
    (word : List Bool) (x : ℚ)
    (hx : x ≤ -floor * 2 ^ evenCount word) : run word x ≤ -floor := by
  induction word generalizing x with
  | nil => simpa [run, evenCount] using hx
  | cons next suffix ih =>
    cases next
    · simp only [run]
      apply ih
      simp only [evenCount, pow_succ] at hx
      linarith
    · simp only [run]
      apply ih
      simp only [evenCount] at hx
      have hPow : (1 : ℚ) ≤ 2 ^ evenCount suffix :=
        one_le_pow₀ (by norm_num)
      have hProduct : floor ≤ floor * 2 ^ evenCount suffix := by
        exact le_mul_of_one_le_right (by linarith) hPow
      have hBelowOne : x ≤ -1 := by linarith
      linarith

/-- Nonnegative additive corrections hold for formal signed
evaluation as well as for actual parity words. -/
theorem gain_bound (word : List Bool) (x : ℚ) :
    gain word * x ≤ run word x := by
  induction word generalizing x with
  | nil => simp [gain, run]
  | cons next suffix ih =>
    cases next
    · change gain suffix / 2 * x ≤ run suffix (x / 2)
      calc
        gain suffix / 2 * x = gain suffix * (x / 2) := by ring
        _ ≤ run suffix (x / 2) := ih _
    · change gain suffix * (3 / 2) * x ≤ run suffix ((3 * x + 1) / 2)
      calc
        gain suffix * (3 / 2) * x = gain suffix * ((3 * x) / 2) := by ring
        _ ≤ gain suffix * ((3 * x + 1) / 2) :=
          mul_le_mul_of_nonneg_left (by linarith) (gain_nonnegative suffix)
        _ ≤ run suffix ((3 * x + 1) / 2) := ih _

/-- Distinct integer slope numerators force any nonnegative numerical
coincidence to occur no higher than the intercept difference. -/
theorem isolated_integer_root_bound (b a₁ a₂ c₁ c₂ : ℤ) (hb : 0 ≤ b)
    (ha : a₁ ≠ a₂) (heq : a₁ * b + c₁ = a₂ * b + c₂) :
    b ≤ |c₁ - c₂| := by
  have hs : 1 ≤ |a₁ - a₂| := by
    have hp : 0 < |a₁ - a₂| := abs_pos.mpr (sub_ne_zero.mpr ha)
    omega
  have hm : (a₁ - a₂) * b = c₂ - c₁ := by
    rw [sub_mul]
    linarith
  have habs := congrArg abs hm
  rw [abs_mul, abs_of_nonneg hb] at habs
  calc
    b = 1 * b := (one_mul b).symm
    _ ≤ |a₁ - a₂| * b := mul_le_mul_of_nonneg_right hs hb
    _ = |c₂ - c₁| := habs
    _ = |c₁ - c₂| := abs_sub_comm _ _

end PostV7.FormalShiftGuards

#print axioms PostV7.FormalShiftGuards.negative_even_budget
#print axioms PostV7.FormalShiftGuards.gain_bound
#print axioms PostV7.FormalShiftGuards.isolated_integer_root_bound
