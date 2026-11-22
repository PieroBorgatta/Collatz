import TernaryPowerLift
import CollatzShadowing.JointAtomDictionary
import CollatzShadowing.FiniteHorizonBudget

/-! A prescribed positive exponent word followed by one bridging exponent
gives a positive unit first arrival to any odd unit target. -/

namespace PostV7.ProgrammedArrival

open CollatzShadowing
open PostV7.TernaryPowerLift

private theorem length_le_sum {w : List ℕ} (hw : ∀ a ∈ w, 0 < a) : w.length ≤ w.sum := by
  induction w with
  | nil => simp
  | cons a w ih =>
      have ha := hw a (by simp)
      have hr := ih (fun e he => hw e (by simp [he]))
      simp only [List.length_cons, List.sum_cons]
      omega

private theorem three_le_four_pow (n : ℕ) : 3 ^ n ≤ 2 ^ n * 2 ^ n := by
  rw [← mul_pow]
  exact pow_le_pow_left' (by decide : (3 : ℕ) ≤ 2 * 2) n

private theorem constant_le {w : List ℕ} (hw : ∀ a ∈ w, 0 < a) :
    syracuseWordConst w ≤ 2 ^ w.sum * 2 ^ w.length := by
  induction w with
  | nil => simp [syracuseWordConst]
  | cons a w ih =>
      have ht := ih (fun e he => hw e (by simp [he]))
      have hl : w.length + 1 ≤ a + w.sum := by simpa using length_le_sum hw
      have hlen : w.length ≤ a + w.sum := by omega
      have hq : 3 ^ w.length ≤ 2 ^ (a + w.sum) * 2 ^ w.length :=
        (three_le_four_pow w.length).trans (Nat.mul_le_mul_right _
          (Nat.pow_le_pow_right (by decide) hlen))
      simp only [syracuseWordConst, List.sum_cons, List.length_cons, pow_succ]
      calc
        _ ≤ 2 ^ (a + w.sum) * 2 ^ w.length + 2 ^ a * (2 ^ w.sum * 2 ^ w.length) :=
          Nat.add_le_add hq (Nat.mul_le_mul_left _ ht)
        _ = _ := by rw [pow_add]; ring

private theorem two_power_unit (e : ℕ) : ¬ 3 ∣ (2 : ℕ) ^ e := by
  intro he
  exact (by decide : ¬ (3 : ℕ) ∣ 2) ((by decide : Nat.Prime 3).dvd_of_dvd_pow he)

