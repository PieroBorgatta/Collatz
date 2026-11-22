import SourceParityBands
import A_RefinedCodedDeepGamma
import B_FirstArrivalMultiplicity

/-!
Actual finite off-spine source-prefix mass. The selected incidences are
literal target-index / source pairs and the words are exact first arrivals.
The band masks are one common family, independent of each selected target.
-/

namespace PostV7.ActualPrefixMass

open CollatzShadowing WeightedVisits
open PostV7.SourceParityBands PostV7.CodedDeepGammaBudget
open PostV7.FirstArrivalMultiplicity
open scoped BigOperators

/-- A finite catalogue of physical source/index pairs contributes at most
two indices for each source under the actual off-first-arrival guards. -/
theorem source_fiber_card_le_two
    (C : Finset (ℕ × ℕ)) (b J : ℕ) (w : ℕ × ℕ → List ℕ)
    (hfirst : ∀ i < J, S^[i] b ≠ S^[J] b)
    (hindex : ∀ a ∈ C, a.1 ≤ J)
    (harrival : ∀ a ∈ C, OffFirstArrival S b a.2 a.1 (w a).length)
    (v : ℕ) :
    (C.filter (fun a => a.2 = v)).card ≤ 2 := by
  classical
  let F := C.filter (fun a => a.2 = v)
  let I := F.image Prod.fst
  have hInj : Set.InjOn Prod.fst (↑F : Set (ℕ × ℕ)) := by
    intro a ha c hc he
    have ha' : a.2 = v := (Finset.mem_filter.mp ha).2
    have hc' : c.2 = v := (Finset.mem_filter.mp hc).2
    exact Prod.ext he (ha'.trans hc'.symm)
  have hI : ∀ j ∈ I, j ≤ J ∧ OffFirstArrival S b v j (w (j, v)).length := by
    intro j hj
    obtain ⟨a, ha, hfst⟩ := Finset.mem_image.mp hj
    have ⟨haC, hsnd⟩ := Finset.mem_filter.mp ha
    have he : a = (j, v) := Prod.ext hfst hsnd
    subst a
    exact ⟨hindex _ haC, harrival _ haC⟩
  have hp := card_off_first_arrivals_le_two S b v J I
    (fun j => (w (j, v)).length)
    (FirstArrivalBudget.first_arrival_injective S b (S^[J] b) J rfl hfirst) hI
  have hcard : I.card = F.card := Finset.card_image_of_injOn hInj
  rw [hcard] at hp
  exact hp

/-- Reciprocal mass of the physical sources over a finite list of bands. -/
theorem masked_reciprocal_le
    (V : Finset ℕ) (L : ℕ → ℕ) (P : (M : ℕ) → Finset (Fin (L M) → Bool))
    (hL : ∀ M, L M ≤ M)
    (hv : ∀ v ∈ V, 0 < v)
    (hprefix : ∀ v ∈ V, parityPrefix v (L (Nat.log 2 v)) ∈ P (Nat.log 2 v)) :
    (∑ v ∈ V, 1 / (v : ℝ)) ≤
      ∑ M ∈ V.image (Nat.log 2), ((P M).card : ℝ) / (2 : ℝ) ^ (L M) := by
  let B := V.image (Nat.log 2)
  have hmap : ∀ v ∈ V, Nat.log 2 v ∈ B := fun v hv' => Finset.mem_image_of_mem _ hv'
  rw [← Finset.sum_fiberwise_of_maps_to hmap (fun v : ℕ => 1 / (v : ℝ))]
  apply Finset.sum_le_sum
  intro M _
  apply sourceBand_reciprocal_le _ M (L M) (hL M) (P M)
  · intro v hmem
    obtain ⟨hmemV, hlog⟩ := Finset.mem_filter.mp hmem
    rw [← hlog]
    exact ⟨Nat.pow_log_le_self 2 (ne_of_gt (hv v hmemV)),
      Nat.lt_pow_succ_log_self (by decide) _⟩
  · intro v hmem
    obtain ⟨hmemV, hlog⟩ := Finset.mem_filter.mp hmem
    subst M
    exact hprefix v hmemV

