import CollatzShadowing.CycleRotation
import CollatzShadowing.WordSurgery
import CollatzShadowing.ExactCylinders
import CollatzShadowing.FirstArrivalBudget

/-!
Standalone post-v7 periodic-piece clock. Unlike PrecisionTax, no expansive
slope is assumed. Actual repeated words supply the affine identity; an
actual first arrival excludes the zero-residual positive cycle.
The structured-description counting and mass theorem remain paper proofs.
-/

namespace PostV7.PeriodicPieceClock

open CollatzShadowing

private def P (w : PhantomWord) : ℤ := (3 : ℤ) ^ w.length
private def Q (w : PhantomWord) : ℤ := (2 : ℤ) ^ w.A
private def C (w : PhantomWord) : ℤ := syracuseWordConst w.vals

def denominator (w : PhantomWord) : ℤ := Q w - P w

def residual (w : PhantomWord) (x : ℕ) : ℤ := denominator w * (x : ℤ) - C w

/-- The repeated-word constant obeys the geometric identity without division
and without assuming a positive or negative signed denominator. -/
theorem repeat_constant_identity (w : PhantomWord) (t : ℕ) :
    denominator w * (syracuseWordConst (repeatPhantomWord w t) : ℤ) =
      C w * (Q w ^ t - P w ^ t) := by
  induction t with
  | zero => simp [repeatPhantomWord, syracuseWordConst]
  | succ t ih =>
    have hp : (3 : ℤ) ^ (repeatPhantomWord w t).length = P w ^ t := by
      rw [repeatPhantomWord_length]
      simp only [P, ← pow_mul, Nat.mul_comm]
    have hrec : (syracuseWordConst (repeatPhantomWord w (t + 1)) : ℤ) =
        P w ^ t * C w + Q w *
          (syracuseWordConst (repeatPhantomWord w t) : ℤ) := by
      rw [repeatPhantomWord, WordSurgery.constant_append]
      push_cast
      rw [hp]
      rfl
    rw [hrec]
    calc
      denominator w * (P w ^ t * C w + Q w *
          (syracuseWordConst (repeatPhantomWord w t) : ℤ)) =
          P w ^ t * denominator w * C w + Q w *
            (denominator w * (syracuseWordConst (repeatPhantomWord w t) : ℤ)) := by ring
      _ = P w ^ t * denominator w * C w + Q w *
            (C w * (Q w ^ t - P w ^ t)) := by rw [ih]
      _ = C w * (Q w ^ (t + 1) - P w ^ (t + 1)) := by
        simp only [denominator, pow_succ]
        ring

/-- A matched repeated word has the signed scaled residual identity. -/
theorem repeat_scaled_identity (w : PhantomWord) (t x : ℕ)
    (hm : SyracuseWordMatchesFrom (repeatPhantomWord w t) x) :
    Q w ^ t * residual w (evalSyracuseWord (repeatPhantomWord w t) x) =
      P w ^ t * residual w x := by
  have hn := evalSyracuseWord_mul_pow_sum_eq_affine_of_matches
    (repeatPhantomWord w t) x hm
  have hz : (2 : ℤ) ^ (repeatPhantomWord w t).sum *
        (evalSyracuseWord (repeatPhantomWord w t) x : ℤ) =
      (3 : ℤ) ^ (repeatPhantomWord w t).length * (x : ℤ) +
        (syracuseWordConst (repeatPhantomWord w t) : ℤ) := by exact_mod_cast hn
  have hpow2 : (2 : ℤ) ^ (t * w.A) = Q w ^ t := by
    simp only [Q, ← pow_mul, Nat.mul_comm]
  have hpow3 : (3 : ℤ) ^ (t * w.length) = P w ^ t := by
    simp only [P, ← pow_mul, Nat.mul_comm]
  rw [repeatPhantomWord_sum, repeatPhantomWord_length, hpow2, hpow3] at hz
  have hc := repeat_constant_identity w t
  unfold residual
  linear_combination denominator w * hz + hc

/-- All consumed binary precision divides the signed source residual. -/
theorem repeat_residual_dvd (w : PhantomWord) (t x : ℕ)
    (hm : SyracuseWordMatchesFrom (repeatPhantomWord w t) x) :
    (2 : ℤ) ^ (w.A * t) ∣ residual w x := by
  have hid := repeat_scaled_identity w t x hm
  have hc0 : IsCoprime (Q w) (P w) := by
    exact (show IsCoprime (2 : ℤ) 3 by
      norm_num [Int.isCoprime_iff_gcd_eq_one]).pow
  have hc : IsCoprime (Q w ^ t) (P w ^ t) := hc0.pow
  have hd : Q w ^ t ∣ residual w x :=
    hc.dvd_of_dvd_mul_left ⟨residual w (evalSyracuseWord (repeatPhantomWord w t) x), hid.symm⟩
  simpa only [Q, ← pow_mul] using hd

