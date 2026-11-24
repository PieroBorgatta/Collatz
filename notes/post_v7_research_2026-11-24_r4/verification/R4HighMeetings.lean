import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Real.Archimedean
import Lean.Elab.Tactic.Omega
import R4Witness
import R4ExitCompression
import R4Correction
import R4Pairs

/-!
Finite itinerary count for the modular high-meeting argument. The odd
positions recover a binary word ending in an odd letter. Each registered
word covers at most one residue class, whose size is bounded by quotients.
The corrected physical length bound and a rational power estimate are
included. The sharper entropy asymptotic is a paper deduction.
-/

namespace R4HighMeetings

open scoped BigOperators

def oddPositions : List Bool → Finset Nat
  | [] => ∅
  | false :: tail => (oddPositions tail).image Nat.succ
  | true :: tail => insert 0 ((oddPositions tail).image Nat.succ)

private theorem zero_not_mem_image_succ (s : Finset Nat) : 0 ∉ s.image Nat.succ := by
  intro member
  obtain ⟨i, _, impossible⟩ := Finset.mem_image.mp member
  omega

theorem card_oddPositions (word : List Bool) : (oddPositions word).card = word.count true := by
  induction word with
  | nil => simp [oddPositions]
  | cons bit tail ih =>
      cases bit
      · simp [oddPositions, Finset.card_image_of_injective _ Nat.succ_injective, ih]
      · rw [oddPositions, Finset.card_insert_of_notMem (zero_not_mem_image_succ _),
          Finset.card_image_of_injective _ Nat.succ_injective]
        simp [ih]

theorem oddPositions_subset_range (word : List Bool) : oddPositions word ⊆ Finset.range word.length := by
  induction word with
  | nil => simp [oddPositions]
  | cons bit tail ih =>
      intro i member
      cases bit
      · change i ∈ (oddPositions tail).image Nat.succ at member
        obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp member
        exact Finset.mem_range.mpr (by simpa using Finset.mem_range.mp (ih hj))
      · change i ∈ insert 0 ((oddPositions tail).image Nat.succ) at member
        rcases Finset.mem_insert.mp member with rfl | later
        · simp
        · obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp later
          exact Finset.mem_range.mpr (by simpa using Finset.mem_range.mp (ih hj))

private theorem zero_mem_oddPositions {bit : Bool} {tail : List Bool} :
    0 ∈ oddPositions (bit :: tail) ↔ bit = true := by
  cases bit <;> simp [oddPositions]

private theorem succ_mem_oddPositions {bit : Bool} {tail : List Bool} {i : Nat} :
    i + 1 ∈ oddPositions (bit :: tail) ↔ i ∈ oddPositions tail := by
  cases bit <;> simp [oddPositions, Finset.mem_image, Nat.succ_eq_add_one]

private theorem last_position_mem {word : List Bool} (endsOdd : word.getLast? = some true) :
    word.length - 1 ∈ oddPositions word := by
  induction word with
  | nil => simp at endsOdd
  | cons bit tail ih =>
      cases tail with
      | nil =>
          have oddBit : bit = true := by simpa using endsOdd
          subst bit
          simp [oddPositions]
      | cons next rest =>
          have endTail : (next :: rest).getLast? = some true := by simpa using endsOdd
          have lastTail := ih endTail
          have index : (bit :: next :: rest).length - 1 = ((next :: rest).length - 1) + 1 := by
            simp only [List.length_cons]
            omega
          rw [index]
          exact succ_mem_oddPositions.mpr lastTail

