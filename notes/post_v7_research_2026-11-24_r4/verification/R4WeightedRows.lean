/-
Finite weighted row iteration used in the capped predecessor argument.
The identification of the compressed Collatz rows and their constants
is in the paper notes.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic

namespace R4WeightedRows

variable {A : Type*}

noncomputable def squareRootWeight (cap y : ℝ) : ℝ :=
  Real.sqrt (cap / y)

theorem squareRootWeight_nonincreasing {cap y z : ℝ}
    (hc : 0 ≤ cap) (hy : 0 < y) (hyz : y ≤ z) :
    squareRootWeight cap z ≤ squareRootWeight cap y := by
  exact Real.sqrt_le_sqrt (div_le_div_of_nonneg_left hc hy hyz)

theorem geometric_branchpoint_weight {cap y : ℝ} (hy : 0 < y) (j : ℕ) :
    squareRootWeight cap ((4 : ℝ)^j * y) = (1 / 2 : ℝ)^j * squareRootWeight cap y := by
  have he : cap / ((4 : ℝ)^j * y) = (1 / (4 : ℝ)^j) * (cap / y) := by
    have hp : (0 : ℝ) < (4 : ℝ)^j := by positivity
    field_simp
  unfold squareRootWeight
  rw [he, Real.sqrt_mul (by positivity), Real.sqrt_div zero_le_one, Real.sqrt_one]
  have h4 : (4 : ℝ)^j = ((2 : ℝ)^j)^2 := by rw [← pow_mul, Nat.mul_comm, pow_mul]; norm_num
  rw [h4, Real.sqrt_sq (by positivity), one_div_pow]

theorem late_branchpoint_weight_le {cap q next : ℝ} (hc : 0 ≤ cap)
    (hn : 0 < next) (h : next ≤ 4 * q) :
    squareRootWeight cap q ≤ 2 * squareRootWeight cap next := by
  have hmono := squareRootWeight_nonincreasing hc (show 0 < next / 4 by positivity)
    (show next / 4 ≤ q by linarith)
  have hgeom := geometric_branchpoint_weight (cap := cap) (show 0 < next / 4 by positivity) 1
  norm_num at hgeom
  rw [show 4 * (next / 4) = next by ring] at hgeom
  linarith

open scoped BigOperators

theorem geometric_row_with_late_le {cap y initial late : ℝ}
    (hc : 0 ≤ cap) (hy : 0 < y) (hstart : y ≤ initial) (n : ℕ)
    (hlate : late ≤ 2 * squareRootWeight cap ((4 : ℝ)^n * initial)) :
    (∑ j ∈ Finset.range n, squareRootWeight cap ((4 : ℝ)^j * initial)) + late
      ≤ 2 * squareRootWeight cap y := by
  have hinitial : 0 < initial := hy.trans_le hstart
  have hsum (t : ℕ) :
      (∑ j ∈ Finset.range t, squareRootWeight cap ((4 : ℝ)^j * initial)) +
        2 * squareRootWeight cap ((4 : ℝ)^t * initial) =
      2 * squareRootWeight cap initial := by
    induction t with
    | zero => simp
    | succ t ih =>
        rw [Finset.sum_range_succ, geometric_branchpoint_weight hinitial (t + 1),
          geometric_branchpoint_weight hinitial t]
        rw [geometric_branchpoint_weight hinitial t] at ih
        rw [pow_succ]
        linarith
  have hm := squareRootWeight_nonincreasing hc hy hstart
  linarith [hsum n]

theorem correction_weight_odd_eq {cap u q edge : ℝ}
    (hc : 0 ≤ cap) (hu : 0 < u) (he : 0 < edge)
    (hstep : q = (3 / 2) * u * edge) :
    squareRootWeight cap u / Real.sqrt edge =
      Real.sqrt (3 / 2) * squareRootWeight cap q := by
  have hfrac : cap / (u * edge) = (3 / 2) * (cap / q) := by
    rw [hstep]
    field_simp
  unfold squareRootWeight
  rw [← Real.sqrt_div (div_nonneg hc hu.le), div_div, hfrac, Real.sqrt_mul (by norm_num)]

