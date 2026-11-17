import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic.Linarith

/-!
Standalone refined valuation-profile sequence core. The earlier positive
profile bootstrap and minimum-at-zero normalization are reused on paper.
The true inverse operator, six phase-one parent calculations and CRT/basin
witnesses remain explicit arithmetic bridges, not hidden Lean premises.
-/

namespace PostV7.ValuationWeightRefinedCore

noncomputable def phaseSurplus : ℝ := 195 / 16384

noncomputable def quadraticCoefficient : ℝ := 131 / 84 - phaseSurplus / 2

noncomputable def remainder (a : ℝ) : ℝ := 5 / 84 + phaseSurplus * (a - 1)

/-- Exact scalar elimination from the three strengthened tail-supremum
inequalities. No supremum attainment or convergence of the profile occurs. -/
theorem scalar_quadratic_barrier (a H q : ℝ)
    (ha : 1 ≤ a) (hH : 0 < H)
    (hhigh : (3 / 2 : ℝ) * H + 2 * remainder a ≤ q * H)
    (hreturn : (3 / 4 : ℝ) * H + remainder a ≤ q)
    (hphase : (3 / 8 : ℝ) * H + 3 / 2 + remainder a / 2 ≤ q * a) :
    0 ≤ q ^ 2 - quadraticCoefficient * q - (585 / 32768 : ℝ) := by
  have hc : 0 < phaseSurplus := by norm_num [phaseSurplus]
  have hRmin : (5 / 84 : ℝ) ≤ remainder a := by
    dsimp [remainder]
    nlinarith
  have hRpos : 0 < remainder a := by linarith
  have hqstrong : (3 / 2 : ℝ) < q := by
    by_contra hnot
    have hle : q ≤ (3 / 2 : ℝ) := le_of_not_gt hnot
    have hm := mul_le_mul_of_nonneg_right hle hH.le
    nlinarith
  have hq : 0 < q := by linarith
  let delta : ℝ := q - 3 / 2
  have hd : 0 < delta := by dsimp [delta]; linarith
  have hRupper : remainder a ≤ delta := by
    have hm := mul_le_mul_of_nonneg_left hreturn hd.le
    have hmul : q * remainder a ≤ q * delta := by
      dsimp [delta] at hm ⊢
      nlinarith only [hhigh, hm]
    exact le_of_mul_le_mul_left hmul hq
  have hdc : 0 < delta - phaseSurplus / 2 := by
    have hgap : phaseSurplus / 2 < (5 / 84 : ℝ) := by norm_num [phaseSurplus]
    linarith
  have hcross : (3 / 2 : ℝ) * delta + q * remainder a / 2 ≤ q * delta * a := by
    have hm := mul_le_mul_of_nonneg_left hphase hd.le
    dsimp [delta] at hm ⊢
    nlinarith only [hhigh, hm]
  have hcrossc := mul_le_mul_of_nonneg_left hcross hc.le
  have hRmul := mul_le_mul_of_nonneg_left hRupper (mul_nonneg hq.le hdc.le)
  have hpoly : 0 ≤ delta *
      (q ^ 2 - quadraticCoefficient * q - (585 / 32768 : ℝ)) := by
    dsimp [delta, remainder, quadraticCoefficient, phaseSurplus] at hcrossc hRmul ⊢
    nlinarith only [hcrossc, hRmul]
  by_contra hnot
  have hneg : q ^ 2 - quadraticCoefficient * q - (585 / 32768 : ℝ) < 0 :=
    lt_of_not_ge hnot
  have := mul_neg_of_pos_of_neg hd hneg
  linarith

