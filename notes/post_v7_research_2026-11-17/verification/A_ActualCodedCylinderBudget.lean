import A_BinaryCodeHarmonicBudget
import B_ExactCylinderBand

/-!
A complete finite coded-cylinder harmonic theorem. Actual positive-source
 word matches, their dyadic precision, and full binary codewords appear in
 the final semantic root. No assumed scalar harmonic/Kraft bound occurs.
 The Gamma identity and shallow catalogue bound are not asserted here.
-/

namespace PostV7.ActualCodedCylinderBudget

open scoped BigOperators
open CollatzShadowing
open PostV7.BinaryCodeHarmonicBudget

/-- One actual word, summed over any finite positive source set. -/
theorem actual_word_coded_reciprocal
    (w : List ℕ) (hw : w ≠ []) (hword : ∀ a ∈ w, 0 < a)
    (V : Finset ℕ) (L p c : ℕ) (hp : 0 < p)
    (hpositive : ∀ v ∈ V, 0 < v)
    (hmatch : ∀ v ∈ V, SyracuseWordMatchesFrom w v)
    (hprecision : ∀ v ∈ V, Nat.log 2 v / p + 2 ≤ w.sum + 1)
    (hcap : ∀ v ∈ V, p * (L - c) ≤ Nat.log 2 v) :
    ∑ v ∈ V, (1 / (v : ℝ)) ≤
      ((p : ℝ) / 2 + 2) * (2 : ℝ) ^ c * dyadic L := by
  let T := V.image (Nat.log 2)
  have hmap : ∀ v ∈ V, Nat.log 2 v ∈ T := by
    intro v hv
    exact Finset.mem_image_of_mem _ hv
  have hphysical : (∑ v ∈ V, (1 / (v : ℝ))) ≤ ∑ M ∈ T, envelope p M := by
    rw [← Finset.sum_fiberwise_of_maps_to hmap (fun v : ℕ => 1 / (v : ℝ))]
    apply Finset.sum_le_sum
    intro M hM
    have hprec : M / p + 2 ≤ w.sum + 1 := by
      rcases Finset.mem_image.mp hM with ⟨v, hv, he⟩
      rw [← he]
      exact hprecision v hv
    have hb := PostV7.ExactCylinderBand.actual_word_band_reciprocal
      w hw hword (V.filter (fun v => Nat.log 2 v = M)) M (M / p + 2) hprec
      (by
        intro v hv
        rcases Finset.mem_filter.mp hv with ⟨hv, he⟩
        constructor
        · rw [← he]
          exact Nat.pow_log_le_self 2 (ne_of_gt (hpositive v hv))
        · rw [← he]
          exact Nat.lt_pow_succ_log_self (by decide) v)
      (by
        intro v hv
        exact hmatch v (Finset.mem_filter.mp hv).1)
    simpa [envelope, dyadic, div_pow] using hb
  have hT : ∀ M ∈ T, p * (L - c) ≤ M := by
    intro M hM
    rcases Finset.mem_image.mp hM with ⟨v, hv, he⟩
    rw [← he]
    exact hcap v hv
  have htail := envelope_finite_tail p (L - c) hp T hT
  have hweight := mul_le_mul_of_nonneg_left (threshold_weight L c)
    (by positivity : (0 : ℝ) ≤ (p : ℝ) / 2 + 2)
  exact hphysical.trans (htail.trans (by nlinarith only [hweight]))

/-- Finite actual coded word-source harmonic bound. The code image itself
 is uniquely decodable, and code injectivity prevents free code reuse. -/
theorem actual_coded_word_source_budget
    (W : Finset (List ℕ)) (sources : List ℕ → Finset ℕ)
    (code : List ℕ → List Bool)
    (hcode : (W : Set (List ℕ)).InjOn code)
    (hUD : InformationTheory.UniquelyDecodable ((W.image code : Finset (List Bool)) : Set (List Bool)))
    (p c : ℕ) (hp : 0 < p)
    (hword : ∀ w ∈ W, w ≠ [] ∧ ∀ a ∈ w, 0 < a)
    (hpositive : ∀ w ∈ W, ∀ v ∈ sources w, 0 < v)
    (hmatch : ∀ w ∈ W, ∀ v ∈ sources w, SyracuseWordMatchesFrom w v)
    (hprecision : ∀ w ∈ W, ∀ v ∈ sources w,
      Nat.log 2 v / p + 2 ≤ w.sum + 1)
    (hcap : ∀ w ∈ W, ∀ v ∈ sources w,
      p * ((code w).length - c) ≤ Nat.log 2 v) :
    (∑ w ∈ W, ∑ v ∈ sources w, (1 / (v : ℝ))) ≤
      ((p : ℝ) / 2 + 2) * (2 : ℝ) ^ c := by
  have hK : ∑ w ∈ W, dyadic (code w).length ≤ 1 := by
    have h := InformationTheory.kraft_mcmillan_inequality hUD
    rw [Finset.sum_image hcode] at h
    simpa [dyadic] using h
  calc
    _ ≤ ∑ w ∈ W, (((p : ℝ) / 2 + 2) * (2 : ℝ) ^ c) * dyadic (code w).length := by
      apply Finset.sum_le_sum
      intro w hw
      exact actual_word_coded_reciprocal w (hword w hw).1 (hword w hw).2
        (sources w) (code w).length p c hp (hpositive w hw) (hmatch w hw)
        (hprecision w hw) (hcap w hw)
    _ = (((p : ℝ) / 2 + 2) * (2 : ℝ) ^ c) * ∑ w ∈ W, dyadic (code w).length := by
      rw [Finset.mul_sum]
    _ ≤ _ := by
      simpa using mul_le_mul_of_nonneg_left hK
        (by positivity : (0 : ℝ) ≤ ((p : ℝ) / 2 + 2) * (2 : ℝ) ^ c)

