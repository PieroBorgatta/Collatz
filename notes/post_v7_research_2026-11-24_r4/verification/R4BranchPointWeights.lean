/-
The branchpoint weight on one physical free inverse trunk.
The initial choices lie on alternate doublings. After the first
high odd step, there is at most one further low choice.
-/
import R4DyadicPrefix
import R4ExitCompression
import R4FreeTrunk
import R4WeightedRows

namespace CollatzShadowing.R4BranchPointWeights

open R4ExitCompression R4DyadicPrefix R4WeightedRows ShortcutCoverage
open scoped BigOperators

private def DatedPath (cap y q length : ℕ) : Prop :=
  ∃ states : ℕ → ℕ, states 0 = y ∧ states length = q ∧
    (∀ i ≤ length, InCap cap (states i)) ∧
    ∀ i < length, FreeEdge cap (states i) (states (i + 1))

private theorem dyadic_prefix {cap y length d : ℕ} {states : ℕ → ℕ}
    (hstart : states 0 = y) (edges : ∀ i < length, FreeEdge cap (states i) (states (i + 1)))
    (hcap : 2 ^ d * y ≤ cap) {i : ℕ}
    (hi : i ≤ length) (hid : i ≤ d) : states i = 2 ^ i * y := by
  have hp : 2 ^ i ≤ (2 : ℕ) ^ d := Nat.pow_le_pow_right (by decide) hid
  have hdom : 2 ^ i * y ≤ cap := (Nat.mul_le_mul_right y hp).trans hcap
  exact (free_trajectory_iterates hstart edges i hi).symm.trans (nextFree_iterate_dyadic hdom)

private theorem free_step_preserves_zero_class {cap x y : ℕ} (hy : x % 3 = 0)
    (edge : FreeEdge cap x y) : y % 3 = 0 := by
  exact R4FreeTrunk.multiple_of_three_cannot_branch hy edge

private theorem no_branchpoint_of_zero_class {cap y q d : ℕ}
    (hy : y % 3 = 0) (path : DatedPath cap y q d) : q % 3 = 0 := by
  obtain ⟨states, start, finish, _, edges⟩ := path
  have claim : ∀ i ≤ d, states i % 3 = 0 := by
    intro i
    induction i with
    | zero =>
        intro _
        rw [start]
        exact hy
    | succ i hi =>
        intro within
        exact free_step_preserves_zero_class (hi (by omega)) (edges i (by omega))
  rw [← finish]
  exact claim d le_rfl

private theorem crown_after_dyadic {cap y q length d : ℕ}
    (hcap : 2 ^ d * y ≤ cap) (hhigh : cap < 2 * (2 ^ d * y)) (hdepth : d < length)
    (path : DatedPath cap y q length) :
    R4FreeTrunk.InCrown cap q ∧ (2 ^ d * y) % 3 = 2 := by
  obtain ⟨states, start, finish, bounded, edges⟩ := path
  have highState := dyadic_prefix start edges hcap (i := d) (by omega) le_rfl
  have step := edges d hdepth
  rw [highState] at step
  rcases step with ⟨hbelow, _⟩ | ⟨_, residue, hfirst⟩
  · omega
  · refine ⟨?_, residue⟩
    have initial : R4FreeTrunk.InCrown cap (states (d + 1)) := by
      rw [hfirst]
      exact R4FreeTrunk.high_odd_enters_crown hcap hhigh residue
    have later : ∀ t, d + 1 + t ≤ length → R4FreeTrunk.InCrown cap (states (d + 1 + t)) := by
      intro t
      induction t with
      | zero => simpa using fun _ => initial
      | succ t ih =>
          intro ht
          have hj : d + 1 + t < length := by omega
          exact R4FreeTrunk.free_step_stays_in_crown (ih (by omega)) (edges _ hj)
    have hindex : d + 1 + (length - (d + 1)) = length := by omega
    have hq := later (length - (d + 1)) (by omega)
    rwa [hindex, finish] at hq

