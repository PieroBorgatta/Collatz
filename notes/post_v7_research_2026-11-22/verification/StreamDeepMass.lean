import ExactDeparturePrefix
import StreamPrefixCount

/-!
The finite actual deep mass bound for the shared-stream piece criterion.
The geometric computation is finite and allows arbitrary source bands.
-/

namespace PostV7.StreamDeepMass

open CollatzShadowing WeightedVisits
open PostV7.CodedDeepGammaBudget PostV7.FirstArrivalMultiplicity
open PostV7.ExactDeparturePrefix PostV7.StreamPrefixCount
open scoped BigOperators

noncomputable def envelope (m : ℕ) : ℝ := (2 : ℝ) ^ (m / 2) * (5 / 8) ^ m

private theorem stream_fraction_le {M K P s : ℕ} (hK : 4 * K ≤ 2 ^ P)
    (hs : 2 * (P * s) ≤ M) (stream : Fin K → ℕ → Bool)
    (mask : Finset (Fin M → Bool))
    (hchunks : ∀ p ∈ mask, ∃ c, c.length ≤ s ∧ flatten stream c = List.ofFn p) :
    (mask.card : ℝ) / (2 : ℝ) ^ M ≤ envelope M := by
  let words := mask.image List.ofFn
  have hcard : words.card = mask.card := Finset.card_image_of_injOn List.ofFn_injective.injOn
  have hlen : ∀ p ∈ words, List.length p = M := by
    intro p hp
    obtain ⟨q, _, rfl⟩ := Finset.mem_image.mp hp
    exact List.length_ofFn
  have hencode : ∀ p ∈ words, ∃ c, c.length ≤ s ∧ flatten stream c = p := by
    intro p hp
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
    exact hchunks q hq
  let z := (1 : ℝ) / 2 ^ P
  have hz : 0 < z := by unfold z; positivity
  have hzle : z ≤ 1 := by
    unfold z
    apply (div_le_iff₀ (by positivity : 0 < (2 : ℝ) ^ P)).mpr
    simpa using (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2) : 1 ≤ (2 : ℝ) ^ P)
  have hA := stream_prefix_card_mul_weight_le (le_of_lt hz) hzle stream words hlen hencode
  have hbase : 1 + (K : ℝ) * z ≤ 5 / 4 := by
    have hKr : (4 : ℝ) * K ≤ 2 ^ P := by exact_mod_cast hK
    have hlean : (K : ℝ) / 2 ^ P ≤ 1 / 4 :=
      (div_le_div_iff₀ (by positivity) (by norm_num)).mpr (by simpa [mul_comm] using hKr)
    unfold z
    rw [mul_one_div]
    linarith only [hlean]
  have hm := hA.trans (pow_le_pow_left₀ (by positivity : 0 ≤ 1 + (K : ℝ) * z) hbase M)
  rw [hcard, show z ^ s = 1 / (2 : ℝ) ^ (P * s) by simp [z, pow_mul],
    ← div_eq_mul_one_div] at hm
  have hb : (mask.card : ℝ) ≤ (5 / 4 : ℝ) ^ M * 2 ^ (P * s) :=
    (div_le_iff₀ (by positivity : 0 < (2 : ℝ) ^ (P * s))).mp hm
  have hp : (2 : ℝ) ^ (P * s) ≤ 2 ^ (M / 2) :=
    pow_le_pow_right₀ (by norm_num) (by omega)
  calc
    (mask.card : ℝ) / (2 : ℝ) ^ M ≤ ((5 / 4 : ℝ) ^ M * 2 ^ (M / 2)) / 2 ^ M := by
      exact div_le_div_of_nonneg_right
        (hb.trans (mul_le_mul_of_nonneg_left hp (by positivity))) (by positivity)
    _ = envelope M := by
      rw [mul_comm, mul_div_assoc, ← div_pow]
      norm_num [envelope]

private theorem envelope_pair (q : ℕ) :
    envelope (2 * q) + envelope (2 * q + 1) = (13 / 8 : ℝ) * (25 / 32) ^ q := by
  unfold envelope
  rw [show 2 * q / 2 = q by omega, show (2 * q + 1) / 2 = q by omega, pow_succ,
    pow_mul, show (5 / 8 : ℝ) ^ 2 = 25 / 64 by norm_num]
  rw [← show (2 : ℝ) * (25 / 64) = 25 / 32 by norm_num, mul_pow]
  ring