/-- Zero signed residual is precisely a closed actual block in the direction
needed here. It is excluded by a no-return or first-arrival guard. -/
theorem residual_ne_zero_of_not_return (w : PhantomWord) (x : ℕ)
    (hm : SyracuseWordMatchesFrom w.vals x)
    (hno : evalSyracuseWord w.vals x ≠ x) : residual w x ≠ 0 := by
  intro hz
  have hn := evalSyracuseWord_mul_pow_sum_eq_affine_of_matches w.vals x hm
  have ha : Q w * (evalSyracuseWord w.vals x : ℤ) = P w * (x : ℤ) + C w := by
    change (2 : ℤ) ^ w.vals.sum * (evalSyracuseWord w.vals x : ℤ) =
      (3 : ℤ) ^ w.vals.length * (x : ℤ) + (syracuseWordConst w.vals : ℤ)
    exact_mod_cast hn
  have hQ : Q w ≠ 0 := by dsimp [Q]; positivity
  have heq : Q w * ((evalSyracuseWord w.vals x : ℤ) - (x : ℤ)) = 0 := by
    dsimp [residual, denominator] at hz
    nlinarith [ha]
  have he : (evalSyracuseWord w.vals x : ℤ) = (x : ℤ) := by
    have h := (mul_eq_zero.mp heq).resolve_left hQ
    linarith
  exact hno (by exact_mod_cast he)

/-- A nonzero integer divisible by `2^(A*t)` is at least that large in
absolute value. The right inequality exposes an explicit source-height cost. -/
theorem residual_clock_bound (w : PhantomWord) (t x : ℕ)
    (hm : SyracuseWordMatchesFrom (repeatPhantomWord w t) x)
    (hne : residual w x ≠ 0) :
    2 ^ (w.A * t) ≤ (residual w x).natAbs ∧
      (residual w x).natAbs ≤
        (denominator w).natAbs * x + syracuseWordConst w.vals ∧
      (residual w x).natAbs ≤
        ((denominator w).natAbs + syracuseWordConst w.vals) * (x + 1) := by
  have hd := repeat_residual_dvd w t x hm
  have hlow := Int.natAbs_le_of_dvd_ne_zero hd hne
  have hfirst : 2 ^ (w.A * t) ≤ (residual w x).natAbs := by
    simpa using hlow
  have hupper : (residual w x).natAbs ≤
      (denominator w).natAbs * x + syracuseWordConst w.vals := by
    simpa [residual, C, Int.natAbs_mul] using
      (Int.natAbs_sub_le (denominator w * (x : ℤ)) (C w))
  refine ⟨hfirst, hupper, hupper.trans ?_⟩
  calc
    (denominator w).natAbs * x + syracuseWordConst w.vals ≤
        (denominator w).natAbs * x + syracuseWordConst w.vals +
          ((denominator w).natAbs + syracuseWordConst w.vals * x) := by omega
    _ = ((denominator w).natAbs + syracuseWordConst w.vals) * (x + 1) := by ring

