/-
An odd record supplies a relative floor for affine block compression.
The bound here needs neither a physical cap nor the reciprocal budget.
-/
import R4Correction
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Finset.Max

namespace CollatzShadowing.R4OddRecords

open ShortcutCoverage PrefixOptimality R4Correction

/-- Only odd departures contribute to the affine correction. -/
def OddFloorAt (floor source ticks : ℕ) : Prop :=
  ∀ i < ticks, (T^[i] source) % 2 = 1 → floor ≤ T^[i] source

abbrev OddFloor (source ticks : ℕ) : Prop :=
  OddFloorAt source source ticks

private theorem correction_succ (u i : ℕ) :
    correction u (i + 1) = correction u i * stepFactor (T^[i] u) := by
  rw [correction_add u i 1]
  simp [correction]

private theorem correction_mono_ticks (u : ℕ) {i d : ℕ} (le : i ≤ d) :
    correction u i ≤ correction u d := by
  calc
    _ ≤ correction u i * correction (T^[i] u) (d - i) :=
      le_mul_of_one_le_right (zero_le_one.trans (one_le_correction u i))
        (one_le_correction (T^[i] u) (d - i))
    _ = _ := by rw [← correction_add, Nat.add_sub_of_le le]

theorem floor_mul_displacement_le {u d z : ℕ} (hz : 0 < z) (floor : OddFloorAt z u d) :
    (z : ℝ) * (correction u d - 1) ≤ (J u d : ℝ) * correction u d / 3 := by
  have hzR : (0 : ℝ) < z := by exact_mod_cast hz
  have prefixBound : ∀ i ≤ d, (z : ℝ) * (correction u i - 1) ≤
      (J u i : ℝ) * correction u d / 3 := by
    intro i hi
    induction i with
    | zero => simp [J, correction]
    | succ i ih =>
        have before : i < d := by omega
        have tail := ih (Nat.le_of_lt before)
        have increment : (z : ℝ) * (correction u (i + 1) - correction u i) ≤
            (((T^[i] u) % 2 : ℕ) : ℝ) * correction u d / 3 := by
          rw [correction_succ]
          by_cases even : (T^[i] u) % 2 = 0
          · simp [stepFactor, even]
          · have odd : (T^[i] u) % 2 = 1 := by omega
            have vBound : (z : ℝ) ≤ (T^[i] u : ℝ) := by exact_mod_cast floor i before odd
            have vPositive : (0 : ℝ) < (T^[i] u : ℝ) := hzR.trans_le vBound
            have oneThird : (z : ℝ) / (3 * (T^[i] u : ℝ)) ≤ 1 / 3 := by
              apply (div_le_div_iff₀ (by positivity) (by norm_num : (0 : ℝ) < 3)).2
              linarith
            have prev := correction_mono_ticks u (Nat.le_of_lt before)
            have prevNonneg : 0 ≤ correction u i := zero_le_one.trans (one_le_correction u i)
            calc
              _ = correction u i * ((z : ℝ) / (3 * (T^[i] u : ℝ))) := by
                simp only [stepFactor, if_neg even]
                ring
              _ ≤ correction u i * (1 / 3) := mul_le_mul_of_nonneg_left oneThird prevNonneg
              _ ≤ correction u d * (1 / 3) := mul_le_mul_of_nonneg_right prev (by norm_num)
              _ = _ := by simp [odd]; ring
        have oddCount : (J u (i + 1) : ℝ) = (J u i : ℝ) + (((T^[i] u) % 2 : ℕ) : ℝ) := by
          simp [J_succ]
        rw [oddCount]
        linarith
  exact prefixBound d le_rfl

/-- A floor at least as large as the odd count bounds the relative
affine rounding error, whether or not the starting value meets the floor. -/
theorem floor_mul_displacement_le_half {u d z : ℕ} (hz : 0 < z)
    (floor : OddFloorAt z u d) (enough : J u d ≤ z) :
    (z : ℝ) * (correction u d - 1) ≤ (J u d : ℝ) / 2 := by
  have loss := floor_mul_displacement_le hz floor
  have hzR : (0 : ℝ) < z := by exact_mod_cast hz
  have enoughR : (J u d : ℝ) ≤ z := by exact_mod_cast enough
  have positive : (0 : ℝ) ≤ correction u d := zero_le_one.trans (one_le_correction u d)
  have scaled : (z : ℝ) * (correction u d - 1) ≤ (z : ℝ) * (correction u d / 3) := by
    calc
      _ ≤ (J u d : ℝ) * correction u d / 3 := loss
      _ ≤ (z : ℝ) * correction u d / 3 :=
        div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right enoughR positive) (by norm_num)
      _ = _ := by ring
  have small : correction u d ≤ 3 / 2 := by
    have h : correction u d - 1 ≤ correction u d / 3 :=
      (mul_le_mul_iff_right₀ hzR).mp scaled
    linarith
  calc
    _ ≤ (J u d : ℝ) * correction u d / 3 := loss
    _ ≤ (J u d : ℝ) * (3 / 2) / 3 :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left small (by positivity)) (by norm_num)
    _ = _ := by ring

