/-
Exact correction along positive shortcut paths and the exp(27) bound.
The finite reciprocal budget is imported from the v7 development.
-/
import CollatzShadowing.OrbitReciprocal
import Mathlib.Analysis.SpecialFunctions.Exp

namespace CollatzShadowing.R4Correction

open ShortcutCoverage PrefixOptimality
open scoped BigOperators

noncomputable def stepFactor (u : ℕ) : ℝ :=
  if u % 2 = 0 then 1 else 1 + 1 / (3 * (u : ℝ))

noncomputable def correction (u d : ℕ) : ℝ :=
  ∏ i ∈ Finset.range d, stepFactor (T^[i] u)

private theorem iter_pos {u : ℕ} (hu : 0 < u) (i : ℕ) : 0 < T^[i] u := by
  induction i with
  | zero => simpa using hu
  | succ i ih => simpa [Function.iterate_succ_apply'] using T_pos ih

private theorem scaled_step {u : ℕ} (hu : 0 < u) :
    (2 : ℝ) * (T u : ℝ) = (3 : ℝ) ^ (u % 2) * (u : ℝ) * stepFactor u := by
  by_cases he : u % 2 = 0
  · have hn : 2 * T u = u := by simp only [T, if_pos he]; omega
    have hh : (2 : ℝ) * (T u : ℝ) = (u : ℝ) := by exact_mod_cast hn
    simpa [stepFactor, he] using hh
  · have ho : u % 2 = 1 := by omega
    have hn : 2 * T u = 3 * u + 1 := by simp only [T, if_neg he]; omega
    have hh : (2 : ℝ) * (T u : ℝ) = 3 * (u : ℝ) + 1 := by exact_mod_cast hn
    have hpos : (0 : ℝ) < u := by exact_mod_cast hu
    rw [hh]
    simp only [stepFactor, ho, Nat.one_ne_zero, if_false, pow_one]
    field_simp

theorem odd_step_factor {u : ℕ} (hu : 0 < u) (ho : u % 2 = 1) :
    (T u : ℝ) = (3 / 2) * (u : ℝ) * stepFactor u := by
  have h := scaled_step hu
  rw [ho, pow_one] at h
  linear_combination h / 2

theorem correction_add (u a b : ℕ) :
    correction u (a + b) = correction u a * correction (T^[a] u) b := by
  unfold correction
  rw [Finset.prod_range_add]
  congr 1
  apply Finset.prod_congr rfl
  intro i hi
  rw [Nat.add_comm a i, Function.iterate_add_apply]

/-- Exact endpoint identity with the homogeneous slope and positive correction. -/
theorem scaled_endpoint {u : ℕ} (hu : 0 < u) (d : ℕ) :
    (2 : ℝ) ^ d * (T^[d] u : ℝ) = (3 : ℝ) ^ J u d * (u : ℝ) * correction u d := by
  induction d with
  | zero => simp [J, correction]
  | succ d ih =>
      rw [pow_succ, Function.iterate_succ_apply', J_succ, pow_add, correction, Finset.prod_range_succ]
      change (2 : ℝ)^d * 2 * (T (T^[d] u) : ℝ) =
        (3 : ℝ)^J u d * 3^((T^[d] u) % 2) * (u : ℝ) *
          (correction u d * stepFactor (T^[d] u))
      rw [mul_assoc, scaled_step (iter_pos hu d)]
      calc
        _ = (3 ^ ((T^[d] u) % 2) * stepFactor (T^[d] u)) *
            (2 ^ d * (T^[d] u : ℝ)) := by ring
        _ = _ := by rw [ih]; ring

theorem one_le_correction (u d : ℕ) : 1 ≤ correction u d := by
  unfold correction
  apply Finset.one_le_prod
  intro i hi
  unfold stepFactor
  split_ifs
  · exact le_rfl
  · have hn : (0 : ℝ) ≤ 1 / (3 * (T^[i] u : ℝ)) := by positivity
    linarith

theorem correction_le_exp_of_budget {u d : ℕ} {B : ℝ}
    (budget : (∑ i ∈ Finset.range d, (1 : ℝ) / (T^[i] u : ℝ)) ≤ B) :
    correction u d ≤ Real.exp (B / 3) := by
  unfold correction
  calc
    _ ≤ ∏ i ∈ Finset.range d, Real.exp (1 / (3 * (T^[i] u : ℝ))) := by
      apply Finset.prod_le_prod
      · intro i hi
        unfold stepFactor
        split_ifs <;> positivity
      · intro i hi
        have h : (0 : ℝ) ≤ 1 / (3 * (T^[i] u : ℝ)) := by positivity
        have hexp := Real.add_one_le_exp (1 / (3 * (T^[i] u : ℝ)))
        unfold stepFactor
        split_ifs <;> linarith
    _ = Real.exp (∑ i ∈ Finset.range d, 1 / (3 * (T^[i] u : ℝ))) :=
      (Real.exp_sum _ _).symm
    _ ≤ _ := by
      apply Real.exp_le_exp.mpr
      calc
        _ = (∑ i ∈ Finset.range d, (1 : ℝ) / (T^[i] u : ℝ)) / 3 := by
          rw [Finset.sum_div]
          apply Finset.sum_congr rfl
          intro i hi
          ring
        _ ≤ B / 3 := div_le_div_of_nonneg_right budget (by norm_num)

/-- The correction stays below the same constant on every simple segment. -/
theorem correction_le_exp27 {u d : ℕ} (hu : 0 < u)
    (hinj : ∀ i < d, ∀ j < d, T^[i] u = T^[j] u → i = j) :
    correction u d ≤ Real.exp 27 := by
  have hOn : Set.InjOn (fun i => T^[i] u) (↑(Finset.range d) : Set ℕ) := by
    intro i hi j hj heq
    exact hinj i (Finset.mem_range.mp hi) j (Finset.mem_range.mp hj) heq
  have hbudget := OrbitReciprocal.finite_orbit_reciprocal_sum_real_lt_eighty_one u d hu hinj
  rw [FiniteOrbitTransfer.segment, Finset.sum_image hOn] at hbudget
  have h := correction_le_exp_of_budget hbudget.le
  norm_num at h
  exact h

#print axioms scaled_endpoint
#print axioms one_le_correction
#print axioms correction_le_exp27
#print axioms correction_add
end CollatzShadowing.R4Correction