private theorem paired_sum (n : ℕ) :
    (∑ m ∈ Finset.range (2 * n), envelope m) =
      (13 / 8 : ℝ) * ∑ q ∈ Finset.range n, (25 / 32 : ℝ) ^ q := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [show 2 * (n + 1) = 2 * n + 1 + 1 by omega, Finset.sum_range_succ,
        Finset.sum_range_succ, ih, Finset.sum_range_succ]
      rw [add_assoc, envelope_pair, mul_add]

private theorem geometric_le (n : ℕ) : (∑ q ∈ Finset.range n, (25 / 32 : ℝ) ^ q) ≤ 32 / 7 := by
  have htel : (7 / 32 : ℝ) * ∑ q ∈ Finset.range n, (25 / 32 : ℝ) ^ q =
      1 - (25 / 32 : ℝ) ^ n := by
    induction n with
    | zero => norm_num
    | succ n ih => rw [Finset.sum_range_succ, mul_add, ih, pow_succ]; ring
  linarith only [htel, pow_nonneg (by norm_num : 0 ≤ (25 / 32 : ℝ)) n]

theorem sum_envelope_le (B : Finset ℕ) : (∑ m ∈ B, envelope m) ≤ 52 / 7 := by
  let n := B.sup id + 1
  have hsub : B ⊆ Finset.range (2 * n) := by
    intro m hm
    have hmax : m ≤ B.sup id := Finset.le_sup (f := id) hm
    exact Finset.mem_range.mpr (by unfold n; omega)
  calc
    _ ≤ ∑ m ∈ Finset.range (2 * n), envelope m :=
      Finset.sum_le_sum_of_subset_of_nonneg hsub (by intro m _ _; unfold envelope; positivity)
    _ = (13 / 8 : ℝ) * ∑ q ∈ Finset.range n, (25 / 32 : ℝ) ^ q := paired_sum n
    _ ≤ (13 / 8 : ℝ) * (32 / 7) := mul_le_mul_of_nonneg_left (geometric_le n) (by norm_num)
    _ = 52 / 7 := by norm_num

/-- A source-band dictionary may change with the band. All observed targets
in that band use the same streams. The bound is for deep actual arrivals. -/
theorem actual_deep_stream_mass
    (C : Finset (ℕ × ℕ)) (b J : ℕ) (w : ℕ × ℕ → List ℕ)
    (hb : 0 < b) (hbodd : Odd b)
    (hfirst : ∀ i < J, S^[i] b ≠ S^[J] b)
    (hindex : ∀ a ∈ C, a.1 ≤ J)
    (hsource : ∀ a ∈ C, 0 < a.2 ∧ Odd a.2)
    (hmatch : ∀ a ∈ C, SyracuseWordMatchesFrom (w a) a.2)
    (harrival : ∀ a ∈ C, OffFirstArrival S b a.2 a.1 (w a).length)
    (hdeep : ∀ a ∈ C, 2 ^ Nat.log 2 (S^[a.1] b) < 3 ^ (w a).length)
    (K P s : ℕ → ℕ) (hK : ∀ M, 4 * K M ≤ 2 ^ P M) (hs : ∀ M, 2 * (P M * s M) ≤ M)
    (stream : (M : ℕ) → Fin (K M) → ℕ → Bool)
    (mask : (M : ℕ) → Finset (Fin M → Bool))
    (hchunks : ∀ M p, p ∈ mask M → ∃ c, c.length ≤ s M ∧ flatten (stream M) c = List.ofFn p)
    (hprefix : ∀ a ∈ C, ∃ p ∈ mask (Nat.log 2 a.2),
      (wordDepartureBits (w a)).take (Nat.log 2 a.2) = List.ofFn p) :
    (∑ a ∈ C, relativeGain (w a) b a.1) ≤ (104 / 7 : ℝ) * b * Real.exp 27 := by
  let B := (C.image Prod.snd).image (Nat.log 2)
  have hpay : (∑ M ∈ B, ((mask M).card : ℝ) / (2 : ℝ) ^ M) ≤ 52 / 7 :=
    (Finset.sum_le_sum (fun M _ => stream_fraction_le (hK M) (hs M) (stream M) (mask M)
      (hchunks M))).trans (sum_envelope_le B)
  have hactual := actual_full_prefix_deep_mass C b J w hb hbodd hfirst hindex hsource hmatch
    harrival hdeep mask hprefix
  calc
    _ ≤ (2 * (b : ℝ) * Real.exp 27) * (52 / 7) :=
      hactual.trans (mul_le_mul_of_nonneg_left hpay (by positivity))
    _ = _ := by ring

#print axioms sum_envelope_le
#print axioms actual_deep_stream_mass

end PostV7.StreamDeepMass
