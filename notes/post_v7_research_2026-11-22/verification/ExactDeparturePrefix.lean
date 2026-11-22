import ActualPrefixMass
import Mathlib.Data.List.OfFn

/-!
The full source prefix is available in every actual deep word satisfying
(2^{\lfloor\log_2 n\rfloor}<3^{|w|}). The departure encoding respects the
odd endpoint bit even when the counted prefix stops before it.
-/

namespace PostV7.ExactDeparturePrefix

open CollatzShadowing ShortcutCoverage WeightedVisits
open PostV7.SourceParityBands PostV7.ActualPrefixMass PostV7.CodedDeepGammaBudget
open PostV7.FirstArrivalMultiplicity
open scoped BigOperators

/-- Literal chronological departure bits, using the actual shortcut map. -/
def departureBits (v L : ℕ) : List Bool :=
  List.ofFn (parityPrefix v L)

/-- Expand each exact exponent into one odd departure and its even tail. -/
def wordDepartureBits : List ℕ → List Bool
  | [] => []
  | e :: w => (true :: List.replicate (e - 1) false) ++ wordDepartureBits w

theorem departureBits_add (v A B : ℕ) :
    departureBits v (A + B) = departureBits v A ++ departureBits (T^[A] v) B := by
  unfold departureBits
  rw [List.ofFn_add]
  congr 1
  apply congrArg List.ofFn
  funext i
  simp [parityPrefix, Fin.val_natAdd, Nat.add_comm A i.val, Function.iterate_add_apply]

theorem departureBits_take (v : ℕ) {A L : ℕ} (hL : L ≤ A) :
    (departureBits v A).take L = departureBits v L := by
  obtain ⟨B, rfl⟩ := Nat.exists_eq_add_of_le hL
  rw [departureBits_add, List.take_append_of_le_length (by simp [departureBits])]
  simp [departureBits]