private theorem late_levels_equal {cap y q₁ q₂ n₁ n₂ : ℕ}
    (h₁ : DatedPath cap y q₁ n₁) (h₂ : DatedPath cap y q₂ n₂)
    (crown₁ : R4FreeTrunk.InCrown cap q₁) (crown₂ : R4FreeTrunk.InCrown cap q₂)
    (gate₁ : 2 * q₁ ≤ cap) (gate₂ : 2 * q₂ ≤ cap)
    (res₁ : q₁ % 3 = 2) (res₂ : q₂ % 3 = 2) : q₁ = q₂ := by
  obtain ⟨a, startA, lastA, _, stepA⟩ := h₁
  obtain ⟨b, startB, lastB, _, stepB⟩ := h₂
  have statesEqual : ∀ i ≤ n₁, i ≤ n₂ → a i = b i := by
    intro i ha hb
    exact (free_trajectory_iterates startA stepA i ha).symm.trans
      (free_trajectory_iterates startB stepB i hb)
  have noLater (states : ℕ → ℕ) (n earlier point : ℕ)
      (steps : ∀ i < n, FreeEdge cap (states i) (states (i + 1)))
      (hpoint : states earlier = point) (inside : R4FreeTrunk.InCrown cap point)
      (gate : 2 * point ≤ cap) (res : point % 3 = 2)
      (terminal : 2 * states n ≤ cap) : ¬ earlier < n := by
    intro lt
    have edge := steps earlier lt
    rw [hpoint] at edge
    have next : states (earlier + 1) = 2 * point := by
      rcases edge with ⟨_, h⟩ | ⟨high, _, _⟩
      · exact h
      · omega
    by_cases hn : n = earlier + 1
    · rw [hn, next] at terminal
      rcases inside with ⟨hlow, _⟩
      unfold R4FreeTrunk.crownFloor at hlow
      omega
    · have extra := steps (earlier + 1) (by omega)
      rw [next] at extra
      exact (R4FreeTrunk.late_low_choice_forces_stop inside gate res).2 _ extra
  rcases lt_trichotomy n₁ n₂ with less | equal | greater
  · have hpoint : b n₁ = q₁ := (statesEqual n₁ le_rfl (by omega)).symm.trans lastA
    exact (noLater b n₂ n₁ q₁ stepB hpoint crown₁ gate₁ res₁ (by simpa [lastB] using gate₂) less).elim
  · have heq := statesEqual n₁ le_rfl (by omega)
    rwa [lastA, equal, lastB] at heq
  · have hpoint : a n₂ = q₂ := (statesEqual n₂ (by omega) le_rfl).trans lastB
    exact (noLater a n₁ n₂ q₂ stepA hpoint crown₂ gate₂ res₂ (by simpa [lastA] using gate₁) greater).elim

private theorem top_doubling_index {cap y : ℕ} (hy : InCap cap y) :
    ∃ d, 2 ^ d * y ≤ cap ∧ cap < 2 * (2 ^ d * y) := by
  let d := Nat.log 2 (cap / y)
  have hq : 0 < cap / y := Nat.div_pos hy.2 hy.1
  have hbelow : 2 ^ d ≤ cap / y := Nat.pow_log_le_self 2 (by omega)
  have habove : cap / y < 2 ^ (d + 1) := Nat.lt_pow_succ_log_self (by decide) (cap / y)
  refine ⟨d, (Nat.le_div_iff_mul_le hy.1).1 hbelow, ?_⟩
  have habove' := (Nat.div_lt_iff_lt_mul hy.1).1 habove
  simpa [pow_succ, mul_assoc, mul_left_comm, mul_comm] using habove'