private theorem word_eq_of_positions_and_length {left right : List Bool}
    (samePositions : oddPositions left = oddPositions right)
    (sameLength : left.length = right.length) : left = right := by
  induction left generalizing right with
  | nil =>
      exact (List.length_eq_zero_iff.mp sameLength.symm).symm
  | cons bit tail ih =>
      cases right with
      | nil => simp at sameLength
      | cons bit' tail' =>
          have equivalent : (bit = true) ↔ (bit' = true) := by
            rw [← zero_mem_oddPositions (tail := tail), ← zero_mem_oddPositions (tail := tail'),
              samePositions]
          have sameBit : bit = bit' := by
            cases bit <;> cases bit' <;> simp_all
          have sameTailPositions : oddPositions tail = oddPositions tail' := by
            ext i
            have occurrences : i + 1 ∈ oddPositions (bit :: tail) ↔
                i + 1 ∈ oddPositions (bit' :: tail') := by rw [samePositions]
            simpa only [succ_mem_oddPositions] using occurrences
          have sameTail := ih sameTailPositions (Nat.succ.inj sameLength)
          rw [sameBit, sameTail]

theorem word_eq_of_odd_positions {left right : List Bool}
    (leftEndsOdd : left.getLast? = some true) (rightEndsOdd : right.getLast? = some true)
    (samePositions : oddPositions left = oddPositions right) : left = right := by
  have leftPositive : 0 < left.length := by cases left <;> simp_all
  have rightPositive : 0 < right.length := by cases right <;> simp_all
  have leftLast := last_position_mem leftEndsOdd
  have rightLast := last_position_mem rightEndsOdd
  rw [samePositions] at leftLast
  rw [← samePositions] at rightLast
  have leftBelow := Finset.mem_range.mp (oddPositions_subset_range right leftLast)
  have rightBelow := Finset.mem_range.mp (oddPositions_subset_range left rightLast)
  exact word_eq_of_positions_and_length samePositions (by omega)

theorem card_odd_ending_words_le_choose (D r : Nat) (words : Finset (List Bool))
    (code : ∀ w ∈ words, w.length ≤ D ∧ w.count true = r ∧ w.getLast? = some true) :
    words.card ≤ Nat.choose D r := by
  let positionSets := (Finset.range D).powersetCard r
  have mapsTo : Set.MapsTo oddPositions (↑words) (↑positionSets) := by
    intro word member
    rcases code word member with ⟨short, count, _⟩
    apply Finset.mem_powersetCard.mpr
    exact ⟨(oddPositions_subset_range word).trans (Finset.range_mono short),
      (card_oddPositions word).trans count⟩
  have unique : Set.InjOn oddPositions (↑words) := by
    intro a ha b hb same
    exact word_eq_of_odd_positions (code a ha).2.2 (code b hb).2.2 same
  calc
    words.card ≤ positionSets.card := Finset.card_le_card_of_injOn oddPositions mapsTo unique
    _ = Nat.choose D r := by simp [positionSets, Finset.card_powersetCard]

/-- The finite overcover by odd-ending itineraries and their ternary residues. -/
theorem card_roots_le_word_registry (N D r : Nat) (roots : Finset Nat) (words : Finset (List Bool))
    (residue : List Bool → Nat) (height : ∀ n ∈ roots, 1 ≤ n ∧ n ≤ N)
    (code : ∀ w ∈ words, w.length ≤ D ∧ w.count true = r ∧ w.getLast? = some true)
    (covers : ∀ n ∈ roots, ∃ w ∈ words, n % 3 ^ r = residue w % 3 ^ r) :
    roots.card ≤ (N / 3 ^ r + 1) * Nat.choose D r := by
  let slice (w : List Bool) := roots.filter (fun n => n % 3 ^ r = residue w % 3 ^ r)
  have covered : roots ⊆ words.biUnion slice := by
    intro n member
    obtain ⟨w, hw, congruence⟩ := covers n member
    exact Finset.mem_biUnion.mpr ⟨w, hw, Finset.mem_filter.mpr ⟨member, congruence⟩⟩
  have bound (w : List Bool) : (slice w).card ≤ N / 3 ^ r + 1 := by
    have contained : slice w ⊆ (Finset.Icc 1 N).filter
        (fun n => n % 3 ^ r = residue w % 3 ^ r) := by
      intro n member
      obtain ⟨hn, congruence⟩ := Finset.mem_filter.mp member
      exact Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr (height n hn), congruence⟩
    exact (Finset.card_le_card contained).trans
      (CollatzShadowing.R4Witness.residue_count_le N (3 ^ r) (residue w))
  calc
    roots.card ≤ (words.biUnion slice).card := Finset.card_le_card covered
    _ ≤ words.card * (N / 3 ^ r + 1) :=
      Finset.card_biUnion_le_card_mul words slice _ (fun w _ => bound w)
    _ ≤ Nat.choose D r * (N / 3 ^ r + 1) :=
      Nat.mul_le_mul_right _ (card_odd_ending_words_le_choose D r words code)
    _ = _ := Nat.mul_comm _ _

end R4HighMeetings

namespace CollatzShadowing.R4HighMeetingWords

open ShortcutCoverage PrefixOptimality R4Witness
open scoped BigOperators

def forwardWord (source : Nat) : Nat → List Bool
  | 0 => []
  | d + 1 => (decide (source % 2 = 1)) :: forwardWord (T source) d

private theorem forwardWord_length (source d : Nat) : (forwardWord source d).length = d := by
  induction d generalizing source with
  | zero => rfl
  | succ d ih => simp [forwardWord, ih]

private theorem forwardWord_odd_count (source d : Nat) :
    (forwardWord source d).count true = J source d := by
  induction d generalizing source with
  | zero => rfl
  | succ d ih =>
      by_cases even : source % 2 = 0
      · simp [forwardWord, J, even, ih]
      · have odd : source % 2 = 1 := by omega
        simp [forwardWord, J, odd, ih, Nat.add_comm]

private theorem word_equality_implies_same_parity {a b d : Nat}
    (equal : forwardWord a d = forwardWord b d) : SameParityWord a b d := by
  induction d generalizing a b with
  | zero => exact True.intro
  | succ d ih =>
      change (decide (a % 2 = 1) :: forwardWord (T a) d) =
        (decide (b % 2 = 1) :: forwardWord (T b) d) at equal
      obtain ⟨bits, words⟩ := List.cons.inj equal
      refine ⟨?_, ih words⟩
      by_cases aEven : a % 2 = 0
      · by_contra notEqual
        have bOdd : b % 2 = 1 := by omega
        simp [aEven, bOdd] at bits
      · have aOdd : a % 2 = 1 := by omega
        by_contra notEqual
        have bEven : b % 2 = 0 := by omega
        simp [aOdd, bEven] at bits

/-- A physical root with a witness interval of at most D shortcut steps
starting with an odd departure and having exactly r odd departures.
Read backwards, its witness word stops at its r-th odd letter. -/
def HasOddEndingInverseWitness (D r root : Nat) : Prop :=
  ∃ source d, 0 < d ∧ d ≤ D ∧ source % 2 = 1 ∧ J source d = r ∧ T^[d] source = root

theorem card_roots_with_physical_words_le (N D r : Nat) (roots : Finset Nat)
    (height : ∀ m ∈ roots, 1 ≤ m ∧ m ≤ N)
    (path : ∀ m ∈ roots, HasOddEndingInverseWitness D r m) :
    roots.card ≤ (N / 3 ^ r + 1) * Nat.choose D r := by
  classical
  let source (m : {m // m ∈ roots}) := Classical.choose (path m.1 m.2)
  let duration (m : {m // m ∈ roots}) := Classical.choose (Classical.choose_spec (path m.1 m.2))
  have record (m : {m // m ∈ roots}) :
      0 < duration m ∧ duration m ≤ D ∧ source m % 2 = 1 ∧
        J (source m) (duration m) = r ∧ T^[duration m] (source m) = m.1 :=
    Classical.choose_spec (Classical.choose_spec (path m.1 m.2))
  let inverseTag (m : {m // m ∈ roots}) := (forwardWord (source m) (duration m)).reverse
  let words := roots.attach.image inverseTag
  have tagLength (m : {m // m ∈ roots}) : (inverseTag m).length = duration m := by
    simp [inverseTag, forwardWord_length]
  have code (word : List Bool) (member : word ∈ words) :
      word.length ≤ D ∧ word.count true = r ∧ word.getLast? = some true := by
    obtain ⟨m, _, rfl⟩ := Finset.mem_image.mp member
    obtain ⟨positive, short, odd, oddCount, _⟩ := record m
    refine ⟨(tagLength m).le.trans short, ?_, ?_⟩
    · simpa [inverseTag, forwardWord_odd_count] using oddCount
    · have someTail : ∃ t, duration m = t + 1 := by exact ⟨duration m - 1, by omega⟩
      obtain ⟨t, stepCount⟩ := someTail
      simp [inverseTag, stepCount, forwardWord, odd]
  have sameResidue (a b : {m // m ∈ roots}) (sameTag : inverseTag a = inverseTag b) :
      a.1 % 3 ^ r = b.1 % 3 ^ r := by
    have sameLength : duration a = duration b := by
      simpa only [tagLength] using congrArg List.length sameTag
    have forwardEqual : forwardWord (source a) (duration a) = forwardWord (source b) (duration a) := by
      simpa [inverseTag, sameLength] using congrArg List.reverse sameTag
    have sameParity := word_equality_implies_same_parity forwardEqual
    have congruence := same_word_endpoint_modEq sameParity
    have bEndpoint : T^[duration a] (source b) = b.1 := by
      rw [sameLength]
      exact (record b).2.2.2.2
    rw [(record a).2.2.2.2, bEndpoint, (record a).2.2.2.1] at congruence
    exact congruence
  let residue (word : List Bool) :=
    if represented : ∃ m, inverseTag m = word then
      (Classical.choose represented).1 else 0
  apply R4HighMeetings.card_roots_le_word_registry N D r roots words residue height code
  intro n member
  let m : {m // m ∈ roots} := ⟨n, member⟩
  refine ⟨inverseTag m, Finset.mem_image_of_mem _ (by simp [m]), ?_⟩
  have itself : ∃ q, inverseTag q = inverseTag m := ⟨m, rfl⟩
  unfold residue
  rw [dif_pos itself]
  exact sameResidue m (Classical.choose itself) (Classical.choose_spec itself).symm

private theorem odd_ending_suffix_exists {u d r : Nat} (positive : 0 < r)
    (enough : r ≤ J u d) :
    ∃ t k, t + k = d ∧ 0 < k ∧ (T^[t] u) % 2 = 1 ∧ J (T^[t] u) k = r := by
  induction d generalizing u with
  | zero => simp [J] at enough; omega
  | succ d ih =>
      by_cases inTail : r ≤ J (T u) d
      · obtain ⟨t, k, clock, nonempty, odd, count⟩ := ih inTail
        refine ⟨t + 1, k, by omega, nonempty, ?_, ?_⟩
        · simpa only [Function.iterate_succ_apply] using odd
        · simpa only [Function.iterate_succ_apply] using count
      · have odd : u % 2 = 1 := by
          simp only [J] at enough
          omega
        have exactCount : J u (d + 1) = r := by simp only [J, odd] at enough ⊢; omega
        exact ⟨0, d + 1, by omega, by omega, odd, exactCount⟩

/-- From a longer capped arm, keep only the suffix whose reverse word
ends at its r-th odd letter. -/
theorem capped_odd_ending_suffix {cap root u d r : Nat} (positive : 0 < r)
    (arrives : T^[d] u = root) (underCap : R4ExitCompression.ForwardUnderCap cap u d)
    (enough : r ≤ J u d) :
    ∃ a k, 0 < k ∧ a % 2 = 1 ∧ J a k = r ∧ T^[k] a = root ∧
      R4ExitCompression.ForwardUnderCap cap a k := by
  obtain ⟨t, k, clock, nonempty, odd, count⟩ := odd_ending_suffix_exists positive enough
  refine ⟨T^[t] u, k, nonempty, odd, count, ?_, ?_⟩
  · rw [← Function.iterate_add_apply, Nat.add_comm k t, clock]
    exact arrives
  · intro i within
    rw [← Function.iterate_add_apply]
    exact underCap (i + t) (by omega)

/-- Exact real slope bound on any such suffix reaching a target at
height at least eta times the cap. -/
theorem high_suffix_slope_le {cap root a d r : Nat} {eta : ℝ}
    (etaPositive : 0 < eta) (high : eta * (cap : ℝ) ≤ (root : ℝ))
    (arrives : T^[d] a = root) (underCap : R4ExitCompression.ForwardUnderCap cap a d)
    (escape : R4ExitCompression.Escapes cap root) (count : J a d = r) :
    (2 : ℝ) ^ d ≤ (3 : ℝ) ^ r * Real.exp 27 / eta := by
  obtain ⟨positive, bounded⟩ := underCap 0 (Nat.zero_le d)
  change 0 < a at positive
  change a ≤ cap at bounded
  have capPositive : (0 : ℝ) < (cap : ℝ) := by
    exact_mod_cast positive.trans_le bounded
  have boundedRat : (a : ℝ) ≤ (cap : ℝ) := by exact_mod_cast bounded
  have simple := R4ExitCompression.forward_simple_if_escape underCap
    (R4ExitCompression.escapes_predecessor arrives escape)
  have correctionBound := R4Correction.correction_le_exp27 positive
    (fun i hi j hj equal => simple hi.le hj.le equal)
  have correctionNonneg := (R4Correction.one_le_correction a d).trans' zero_le_one
  have endpoint := R4Correction.scaled_endpoint positive d
  rw [arrives, count] at endpoint
  have h : ((2 : ℝ) ^ d * eta) * (cap : ℝ) ≤
      ((3 : ℝ) ^ r * Real.exp 27) * (cap : ℝ) := by
    calc
      ((2 : ℝ) ^ d * eta) * (cap : ℝ) = (2 : ℝ) ^ d * (eta * (cap : ℝ)) := by ring
      _ ≤ (2 : ℝ) ^ d * (root : ℝ) := mul_le_mul_of_nonneg_left high (by positivity)
      _ = (3 : ℝ) ^ r * (a : ℝ) * R4Correction.correction a d := endpoint
      _ ≤ (3 : ℝ) ^ r * (cap : ℝ) * Real.exp 27 := by gcongr
      _ = _ := by ring
  exact (le_div_iff₀ etaPositive).2 ((mul_le_mul_iff_left₀ capPositive).1 h)

/-- Finite high-meeting overcover. The input D can be supplied by the
logarithmic consequence of the homogeneous slope bound. -/
theorem card_high_roots_of_capped_arms_le (cap D r : Nat) (roots : Finset Nat) {eta : ℝ}
    (etaPositive : 0 < eta) (oddPositive : 0 < r)
    (lengthGuard : ∀ d : Nat,
      (2 : ℝ) ^ d ≤ (3 : ℝ) ^ r * Real.exp 27 / eta → d ≤ D)
    (height : ∀ m ∈ roots, 1 ≤ m ∧ m ≤ cap ∧ eta * (cap : ℝ) ≤ (m : ℝ))
    (richArm : ∀ m ∈ roots, ∃ source d, T^[d] source = m ∧
      R4ExitCompression.ForwardUnderCap cap source d ∧ R4ExitCompression.Escapes cap m ∧
      r ≤ J source d) :
    roots.card ≤ (cap / 3 ^ r + 1) * Nat.choose D r := by
  apply card_roots_with_physical_words_le cap D r roots (fun m member =>
    ⟨(height m member).1, (height m member).2.1⟩)
  intro m member
  obtain ⟨source, d, arrives, underCap, escape, enough⟩ := richArm m member
  obtain ⟨a, k, nonempty, odd, count, atRoot, capped⟩ :=
    capped_odd_ending_suffix oddPositive arrives underCap enough
  have slope := high_suffix_slope_le etaPositive (height m member).2.2 atRoot capped escape count
  exact ⟨a, k, nonempty, lengthGuard k slope, odd, count, atRoot⟩

noncomputable def highWordClock (eta : ℝ) (r : Nat) : Nat :=
  ⌊((r : ℝ) * Real.log 3 + 27 - Real.log eta) / Real.log 2⌋₊

theorem highWordClock_length_guard {eta : ℝ} (etaPositive : 0 < eta) (r d : Nat)
    (slope : (2 : ℝ) ^ d ≤ (3 : ℝ) ^ r * Real.exp 27 / eta) :
    d ≤ highWordClock eta r := by
  unfold highWordClock
  apply Nat.le_floor
  apply (le_div_iff₀ (Real.log_pos (by norm_num : (1 : ℝ) < 2))).2
  have logBound := Real.log_le_log (pow_pos (by norm_num : (0 : ℝ) < 2) d) slope
  rw [Real.log_pow, Real.log_div (by positivity) etaPositive.ne',
    Real.log_mul (by positivity) (Real.exp_ne_zero _), Real.log_pow, Real.log_exp] at logBound
  exact logBound

theorem card_high_roots_with_log_clock_le (cap r : Nat) (roots : Finset Nat) {eta : ℝ}
    (etaPositive : 0 < eta) (oddPositive : 0 < r)
    (height : ∀ m ∈ roots, 1 ≤ m ∧ m ≤ cap ∧ eta * (cap : ℝ) ≤ (m : ℝ))
    (richArm : ∀ m ∈ roots, ∃ source d, T^[d] source = m ∧
      R4ExitCompression.ForwardUnderCap cap source d ∧ R4ExitCompression.Escapes cap m ∧
      r ≤ J source d) :
    roots.card ≤ (cap / 3 ^ r + 1) * Nat.choose (highWordClock eta r) r :=
  card_high_roots_of_capped_arms_le cap _ r roots etaPositive oddPositive
    (highWordClock_length_guard etaPositive r) height richArm

theorem lowCount_le_total_odd (cap source d : Nat) :
    R4ExitCompression.lowCount cap source d ≤ J source d := by
  induction d generalizing source with
  | zero => simp [R4ExitCompression.lowCount, J]
  | succ d ih =>
      simp only [R4ExitCompression.lowCount, J]
      have previous := ih (T source)
      split
      · rename_i counted
        rw [counted.1]
        omega
      · omega

theorem one_branch_has_enough_low_odds {k₁ k₂ threshold r : Nat}
    (combined : threshold < k₁ + k₂) (cut : 2 * (r - 1) ≤ threshold) :
    r ≤ k₁ ∨ r ≤ k₂ := by omega

theorem card_high_roots_of_rich_low_arms_le (cap r : Nat) (roots : Finset Nat) {eta : ℝ}
    (etaPositive : 0 < eta) (oddPositive : 0 < r)
    (height : ∀ m ∈ roots, 1 ≤ m ∧ m ≤ cap ∧ eta * (cap : ℝ) ≤ (m : ℝ))
    (richArm : ∀ m ∈ roots, ∃ source d, T^[d] source = m ∧
      R4ExitCompression.ForwardUnderCap cap source d ∧ R4ExitCompression.Escapes cap m ∧
      r ≤ R4ExitCompression.lowCount cap source d) :
    roots.card ≤ (cap / 3 ^ r + 1) * Nat.choose (highWordClock eta r) r := by
  apply card_high_roots_with_log_clock_le cap r roots etaPositive oddPositive height
  intro m member
  obtain ⟨source, d, arrives, capped, escapes, enough⟩ := richArm m member
  exact ⟨source, d, arrives, capped, escapes, enough.trans (lowCount_le_total_odd cap source d)⟩

private theorem capped_prefix_target_escapes {cap w source m d : Nat}
    (arrives : T^[d] source = m) (safe : R4ExitCompression.ForwardUnderCap cap source d)
    (firstExit : R4ExitCompression.FirstExitBy cap w source) : R4ExitCompression.Escapes cap m := by
  obtain ⟨e, _, _, outside⟩ := firstExit
  have beforeExit : d ≤ e := by
    by_contra! after
    exact (not_lt_of_ge (safe (e + 1) (by omega)).2) outside
  refine ⟨e + 1 - d, ?_⟩
  rw [← arrives, ← Function.iterate_add_apply, show e + 1 - d + d = e + 1 by omega]
  exact outside

/-- Choose the meeting certified by the definition of a capped rich pair. -/
noncomputable def richPairMeeting {cap w x y : Nat} (pair : R4Pairs.RichPair cap w x y) : Nat :=
  Classical.choose pair.2.2.2.2.2

/-- Every high meeting in the actual rich-pair statistic is covered by
the finite word bound. One may collect pairs over all admissible exits. -/
theorem card_high_roots_of_rich_pairs_le (cap : Nat) (roots : Finset Nat) {eta : ℝ}
    (etaPositive : 0 < eta)
    (height : ∀ m ∈ roots, eta * (cap : ℝ) ≤ (m : ℝ))
    (support : ∀ m ∈ roots, ∃ w x y, R4Pairs.Admissible cap w ∧
      ∃ pair : R4Pairs.RichPair cap w x y, richPairMeeting pair = m) :
    let r := Nat.log 2 cap / 4 + 1
    roots.card ≤ (cap / 3 ^ r + 1) * Nat.choose (highWordClock eta r) r := by
  dsimp only
  let r := Nat.log 2 cap / 4 + 1
  have armData : ∀ m ∈ roots, ∃ source d, T^[d] source = m ∧
      R4ExitCompression.ForwardUnderCap cap source d ∧ R4ExitCompression.Escapes cap m ∧
      r ≤ R4ExitCompression.lowCount cap source d := by
    intro m member
    obtain ⟨w, x, y, _, pair, atMeeting⟩ := support m member
    obtain ⟨d, e, meeting, cappedX, cappedY, _, _, _, _, combined⟩ :=
      Classical.choose_spec pair.2.2.2.2.2
    rw [← atMeeting]
    have xAt : T^[d] x = richPairMeeting pair := meeting.1
    have yAt : T^[e] y = richPairMeeting pair := meeting.2.1
    have oneRich := one_branch_has_enough_low_odds (r := r) combined (by dsimp [r]; omega)
    rcases oneRich with enoughX | enoughY
    · exact ⟨x, d, xAt, cappedX, capped_prefix_target_escapes xAt cappedX pair.2.2.2.1, enoughX⟩
    · exact ⟨y, e, yAt, cappedY, capped_prefix_target_escapes yAt cappedY pair.2.2.2.2.1, enoughY⟩
  apply card_high_roots_of_rich_low_arms_le cap r roots etaPositive (by dsimp [r]; omega) _ armData
  intro m member
  obtain ⟨source, d, arrives, capped, _, _⟩ := armData m member
  have inside := capped d le_rfl
  rw [arrives] at inside
  exact ⟨inside.1, inside.2, height m member⟩

private theorem choose_weight_le (D r : Nat) :
    (Nat.choose D r : ℝ) * (17 / 10) ^ r ≤ (27 / 10) ^ D := by
  by_cases within : r ≤ D
  · have member : r ∈ Finset.range (D + 1) := Finset.mem_range.mpr (by omega)
    calc
      _ = (17 / 10 : ℝ) ^ r * 1 ^ (D - r) * Nat.choose D r := by simp; ring
      _ ≤ ∑ j ∈ Finset.range (D + 1),
          (17 / 10 : ℝ) ^ j * 1 ^ (D - j) * Nat.choose D j := by
          exact Finset.single_le_sum
            (f := fun j => (17 / 10 : ℝ) ^ j * 1 ^ (D - j) * Nat.choose D j)
            (fun _ _ => by positivity) member
      _ = _ := by rw [← add_pow]; norm_num
  · rw [Nat.choose_eq_zero_of_lt (by omega), Nat.cast_zero, zero_mul]
    positivity

private theorem choose_with_rational_clock_le (D r C : Nat)
    (clock : 41 * D ≤ 65 * r + 41 * C) :
    (Nat.choose D r : ℝ) ≤ (2841 / 1000) ^ r * (27 / 10) ^ C := by
  have certificate : (27 / 10 : ℝ) ^ 65 ≤ ((17 / 10 : ℝ) * (2841 / 1000)) ^ 41 := by
    norm_num
  apply (mul_le_mul_iff_right₀ (by positivity : (0 : ℝ) < (17 / 10) ^ r)).1
  apply (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by decide : 41 ≠ 0)).1
  calc
    _ ≤ ((27 / 10 : ℝ) ^ D) ^ 41 := by
      rw [mul_comm]
      exact pow_le_pow_left₀ (by positivity) (choose_weight_le D r) 41
    _ = (27 / 10 : ℝ) ^ (41 * D) := by rw [← pow_mul, Nat.mul_comm D 41]
    _ ≤ (27 / 10 : ℝ) ^ (65 * r + 41 * C) :=
      pow_le_pow_right₀ (by norm_num) clock
    _ = ((27 / 10 : ℝ) ^ 65) ^ r * ((27 / 10 : ℝ) ^ C) ^ 41 := by
      rw [pow_add, pow_mul _ 65 r, Nat.mul_comm 41 C, pow_mul _ C 41]
    _ ≤ ((((17 / 10 : ℝ) * (2841 / 1000)) ^ 41) ^ r) *
          ((27 / 10 : ℝ) ^ C) ^ 41 := by gcongr
    _ = ((17 / 10 : ℝ) ^ r * ((2841 / 1000 : ℝ) ^ r * (27 / 10) ^ C)) ^ 41 := by
      rw [← pow_mul, Nat.mul_comm 41 r, pow_mul _ r 41, mul_pow _ _ r, ← mul_pow]
      congr 1
      ring

private theorem rational_high_clock_le (eta : ℝ) (r C : Nat)
    (slack : 27 - Real.log eta ≤ (C : ℝ) * Real.log 2) :
    41 * highWordClock eta r ≤ 65 * r + 41 * C := by
  have logTwo : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  let argument := ((r : ℝ) * Real.log 3 + 27 - Real.log eta) / Real.log 2
  change 41 * ⌊argument⌋₊ ≤ 65 * r + 41 * C
  by_cases nonnegative : 0 ≤ argument
  · have ternary : (41 : ℝ) * Real.log 3 ≤ 65 * Real.log 2 := by
      have compared := Real.log_le_log (by positivity : (0 : ℝ) < 3 ^ (41 : Nat))
        (by norm_num : (3 : ℝ) ^ (41 : Nat) ≤ 2 ^ (65 : Nat))
      simpa only [Real.log_pow, Nat.cast_ofNat] using compared
    have floorBound := (le_div_iff₀ logTwo).1 (Nat.floor_le nonnegative)
    have scaled : (41 : ℝ) * (⌊argument⌋₊ : ℝ) ≤ 65 * (r : ℝ) + 41 * (C : ℝ) := by
      apply (mul_le_mul_iff_left₀ logTwo).1
      calc
        _ = 41 * ((⌊argument⌋₊ : ℝ) * Real.log 2) := by ring
        _ ≤ 41 * ((r : ℝ) * Real.log 3 + 27 - Real.log eta) := by gcongr
        _ = (r : ℝ) * (41 * Real.log 3) + 41 * (27 - Real.log eta) := by ring
        _ ≤ (r : ℝ) * (65 * Real.log 2) + 41 * ((C : ℝ) * Real.log 2) := by gcongr
        _ = _ := by ring
    exact_mod_cast scaled
  · rw [Nat.floor_of_nonpos (le_of_not_ge nonnegative), mul_zero]
    exact Nat.zero_le _

/-- A kernel-checked power saving with a fixed height fraction. The
power formulation avoids real cube roots or floating-point entropy. -/
theorem card_high_roots_of_rich_pairs_pow_le (cap : Nat) (roots : Finset Nat) {eta : ℝ}
    (etaPositive : 0 < eta) (large : 16 ≤ cap)
    (height : ∀ m ∈ roots, eta * (cap : ℝ) ≤ (m : ℝ))
    (support : ∀ m ∈ roots, ∃ w x y, R4Pairs.Admissible cap w ∧
      ∃ pair : R4Pairs.RichPair cap w x y, richPairMeeting pair = m)
    (C : Nat) (slack : 27 - Real.log eta ≤ (C : ℝ) * Real.log 2) :
    (roots.card : ℝ) ^ 52 ≤ (2 * (27 / 10 : ℝ) ^ C) ^ 52 * (cap : ℝ) ^ 51 := by
  let r := Nat.log 2 cap / 4 + 1
  have logLarge : 4 ≤ Nat.log 2 cap :=
    Nat.le_log_of_pow_le (by decide : 1 < 2) (show 2 ^ 4 ≤ cap from large)
  have modBelow : 3 ^ r ≤ cap := calc
    3 ^ r ≤ 4 ^ r := Nat.pow_le_pow_left (by decide) r
    _ = 2 ^ (2 * r) := by rw [pow_mul]; rfl
    _ ≤ 2 ^ (Nat.log 2 cap) := Nat.pow_le_pow_right (by decide) (by dsimp [r]; omega)
    _ ≤ cap := Nat.pow_log_le_self 2 (by omega)
  have modPos : (0 : ℝ) < 3 ^ r := by positivity
  have quotientBelow : ((cap / 3 ^ r : Nat) : ℝ) ≤ (cap : ℝ) / 3 ^ r := by
    apply (le_div_iff₀ modPos).2
    exact_mod_cast Nat.div_mul_le_self cap (3 ^ r)
  have quotientAbove : (1 : ℝ) ≤ (cap : ℝ) / 3 ^ r := by
    apply (le_div_iff₀ modPos).2
    simpa using (show (3 : ℝ) ^ r ≤ cap by exact_mod_cast modBelow)
  have residueCount : ((cap / 3 ^ r + 1 : Nat) : ℝ) ≤ 2 * (cap : ℝ) / 3 ^ r := by
    push_cast
    rw [mul_div_assoc]
    linarith
  have wordCount := choose_with_rational_clock_le (highWordClock eta r) r C
    (rational_high_clock_le eta r C slack)
  have finiteBound := card_high_roots_of_rich_pairs_le cap roots etaPositive height support
  change roots.card ≤ (cap / 3 ^ r + 1) * Nat.choose (highWordClock eta r) r at finiteBound
  have factored : (roots.card : ℝ) ≤ (2 * (27 / 10 : ℝ) ^ C) * cap * (947 / 1000 : ℝ) ^ r := by
    calc
      _ ≤ ((cap / 3 ^ r + 1 : Nat) : ℝ) * Nat.choose (highWordClock eta r) r := by
        exact_mod_cast finiteBound
      _ ≤ (2 * (cap : ℝ) / 3 ^ r) * ((2841 / 1000 : ℝ) ^ r * (27 / 10) ^ C) := by
        gcongr
      _ = _ := by
        have ratio : (947 / 1000 : ℝ) ^ r = (2841 / 1000 : ℝ) ^ r / (3 : ℝ) ^ r := by
          rw [← div_pow]
          norm_num
        rw [ratio]
        ring
  have smallPower : (((947 / 1000 : ℝ) ^ r) ^ 52) ≤ (1 / 2 : ℝ) ^ (4 * r) := by
    calc
      _ = (((947 / 1000 : ℝ) ^ 13) ^ (4 * r)) := by
        rw [← pow_mul, ← pow_mul, show r * 52 = 13 * (4 * r) by omega]
      _ ≤ _ := pow_le_pow_left₀ (by positivity) (by norm_num) _
  have capSmall : (cap : ℝ) * (1 / 2 : ℝ) ^ (4 * r) ≤ 1 := by
    have capLt : cap < (2 : Nat) ^ (Nat.log 2 cap + 1) :=
      Nat.lt_pow_succ_log_self (by decide : 1 < 2) cap
    have capBound : cap ≤ (2 : Nat) ^ (4 * r) := capLt.le.trans
      (Nat.pow_le_pow_right (by decide) (by dsimp [r]; omega))
    rw [one_div_pow, ← div_eq_mul_one_div]
    exact (div_le_one (by positivity)).2 (by exact_mod_cast capBound)
  calc
    _ ≤ ((2 * (27 / 10 : ℝ) ^ C) * cap * (947 / 1000 : ℝ) ^ r) ^ 52 :=
      pow_le_pow_left₀ (by positivity) factored 52
    _ ≤ (2 * (27 / 10 : ℝ) ^ C) ^ 52 * (cap : ℝ) ^ 52 * (1 / 2 : ℝ) ^ (4 * r) := by
      rw [mul_pow, mul_pow]
      gcongr
    _ = (2 * (27 / 10 : ℝ) ^ C) ^ 52 * (cap : ℝ) ^ 51 *
          ((cap : ℝ) * (1 / 2 : ℝ) ^ (4 * r)) := by ring
    _ ≤ _ := mul_le_of_le_one_right (by positivity) capSmall

theorem fixed_fraction_high_meeting_power_bound {eta : ℝ} (etaPositive : 0 < eta) :
    ∃ K : ℝ, 0 < K ∧ ∀ (cap : Nat) (roots : Finset Nat), 16 ≤ cap →
      (∀ m ∈ roots, eta * (cap : ℝ) ≤ (m : ℝ)) →
      (∀ m ∈ roots, ∃ w x y, R4Pairs.Admissible cap w ∧
        ∃ pair : R4Pairs.RichPair cap w x y, richPairMeeting pair = m) →
      (roots.card : ℝ) ^ 52 ≤ K * (cap : ℝ) ^ 51 := by
  have logTwo : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  obtain ⟨C, hc⟩ := exists_nat_ge ((27 - Real.log eta) / Real.log 2)
  exact ⟨(2 * (27 / 10 : ℝ) ^ C) ^ 52, by positivity, fun cap roots large height support =>
    card_high_roots_of_rich_pairs_pow_le cap roots etaPositive large height support C
      ((div_le_iff₀ logTwo).1 hc)⟩

end CollatzShadowing.R4HighMeetingWords

#print axioms R4HighMeetings.card_odd_ending_words_le_choose
#print axioms R4HighMeetings.card_roots_le_word_registry
#print axioms CollatzShadowing.R4HighMeetingWords.card_roots_with_physical_words_le
#print axioms CollatzShadowing.R4HighMeetingWords.card_high_roots_of_capped_arms_le
#print axioms CollatzShadowing.R4HighMeetingWords.card_high_roots_with_log_clock_le
#print axioms CollatzShadowing.R4HighMeetingWords.card_high_roots_of_rich_low_arms_le
#print axioms CollatzShadowing.R4HighMeetingWords.card_high_roots_of_rich_pairs_le
#print axioms CollatzShadowing.R4HighMeetingWords.card_high_roots_of_rich_pairs_pow_le
#print axioms CollatzShadowing.R4HighMeetingWords.fixed_fraction_high_meeting_power_bound