private theorem one_episode_bits (v : ℕ) (hv : Odd v) :
    departureBits v (syracuseExponent v) =
      true :: List.replicate (syracuseExponent v - 1) false := by
  have he := FirstArrivalBudget.exponent_pos_of_odd hv
  apply List.ext_getElem
  · simp [departureBits]
    omega
  · intro i hi hj
    have hib : i < syracuseExponent v := by simpa [departureBits] using hi
    simp only [departureBits, List.getElem_ofFn, parityPrefix]
    cases i with
    | zero =>
        have hodd : v % 2 = 1 := by
          obtain ⟨r, hr⟩ := hv
          omega
        simp [hodd]
    | succ i =>
        have hEven := FirstArrivalBudget.episode_internal_even hv
          (by omega : 0 < i + 1) hib
        have hmod : (T^[i + 1] v) % 2 = 0 := by
          obtain ⟨r, hr⟩ := hEven
          omega
        have hmod' : (T^[i] (T v)) % 2 = 0 := by
          simpa only [Function.iterate_succ_apply] using hmod
        simp [hmod']

/-- Actual matching gives the literal departure expansion, not only an
affine numerator identity. -/
theorem departureBits_eq_word (w : List ℕ) (v : ℕ) (hv : Odd v)
    (hmatch : SyracuseWordMatchesFrom w v) :
    departureBits v w.sum = wordDepartureBits w := by
  induction w generalizing v with
  | nil => simp [departureBits, wordDepartureBits]
  | cons e w ih =>
      rcases hmatch with ⟨he, htail⟩
      rw [List.sum_cons, ← he, departureBits_add, one_episode_bits v hv,
        SectionCoverage.shortcut_episode_endpoint hv, ih _ (syracuse_odd v) htail]
      rfl

/-- The exact word's additional terminal bit is odd. -/
theorem word_endpoint_bit (w : List ℕ) (v : ℕ) (hv : Odd v)
    (hmatch : SyracuseWordMatchesFrom w v) :
    parityPrefix v (w.sum + 1) ⟨w.sum, Nat.lt_succ_self _⟩ = true := by
  have hend : Odd (T^[w.sum] v) := by
    rw [word_sum_eq_exponentSum hmatch, FirstArrivalBudget.shortcut_clock hv]
    exact FirstArrivalBudget.orbit_odd hv _
  have hmod : (T^[w.sum] v) % 2 = 1 := by
    obtain ⟨r, hr⟩ := hend
    omega
  simp [parityPrefix, hmod]

/-- The logarithmic shallow complement exposes all first-source-band bits. -/
theorem full_source_precision (w : List ℕ) (v : ℕ) (hv : 0 < v)
    (hmatch : SyracuseWordMatchesFrom w v)
    (hdeep : 2 ^ Nat.log 2 (evalSyracuseWord w v) < 3 ^ w.length) :
    Nat.log 2 v ≤ w.sum := by
  let N := Nat.log 2 (evalSyracuseWord w v)
  let M := Nat.log 2 v
  have haff := evalSyracuseWord_mul_pow_sum_eq_affine_of_matches w v hmatch
  have hupper : evalSyracuseWord w v < 2 ^ (N + 1) :=
    Nat.lt_pow_succ_log_self (by decide) _
  have hpow : 2 ^ (M + N) < 2 ^ (w.sum + N + 1) := by
    calc
      2 ^ (M + N) = 2 ^ M * 2 ^ N := pow_add _ _ _
      _ < 2 ^ M * 3 ^ w.length :=
        Nat.mul_lt_mul_of_pos_left hdeep (by positivity)
      _ ≤ 3 ^ w.length * v := by
        rw [Nat.mul_comm _ (3 ^ w.length)]
        exact Nat.mul_le_mul_left _ (Nat.pow_log_le_self 2 (ne_of_gt hv))
      _ ≤ 3 ^ w.length * v + syracuseWordConst w := by omega
      _ = 2 ^ w.sum * evalSyracuseWord w v := haff.symm
      _ < 2 ^ w.sum * 2 ^ (N + 1) := Nat.mul_lt_mul_of_pos_left hupper (by positivity)
      _ = 2 ^ (w.sum + N + 1) := by rw [← pow_add, Nat.add_assoc]
  have hlen := (pow_lt_pow_iff_right₀ (by norm_num : (1 : ℕ) < 2)).mp hpow
  change M ≤ w.sum
  omega

/-- Complete deep finite mass theorem with literal full-source-band
prefix masks read from the certified exponent words. -/
theorem actual_full_prefix_deep_mass
    (C : Finset (ℕ × ℕ)) (b J : ℕ) (w : ℕ × ℕ → List ℕ)
    (hb : 0 < b) (hbodd : Odd b)
    (hfirst : ∀ i < J, S^[i] b ≠ S^[J] b)
    (hindex : ∀ a ∈ C, a.1 ≤ J)
    (hsource : ∀ a ∈ C, 0 < a.2 ∧ Odd a.2)
    (hmatch : ∀ a ∈ C, SyracuseWordMatchesFrom (w a) a.2)
    (harrival : ∀ a ∈ C, OffFirstArrival S b a.2 a.1 (w a).length)
    (hdeep : ∀ a ∈ C, 2 ^ Nat.log 2 (S^[a.1] b) < 3 ^ (w a).length)
    (P : (M : ℕ) → Finset (Fin M → Bool))
    (hprefix : ∀ a ∈ C, ∃ p ∈ P (Nat.log 2 a.2),
      (wordDepartureBits (w a)).take (Nat.log 2 a.2) = List.ofFn p) :
    (∑ a ∈ C, relativeGain (w a) b a.1) ≤
      2 * (b : ℝ) * Real.exp 27 *
        (∑ M ∈ (C.image Prod.snd).image (Nat.log 2),
          ((P M).card : ℝ) / (2 : ℝ) ^ M) := by
  apply actual_off_arrival_prefix_mass C b J w hb hbodd hfirst hindex
    (fun a ha => (hsource a ha).1) hmatch harrival id P (fun _ => le_rfl)
  intro a ha
  obtain ⟨p, hp, hbits⟩ := hprefix a ha
  have ht : evalSyracuseWord (w a) a.2 = S^[a.1] b :=
    (evalSyracuseWord_eq_iterate_of_matches _ _ (hmatch a ha)).trans (harrival a ha).arrival
  have hprec := full_source_precision (w a) a.2 (hsource a ha).1 (hmatch a ha)
    (by rw [ht]; exact hdeep a ha)
  have hword := departureBits_eq_word (w a) a.2 (hsource a ha).2 (hmatch a ha)
  rw [← hword, departureBits_take _ hprec] at hbits
  have he : parityPrefix a.2 (Nat.log 2 a.2) = p := List.ofFn_injective hbits
  simpa only [id, he]

#print axioms departureBits_eq_word
#print axioms word_endpoint_bit
#print axioms full_source_precision
#print axioms actual_full_prefix_deep_mass

end PostV7.ExactDeparturePrefix
