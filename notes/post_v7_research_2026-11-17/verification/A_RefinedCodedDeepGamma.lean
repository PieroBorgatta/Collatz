import A_CodedDeepGammaBudget

/-!
Refinement retaining the factor 3^length in the actual affine numerator.
This standalone extension leaves all ten earlier accepted sources untouched.
It uses p=d in the existing coded-cylinder tail, with d positive.
-/

namespace PostV7.RefinedCodedDeepGamma

open scoped BigOperators
open CollatzShadowing WeightedVisits
open PostV7.CodedDeepGammaBudget

/-- Actual deepness gives M<d*A, retaining one source bit per odd step. -/
theorem actual_depth_precision
    (w : List ℕ) (hpos : ∀ a ∈ w, 0 < a) (v d : ℕ) (hd : 0 < d)
    (hv : 0 < v) (hmatch : SyracuseWordMatchesFrom w v)
    (hdeep : Nat.log 2 (evalSyracuseWord w v) < d*w.length) :
    Nat.log 2 v/d+2 ≤ w.sum+1 := by
  have haff := evalSyracuseWord_mul_pow_sum_eq_affine_of_matches w v hmatch
  have hlen := PostV7.ExactCylinderBand.length_le_sum w hpos
  have hbase : (2 : ℕ)^w.length ≤ 3^w.length := Nat.pow_le_pow_left (by decide) _
  have hends : Nat.log 2 (evalSyracuseWord w v)+1 ≤ d*w.length := by omega
  have hend : evalSyracuseWord w v < 2^(d*w.length) :=
    (Nat.lt_pow_succ_log_self (by decide : 1 < 2) _).trans_le
      (pow_le_pow_right₀ (by norm_num) hends)
  have hpow : 2^(Nat.log 2 v+w.length) < 2^(w.sum+d*w.length) := by
    calc
      2^(Nat.log 2 v+w.length) = 2^Nat.log 2 v * 2^w.length := pow_add _ _ _
      _ ≤ v * 3^w.length := Nat.mul_le_mul (Nat.pow_log_le_self 2 (Nat.ne_of_gt hv)) hbase
      _ ≤ 3^w.length*v+syracuseWordConst w := by
        rw [Nat.mul_comm v (3^w.length)]
        omega
      _ = 2^w.sum*evalSyracuseWord w v := haff.symm
      _ < 2^w.sum*2^(d*w.length) :=
        Nat.mul_lt_mul_of_pos_left hend (pow_pos (by norm_num) _)
      _ = 2^(w.sum+d*w.length) := (pow_add _ _ _).symm
  have hh : Nat.log 2 v+w.length < w.sum+d*w.length :=
    (pow_lt_pow_iff_right₀ (by norm_num : 1 < (2 : ℕ))).mp hpow
  have hd1 : d-1+1=d := by omega
  have hsplit : d*w.length=(d-1)*w.length+w.length := by
    calc
      d*w.length = (d-1+1)*w.length := by rw [hd1]
      _ = (d-1)*w.length+w.length := by ring
  have hstrict : Nat.log 2 v < w.sum+(d-1)*w.length := by
    rw [hsplit] at hh
    omega
  have hupper : w.sum+(d-1)*w.length ≤ d*w.sum := by
    calc
      w.sum+(d-1)*w.length ≤ w.sum+(d-1)*w.sum :=
        Nat.add_le_add_left (Nat.mul_le_mul_left _ hlen) _
      _ = (d-1+1)*w.sum := by ring
      _ = d*w.sum := by rw [hd1]
  exact PostV7.ExactCylinderBand.precision_of_deep hd (hstrict.trans_le hupper)

