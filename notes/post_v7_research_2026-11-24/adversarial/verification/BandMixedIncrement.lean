import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
The reusable scalar max/sum step in the rooted finite inverse
antichain mixed-increment argument. The actual Collatz transfer
and the finite inverse shape are checked separately.
-/

namespace PostV7.Nov24.BandMixedIncrement

structure Values where
  base : ℚ
  left : ℚ
  right : ℚ
  both : ℚ

def Values.valid (v : Values) : Prop :=
  v.base ≤ v.left ∧ v.base ≤ v.right ∧ v.left + v.right ≤ v.base + v.both

def Values.add (u v : Values) : Values :=
  ⟨u.base + v.base, u.left + v.left, u.right + v.right, u.both + v.both⟩

def Values.raise (w : ℚ) (v : Values) : Values :=
  ⟨max w v.base, max w v.left, max w v.right, max w v.both⟩

theorem mixed_add {u v : Values} (hu : u.valid) (hv : v.valid) :
    (u.add v).valid := by
  rcases hu with ⟨hul, hur, hum⟩
  rcases hv with ⟨hvl, hvr, hvm⟩
  refine ⟨add_le_add hul hvl, add_le_add hur hvr, ?_⟩
  dsimp [Values.add]
  linarith

theorem max_mixed {a b c d w : ℚ}
    (hab : a ≤ b) (hac : a ≤ c) (hm : b + c ≤ a + d) :
    max w b + max w c ≤ max w a + max w d := by
  have hbd : b ≤ d := by linarith
  have hcd : c ≤ d := by linarith
  by_cases hb : b ≤ w
  · rw [max_eq_left hb]
    exact add_le_add (le_max_left w a) (max_le_max le_rfl hcd)
  · by_cases hc : c ≤ w
    · rw [max_eq_left hc]
      have h1 : max w b ≤ max w d := max_le_max le_rfl hbd
      have h2 : w ≤ max w a := le_max_left w a
      linarith
    · rw [max_eq_right (le_of_lt (lt_of_not_ge hb)),
          max_eq_right (le_of_lt (lt_of_not_ge hc))]
      exact hm.trans (add_le_add (le_max_right w a) (le_max_right w d))

theorem mixed_raise (w : ℚ) {v : Values} (h : v.valid) :
    (v.raise w).valid := by
  rcases h with ⟨hl, hr, hm⟩
  exact ⟨max_le_max le_rfl hl, max_le_max le_rfl hr, max_mixed hl hr hm⟩

theorem split_child_increment
    (a b c l r w : ℚ) (hl : 0 ≤ l) (hr : 0 ≤ r) :
    (Values.raise w ((Values.add ⟨a, a + l, a, a + l⟩
      ⟨b, b, b + r, b + r⟩).add ⟨c, c, c, c⟩)).valid := by
  have hleft : Values.valid ⟨a, a + l, a, a + l⟩ := by
    dsimp [Values.valid]
    exact ⟨by linarith, le_rfl, by linarith⟩
  have hright : Values.valid ⟨b, b, b + r, b + r⟩ := by
    dsimp [Values.valid]
    exact ⟨le_rfl, by linarith, le_rfl⟩
  exact mixed_raise w (mixed_add (mixed_add hleft hright) ⟨le_rfl, le_rfl, le_rfl⟩)

theorem finite_reference_increment :
    (1 : ℚ) - 3 ^ (39 : ℕ) / 2 ^ (62 : ℕ) > 1 / 9 := by
  norm_num

#print axioms mixed_add
#print axioms max_mixed
#print axioms mixed_raise
#print axioms split_child_increment
#print axioms finite_reference_increment

end PostV7.Nov24.BandMixedIncrement
