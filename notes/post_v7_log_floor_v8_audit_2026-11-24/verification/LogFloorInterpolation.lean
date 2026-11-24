import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

namespace CollatzShadowing.LogFloorAudit

/-- The minimum of two positive bounds is at most their weighted geometric mean. -/
theorem min_le_geometric_interpolation {a b θ : ℝ}
    (ha : 0 < a) (hb : 0 < b) (htheta : 0 ≤ θ) (htheta_one : θ ≤ 1) :
    min a b ≤ a ^ θ * b ^ (1 - θ) := by
  have hm : 0 < min a b := lt_min ha hb
  have hsum : θ + (1 - θ) = 1 := by ring
  calc
    min a b = (min a b) ^ (θ + (1 - θ)) := by rw [hsum, Real.rpow_one]
    _ = (min a b) ^ θ * (min a b) ^ (1 - θ) := Real.rpow_add hm _ _
    _ ≤ a ^ θ * b ^ (1 - θ) :=
      mul_le_mul
        (Real.rpow_le_rpow hm.le (min_le_left _ _) htheta)
        (Real.rpow_le_rpow hm.le (min_le_right _ _) (sub_nonneg.mpr htheta_one))
        (Real.rpow_nonneg hm.le _)
        (Real.rpow_nonneg ha.le _)

/-- The tilt pays two competing source-height bounds, for any positive power floor. -/
theorem power_tilted_min_le {u L t σ θ : ℝ}
    (hu : 0 < u) (hL : 0 < L) (ht : 0 < t) (hsigma : 0 < σ)
    (htheta : 0 ≤ θ) (htheta_sigma : θ ≤ σ) :
    min ((u / L) ^ σ) ((1 / t) ^ σ) / u ^ θ ≤
      1 / (L ^ θ * t ^ (σ - θ)) := by
  have ha : 0 < u / L := div_pos hu hL
  have hb : 0 < 1 / t := div_pos one_pos ht
  have hsplit :=
    min_le_geometric_interpolation (Real.rpow_pos_of_pos ha σ)
      (Real.rpow_pos_of_pos hb σ) (div_nonneg htheta hsigma.le)
      ((div_le_one hsigma).2 htheta_sigma)
  have hleft : σ * (θ / σ) = θ := by field_simp
  have hright : σ * (1 - θ / σ) = σ - θ := by
    rw [mul_sub, mul_one, hleft]
  rw [← Real.rpow_mul ha.le, ← Real.rpow_mul hb.le, hleft, hright] at hsplit
  refine (div_le_div_of_nonneg_right hsplit (Real.rpow_nonneg hu.le _)).trans_eq ?_
  rw [Real.div_rpow hu.le hL.le, Real.div_rpow (by norm_num : (0 : ℝ) ≤ 1) ht.le,
    Real.one_rpow]
  field_simp [(Real.rpow_pos_of_pos hu θ).ne', (Real.rpow_pos_of_pos hL θ).ne',
    (Real.rpow_pos_of_pos ht (σ - θ)).ne']

#print axioms min_le_geometric_interpolation
#print axioms power_tilted_min_le

end CollatzShadowing.LogFloorAudit
