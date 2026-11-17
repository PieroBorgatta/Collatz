import Mathlib.InformationTheory.Coding.KraftMcMillan
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

/-!
Finite arithmetic bridge for the code-length mass theorem. Binary uniquely
 decodable codewords are actual Mathlib objects. The source-band envelope and
 its application to exact Collatz cylinders/Gamma remain explicit boundaries.
 No asymptotic or infinite sum is assumed.
-/

namespace PostV7.BinaryCodeHarmonicBudget

open scoped BigOperators

noncomputable def dyadic (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n
noncomputable def envelope (p M : ℕ) : ℝ := dyadic (M / p + 2) + dyadic M

lemma dyadic_nonneg (n : ℕ) : 0 ≤ dyadic n := by
  unfold dyadic
  positivity
lemma dyadic_pos (n : ℕ) : 0 < dyadic n := by
  unfold dyadic
  positivity
lemma dyadic_antitone {m n : ℕ} (h : m ≤ n) : dyadic n ≤ dyadic m := by
  exact pow_le_pow_of_le_one (by norm_num) (by norm_num) h
lemma dyadic_add (m n : ℕ) : dyadic (m + n) = dyadic m * dyadic n := by
  exact pow_add _ _ _

lemma finite_geom_bound (R : ℕ) : ∑ r ∈ Finset.range R, dyadic r ≤ 2 := by
  have h : ∑ r ∈ Finset.range R, (1 / 2 : ℝ) ^ r ≤ 1 / (1 - (1 / 2 : ℝ)) := by
    apply (le_div_iff₀ (by norm_num : (0 : ℝ) < 1 - 1 / 2)).mpr
    rw [geom_sum_mul_neg]
    exact sub_le_self _ (pow_nonneg (by norm_num) R)
  norm_num at h
  simpa [dyadic] using h

lemma block_sum (p : ℕ) (f : ℕ → ℝ) (q : ℝ)
    (hf : ∀ r s, f (p * r + s) = q ^ r * f s) (R : ℕ) :
    ∑ j ∈ Finset.range (p * R), f j =
      (∑ s ∈ Finset.range p, f s) * ∑ r ∈ Finset.range R, q ^ r := by
  induction R with
  | zero => simp
  | succ R ih =>
      rw [show p * (R + 1) = p * R + p by ring, Finset.sum_range_add, ih]
      simp_rw [hf]
      rw [← Finset.mul_sum, Finset.sum_range_succ (f := fun r => q ^ r)]
      ring

lemma floor_block_sum (p R : ℕ) (hp : 0 < p) :
    ∑ M ∈ Finset.range (p * R), dyadic (M / p) =
      (p : ℝ) * ∑ r ∈ Finset.range R, dyadic r := by
  have hf (r s : ℕ) : dyadic ((p * r + s) / p) =
      (1 / 2 : ℝ) ^ r * dyadic (s / p) := by
    have he : (p * r + s) / p = r + s / p := by
      rw [Nat.add_comm, Nat.add_mul_div_left _ _ hp, Nat.add_comm]
    rw [he, dyadic_add]
    rfl
  rw [block_sum p (fun M => dyadic (M / p)) (1 / 2) hf R]
  have hb : ∑ s ∈ Finset.range p, dyadic (s / p) = (p : ℝ) := by
    have he : ∀ s ∈ Finset.range p, dyadic (s / p) = 1 := by
      intro s hs
      have : s / p = 0 := Nat.div_eq_of_lt (Finset.mem_range.mp hs)
      simp [this, dyadic]
    simp_rw [Finset.sum_congr rfl he]
    simp
  rw [hb]
  rfl

/-- Exact finite tail estimate, including the AP counting remainder term. -/
theorem envelope_range_tail (p h R : ℕ) (hp : 0 < p) :
    ∑ M ∈ Finset.range (p * R), envelope p (p * h + M) ≤
      ((p : ℝ) / 2 + 2) * dyadic h := by
  have hfloor : ∀ M, dyadic ((p * h + M) / p + 2) =
      dyadic h / 4 * dyadic (M / p) := by
    intro M
    have he : (p * h + M) / p + 2 = h + (M / p + 2) := by
      rw [Nat.add_comm (p * h) M, Nat.add_mul_div_left _ _ hp]
      omega
    rw [he, dyadic_add, dyadic_add]
    norm_num [dyadic]
    ring
  have hfst : ∑ M ∈ Finset.range (p * R), dyadic ((p * h + M) / p + 2) ≤
      (p : ℝ) / 2 * dyadic h := by
    simp_rw [hfloor]
    rw [← Finset.mul_sum, floor_block_sum p R hp]
    have hh := mul_le_mul_of_nonneg_left (finite_geom_bound R)
      (mul_nonneg (div_nonneg (dyadic_nonneg h) (by norm_num : (0 : ℝ) ≤ 4)) (Nat.cast_nonneg p))
    nlinarith
  have hsnd : ∑ M ∈ Finset.range (p * R), dyadic (p * h + M) ≤ 2 * dyadic h := by
    simp_rw [dyadic_add]
    rw [← Finset.mul_sum]
    have hb := mul_le_mul_of_nonneg_left (finite_geom_bound (p * R)) (dyadic_nonneg (p * h))
    have hm : h ≤ p * h := by nlinarith
    have ha := dyadic_antitone hm
    nlinarith
  simp only [envelope, Finset.sum_add_distrib]
  linarith

/-- Any finite set of source bands above the code-imposed threshold. -/
theorem envelope_finite_tail (p h : ℕ) (hp : 0 < p) (T : Finset ℕ)
    (hT : ∀ M ∈ T, p * h ≤ M) :
    ∑ M ∈ T, envelope p M ≤ ((p : ℝ) / 2 + 2) * dyadic h := by
  let R := T.sup id + 1
  have hsub : T ⊆ Finset.Ico (p * h) (p * h + p * R) := by
    intro M hM
    have hu : M ≤ T.sup id := by simpa using (Finset.le_sup (f := id) hM)
    have : R ≤ p * R := by nlinarith
    exact Finset.mem_Ico.mpr ⟨hT M hM, by omega⟩
  have hb : (∑ M ∈ T, envelope p M) ≤
      ∑ M ∈ Finset.Ico (p * h) (p * h + p * R), envelope p M :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub
      (fun M _ _ => add_nonneg (dyadic_nonneg _) (dyadic_nonneg _))
  apply hb.trans
  rw [Finset.sum_Ico_eq_sum_range]
  simpa using envelope_range_tail p h R hp

lemma threshold_weight (L c : ℕ) : dyadic (L - c) ≤ (2 : ℝ) ^ c * dyadic L := by
  by_cases h : c ≤ L
  · apply le_of_eq
    have he : L = c + (L - c) := by omega
    have hid : (2 : ℝ) ^ c * dyadic c = 1 := by
      dsimp [dyadic]
      rw [← mul_pow]
      norm_num
    calc
      dyadic (L - c) = (2 : ℝ) ^ c * (dyadic c * dyadic (L - c)) := by
        rw [← mul_assoc, hid, one_mul]
      _ = (2 : ℝ) ^ c * dyadic L := by rw [← dyadic_add, ← he]
  · have he : L - c = 0 := by omega
    rw [he]
    have hcl : L ≤ c := by omega
    have hpow : (2 : ℝ) ^ L ≤ 2 ^ c := pow_le_pow_right₀ (by norm_num) hcl
    have hm := mul_le_mul_of_nonneg_right hpow (dyadic_nonneg L)
    have hid : (2 : ℝ) ^ L * dyadic L = 1 := by
      dsimp [dyadic]
      rw [← mul_pow]
      norm_num
    rw [hid] at hm
    simpa [dyadic] using hm

/-- Actual Mathlib binary Kraft bound. All advice is paid by c; the finite
 source-band envelope remains an explicit physical interface. -/
theorem binary_code_band_budget (S : Finset (List Bool))
    (hUD : InformationTheory.UniquelyDecodable (S : Set (List Bool)))
    (p c : ℕ) (hp : 0 < p) (bands : List Bool → Finset ℕ)
    (hcap : ∀ w ∈ S, ∀ M ∈ bands w, p * (w.length - c) ≤ M) :
    (∑ w ∈ S, ∑ M ∈ bands w, envelope p M) ≤
      ((p : ℝ) / 2 + 2) * (2 : ℝ) ^ c := by
  have hK : ∑ w ∈ S, dyadic w.length ≤ 1 := by
    simpa [dyadic] using InformationTheory.kraft_mcmillan_inequality hUD
  calc
    _ ≤ ∑ w ∈ S, (((p : ℝ) / 2 + 2) * (2 : ℝ) ^ c) * dyadic w.length := by
      apply Finset.sum_le_sum
      intro w hw
      have ht := envelope_finite_tail p (w.length - c) hp (bands w) (hcap w hw)
      have ht2 := mul_le_mul_of_nonneg_left (threshold_weight w.length c)
        (by positivity : (0 : ℝ) ≤ (p : ℝ) / 2 + 2)
      exact ht.trans (by nlinarith only [ht2])
    _ = (((p : ℝ) / 2 + 2) * (2 : ℝ) ^ c) * ∑ w ∈ S, dyadic w.length := by
      rw [Finset.mul_sum]
    _ ≤ _ := by
      simpa using mul_le_mul_of_nonneg_left hK
        (by positivity : (0 : ℝ) ≤ ((p : ℝ) / 2 + 2) * (2 : ℝ) ^ c)

#print axioms PostV7.BinaryCodeHarmonicBudget.envelope_range_tail
#print axioms PostV7.BinaryCodeHarmonicBudget.envelope_finite_tail
#print axioms PostV7.BinaryCodeHarmonicBudget.binary_code_band_budget

end PostV7.BinaryCodeHarmonicBudget
