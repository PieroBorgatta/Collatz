import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic.Linarith
import Lean.Elab.Tactic.Omega

/-! Direct comparison for positive integer profiles. A side contribution
decreases the integer profile. A principal edge decreases the real height
by two. The bound can be read from any finite exact coefficient certificate. -/

namespace PostV7.IntegerProfileComparison

theorem integer_profile_ge {State : Type*}
    (count : State → ℝ → ℕ) (bound : State → ℝ → ℝ) (principal : State → State)
    (hpositive : ∀ s z, 0 ≤ z → 0 < count s z)
    (hbase : ∀ s z, 0 ≤ z → z < 2 → bound s z ≤ count s z)
    (hrows : ∀ s z, 2 ≤ z →
      (count (principal s) (z - 2) ≤ count s z ∧
        bound s z ≤ bound (principal s) (z - 2)) ∨
      ∃ next height, 0 ≤ height ∧
        count (principal s) (z - 2) + count next height ≤ count s z ∧
        bound s z ≤ bound (principal s) (z - 2) + bound next height) :
    ∀ s z, 0 ≤ z → bound s z ≤ count s z := by
  have hmain (n : ℕ) : ∀ s z, 0 ≤ z → count s z ≤ n → bound s z ≤ count s z := by
    induction n using Nat.strong_induction_on with
    | _ n lower =>
        have within (limit : ℕ) : ∀ s z, 0 ≤ z → z < (limit : ℝ) + 2 →
            count s z ≤ n → bound s z ≤ count s z := by
          induction limit with
          | zero =>
              intro s z hz ht _
              exact hbase s z hz (by simpa using ht)
          | succ limit previous =>
              intro s z hz ht hcount
              by_cases hsmall : z < 2
              · exact hbase s z hz hsmall
              have hlarge : 2 ≤ z := le_of_not_gt hsmall
              have hnonneg : 0 ≤ z - 2 := sub_nonneg.mpr hlarge
              have hheight : z - 2 < (limit : ℝ) + 2 := by
                rw [Nat.cast_succ] at ht
                linarith only [ht]
              rcases hrows s z hlarge with ⟨hcount', hb⟩ |
                ⟨next, height, hh, hcounts, hb⟩
              · have he := previous (principal s) (z - 2) hnonneg hheight (hcount'.trans hcount)
                exact hb.trans (he.trans (by exact_mod_cast hcount'))
              · have hpos := hpositive (principal s) (z - 2) hnonneg
                have he := previous (principal s) (z - 2) hnonneg hheight (by omega)
                have hs := lower (count next height) (by omega) next height hh le_rfl
                exact hb.trans ((add_le_add he hs).trans (by exact_mod_cast hcounts))
        intro s z hz hcount
        obtain ⟨limit, ht⟩ := exists_nat_gt z
        exact within limit s z hz (by linarith only [ht]) hcount
  intro s z hz
  exact hmain (count s z) s z hz le_rfl

#print axioms integer_profile_ge

end PostV7.IntegerProfileComparison