/-- Total uncorrected weight of the candidate low branchpoints. -/
theorem branchPoint_sum_le {cap y : ℕ} (rootInCap : InCap cap y) :
    ∑ q ∈ lowBranchpoints cap y, squareRootWeight cap q ≤ 2 * squareRootWeight cap y := by
  classical
  have capNonneg : (0 : ℝ) ≤ cap := Nat.cast_nonneg _
  have yPositive : (0 : ℝ) < y := by exact_mod_cast rootInCap.1
  by_cases unit : y % 3 = 0
  · have hnone : lowBranchpoints cap y = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro q hq
      obtain ⟨_, reach, _, qmod⟩ := mem_lowBranchpoints_iff.mp hq
      obtain ⟨d, hp⟩ := reverse_trajectory rootInCap reach
      exact (by omega : ¬q % 3 = 0) (no_branchpoint_of_zero_class unit hp)
    rw [hnone, Finset.sum_empty]
    unfold squareRootWeight
    positivity
  · obtain ⟨d, hcap, hhigh⟩ := top_doubling_index rootInCap
    let n := choiceCount y d
    let initial : ℕ := 2 ^ firstIndex y * y
    let early := (Finset.range n).image (fun j => 4 ^ j * initial)
    let late (q : ℕ) : Prop :=
      q ∈ lowBranchpoints cap y ∧ ∃ t, d < t ∧ DatedPath cap y q t
    have startsAfterRoot : (y : ℝ) ≤ initial := by
      have hh : y ≤ initial := by
        change y ≤ 2 ^ firstIndex y * y
        have hp : 0 < 2 ^ firstIndex y := by positivity
        simpa using (Nat.mul_le_mul_right y (Nat.succ_le_of_lt hp))
      exact_mod_cast hh
    have classify : ∀ q ∈ lowBranchpoints cap y, q ∈ early ∨ late q := by
      intro q hq
      obtain ⟨_, reach, gate, residue⟩ := mem_lowBranchpoints_iff.mp hq
      obtain ⟨t, path⟩ := reverse_trajectory rootInCap reach
      by_cases ht : t ≤ d
      · obtain ⟨states, start, finish, _, edges⟩ := path
        have qEq := dyadic_prefix start edges hcap (i := t) le_rfl ht
        rw [finish] at qEq
        have hlt : t < d := by
          by_contra hnot
          have eq : t = d := by omega
          rw [qEq, eq] at gate
          omega
        obtain ⟨j, hj, he⟩ := early_choice_index unit hlt (qEq ▸ residue)
        exact Or.inl (Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr hj, he.symm.trans qEq.symm⟩)
      · exact Or.inr ⟨hq, t, by omega, path⟩
    have sumPrefix : ∑ q ∈ early, squareRootWeight cap q ≤
        ∑ j ∈ Finset.range n, squareRootWeight cap ((4 : ℝ)^j * initial) := by
      dsimp [early]
      refine (Finset.sum_image_le_of_nonneg (fun _ _ => Real.sqrt_nonneg _)).trans_eq ?_
      apply Finset.sum_congr rfl
      intro j _
      push_cast
      rfl
    by_cases hasLate : ∃ q, late q
    · obtain ⟨q, qlate⟩ := hasLate
      obtain ⟨_, _, gateQ, resQ⟩ := mem_lowBranchpoints_iff.mp qlate.1
      obtain ⟨t, ht, qpath⟩ := qlate.2
      obtain ⟨qCrown, highResidue⟩ := crown_after_dyadic hcap hhigh ht qpath
      have unique : ∀ v, late v → v = q := by
        intro v h
        obtain ⟨_, _, gateV, resV⟩ := mem_lowBranchpoints_iff.mp h.1
        obtain ⟨vtime, lateV, vpath⟩ := h.2
        have vCrown := (crown_after_dyadic hcap hhigh lateV vpath).1
        exact late_levels_equal vpath qpath vCrown qCrown gateV gateQ resV resQ
      have cover : lowBranchpoints cap y ⊆ early ∪ {q} := by
        intro v hv
        rcases classify v hv with hp | hl
        · exact Finset.mem_union.mpr (Or.inl hp)
        · exact Finset.mem_union.mpr (Or.inr (Finset.mem_singleton.mpr (unique v hl)))
      have upperIndex : 4 ^ n * initial ≤ 4 * q := by
        change 4 ^ choiceCount y d * (2 ^ firstIndex y * y) ≤ 4 * q
        rw [← missed_choice_is_high unit highResidue]
        have hlow := qCrown.1
        unfold R4FreeTrunk.crownFloor at hlow
        omega
      have lastWeight : squareRootWeight cap q ≤
          2 * squareRootWeight cap ((4 : ℝ)^n * initial) :=
        late_branchpoint_weight_le capNonneg
          (mul_pos (by positivity) (yPositive.trans_le startsAfterRoot))
          (by exact_mod_cast upperIndex)
      have headWeight := geometric_row_with_late_le capNonneg yPositive startsAfterRoot n lastWeight
      calc
        _ ≤ ∑ v ∈ early ∪ {q}, squareRootWeight cap v :=
          Finset.sum_le_sum_of_subset_of_nonneg cover (fun _ _ _ => Real.sqrt_nonneg _)
        _ ≤ (∑ v ∈ early, squareRootWeight cap v) + squareRootWeight cap q := by
          have h := Finset.sum_union_inter (s₁ := early) (s₂ := {q})
            (f := fun v : ℕ => squareRootWeight cap v)
          have hzero : 0 ≤ ∑ v ∈ early ∩ {q}, squareRootWeight cap v :=
            Finset.sum_nonneg (fun _ _ => Real.sqrt_nonneg _)
          simp only [Finset.sum_singleton] at h
          linarith
        _ ≤ _ := by linarith
    · have cover : lowBranchpoints cap y ⊆ early := by
        intro q hq
        rcases classify q hq with hm | hl
        · exact hm
        · exact (hasLate ⟨q, hl⟩).elim
      have headWeight := geometric_row_with_late_le capNonneg yPositive startsAfterRoot n
        (late := 0) (by unfold squareRootWeight; positivity)
      calc
        _ ≤ ∑ v ∈ early, squareRootWeight cap v :=
          Finset.sum_le_sum_of_subset_of_nonneg cover (fun _ _ _ => Real.sqrt_nonneg _)
        _ ≤ _ := by linarith

#print axioms branchPoint_sum_le

end CollatzShadowing.R4BranchPointWeights
