import ActualPrefixMass
import FixedTotalNumerator

/-!
A finite gain/energy inequality on one target band and one common odd
depth and shortcut clock. The row is a literal finite sum over prescribed
words in a ternary congruence class. No mixing or density premise is used.
Analytic estimates for full rows and uniform occupation are separate.
-/

namespace PostV7.ShallowBandEnergy

open CollatzShadowing
open PostV7.CodedDeepGammaBudget
open scoped BigOperators

noncomputable def selectedRow (W : Finset (List ℕ)) (k D y : ℕ) : ℝ :=
  ∑ w ∈ W.filter (fun w => syracuseWordConst w ≡ 2 ^ D * y [MOD 3 ^ k]), wordGain w

theorem selectedRow_nonneg (W : Finset (List ℕ)) (k D y : ℕ) :
    0 ≤ selectedRow W k D y := by
  apply Finset.sum_nonneg
  intro w _
  unfold wordGain
  positivity

/-- Group a genuine finite target/source catalogue by the indices of its
actual target band. The gain rows are built from its own word image. -/
theorem actual_band_mass_le_energy
    (C : Finset (ℕ × ℕ)) (b J N k D : ℕ) (w : ℕ × ℕ → List ℕ)
    (hb : 0 < b) (hbodd : Odd b)
    (hfirst : ∀ i < J, S^[i] b ≠ S^[J] b)
    (hindex : ∀ a ∈ C, a.1 ≤ J)
    (hband : ∀ a ∈ C, 2 ^ N ≤ S^[a.1] b ∧ S^[a.1] b < 2 ^ (N + 1))
    (hdepth : ∀ a ∈ C, (w a).length = k)
    (htotal : ∀ a ∈ C, (w a).sum = D)
    (hsource : ∀ a ∈ C, 0 < a.2)
    (hmatch : ∀ a ∈ C, SyracuseWordMatchesFrom (w a) a.2)
    (htarget : ∀ a ∈ C, evalSyracuseWord (w a) a.2 = S^[a.1] b) :
    (∑ a ∈ C, relativeGain (w a) b a.1) ≤
      ((b : ℝ) * Real.exp 27 / (2 : ℝ) ^ N) *
        Real.sqrt (((C.image Prod.fst).card : ℝ) *
          ∑ y ∈ Finset.Ico (2 ^ N) (2 ^ (N + 1)), selectedRow (C.image w) k D y ^ 2) := by
  classical
  let I := C.image Prod.fst
  let W := C.image w
  let row := selectedRow W k D
  let scale := (b : ℝ) * Real.exp 27 / (2 : ℝ) ^ N
  have hscale : 0 ≤ scale := by unfold scale; positivity
  have hmap : ∀ a ∈ C, a.1 ∈ I := fun a ha => Finset.mem_image_of_mem _ ha
  have hIindex (j : ℕ) (hj : j ∈ I) : j ≤ J := by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hj
    exact hindex a ha
  have hIband (j : ℕ) (hj : j ∈ I) : S^[j] b ∈ Finset.Ico (2 ^ N) (2 ^ (N + 1)) := by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hj
    exact Finset.mem_Ico.mpr (hband a ha)
  have hrowSum : (∑ a ∈ C, wordGain (w a)) ≤ ∑ j ∈ I, row (S^[j] b) := by
    rw [← Finset.sum_fiberwise_of_maps_to hmap (fun a : ℕ × ℕ => wordGain (w a))]
    apply Finset.sum_le_sum
    intro j _
    let F := C.filter (fun a => a.1 = j)
    have hInj : Set.InjOn w (↑F : Set (ℕ × ℕ)) := by
      intro a ha c hc hw
      obtain ⟨haC, haJ⟩ := Finset.mem_filter.mp ha
      obtain ⟨hcC, hcJ⟩ := Finset.mem_filter.mp hc
      have haF := evalSyracuseWord_mul_pow_sum_eq_affine_of_matches _ _ (hmatch a haC)
      have hcF := evalSyracuseWord_mul_pow_sum_eq_affine_of_matches _ _ (hmatch c hcC)
      rw [htarget a haC, haJ, hw] at haF
      rw [htarget c hcC, hcJ] at hcF
      have heq : a.2 = c.2 := by
        apply Nat.mul_left_cancel (by positivity : 0 < 3 ^ (w c).length)
        omega
      exact Prod.ext (haJ.trans hcJ.symm) heq
    have hsub : F.image w ⊆ W.filter (fun w => syracuseWordConst w ≡
        2 ^ D * S^[j] b [MOD 3 ^ k]) := by
      intro u hu
      obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨haC, haJ⟩ := Finset.mem_filter.mp ha
      refine Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem _ haC, ?_⟩
      have ht : evalSyracuseWord (w a) a.2 = S^[j] b := by rw [htarget a haC, haJ]
      have hadm := (JointAtomDictionary.admissible_of_exact
        (hsource a haC) (hmatch a haC) ht).1
      have hr := ((JointAtomDictionary.admissible_iff_residue (w a) (S^[j] b)).mp hadm).2
      simpa only [hdepth a haC, htotal a haC] using hr
    change (∑ a ∈ F, wordGain (w a)) ≤ _
    rw [← Finset.sum_image hInj]
    exact Finset.sum_le_sum_of_subset_of_nonneg hsub (by
      intro u _ _
      unfold wordGain
      positivity)
  have henergy :
      (∑ j ∈ I, row (S^[j] b) ^ 2) ≤
        ∑ y ∈ Finset.Ico (2 ^ N) (2 ^ (N + 1)), row y ^ 2 := by
    have hi : Set.InjOn (fun j => S^[j] b) (↑I : Set ℕ) := by
      intro i hi j hj he
      exact FirstArrivalBudget.first_arrival_injective S b (S^[J] b) J rfl hfirst
        i (hIindex i hi) j (hIindex j hj) he
    have himage :
        (∑ y ∈ I.image (fun j => S^[j] b), row y ^ 2) =
          ∑ j ∈ I, row (S^[j] b) ^ 2 := Finset.sum_image hi
    rw [← himage]
    apply Finset.sum_le_sum_of_subset_of_nonneg
    · intro y hy
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hy
      exact hIband j hj
    · intro y _ _
      exact sq_nonneg (row y)
  have hrows :
      (∑ j ∈ I, row (S^[j] b)) ≤ Real.sqrt ((I.card : ℝ) *
        ∑ y ∈ Finset.Ico (2 ^ N) (2 ^ (N + 1)), row y ^ 2) := by
    apply Real.le_sqrt_of_sq_le
    have hcs := Finset.sum_mul_sq_le_sq_mul_sq I (fun _ => (1 : ℝ))
      (fun j => row (S^[j] b))
    have hbound := mul_le_mul_of_nonneg_left henergy (by positivity : 0 ≤ (I.card : ℝ))
    exact (by simpa using hcs : (∑ j ∈ I, row (S^[j] b)) ^ 2 ≤ (I.card : ℝ) *
      ∑ j ∈ I, row (S^[j] b) ^ 2).trans hbound
  have hlocal (a : ℕ × ℕ) (ha : a ∈ C) :
      relativeGain (w a) b a.1 ≤ scale * wordGain (w a) := by
    have hg : 0 < observedGain b a.1 := by unfold observedGain; positivity
    have he := observed_endpoint_le_exp27 b a.1 hb hbodd
      (first_arrival_at_each_index b J hfirst a.1 (hindex a ha))
    have hn : (2 : ℝ) ^ N ≤ (S^[a.1] b : ℝ) := by exact_mod_cast (hband a ha).1
    have hscale' : (1 : ℝ) / observedGain b a.1 ≤ scale := by
      unfold scale
      apply (div_le_div_iff₀ hg (by positivity : 0 < (2 : ℝ) ^ N)).mpr
      simpa using hn.trans he
    have hw : 0 ≤ wordGain (w a) := by unfold wordGain; positivity
    have hm := mul_le_mul_of_nonneg_right hscale' hw
    simpa only [relativeGain, one_div, div_eq_mul_inv, one_mul,
      mul_comm (wordGain (w a))] using hm
  calc
    (∑ a ∈ C, relativeGain (w a) b a.1) ≤ ∑ a ∈ C, scale * wordGain (w a) :=
      Finset.sum_le_sum hlocal
    _ = scale * (∑ a ∈ C, wordGain (w a)) := (Finset.mul_sum ..).symm
    _ ≤ scale * (∑ j ∈ I, row (S^[j] b)) := mul_le_mul_of_nonneg_left hrowSum hscale
    _ ≤ _ := mul_le_mul_of_nonneg_left hrows hscale

#print axioms selectedRow_nonneg
#print axioms actual_band_mass_le_energy

end PostV7.ShallowBandEnergy