/-- A normalized bounded positive profile obeying the three true-row
consequences satisfies the exact refined quadratic. All row consequences
are explicit premises; the arithmetic inverse operator is not formalized. -/
theorem profile_quadratic_barrier (F : ℕ → ℝ) (q : ℝ)
    (hfloor : ∀ k : ℕ, 1 ≤ F k)
    (hbdd : BddAbove (Set.range F))
    (hhigh : ∀ k : ℕ,
      (3 / 2 : ℝ) * F (k + 2) + 2 * remainder (F 1) ≤ q * F (k + 3))
    (hreturn : ∀ k : ℕ, (3 / 4 : ℝ) * F (k + 2) + remainder (F 1) ≤ q)
    (hphase : ∀ k : ℕ,
      (3 / 8 : ℝ) * F (k + 2) + 3 / 2 + remainder (F 1) / 2 ≤ q * F 1) :
    0 ≤ q ^ 2 - quadraticCoefficient * q - (585 / 32768 : ℝ) := by
  have hRmin : (5 / 84 : ℝ) ≤ remainder (F 1) := by
    have hf := hfloor 1
    dsimp [remainder, phaseSurplus]
    linarith
  have hq : 0 < q := by
    have hf := hfloor 2
    have hr := hreturn 0
    norm_num at hr
    linarith
  let T : Set ℝ := Set.range (fun k : ℕ => F (k + 2))
  have hTne : T.Nonempty := ⟨F 2, ⟨0, rfl⟩⟩
  have hTbd : BddAbove T := by
    rcases hbdd with ⟨M, hM⟩
    refine ⟨M, ?_⟩
    rintro y ⟨k, rfl⟩
    exact hM (Set.mem_range_self (k + 2))
  let H : ℝ := sSup T
  have hsup : IsLUB T H := isLUB_csSup hTne hTbd
  have hFH (k : ℕ) : F (k + 2) ≤ H := hsup.1 ⟨k, rfl⟩
  have hHpos : 0 < H := lt_of_lt_of_le (by norm_num : (0 : ℝ) < 1)
    (le_trans (hfloor 2) (hFH 0))
  have hhighSup : (3 / 2 : ℝ) * H + 2 * remainder (F 1) ≤ q * H := by
    have hb : (2 / 3 : ℝ) * (q * H - 2 * remainder (F 1)) ∈ upperBounds T := by
      rintro y ⟨k, rfl⟩
      have hr := hhigh k
      have hm := mul_le_mul_of_nonneg_left (hFH (k + 1)) hq.le
      norm_num [Nat.add_assoc] at hm
      nlinarith only [hr, hm]
    have hh := hsup.2 hb
    nlinarith only [hh]
  have hreturnSup : (3 / 4 : ℝ) * H + remainder (F 1) ≤ q := by
    have hb : (4 / 3 : ℝ) * (q - remainder (F 1)) ∈ upperBounds T := by
      rintro y ⟨k, rfl⟩
      nlinarith only [hreturn k]
    have hh := hsup.2 hb
    nlinarith only [hh]
  have hphaseSup : (3 / 8 : ℝ) * H + 3 / 2 + remainder (F 1) / 2 ≤ q * F 1 := by
    have hb : (8 / 3 : ℝ) * (q * F 1 - 3 / 2 - remainder (F 1) / 2) ∈ upperBounds T := by
      rintro y ⟨k, rfl⟩
      nlinarith only [hphase k]
    have hh := hsup.2 hb
    nlinarith only [hh]
  exact scalar_quadratic_barrier (F 1) H q (hfloor 1) hHpos
    hhighSup hreturnSup hphaseSup

/-- A completely rational strict lower bound, avoiding any decimal or
square-root formalization. -/
theorem profile_rational_lower (F : ℕ → ℝ) (q : ℝ)
    (hfloor : ∀ k : ℕ, 1 ≤ F k)
    (hbdd : BddAbove (Set.range F))
    (hhigh : ∀ k : ℕ,
      (3 / 2 : ℝ) * F (k + 2) + 2 * remainder (F 1) ≤ q * F (k + 3))
    (hreturn : ∀ k : ℕ, (3 / 4 : ℝ) * F (k + 2) + remainder (F 1) ≤ q)
    (hphase : ∀ k : ℕ,
      (3 / 8 : ℝ) * F (k + 2) + 3 / 2 + remainder (F 1) / 2 ≤ q * F 1) :
    (78249 / 50000 : ℝ) < q := by
  have hpoly := profile_quadratic_barrier F q hfloor hbdd hhigh hreturn hphase
  have hRmin : (5 / 84 : ℝ) ≤ remainder (F 1) := by
    have hf := hfloor 1
    dsimp [remainder, phaseSurplus]
    linarith
  have hq : 0 < q := by
    have hf := hfloor 2
    have hr := hreturn 0
    norm_num at hr
    linarith
  by_contra hnot
  have hle : q ≤ (78249 / 50000 : ℝ) := le_of_not_gt hnot
  have hm1 := mul_nonneg (sub_nonneg.mpr hle) hq.le
  have hcoef : 0 ≤ (78249 / 50000 : ℝ) - quadraticCoefficient := by
    norm_num [quadraticCoefficient, phaseSurplus]
  have hm2 := mul_nonneg (sub_nonneg.mpr hle) hcoef
  have hval : (78249 / 50000 : ℝ) ^ 2 - quadraticCoefficient *
      (78249 / 50000 : ℝ) - (585 / 32768 : ℝ) < 0 := by
    norm_num [quadraticCoefficient, phaseSurplus]
  nlinarith only [hpoly, hm1, hm2, hval]

#print axioms scalar_quadratic_barrier
#print axioms profile_quadratic_barrier
#print axioms profile_rational_lower

end PostV7.ValuationWeightRefinedCore
