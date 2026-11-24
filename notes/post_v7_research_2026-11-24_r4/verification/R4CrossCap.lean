/-
A merger seen at a lower cap is equivalent to capped routes through the
first common vertex. The larger exit synchronizes the two arrival clocks.
-/
import R4Pairs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith

namespace CollatzShadowing.R4CrossCap

open ShortcutCoverage R4ExitCompression R4Pairs
open scoped BigOperators

private theorem before_exit {small large source d e : ℕ}
    (bounds : small ≤ large) (stays : ForwardUnderCap small source d)
    (leaves : large < T^[e + 1] source) : d ≤ e := by
  by_contra! after
  have contradicts := (stays (e + 1) (by omega)).2
  omega

private theorem exit_root_first_visit {cap source root e : ℕ}
    (arrives : T^[e] source = root) (stays : ForwardUnderCap cap source e)
    (leaves : cap < T^[e + 1] source) : ∀ i < e, T^[i] source ≠ root := by
  intro i early same
  have out : cap < T root := by
    simpa only [Function.iterate_succ_apply', arrives] using leaves
  have bounded := (stays (i + 1) (by omega)).2
  rw [Function.iterate_succ_apply', same] at bounded
  exact (not_lt_of_ge bounded) out

private theorem firstExit_exists {cap source : ℕ} (inside : InCap cap source)
    (escape : Escapes cap source) : ∃ root, FirstExitBy cap root source := by
  let d := Nat.find escape
  have outside : cap < T^[d] source := Nat.find_spec escape
  have nonzero : 0 < d := by
    by_contra! zero
    have eq : d = 0 := by omega
    rw [eq] at outside
    exact (not_lt_of_ge inside.2) outside
  have positivity (i : ℕ) : 0 < T^[i] source := by
    induction i with
    | zero => simpa using inside.1
    | succ i ih => simpa only [Function.iterate_succ_apply'] using T_pos ih
  refine ⟨T^[d - 1] source, d - 1, rfl, ?_, ?_⟩
  · intro i hi
    refine ⟨positivity i, ?_⟩
    exact Nat.le_of_not_gt (Nat.find_min escape (by change i < d; omega))
  · simpa only [show d - 1 + 1 = d by omega] using outside

/-- The strict future test is first-exit membership at the larger cap.
The larger capped path can visit either side of the original cap. -/
theorem admissible_iff_larger_exit {cap w : ℕ} :
    Admissible cap w ↔ InCap cap w ∧ cap < T w ∧
      ∃ root, FirstExitBy (4 * cap) root (T w) := by
  constructor
  · rintro ⟨inside, outside, escape⟩
    have upper : T w ≤ 4 * cap := by
      have bound := inside.2
      unfold T
      split_ifs <;> omega
    exact ⟨inside, outside, firstExit_exists ⟨T_pos inside.1, upper⟩ escape⟩
  · rintro ⟨inside, outside, _, d, _, _, leaves⟩
    exact ⟨inside, outside, d + 1, leaves⟩

/-- A common first exit at the lower cap is equivalent to both paths
staying under that cap through the asynchronous first meeting. -/
theorem same_lower_exit_iff_capped_meeting {lower upper w a b m d e : ℕ}
    (lower_le_upper : lower ≤ upper)
    (upperLeft : FirstExitBy upper w a) (upperRight : FirstExitBy upper w b)
    (meeting : FirstMeeting a b m d e)
    (leftUnderUpper : ForwardUnderCap upper a d)
    (rightUnderUpper : ForwardUnderCap upper b e) :
    (∃ v, FirstExitBy lower v a ∧ FirstExitBy lower v b) ↔
      ForwardUnderCap lower a d ∧ ForwardUnderCap lower b e := by
  constructor
  · rintro ⟨v, ⟨i, lowLeft, leftLow, _⟩, ⟨j, lowRight, rightLow, _⟩⟩
    obtain ⟨s, atUpperLeft, leftCapped, leftLeaves⟩ := upperLeft
    obtain ⟨t, atUpperRight, rightCapped, rightLeaves⟩ := upperRight
    have firstA := exit_root_first_visit atUpperLeft leftCapped leftLeaves
    have firstB := exit_root_first_visit atUpperRight rightCapped rightLeaves
    have iBound := before_exit lower_le_upper leftLow leftLeaves
    have jBound := before_exit lower_le_upper rightLow rightLeaves
    have dBound := before_exit (le_refl upper) leftUnderUpper leftLeaves
    have eBound := before_exit (le_refl upper) rightUnderUpper rightLeaves
    have lowEqual : T^[i] a = T^[j] b := lowLeft.trans lowRight.symm
    have meetEqual : T^[d] a = T^[e] b := meeting.1.trans meeting.2.1.symm
    have lowAligned :=
      R4Witness.aligned_remaining_of_first_visit T iBound jBound
        atUpperLeft atUpperRight firstA firstB lowEqual
    have meetAligned :=
      R4Witness.aligned_remaining_of_first_visit T dBound eBound
        atUpperLeft atUpperRight firstA firstB meetEqual
    have d_le_i : d ≤ i := by
      by_contra! early
      have j_le_e : j ≤ e := by omega
      exact (Nat.ne_of_lt early) (meeting.2.2 i (Nat.le_of_lt early) j j_le_e lowEqual).1
    exact ⟨fun k hk => leftLow k (by omega), fun k hk => rightLow k (by omega)⟩
  · rintro ⟨leftLow, rightLow⟩
    obtain ⟨j, escapes⟩ :=
      escapes_at_capped_visit upperLeft meeting.1 leftUnderUpper
    obtain ⟨v, tail⟩ := firstExit_exists (meeting.1 ▸ leftLow d le_rfl)
      ⟨j, lt_of_le_of_lt lower_le_upper escapes⟩
    exact ⟨v, prepend_to_first_exit meeting.1 leftLow tail,
      prepend_to_first_exit meeting.2.1 rightLow tail⟩

/- Total ordered weight across distinct fibers of a finite set. -/
theorem weighted_separation {α β : Type*} [DecidableEq β]
    (labels : Finset α) (key : α → β) (weight : α → ℝ) :
    (∑ a ∈ labels, ∑ b ∈ labels.filter (fun z => key z ≠ key a), weight a * weight b) =
    (∑ a ∈ labels, weight a)^2 -
      ∑ e ∈ labels.image key, (∑ a ∈ labels.filter (fun z => key z = e), weight a)^2 := by
  let total := ∑ a ∈ labels, weight a
  let fiber := fun e => ∑ a ∈ labels.filter (fun z => key z = e), weight a
  have maps : ∀ a ∈ labels, key a ∈ labels.image key :=
    fun _ => Finset.mem_image_of_mem key
  have diagonal : (∑ a ∈ labels, weight a * fiber (key a)) =
      ∑ e ∈ labels.image key, (fiber e)^2 := by
    rw [← Finset.sum_fiberwise_of_maps_to maps (fun a => weight a * fiber (key a))]
    refine Finset.sum_congr rfl fun e _ => ?_
    rw [pow_two, show fiber e * fiber e =
        (∑ a ∈ labels.filter (fun z => key z = e), weight a) * fiber e by rfl,
      Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro a member
    rw [(Finset.mem_filter.mp member).2]
  calc
    _ = ∑ a ∈ labels, weight a * (total - fiber (key a)) := by
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [← Finset.mul_sum]
      congr 1
      have split :=
        Finset.sum_filter_add_sum_filter_not labels (fun b => key b = key a) weight
      change fiber (key a) + (∑ b ∈ labels.filter (fun z => key z ≠ key a), weight b) =
        total at split
      linarith
    _ = total^2 - ∑ a ∈ labels, weight a * fiber (key a) := by
      simp_rw [mul_sub]
      rw [Finset.sum_sub_distrib, ← Finset.sum_mul, pow_two]
    _ = _ := by rw [diagonal]

#print axioms same_lower_exit_iff_capped_meeting
#print axioms weighted_separation
#print axioms admissible_iff_larger_exit

end CollatzShadowing.R4CrossCap
