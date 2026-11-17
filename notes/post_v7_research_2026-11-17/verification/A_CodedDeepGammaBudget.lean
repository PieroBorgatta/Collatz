import A_ActualCodedCylinderBudget
import CollatzShadowing.FirstArrivalBudget

/-!
Complete finite deep Gamma bound for actual word/source incidences entering
one observed first-arrival segment. The final observed first-arrival guard
includes time zero. Alternative words need not be first arrivals, and no
source-injectivity or different-parent hypothesis is assumed. The shallow
catalogue estimate and construction of the binary encoder remain separate.
-/

namespace PostV7.CodedDeepGammaBudget

open scoped BigOperators
open CollatzShadowing WeightedVisits

noncomputable def wordGain (w : List ℕ) : ℝ :=
  (3 : ℝ) ^ w.length / (2 : ℝ) ^ w.sum

noncomputable def observedGain (b j : ℕ) : ℝ :=
  (3 : ℝ) ^ j / (2 : ℝ) ^ exponentSum b j

noncomputable def relativeGain (w : List ℕ) (b j : ℕ) : ℝ :=
  wordGain w / observedGain b j

/-- An actual alternative homogeneous endpoint is at most its affine endpoint. -/
theorem word_gain_source_le_target (w : List ℕ) (v : ℕ)
    (hmatch : SyracuseWordMatchesFrom w v) :
    wordGain w * (v : ℝ) ≤ (evalSyracuseWord w v : ℝ) := by
  have ha := evalSyracuseWord_mul_pow_sum_eq_affine_of_matches w v hmatch
  have ha' : (3 : ℝ) ^ w.length * v + (syracuseWordConst w : ℝ) =
      (2 : ℝ) ^ w.sum * evalSyracuseWord w v := by exact_mod_cast ha.symm
  have hc : (0 : ℝ) ≤ syracuseWordConst w := Nat.cast_nonneg _
  unfold wordGain
  rw [div_mul_eq_mul_div]
  apply (div_le_iff₀ (by positivity : (0 : ℝ) < (2 : ℝ) ^ w.sum)).mpr
  nlinarith only [ha', hc]

/-- The observed additive inflation is paid by the actual first-arrival
 reciprocal budget. No scalar inflation premise is supplied. -/
theorem observed_endpoint_le_exp27 (b j : ℕ) (hb : 0 < b) (hbodd : Odd b)
    (hfirst : ∀ i < j, S^[i] b ≠ S^[j] b) :
    (S^[j] b : ℝ) ≤ (b : ℝ) * Real.exp 27 * observedGain b j := by
  have hrec := FirstArrivalBudget.first_arrival_reciprocal_sum_lt_eighty_one
    hb hbodd (FirstArrivalBudget.orbit_odd hbodd j) rfl hfirst
  have hinf : WordProductEnvelope.inflation b j ≤ Real.exp 27 := by
    have hh := WordProductEnvelope.inflation_le_exp_of_reciprocal_budget hb hrec.le
    norm_num at hh
    exact hh
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have hscale := (div_le_iff₀ (mul_pos (by positivity : (0 : ℝ) < (3 : ℝ)^j) hb')).mp hinf
  have he : (S^[j] b : ℝ) ≤
      (Real.exp 27 * ((3 : ℝ)^j * b)) / (2 : ℝ)^exponentSum b j := by
    apply (le_div_iff₀ (by positivity : (0 : ℝ) < (2 : ℝ)^exponentSum b j)).mpr
    simpa [WordProductEnvelope.inflation, mul_comm] using hscale
  calc
    (S^[j] b : ℝ) ≤ _ := he
    _ = (b : ℝ) * Real.exp 27 * observedGain b j := by unfold observedGain; ring

/-- Exact actual-word Gamma control at a first observed arrival. -/
theorem relative_gain_le_source_reciprocal
    (b j : ℕ) (hb : 0 < b) (hbodd : Odd b)
    (hfirst : ∀ i < j, S^[i] b ≠ S^[j] b)
    (w : List ℕ) (v : ℕ) (hv : 0 < v)
    (hmatch : SyracuseWordMatchesFrom w v)
    (htarget : evalSyracuseWord w v = S^[j] b) :
    relativeGain w b j ≤ ((b : ℝ) * Real.exp 27) / (v : ℝ) := by
  have hw := word_gain_source_le_target w v hmatch
  rw [htarget] at hw
  have ho := observed_endpoint_le_exp27 b j hb hbodd hfirst
  have hv' : (0 : ℝ) < v := by exact_mod_cast hv
  have hop : 0 < observedGain b j := by unfold observedGain; positivity
  unfold relativeGain
  apply (div_le_div_iff₀ hop hv').mpr
  exact hw.trans ho

/-- A full first-arrival window gives first arrival at every earlier endpoint. -/
theorem first_arrival_at_each_index (b J : ℕ)
    (hfirst : ∀ i < J, S^[i] b ≠ S^[J] b) (j : ℕ) (hj : j ≤ J) :
    ∀ i < j, S^[i] b ≠ S^[j] b := by
  have hinj := FirstArrivalBudget.first_arrival_injective S b (S^[J] b) J rfl hfirst
  intro i hi he
  have hij := hinj i (by omega) j hj he
  omega

/-- Actual endpoints in the full first-arrival window determine their index. -/
theorem target_index_unique (b J : ℕ)
    (hfirst : ∀ i < J, S^[i] b ≠ S^[J] b)
    (w : List ℕ) (v i j : ℕ) (hi : i ≤ J) (hj : j ≤ J)
    (he_i : evalSyracuseWord w v = S^[i] b)
    (he_j : evalSyracuseWord w v = S^[j] b) : i = j := by
  exact FirstArrivalBudget.first_arrival_injective S b (S^[J] b) J rfl hfirst
    i hi j hj (he_i.symm.trans he_j)

/-- Complete deep Gamma budget from actual words, actual observed targets,
 one full paid binary code, and a genuine observed first-arrival window. -/
theorem actual_deep_coded_gamma_budget
    (b J : ℕ) (hb : 0 < b) (hbodd : Odd b)
    (hfirst : ∀ i < J, S^[i] b ≠ S^[J] b)
    (C : Finset (List ℕ × ℕ)) (index : List ℕ × ℕ → ℕ)
    (hindex : ∀ a ∈ C, index a ≤ J)
    (code : List ℕ → List Bool)
    (hcode : ((C.image Prod.fst : Finset (List ℕ)) : Set (List ℕ)).InjOn code)
    (hUD : InformationTheory.UniquelyDecodable
      (((C.image Prod.fst).image code : Finset (List Bool)) : Set (List Bool)))
    (d c : ℕ)
    (hword : ∀ a ∈ C, a.1 ≠ [] ∧ ∀ e ∈ a.1, 0 < e)
    (hpositive : ∀ a ∈ C, 0 < a.2)
    (hmatch : ∀ a ∈ C, SyracuseWordMatchesFrom a.1 a.2)
    (htarget : ∀ a ∈ C, evalSyracuseWord a.1 a.2 = S^[index a] b)
    (hdeep : ∀ a ∈ C, Nat.log 2 (S^[index a] b) < d * a.1.length)
    (hcap : ∀ a ∈ C, (d + 1) * ((code a.1).length - c) ≤ Nat.log 2 a.2) :
    (∑ a ∈ C, relativeGain a.1 b (index a)) ≤
      ((((d + 1 : ℕ) : ℝ) / 2 + 2) * (2 : ℝ) ^ c) * (b : ℝ) * Real.exp 27 := by
  have hharm := PostV7.ActualCodedCylinderBudget.actual_deep_coded_incidence_budget
    C code hcode hUD d c hword hpositive hmatch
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
        (((((d + 1 : ℕ) : ℝ) / 2 + 2) * (2 : ℝ) ^ c)) :=
      mul_le_mul_of_nonneg_left hharm hm
    _ = _ := by ring

#print axioms PostV7.CodedDeepGammaBudget.observed_endpoint_le_exp27
#print axioms PostV7.CodedDeepGammaBudget.relative_gain_le_source_reciprocal
#print axioms PostV7.CodedDeepGammaBudget.first_arrival_at_each_index
#print axioms PostV7.CodedDeepGammaBudget.target_index_unique
#print axioms PostV7.CodedDeepGammaBudget.actual_deep_coded_gamma_budget

end PostV7.CodedDeepGammaBudget