theorem corrected_child_weight_le {cap u q edge free parent : ℝ}
    (hc : 0 ≤ cap) (hu : 0 < u) (he : 0 < edge)
    (hfree : 1 ≤ free) (hp : 0 < parent) (hstep : q = (3 / 2) * u * edge) :
    squareRootWeight cap u / Real.sqrt (edge * free * parent) ≤
      Real.sqrt (3 / 2) * squareRootWeight cap q / Real.sqrt parent := by
  have hprefix : edge * parent ≤ edge * free * parent := by
    exact mul_le_mul_of_nonneg_right (le_mul_of_one_le_right he.le hfree) hp.le
  calc
    _ ≤ squareRootWeight cap u / Real.sqrt (edge * parent) :=
      div_le_div_of_nonneg_left (Real.sqrt_nonneg _) (Real.sqrt_pos.2 (mul_pos he hp))
        (Real.sqrt_le_sqrt hprefix)
    _ = squareRootWeight cap u / Real.sqrt edge / Real.sqrt parent := by
      rw [Real.sqrt_mul he.le, div_div]
    _ = _ := by rw [correction_weight_odd_eq hc hu he hstep]

theorem corrected_weight_floor {cap u product upper : ℝ}
    (hu : 0 < u) (hcap : u ≤ cap) (hp : 0 < product) (hupp : product ≤ upper) :
    1 / Real.sqrt upper ≤ squareRootWeight cap u / Real.sqrt product := by
  have hf : 1 ≤ squareRootWeight cap u := by
    have hdiv : 1 ≤ cap / u := (le_div_iff₀ hu).2 (by simpa using hcap)
    simpa [squareRootWeight] using Real.sqrt_le_sqrt hdiv
  calc
    _ ≤ 1 / Real.sqrt product := div_le_div_of_nonneg_left zero_le_one (Real.sqrt_pos.2 hp)
      (Real.sqrt_le_sqrt hupp)
    _ ≤ _ := div_le_div_of_nonneg_right hf (Real.sqrt_nonneg _)

theorem corrected_row_le (row : Finset A) (u q edge free : A → ℝ) {cap y parent : ℝ}
    (hc : 0 ≤ cap) (hp : 0 < parent)
    (hu : ∀ a ∈ row, 0 < u a) (he : ∀ a ∈ row, 0 < edge a)
    (hf : ∀ a ∈ row, 1 ≤ free a)
    (hstep : ∀ a ∈ row, q a = (3 / 2) * u a * edge a)
    (hrow : ∑ a ∈ row, squareRootWeight cap (q a) ≤ 2 * squareRootWeight cap y) :
    ∑ a ∈ row, squareRootWeight cap (u a) / Real.sqrt (edge a * free a * parent)
      ≤ Real.sqrt 6 * (squareRootWeight cap y / Real.sqrt parent) := by
  have hsix : Real.sqrt (6 : ℝ) = 2 * Real.sqrt (3 / 2) := by
    rw [show (6 : ℝ) = 4 * (3 / 2) by norm_num, Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 4)]
    norm_num
  let scale := Real.sqrt (3 / 2) / Real.sqrt parent
  calc
    _ ≤ ∑ a ∈ row, Real.sqrt (3 / 2) * squareRootWeight cap (q a) / Real.sqrt parent :=
      Finset.sum_le_sum (fun a ha =>
        corrected_child_weight_le hc (hu a ha) (he a ha) (hf a ha) hp (hstep a ha))
    _ = scale * ∑ a ∈ row, squareRootWeight cap (q a) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro a ha
      unfold scale
      ring
    _ ≤ scale * (2 * squareRootWeight cap y) := mul_le_mul_of_nonneg_left hrow (by positivity)
    _ = _ := by rw [hsix]; unfold scale; ring

theorem geometric_sum_le_two_mul_last {factor : ℝ} (hf : 2 ≤ factor) (n : ℕ) :
    ∑ j ∈ Finset.range (n + 1), factor ^ j ≤ 2 * factor ^ n := by
  induction n with
  | zero => norm_num
  | succ n ih =>
      rw [Finset.sum_range_succ, pow_succ]
      have hn : 0 ≤ factor ^ n := pow_nonneg (by linarith) _
      have h := mul_le_mul_of_nonneg_left hf hn
      nlinarith only [ih, h]

#print axioms geometric_row_with_late_le
#print axioms corrected_child_weight_le
#print axioms corrected_weight_floor
#print axioms corrected_row_le
#print axioms geometric_sum_le_two_mul_last
end R4WeightedRows