/-- Literal finite catalogue of distinct actual word-source incidences.
 Different words may have the same source, and no first-arrival assumption
 occurs. The explicit code is injective on the catalogue's word projection. -/
theorem actual_coded_incidence_budget
    (C : Finset (List ℕ × ℕ)) (code : List ℕ → List Bool)
    (hcode : ((C.image Prod.fst : Finset (List ℕ)) : Set (List ℕ)).InjOn code)
    (hUD : InformationTheory.UniquelyDecodable
      (((C.image Prod.fst).image code : Finset (List Bool)) : Set (List Bool)))
    (p c : ℕ) (hp : 0 < p)
    (hword : ∀ a ∈ C, a.1 ≠ [] ∧ ∀ e ∈ a.1, 0 < e)
    (hpositive : ∀ a ∈ C, 0 < a.2)
    (hmatch : ∀ a ∈ C, SyracuseWordMatchesFrom a.1 a.2)
    (hprecision : ∀ a ∈ C, Nat.log 2 a.2 / p + 2 ≤ a.1.sum + 1)
    (hcap : ∀ a ∈ C, p * ((code a.1).length - c) ≤ Nat.log 2 a.2) :
    (∑ a ∈ C, (1 / (a.2 : ℝ))) ≤ ((p : ℝ) / 2 + 2) * (2 : ℝ) ^ c := by
  classical
  let W := C.image Prod.fst
  let V : List ℕ → Finset ℕ := fun w => (C.filter (fun a => a.1 = w)).image Prod.snd
  have hV (w : List ℕ) (v : ℕ) : v ∈ V w ↔ (w, v) ∈ C := by
    constructor
    · intro hv
      rcases Finset.mem_image.mp hv with ⟨a, ha, he⟩
      have ha' := Finset.mem_filter.mp ha
      have hae : a = (w, v) := Prod.ext ha'.2 he
      simpa [hae] using ha'.1
    · intro h
      exact Finset.mem_image.mpr ⟨(w, v), Finset.mem_filter.mpr ⟨h, rfl⟩, rfl⟩
  have hfamily := actual_coded_word_source_budget W V code hcode hUD p c hp
    (by
      intro w hw
      rcases Finset.mem_image.mp hw with ⟨a, ha, he⟩
      rw [← he]
      exact hword a ha)
    (by intro w _ v hv; exact hpositive (w, v) ((hV w v).mp hv))
    (by intro w _ v hv; exact hmatch (w, v) ((hV w v).mp hv))
    (by intro w _ v hv; exact hprecision (w, v) ((hV w v).mp hv))
    (by intro w _ v hv; exact hcap (w, v) ((hV w v).mp hv))
  calc
    (∑ a ∈ C, (1 / (a.2 : ℝ))) = ∑ w ∈ W, ∑ v ∈ V w, (1 / (v : ℝ)) := by
      have hmap : ∀ a ∈ C, a.1 ∈ W := fun a ha => Finset.mem_image_of_mem _ ha
      rw [← Finset.sum_fiberwise_of_maps_to hmap (fun a : List ℕ × ℕ => 1 / (a.2 : ℝ))]
      apply Finset.sum_congr rfl
      intro w _
      symm
      exact Finset.sum_image (by
        intro a ha b hb he
        exact Prod.ext ((Finset.mem_filter.mp ha).2.trans
          (Finset.mem_filter.mp hb).2.symm) he)
    _ ≤ _ := hfamily

/-- The source-precision premise is derived internally from actual endpoint
 deepness. This is the complete finite deep coded-cylinder harmonic core. -/
theorem actual_deep_coded_incidence_budget
    (C : Finset (List ℕ × ℕ)) (code : List ℕ → List Bool)
    (hcode : ((C.image Prod.fst : Finset (List ℕ)) : Set (List ℕ)).InjOn code)
    (hUD : InformationTheory.UniquelyDecodable
      (((C.image Prod.fst).image code : Finset (List Bool)) : Set (List Bool)))
    (d c : ℕ)
    (hword : ∀ a ∈ C, a.1 ≠ [] ∧ ∀ e ∈ a.1, 0 < e)
    (hpositive : ∀ a ∈ C, 0 < a.2)
    (hmatch : ∀ a ∈ C, SyracuseWordMatchesFrom a.1 a.2)
    (hdeep : ∀ a ∈ C,
      Nat.log 2 (evalSyracuseWord a.1 a.2) < d * a.1.length)
    (hcap : ∀ a ∈ C, (d + 1) * ((code a.1).length - c) ≤ Nat.log 2 a.2) :
    (∑ a ∈ C, (1 / (a.2 : ℝ))) ≤ (((d + 1 : ℕ) : ℝ) / 2 + 2) * (2 : ℝ) ^ c := by
  apply actual_coded_incidence_budget C code hcode hUD (d + 1) c (by omega)
    hword hpositive hmatch _ hcap
  intro a ha
  exact PostV7.ExactCylinderBand.actual_deep_word_precision a.1 (hword a ha).2
    a.2 d (hpositive a ha) (hmatch a ha) (hdeep a ha)

#print axioms PostV7.ActualCodedCylinderBudget.actual_word_coded_reciprocal
#print axioms PostV7.ActualCodedCylinderBudget.actual_coded_word_source_budget
#print axioms PostV7.ActualCodedCylinderBudget.actual_coded_incidence_budget
#print axioms PostV7.ActualCodedCylinderBudget.actual_deep_coded_incidence_budget

end PostV7.ActualCodedCylinderBudget