/-- Complete actual coded-incidence harmonic budget using p=d. -/
theorem refined_actual_coded_incidence_budget
    (C : Finset (List ℕ × ℕ)) (code : List ℕ → List Bool)
    (hcode : ((C.image Prod.fst : Finset (List ℕ)) : Set (List ℕ)).InjOn code)
    (hUD : InformationTheory.UniquelyDecodable
      (((C.image Prod.fst).image code : Finset (List Bool)) : Set (List Bool)))
    (d c : ℕ) (hd : 0 < d)
    (hword : ∀ a ∈ C, a.1 ≠ [] ∧ ∀ e ∈ a.1, 0 < e)
    (hpositive : ∀ a ∈ C, 0 < a.2)
    (hmatch : ∀ a ∈ C, SyracuseWordMatchesFrom a.1 a.2)
    (hdeep : ∀ a ∈ C, Nat.log 2 (evalSyracuseWord a.1 a.2) < d*a.1.length)
    (hcap : ∀ a ∈ C, d*((code a.1).length-c) ≤ Nat.log 2 a.2) :
    (∑ a ∈ C, (1/(a.2 : ℝ))) ≤ ((d : ℝ)/2+2)*(2 : ℝ)^c := by
  apply PostV7.ActualCodedCylinderBudget.actual_coded_incidence_budget
    C code hcode hUD d c hd hword hpositive hmatch _ hcap
  intro a ha
  exact actual_depth_precision a.1 (hword a ha).2 a.2 d hd
    (hpositive a ha) (hmatch a ha) (hdeep a ha)

/-- Complete actual deep Gamma bound with improved bit precision and paid code cap. -/
theorem refined_actual_deep_coded_gamma_budget
    (b J : ℕ) (hb : 0 < b) (hbodd : Odd b)
    (hfirst : ∀ i < J, S^[i] b ≠ S^[J] b)
    (C : Finset (List ℕ × ℕ)) (index : List ℕ × ℕ → ℕ)
    (hindex : ∀ a ∈ C, index a ≤ J)
    (code : List ℕ → List Bool)
    (hcode : ((C.image Prod.fst : Finset (List ℕ)) : Set (List ℕ)).InjOn code)
    (hUD : InformationTheory.UniquelyDecodable
      (((C.image Prod.fst).image code : Finset (List Bool)) : Set (List Bool)))
    (d c : ℕ) (hd : 0 < d)
    (hword : ∀ a ∈ C, a.1 ≠ [] ∧ ∀ e ∈ a.1, 0 < e)
    (hpositive : ∀ a ∈ C, 0 < a.2)
    (hmatch : ∀ a ∈ C, SyracuseWordMatchesFrom a.1 a.2)
    (htarget : ∀ a ∈ C, evalSyracuseWord a.1 a.2 = S^[index a] b)
    (hdeep : ∀ a ∈ C, Nat.log 2 (S^[index a] b) < d * a.1.length)
    (hcap : ∀ a ∈ C, d * ((code a.1).length - c) ≤ Nat.log 2 a.2) :
    (∑ a ∈ C, relativeGain a.1 b (index a)) ≤
      (((d : ℝ) / 2 + 2) * (2 : ℝ) ^ c) * (b : ℝ) * Real.exp 27 := by
  have hharm := refined_actual_coded_incidence_budget
    C code hcode hUD d c hd hword hpositive hmatch
    (by intro a ha; rw [htarget a ha]; exact hdeep a ha) hcap
  have hm : 0 ≤ (b : ℝ) * Real.exp 27 := by positivity
  calc
    (∑ a ∈ C, relativeGain a.1 b (index a)) ≤
        ∑ a ∈ C, ((b : ℝ) * Real.exp 27) / (a.2 : ℝ) := by
      apply Finset.sum_le_sum
      intro a ha
      exact relative_gain_le_source_reciprocal b (index a) hb hbodd
        (first_arrival_at_each_index b J hfirst (index a) (hindex a ha))
        a.1 a.2 (hpositive a ha) (hmatch a ha) (htarget a ha)
    _ = ((b : ℝ) * Real.exp 27) * (∑ a ∈ C, 1 / (a.2 : ℝ)) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro a _
      ring
    _ ≤ ((b : ℝ) * Real.exp 27) *
        ((((d : ℝ) / 2 + 2) * (2 : ℝ) ^ c)) :=
      mul_le_mul_of_nonneg_left hharm hm
    _ = _ := by ring


#print axioms PostV7.RefinedCodedDeepGamma.actual_depth_precision
#print axioms PostV7.RefinedCodedDeepGamma.refined_actual_coded_incidence_budget
#print axioms PostV7.RefinedCodedDeepGamma.refined_actual_deep_coded_gamma_budget

end PostV7.RefinedCodedDeepGamma
