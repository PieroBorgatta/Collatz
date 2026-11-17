import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic.Linarith

/-!
A post-v7 real-sequence core for the valuation-only inverse-weight barrier.
The arithmetic inverse-operator/CRT-to-row bridge remains a paper proof.
This file checks the greatest-lower-bound and least-upper-bound reasoning,
including the exact constant 131/84, from three explicit row inequalities.
-/

namespace PostV7.ValuationWeightCore

/-- Uniformly positive, bounded valuation profiles satisfying the exact
three row consequences must have majorant at least `131/84`.

`η` is the actual infimum, not merely an arbitrary lower bound. The row
premises abstract the true unit-parent arithmetic proved on paper. -/
theorem majorant_ge_131_84
    (F : ℕ → ℝ) (q η : ℝ)
    (hη : 0 < η) (hq : 0 < q)
    (hinf : IsGLB (Set.range F) η)
    (hbdd : BddAbove (Set.range F))
    (hrow0 : ∀ k : ℕ, (34 / 21 : ℝ) * η ≤ q * F (k + 1))
    (hrow1 : ∀ k : ℕ,
      (3 / 2 : ℝ) * F (k + 1) + (5 / 42 : ℝ) * η ≤ q * F (k + 2))
    (hrow2 : ∀ k : ℕ,
      (3 / 4 : ℝ) * F (k + 1) + (5 / 84 : ℝ) * η ≤ q * F 0) :
    (131 / 84 : ℝ) ≤ q := by
  by_cases hlarge : (34 / 21 : ℝ) ≤ q
  · linarith
  have hsmall : q < (34 / 21 : ℝ) := lt_of_not_ge hlarge
  have hfloor (k : ℕ) : η ≤ F k := hinf.1 (Set.mem_range_self k)
  let c : ℝ := ((34 / 21 : ℝ) * η) / q
  have hc : η < c := by
    dsimp [c]
    apply (lt_div_iff₀ hq).2
    nlinarith
  have htail (k : ℕ) : c ≤ F (k + 1) := by
    dsimp [c]
    apply (div_le_iff₀ hq).2
    nlinarith [hrow0 k]
  have hzero : F 0 = η := by
    apply le_antisymm
    · by_contra hnot
      have hz : η < F 0 := lt_of_not_ge hnot
      have hlower : min (F 0) c ∈ lowerBounds (Set.range F) := by
        rintro y ⟨k, rfl⟩
        cases k with
        | zero => exact min_le_left _ _
        | succ k => exact le_trans (min_le_right _ _) (htail k)
      have hmin : min (F 0) c ≤ η := hinf.2 hlower
      have : η < min (F 0) c := lt_min hz hc
      linarith
    · exact hfloor 0
  let T : Set ℝ := Set.range (fun k : ℕ => F (k + 1))
  have hTne : T.Nonempty := ⟨F 1, ⟨0, rfl⟩⟩
  have hTbd : BddAbove T := by
    rcases hbdd with ⟨M, hM⟩
    refine ⟨M, ?_⟩
    rintro y ⟨k, rfl⟩
    exact hM (Set.mem_range_self (k + 1))
  let H : ℝ := sSup T
  have hsup : IsLUB T H := isLUB_csSup hTne hTbd
  have hFH (k : ℕ) : F (k + 1) ≤ H := hsup.1 ⟨k, rfl⟩
  have hHpos : 0 < H := lt_of_lt_of_le hη (le_trans (hfloor 1) (hFH 0))
  have hrec : (3 / 2 : ℝ) * H + (5 / 42 : ℝ) * η ≤ q * H := by
    have hbound : (2 / 3 : ℝ) * (q * H - (5 / 42 : ℝ) * η) ∈ upperBounds T := by
      rintro y ⟨k, rfl⟩
      have hr := hrow1 k
      have hh := mul_le_mul_of_nonneg_left (hFH (k + 1)) hq.le
      norm_num [Nat.add_assoc] at hh
      nlinarith
    have hh := hsup.2 hbound
    nlinarith
  have hret : (3 / 4 : ℝ) * H + (5 / 84 : ℝ) * η ≤ q * η := by
    have hbound : (4 / 3 : ℝ) * (q * η - (5 / 84 : ℝ) * η) ∈ upperBounds T := by
      rintro y ⟨k, rfl⟩
      have hr := hrow2 k
      rw [hzero] at hr
      nlinarith
    have hh := hsup.2 hbound
    nlinarith
  have hqstrong : (3 / 2 : ℝ) < q := by
    by_contra hnot
    have hle : q ≤ (3 / 2 : ℝ) := le_of_not_gt hnot
    have hmul := mul_le_mul_of_nonneg_right hle hHpos.le
    nlinarith
  have hmult := mul_le_mul_of_nonneg_left hret (sub_nonneg.mpr hqstrong.le)
  have hpoly : 0 ≤ (q * (q - (131 / 84 : ℝ))) * η := by
    nlinarith
  by_contra hnot
  have hlt : q < (131 / 84 : ℝ) := lt_of_not_ge hnot
  have hp : q * (q - (131 / 84 : ℝ)) < 0 :=
    mul_neg_of_pos_of_neg hq (sub_neg.mpr hlt)
  have : (q * (q - (131 / 84 : ℝ))) * η < 0 := mul_neg_of_neg_of_pos hp hη
  linarith

