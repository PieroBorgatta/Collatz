/-
Actual legality of the one-ball return word: L exponent-ones, then e.

Only the exact integer/odd affine certificate is assumed. Selecting a
target in a ternary ball, inverse-domain closure and operator pressure
remain separate paper arguments.
-/
import CollatzShadowing.ExactCylinders
import Mathlib.Tactic

namespace PostV7.OneBallConnector

open CollatzShadowing

def connectorWord (L e : ℕ) : List ℕ := List.replicate L 1 ++ [e]

@[simp] theorem connectorWord_zero (e : ℕ) : connectorWord 0 e = [e] := by
  simp [connectorWord]

@[simp] theorem connectorWord_succ (L e : ℕ) :
    connectorWord (L+1) e = 1 :: connectorWord L e := by
  simp [connectorWord, List.replicate_succ]

@[simp] theorem connectorWord_length (L e : ℕ) :
    (connectorWord L e).length = L+1 := by
  simp [connectorWord]

@[simp] theorem connectorWord_sum (L e : ℕ) :
    (connectorWord L e).sum = L+e := by
  induction L with
  | zero => simp
  | succ L ih => simp [ih]; omega

theorem connectorWord_nonempty (L e : ℕ) : connectorWord L e ≠ [] := by
  have hh := connectorWord_length L e
  intro he
  rw [he] at hh
  simp at hh

theorem connectorWord_positive (L e : ℕ) (he : 0 < e) :
    ∀ a ∈ connectorWord L e, 0 < a := by
  induction L with
  | zero => simpa using he
  | succ L ih =>
      intro a ha
      simp only [connectorWord_succ, List.mem_cons] at ha
      rcases ha with h | h
      · subst a; omega
      · exact ih a h

/-- The subtraction-free affine constant identity for the whole word. -/
theorem connectorWord_const_balance (L e : ℕ) :
    syracuseWordConst (connectorWord L e) + 2^(L+1) = 3^(L+1) := by
  induction L with
  | zero => simp [syracuseWordConst]
  | succ L ih =>
      rw [connectorWord_succ]
      simp only [syracuseWordConst, connectorWord_length, pow_one]
      simp only [pow_succ] at ih ⊢
      nlinarith only [ih]

/-- The exact integer endpoint balance is the word's genuine affine identity. -/
theorem connector_affine_of_balance (L e v Y : ℕ)
    (hbalance : 2^(L+e)*Y+2^(L+1) = 3^(L+1)*(v+1)) :
    2^(connectorWord L e).sum*Y =
      syracuseWordAffineNumerator (connectorWord L e) v := by
  have hc := connectorWord_const_balance L e
  simp only [connectorWord_sum, syracuseWordAffineNumerator, connectorWord_length]
  nlinarith only [hbalance, hc]

/-- An odd affine endpoint certifies every actual prescribed valuation. -/
theorem connector_matches_of_balance (L e v Y : ℕ) (he : 0 < e) (hY : Odd Y)
    (hbalance : 2^(L+e)*Y+2^(L+1) = 3^(L+1)*(v+1)) :
    SyracuseWordMatchesFrom (connectorWord L e) v := by
  let w := connectorWord L e
  have haff : 2^w.sum*Y = syracuseWordAffineNumerator w v :=
    connector_affine_of_balance L e v Y hbalance
  apply (syracuseWordMatches_iff_exactResidue w v
    (connectorWord_nonempty L e) (connectorWord_positive L e he)).mpr
  have hmod : syracuseWordExactResidueModulus w = 2^w.sum*2 := by
    simp [syracuseWordExactResidueModulus, pow_succ]
  rw [← haff, hmod]
  rcases hY with ⟨k, rfl⟩
  rw [Nat.mul_mod_mul_left]
  simp [Nat.add_mod]

/-- Complete actual-word legality and exact endpoint, including all final bits. -/
theorem connector_actual_endpoint (L e v Y : ℕ) (he : 0 < e) (hY : Odd Y)
    (hbalance : 2^(L+e)*Y+2^(L+1) = 3^(L+1)*(v+1)) :
    SyracuseWordMatchesFrom (connectorWord L e) v ∧
      evalSyracuseWord (connectorWord L e) v = Y := by
  have hm := connector_matches_of_balance L e v Y he hY hbalance
  refine ⟨hm, ?_⟩
  have heq : 2^(connectorWord L e).sum*evalSyracuseWord (connectorWord L e) v =
      2^(connectorWord L e).sum*Y :=
    (evalSyracuseWord_mul_pow_sum_eq_affine_of_matches _ _ hm).trans
      (connector_affine_of_balance L e v Y hbalance).symm
  exact mul_left_cancel₀ (Nat.ne_of_gt (pow_pos (by norm_num) _)) heq

#print axioms connectorWord_const_balance
#print axioms connector_matches_of_balance
#print axioms connector_actual_endpoint

end PostV7.OneBallConnector