/-- A finite guarded catalogue paid by the fair measures of its actual
source masks. No restriction on prefix comparability of inverse words is
needed for this upper bound. -/
theorem actual_off_arrival_prefix_mass
    (C : Finset (ℕ × ℕ)) (b J : ℕ) (w : ℕ × ℕ → List ℕ)
    (hb : 0 < b) (hbodd : Odd b)
    (hfirst : ∀ i < J, S^[i] b ≠ S^[J] b)
    (hindex : ∀ a ∈ C, a.1 ≤ J)
    (hsource : ∀ a ∈ C, 0 < a.2)
    (hmatch : ∀ a ∈ C, SyracuseWordMatchesFrom (w a) a.2)
    (harrival : ∀ a ∈ C, OffFirstArrival S b a.2 a.1 (w a).length)
    (L : ℕ → ℕ) (P : (M : ℕ) → Finset (Fin (L M) → Bool))
    (hL : ∀ M, L M ≤ M)
    (hprefix : ∀ a ∈ C, parityPrefix a.2 (L (Nat.log 2 a.2)) ∈ P (Nat.log 2 a.2)) :
    (∑ a ∈ C, relativeGain (w a) b a.1) ≤
      2 * (b : ℝ) * Real.exp 27 *
        (∑ M ∈ (C.image Prod.snd).image (Nat.log 2),
          ((P M).card : ℝ) / (2 : ℝ) ^ (L M)) := by
  classical
  let V := C.image Prod.snd
  have hmap : ∀ a ∈ C, a.2 ∈ V := fun a ha => Finset.mem_image_of_mem _ ha
  have hv : ∀ v ∈ V, 0 < v := by
    intro v hv'
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hv'
    exact hsource a ha
  have hVprefix : ∀ v ∈ V, parityPrefix v (L (Nat.log 2 v)) ∈ P (Nat.log 2 v) := by
    intro v hv'
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hv'
    exact hprefix a ha
  have hcount := masked_reciprocal_le V L P hL hv hVprefix
  have hsourceSum :
      (∑ a ∈ C, (1 / (a.2 : ℝ))) ≤ 2 * ∑ v ∈ V, (1 / (v : ℝ)) := by
    rw [← Finset.sum_fiberwise_of_maps_to hmap (fun a : ℕ × ℕ => 1 / (a.2 : ℝ)),
      Finset.mul_sum]
    apply Finset.sum_le_sum
    intro v _
    calc
      _ = (((C.filter (fun a => a.2 = v)).card : ℝ) * (1 / (v : ℝ))) := by
        trans ∑ _a ∈ C.filter (fun a => a.2 = v), (1 / (v : ℝ))
        · apply Finset.sum_congr rfl
          intro a ha
          rw [(Finset.mem_filter.mp ha).2]
        · simp
      _ ≤ 2 * (1 / (v : ℝ)) := by
        apply mul_le_mul_of_nonneg_right _ (by positivity)
        exact_mod_cast source_fiber_card_le_two C b J w hfirst hindex harrival v
  have hfactor : 0 ≤ (b : ℝ) * Real.exp 27 := by positivity
  calc
    (∑ a ∈ C, relativeGain (w a) b a.1) ≤
        ∑ a ∈ C, ((b : ℝ) * Real.exp 27) / (a.2 : ℝ) := by
      apply Finset.sum_le_sum
      intro a ha
      have ht : evalSyracuseWord (w a) a.2 = S^[a.1] b :=
        (evalSyracuseWord_eq_iterate_of_matches _ _ (hmatch a ha)).trans (harrival a ha).arrival
      exact relative_gain_le_source_reciprocal b a.1 hb hbodd
        (first_arrival_at_each_index b J hfirst a.1 (hindex a ha))
        (w a) a.2 (hsource a ha) (hmatch a ha) ht
    _ = ((b : ℝ) * Real.exp 27) * (∑ a ∈ C, 1 / (a.2 : ℝ)) := by
      simp only [Finset.mul_sum, div_eq_mul_inv, one_mul]
    _ ≤ ((b : ℝ) * Real.exp 27) * (2 * ∑ v ∈ V, 1 / (v : ℝ)) :=
      mul_le_mul_of_nonneg_left hsourceSum hfactor
    _ ≤ ((b : ℝ) * Real.exp 27) *
        (2 * ∑ M ∈ V.image (Nat.log 2), ((P M).card : ℝ) / (2 : ℝ) ^ (L M)) :=
      mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left hcount (by norm_num : (0 : ℝ) ≤ 2)) hfactor
    _ = _ := by ring

#print axioms source_fiber_card_le_two
#print axioms masked_reciprocal_le
#print axioms actual_off_arrival_prefix_mass

end PostV7.ActualPrefixMass