theorem displacement_le_half_oddCount {u d : ℕ} (hu : 0 < u)
    (floor : OddFloor u d) (enough : J u d ≤ u) :
    (u : ℝ) * (correction u d - 1) ≤ (J u d : ℝ) / 2 :=
  floor_mul_displacement_le_half hu floor enough

private theorem high_sources_close {u v d j y : ℕ} (hu : 0 < u) (hv : 0 < v)
    (gu : j ≤ u) (ju : J u d = j) (jv : J v d = j)
    (atU : T^[d] u = y) (atV : T^[d] v = y)
    (floorU : OddFloor u d) : v ≤ u + j := by
  have hU := scaled_endpoint hu d
  have hV := scaled_endpoint hv d
  rw [atU, ju] at hU
  rw [atV, jv] at hV
  have endpoint : (u : ℝ) * correction u d = (v : ℝ) * correction v d := by
    apply mul_left_cancel₀ (pow_ne_zero j (by norm_num : (3 : ℝ) ≠ 0))
    simpa [mul_assoc] using hU.symm.trans hV
  have left := displacement_le_half_oddCount hu floorU (ju.symm ▸ gu)
  rw [ju] at left
  have right : (v : ℝ) ≤ (v : ℝ) * correction v d :=
    le_mul_of_one_le_right (by positivity) (one_le_correction v d)
  have h : (v : ℝ) ≤ (u : ℝ) + (j : ℝ) := by
    have nonneg : (0 : ℝ) ≤ j := by positivity
    linarith
  exact_mod_cast h

noncomputable def blockSources (pool : Finset ℕ) (d j y : ℕ) : Finset ℕ := by
  classical
  exact pool.filter (fun u => 0 < u ∧ T^[d] u = y ∧ J u d = j ∧ OddFloor u d)

/-- A block described by its length, odd count and terminal value has at
most `2*j+1` possible starts when its initial value is its odd floor. -/
theorem card_blockSources_le (pool : Finset ℕ) (d j y : ℕ) :
    (blockSources pool d j y).card ≤ 2 * j + 1 := by
  classical
  let s := blockSources pool d j y
  let low := s.filter (fun u => u < j)
  let high := s.filter (fun u => ¬u < j)
  have lowBound : low.card ≤ j := by
    calc
      _ ≤ (Finset.range j).card := by
        apply Finset.card_le_card
        intro u hu
        exact Finset.mem_range.mpr (Finset.mem_filter.mp hu).2
      _ = _ := Finset.card_range j
  have highBound : high.card ≤ j + 1 := by
    by_cases h : high.Nonempty
    · let base := high.min' h
      have baseMem := Finset.min'_mem high h
      have sourceBase := Finset.mem_filter.mp (Finset.mem_filter.mp baseMem).1
      have baseGe : j ≤ base := Nat.le_of_not_gt (Finset.mem_filter.mp baseMem).2
      calc
        _ ≤ (Finset.Icc base (base + j)).card := by
          apply Finset.card_le_card
          intro v hv
          have sourceV := Finset.mem_filter.mp (Finset.mem_filter.mp hv).1
          exact Finset.mem_Icc.mpr ⟨Finset.min'_le high v hv,
            high_sources_close sourceBase.2.1 sourceV.2.1 baseGe
              sourceBase.2.2.2.1 sourceV.2.2.2.1 sourceBase.2.2.1 sourceV.2.2.1
              sourceBase.2.2.2.2⟩
        _ = _ := by rw [Nat.card_Icc]; omega
    · rw [Finset.not_nonempty_iff_eq_empty.mp h]
      simp
  have split : low.card + high.card = s.card :=
    Finset.card_filter_add_card_filter_not (s := s) (fun u => u < j)
  change s.card ≤ _
  omega

end CollatzShadowing.R4OddRecords

#print axioms CollatzShadowing.R4OddRecords.displacement_le_half_oddCount
#print axioms CollatzShadowing.R4OddRecords.floor_mul_displacement_le_half
#print axioms CollatzShadowing.R4OddRecords.card_blockSources_le