private theorem double_bound {n : ℕ} (hn : Odd n) (k : ℕ) : S^[k] n ≤ 2 ^ k * n := by
  induction k with
  | zero => simp
  | succ k ih =>
      have hstep := FiniteHorizonBudget.step_shifted_growth (FirstArrivalBudget.orbit_odd hn k)
      simp only [Function.iterate_succ_apply', pow_succ]
      calc
        S (S^[k] n) ≤ 2 * S^[k] n := by omega
        _ ≤ 2 * (2 ^ k * n) := Nat.mul_le_mul_left _ ih
        _ = _ := by ring

/-- The last exponent lies in a specified period and its source is in
class 1 modulo 3. Every earlier odd visit stays above the target. -/
theorem programmed_first_arrival
    (w : List ℕ) (hw : ∀ a ∈ w, 0 < a) (y L : ℕ) (hy : Odd y) (hunit : ¬ 3 ∣ y)
    (hL : w.length + 4 ≤ L) :
    ∃ e v : ℕ, L ≤ e ∧ e < L + 2 * 3 ^ (w.length + 1) ∧ 0 < v ∧ Odd v ∧
      v ≡ 1 [MOD 3] ∧ SyracuseWordMatchesFrom (w ++ [e]) v ∧
      evalSyracuseWord (w ++ [e]) v = y ∧ ∀ i ≤ w.length, y < S^[i] v := by
  let k := w.length
  let d := w.sum
  let B := 3 * syracuseWordConst w + 2 ^ d
  have hypos : 0 < y := by obtain ⟨r, hr⟩ := hy; omega
  have hmulunit : ¬ 3 ∣ 2 ^ d * y := by
    intro hd
    exact ((by decide : Nat.Prime 3).dvd_mul.mp hd).elim (two_power_unit d) hunit
  have hrunit : ¬ 3 ∣ B + 3 ^ (k + 1) := by
    have hd : 3 ∣ 3 * syracuseWordConst w + 3 ^ (k + 1) :=
      dvd_add (dvd_mul_right ..) (dvd_pow_self 3 (Nat.succ_ne_zero k))
    exact fun h => two_power_unit d ((Nat.dvd_add_right hd).mp (by
      simpa only [B, add_assoc, add_comm, add_left_comm] using h))
  obtain ⟨e, heL, heU, hres⟩ := pow_mul_modEq_in_interval (k + 1) L (2 ^ d * y)
    (B + 3 ^ (k + 1)) hmulunit hrunit
  have he : k + 4 ≤ e := hL.trans heL
  have hepos : 0 < e := by omega
  have hp : 16 * 2 ^ k ≤ (2 : ℕ) ^ e := by
    rw [mul_comm 16, ← show (2 : ℕ) ^ 4 = 16 by decide, ← pow_add]
    exact Nat.pow_le_pow_right (by decide) he
  have hpy : 16 * 2 ^ k * y ≤ (2 : ℕ) ^ e * y := Nat.mul_le_mul_right y hp
  have hD : k ≤ d := length_le_sum hw
  have hc : syracuseWordConst w ≤ 2 ^ d * 2 ^ k := constant_le hw
  have hQ : 3 ^ (k + 1) ≤ 3 * (2 ^ d * 2 ^ k) := by
    rw [pow_succ']
    exact Nat.mul_le_mul_left _ ((three_le_four_pow k).trans
      (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hD)))
  have hY : 16 * 2 ^ k ≤ (2 : ℕ) ^ e * y :=
    (by simpa using Nat.mul_le_mul_left (16 * 2 ^ k) (show 1 ≤ y by omega) :
      16 * 2 ^ k ≤ 16 * 2 ^ k * y).trans hpy
  have hbound : B + 3 ^ (k + 1) ≤ (2 : ℕ) ^ e * (2 ^ d * y) := by
    have hdp : (2 : ℕ) ^ d ≤ 2 ^ d * 2 ^ k := by
      simpa using Nat.mul_le_mul_left ((2 : ℕ) ^ d)
        (one_le_pow₀ (by decide : (1 : ℕ) ≤ 2) (n := k))
    have hmax : B + 3 ^ (k + 1) ≤ (16 * 2 ^ k) * 2 ^ d := by
      unfold B
      nlinarith only [hc, hQ, hdp]
    exact hmax.trans (by
      simpa only [mul_assoc, mul_left_comm, mul_comm] using Nat.mul_le_mul_right (2 ^ d) hY)
  obtain ⟨t, ht⟩ := (Nat.modEq_iff_dvd' hbound).mp hres.symm
  let v := 1 + 3 * t
  have hvpos : 0 < v := by unfold v; omega
  have hvr : v ≡ 1 [MOD 3] := by unfold v Nat.ModEq; omega
  have haff : 2 ^ (w ++ [e]).sum * y = 3 ^ (w ++ [e]).length * v +
      syracuseWordConst (w ++ [e]) := by
    have hadd := Nat.sub_add_cancel hbound
    rw [ht] at hadd
    simp only [List.sum_append, List.sum_cons, List.sum_nil, add_zero, pow_add,
      List.length_append, List.length_cons, List.length_nil, zero_add,
      syracuseWordConst_append_singleton]
    change 2 ^ d * 2 ^ e * y = 3 ^ (k + 1) * v + B
    calc
      _ = 2 ^ e * (2 ^ d * y) := by ring
      _ = 3 ^ (k + 1 + 1) * t + (B + 3 ^ (k + 1)) := hadd.symm
      _ = _ := by rw [pow_succ]; unfold v; ring
  have hpos : ∀ a ∈ w ++ [e], 0 < a := by
    intro a ha
    rcases List.mem_append.mp ha with h | h
    · exact hw a h
    · obtain rfl := List.mem_singleton.mp h
      exact hepos
  have ⟨hm, hend⟩ := LastExponentTransport.matches_and_endpoint_of_affine
    (w ++ [e]) v y (by simp) hpos hy haff.symm
  have hvodd := JointAtomDictionary.source_odd_of_matches (by simp : w ++ [e] ≠ []) hpos hm
  refine ⟨e, v, heL, heU, hvpos, hvodd, hvr, hm, hend, ?_⟩
  have hx : 2 ^ e * y = 3 * (S^[k] v) + 1 := by
    have hs := SyracuseWordMatchesFrom_append w [e] v hm
    have hlocal := evalSyracuseWord_mul_pow_sum_eq_affine_of_matches [e] (evalSyracuseWord w v) hs.2
    rw [← evalSyracuseWord_append, hend, evalSyracuseWord_eq_iterate_of_matches w v hs.1] at hlocal
    simpa [k, syracuseWordConst] using hlocal
  have hxlower : 2 ^ k * y < S^[k] v := by
    have hposxy : 0 < (2 : ℕ) ^ k * y := by positivity
    nlinarith only [hpy, hx, hposxy]
  intro i hi
  by_contra! hsmall
  have hclock := double_bound (FirstArrivalBudget.orbit_odd hvodd i) (k - i)
  rw [← Function.iterate_add_apply, Nat.sub_add_cancel hi] at hclock
  have hpow : (2 : ℕ) ^ (k - i) ≤ 2 ^ k := Nat.pow_le_pow_right (by decide) (Nat.sub_le _ _)
  exact (Nat.not_le_of_lt hxlower) (hclock.trans (Nat.mul_le_mul hpow hsmall))

#print axioms programmed_first_arrival

end PostV7.ProgrammedArrival
