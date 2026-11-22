import Mathlib.RingTheory.ZMod.UnitsCyclic

/-!
The classical primitive-root arithmetic used for the prescribed-prefix
bridge. The lower endpoint of the exponent interval is arbitrary.
-/

namespace PostV7.TernaryPowerLift

private theorem order_two_ternary (n : ℕ) :
    orderOf (2 : ZMod (3 ^ (n + 1))) = 2 * 3 ^ n := by
  let reduce : ZMod (3 ^ (n + 1)) →+* ZMod 3 :=
    ZMod.castHom (dvd_pow_self 3 (Nat.succ_ne_zero n)) _
  have hsmall : orderOf (2 : ZMod 3) = 2 :=
    orderOf_eq_prime (by decide) (by decide)
  have htwo : 2 ∣ orderOf (2 : ZMod (3 ^ (n + 1))) := by
    have h := orderOf_map_dvd reduce.toMonoidHom (2 : ZMod (3 ^ (n + 1)))
    change orderOf (reduce 2) ∣ orderOf (2 : ZMod (3 ^ (n + 1))) at h
    simpa only [map_ofNat, hsmall] using h
  have hfour : orderOf ((2 : ZMod (3 ^ (n + 1))) ^ 2) = 3 ^ n := by
    convert ZMod.orderOf_one_add_prime (p := 3) (by decide) (by decide) n using 1
    norm_num
  rw [orderOf_pow_of_dvd (by decide : 2 ≠ 0) htwo] at hfour
  have hmul := Nat.div_mul_cancel htwo
  rw [hfour, Nat.mul_comm] at hmul
  exact hmul.symm

private theorem power_units_surjective (n : ℕ) :
    let U := (ZMod (3 ^ (n + 1)))ˣ
    let two : U := ZMod.unitOfCoprime 2 ((by decide : Nat.Coprime 2 3).pow_right _)
    Function.Surjective (fun d : Fin (2 * 3 ^ n) => two ^ (d : ℕ)) := by
  dsimp only
  let U := (ZMod (3 ^ (n + 1)))ˣ
  let two : U := ZMod.unitOfCoprime 2 ((by decide : Nat.Coprime 2 3).pow_right _)
  have hord : orderOf two = 2 * 3 ^ n := by
    rw [← orderOf_injective (Units.coeHom _) Units.val_injective two]
    simpa [two, U] using order_two_ternary n
  have hcard : Fintype.card U = 2 * 3 ^ n := by
    unfold U
    rw [ZMod.card_units_eq_totient, Nat.totient_prime_pow_succ (by decide : Nat.Prime 3),
      Nat.mul_comm]
  apply ((Fintype.bijective_iff_injective_and_card
    (fun d : Fin (2 * 3 ^ n) => two ^ d.val)).mpr ⟨?_, by rw [Fintype.card_fin, hcard]⟩).2
  intro a b he
  apply Fin.ext
  exact pow_injOn_Iio_orderOf (x := two) (by exact hord.symm ▸ a.isLt)
    (by exact hord.symm ▸ b.isLt) he

/-- A unit target can be multiplied by a power of two into any unit class
modulo `3^(n+1)`, with a full-period interval for the exponent. -/
theorem pow_mul_modEq_in_interval (n L y a : ℕ) (hy : ¬ 3 ∣ y) (ha : ¬ 3 ∣ a) :
    ∃ e, L ≤ e ∧ e < L + 2 * 3 ^ n ∧ 2 ^ e * y ≡ a [MOD 3 ^ (n + 1)] := by
  let U := (ZMod (3 ^ (n + 1)))ˣ
  let two : U := ZMod.unitOfCoprime 2 ((by decide : Nat.Coprime 2 3).pow_right _)
  let v : U := ZMod.unitOfCoprime y
    (((Nat.Prime.coprime_iff_not_dvd (by decide : Nat.Prime 3)).mpr hy).symm.pow_right _)
  let target : U := ZMod.unitOfCoprime a
    (((Nat.Prime.coprime_iff_not_dvd (by decide : Nat.Prime 3)).mpr ha).symm.pow_right _)
  obtain ⟨r, hr⟩ := power_units_surjective n (target * (two ^ L * v)⁻¹)
  change two ^ r.val = target * (two ^ L * v)⁻¹ at hr
  refine ⟨L + r.val, Nat.le_add_right _ _, Nat.add_lt_add_left r.isLt _, ?_⟩
  apply (ZMod.natCast_eq_natCast_iff _ _ _).mp
  have hunit : two ^ (L + r.val) * v = target := by
    calc
      _ = (two ^ L * two ^ r.val) * v := congrArg (fun t : U => t * v) (pow_add two L r.val)
      _ = two ^ r.val * (two ^ L * v) := by ac_rfl
      _ = target := by rw [hr, mul_assoc, inv_mul_cancel, mul_one]
  simpa [two, v, target, U] using congrArg (fun z : U => (z : ZMod (3 ^ (n + 1)))) hunit

#print axioms pow_mul_modEq_in_interval

end PostV7.TernaryPowerLift