/-- First arrival, including time zero, forbids a zero residual even for a
contracting dictionary block that could close a genuine positive cycle. -/
theorem residual_ne_zero_of_first_arrival (w : PhantomWord) (t x : ℕ)
    (ht : 0 < t)
    (hm : SyracuseWordMatchesFrom (repeatPhantomWord w t) x)
    (hfirst : ∀ i < (repeatPhantomWord w t).length,
      S^[i] x ≠ evalSyracuseWord (repeatPhantomWord w t) x) :
    residual w x ≠ 0 := by
  have hmfirst : SyracuseWordMatchesFrom w.vals x := by
    cases t with
    | zero => omega
    | succ t =>
      have hm' : SyracuseWordMatchesFrom (w.vals ++ repeatPhantomWord w t) x := by
        simpa only [repeatPhantomWord] using hm
      exact (SyracuseWordMatchesFrom_append w.vals (repeatPhantomWord w t) x hm').1
  apply residual_ne_zero_of_not_return w x hmfirst
  intro hcycle
  have harr := evalSyracuseWord_eq_iterate_of_matches (repeatPhantomWord w t) x hm
  have hinj := FirstArrivalBudget.first_arrival_injective S x
    (evalSyracuseWord (repeatPhantomWord w t) x)
    (repeatPhantomWord w t).length harr.symm hfirst
  have hlen : w.length ≤ (repeatPhantomWord w t).length := by
    rw [repeatPhantomWord_length]
    have hmul := Nat.mul_le_mul_right w.length (show 1 ≤ t by omega)
    simpa using hmul
  have hwiter : S^[w.length] x = x := by
    have he := evalSyracuseWord_eq_iterate_of_matches w.vals x hmfirst
    rw [hcycle] at he
    exact he.symm
  have hh := hinj 0 (by omega) w.length hlen (by simpa using hwiter.symm)
  have hpos := w.length_pos
  omega

/-- Semantic periodic-piece clock for an actual first-arrival word. No
expansive-gain, conjectural convergence or external density premise occurs. -/
theorem periodic_piece_clock_of_first_arrival (w : PhantomWord) (t x : ℕ)
    (ht : 0 < t)
    (hm : SyracuseWordMatchesFrom (repeatPhantomWord w t) x)
    (hfirst : ∀ i < (repeatPhantomWord w t).length,
      S^[i] x ≠ evalSyracuseWord (repeatPhantomWord w t) x) :
    2 ^ (w.A * t) ≤
      ((denominator w).natAbs + syracuseWordConst w.vals) * (x + 1) := by
  have h := residual_clock_bound w t x hm
    (residual_ne_zero_of_first_arrival w t x ht hm hfirst)
  exact h.1.trans h.2.2

/-- A piece inside a complete first-arrival trajectory has the same clock.
The window can end before the global target; its actual repetitions and
fit inside the globally injective prefix are explicit semantic premises. -/
theorem periodic_piece_clock_before_first_arrival
    (w : PhantomWord) (t b j L n : ℕ)
    (ht : 0 < t)
    (hm : SyracuseWordMatchesFrom (repeatPhantomWord w t) (S^[j] b))
    (harrival : S^[L] b = n)
    (hfirst : ∀ i < L, S^[i] b ≠ n)
    (hwindow : j + (repeatPhantomWord w t).length ≤ L) :
    2 ^ (w.A * t) ≤
      ((denominator w).natAbs + syracuseWordConst w.vals) * (S^[j] b + 1) := by
  have hmfirst : SyracuseWordMatchesFrom w.vals (S^[j] b) := by
    cases t with
    | zero => omega
    | succ t =>
      have hm' : SyracuseWordMatchesFrom (w.vals ++ repeatPhantomWord w t) (S^[j] b) := by
        simpa only [repeatPhantomWord] using hm
      exact (SyracuseWordMatchesFrom_append w.vals (repeatPhantomWord w t) (S^[j] b) hm').1
  have hnonzero : residual w (S^[j] b) ≠ 0 := by
    apply residual_ne_zero_of_not_return w (S^[j] b) hmfirst
    intro hcycle
    have he := evalSyracuseWord_eq_iterate_of_matches w.vals (S^[j] b) hmfirst
    rw [hcycle] at he
    have hshift : S^[j + w.length] b = S^[j] b := by
      rw [Nat.add_comm j w.length, Function.iterate_add_apply]
      exact he.symm
    have hlen : w.length ≤ (repeatPhantomWord w t).length := by
      rw [repeatPhantomWord_length]
      have hmul := Nat.mul_le_mul_right w.length (show 1 ≤ t by omega)
      simpa using hmul
    have hinj := FirstArrivalBudget.first_arrival_injective S b n L harrival hfirst
    have hi := hinj (j + w.length) (by omega) j (by omega) hshift
    have hpos := w.length_pos
    omega
  have h := residual_clock_bound w t (S^[j] b) hm hnonzero
  exact h.1.trans h.2.2

/-- An explicit natural binary logarithm bounds the consumed exponent total
of any actual periodic piece before a first arrival. -/
theorem periodic_piece_exponent_budget_before_first_arrival
    (w : PhantomWord) (t b j L n : ℕ)
    (ht : 0 < t)
    (hm : SyracuseWordMatchesFrom (repeatPhantomWord w t) (S^[j] b))
    (harrival : S^[L] b = n)
    (hfirst : ∀ i < L, S^[i] b ≠ n)
    (hwindow : j + (repeatPhantomWord w t).length ≤ L) :
    w.A * t ≤ Nat.log 2
      (((denominator w).natAbs + syracuseWordConst w.vals) * (S^[j] b + 1)) := by
  exact Nat.le_log_of_pow_le (by decide : 1 < 2)
    (periodic_piece_clock_before_first_arrival w t b j L n ht hm harrival hfirst hwindow)

#print axioms repeat_constant_identity
#print axioms repeat_scaled_identity
#print axioms repeat_residual_dvd
#print axioms residual_ne_zero_of_not_return
#print axioms residual_clock_bound
#print axioms residual_ne_zero_of_first_arrival
#print axioms periodic_piece_clock_of_first_arrival
#print axioms periodic_piece_clock_before_first_arrival
#print axioms periodic_piece_exponent_budget_before_first_arrival

end PostV7.PeriodicPieceClock