/-- A version that constructs the positive infimum from a uniform positive
floor and the bounded sequence. The arithmetic row consequences are still
explicit premises, evaluated at the actual infimum. -/
theorem majorant_ge_131_84_of_uniform_bounds
    (F : ℕ → ℝ) (q a M : ℝ)
    (ha : 0 < a) (hq : 0 < q)
    (hfloor : ∀ k : ℕ, a ≤ F k)
    (hceiling : ∀ k : ℕ, F k ≤ M)
    (hrow0 : ∀ k : ℕ,
      (34 / 21 : ℝ) * sInf (Set.range F) ≤ q * F (k + 1))
    (hrow1 : ∀ k : ℕ,
      (3 / 2 : ℝ) * F (k + 1) + (5 / 42 : ℝ) * sInf (Set.range F) ≤
        q * F (k + 2))
    (hrow2 : ∀ k : ℕ,
      (3 / 4 : ℝ) * F (k + 1) + (5 / 84 : ℝ) * sInf (Set.range F) ≤
        q * F 0) :
    (131 / 84 : ℝ) ≤ q := by
  have hlower : a ∈ lowerBounds (Set.range F) := by
    rintro y ⟨k, rfl⟩
    exact hfloor k
  have hupper : M ∈ upperBounds (Set.range F) := by
    rintro y ⟨k, rfl⟩
    exact hceiling k
  have hglb : IsGLB (Set.range F) (sInf (Set.range F)) :=
    isGLB_csInf (Set.range_nonempty F) ⟨a, hlower⟩
  have hapos : 0 < sInf (Set.range F) := lt_of_lt_of_le ha (hglb.2 hlower)
  exact majorant_ge_131_84 F q (sInf (Set.range F)) hapos hq hglb
    ⟨M, hupper⟩ hrow0 hrow1 hrow2

/-- The three genuine single-edge comparisons bootstrap any strictly
positive valuation profile to uniform positive lower and finite upper
bounds. The exact three row consequences remain explicit premises.
No summability or inverse-operator semantics is hidden in this statement. -/
theorem majorant_ge_131_84_of_positive_profile
    (F : ℕ → ℝ) (q : ℝ)
    (hpositive : ∀ k : ℕ, 0 < F k)
    (hreturn : ∀ k : ℕ, (3 / 4 : ℝ) * F (k + 1) ≤ q * F 0)
    (hone : (3 / 2 : ℝ) * F 0 ≤ q * F 1)
    (hhigh : ∀ k : ℕ, (3 / 32 : ℝ) * F 0 ≤ q * F (k + 2))
    (hrow0 : ∀ k : ℕ,
      (34 / 21 : ℝ) * sInf (Set.range F) ≤ q * F (k + 1))
    (hrow1 : ∀ k : ℕ,
      (3 / 2 : ℝ) * F (k + 1) + (5 / 42 : ℝ) * sInf (Set.range F) ≤
        q * F (k + 2))
    (hrow2 : ∀ k : ℕ,
      (3 / 4 : ℝ) * F (k + 1) + (5 / 84 : ℝ) * sInf (Set.range F) ≤
        q * F 0) :
    (131 / 84 : ℝ) ≤ q := by
  have hF0 := hpositive 0
  have hF1 := hpositive 1
  have hq : 0 < q := by
    have hr := hreturn 0
    by_contra hnot
    have hle : q ≤ 0 := le_of_not_gt hnot
    have hm := mul_nonpos_of_nonpos_of_nonneg hle hF0.le
    norm_num at hr
    nlinarith
  let a : ℝ := min (F 0) ((3 * F 0) / (32 * q))
  let M : ℝ := F 0 + (4 / 3 : ℝ) * q * F 0
  have hden : 0 < 32 * q := by positivity
  have ha : 0 < a := by
    dsimp [a]
    exact lt_min hF0 (div_pos (by positivity) hden)
  have hfloor : ∀ k : ℕ, a ≤ F k := by
    intro k
    cases k with
    | zero => exact min_le_left _ _
    | succ k =>
      apply le_trans (min_le_right (F 0) ((3 * F 0) / (32 * q)))
      apply (div_le_iff₀ hden).2
      cases k with
      | zero => nlinarith [hone]
      | succ k => nlinarith [hhigh k]
  have hceiling : ∀ k : ℕ, F k ≤ M := by
    intro k
    dsimp [M]
    cases k with
    | zero =>
      have hp : 0 ≤ (4 / 3 : ℝ) * q * F 0 := by positivity
      linarith
    | succ k => nlinarith [hreturn k]
  exact majorant_ge_131_84_of_uniform_bounds F q a M ha hq hfloor hceiling
    hrow0 hrow1 hrow2

#print axioms majorant_ge_131_84
#print axioms majorant_ge_131_84_of_uniform_bounds
#print axioms majorant_ge_131_84_of_positive_profile

end PostV7.ValuationWeightCore
