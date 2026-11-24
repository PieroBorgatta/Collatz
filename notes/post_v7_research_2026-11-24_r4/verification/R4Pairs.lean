/-
The finite ordered-pair statistic at an integer cap, with an asynchronous
first meeting and the strict future gate. The split lemma separates the
pair count from the analytic task of supplying the two arm populations.
-/
import R4ExitCompression
import R4Witness
import Mathlib.Data.Finset.Prod

namespace CollatzShadowing.R4Pairs

open ShortcutCoverage R4ExitCompression

def Admissible (cap w : ℕ) : Prop :=
  InCap cap w ∧ cap < T w ∧ ∃ j, 4 * cap < T^[j] (T w)

def UpperSeed (cap x : ℕ) : Prop :=
  cap < 2 * x ∧ x ≤ cap

def FirstMeeting (x y m d e : ℕ) : Prop :=
  T^[d] x = m ∧ T^[e] y = m ∧
    ∀ i ≤ d, ∀ j ≤ e, T^[i] x = T^[j] y → i = d ∧ j = e

def RichPair (cap w x y : ℕ) : Prop :=
  x ≠ y ∧ UpperSeed cap x ∧ UpperSeed cap y ∧
    FirstExitBy cap w x ∧ FirstExitBy cap w y ∧
    ∃ m d e, FirstMeeting x y m d e ∧
      ForwardUnderCap cap x d ∧ ForwardUnderCap cap y e ∧
      d ≤ (Nat.clog 2 cap)^2 ∧ e ≤ (Nat.clog 2 cap)^2 ∧
      Nat.log 2 cap / 8 < lowCount cap x d ∧
      Nat.log 2 cap / 8 < lowCount cap y e ∧
      Nat.log 2 cap / 2 < lowCount cap x d + lowCount cap y e

noncomputable def pairFiber (cap w : ℕ) : Finset (ℕ × ℕ) := by
  classical
  exact ((Finset.range (cap + 1)) ×ˢ (Finset.range (cap + 1))).filter
    (fun p => RichPair cap w p.1 p.2)

noncomputable def admissibleRoots (cap : ℕ) : Finset ℕ := by
  classical
  exact (Finset.Icc 1 cap).filter (Admissible cap)

noncomputable def R4 (cap : ℕ) : ℕ :=
  (admissibleRoots cap).sup (fun w => (pairFiber cap w).card)

/-- Different incoming edges at a common first arrival force all earlier
states on the two paths to be disjoint, regardless of their arrival clocks. -/
theorem firstMeeting_of_disjoint_parents {x y m d e : ℕ}
    (hx : T^[d] x = m) (hy : T^[e] y = m)
    (fx : ∀ i < d, T^[i] x ≠ m) (fy : ∀ i < e, T^[i] y ≠ m)
    (different : T^[d - 1] x ≠ T^[e - 1] y) :
    FirstMeeting x y m d e := by
  refine ⟨hx, hy, ?_⟩
  intro i hi j hj common
  have remaining :=
    R4Witness.aligned_remaining_of_first_visit T hi hj hx hy fx fy common
  by_cases hits : i = d
  · refine ⟨hits, by omega⟩
  · exfalso
    have ile : i ≤ d - 1 := by omega
    have jle : j ≤ e - 1 := by omega
    let after := d - 1 - i
    have p : after + i = d - 1 := by dsimp [after]; omega
    have q : after + j = e - 1 := by dsimp [after]; omega
    apply different
    calc
      _ = T^[after] (T^[i] x) := by rw [← Function.iterate_add_apply, p]
      _ = T^[after] (T^[j] y) := by rw [common]
      _ = _ := by rw [← Function.iterate_add_apply, q]

/-- A pair of different incoming branches keeps its first meeting when
capped prefixes are attached to both starts. -/
theorem extend_firstMeeting {cap a b m d e x y r s : ℕ}
    (meet : FirstMeeting a b m d e) (dPositive : 0 < d) (ePositive : 0 < e)
    (startsLeft : T^[r] x = a) (startsRight : T^[s] y = b)
    (leftCapped : ForwardUnderCap cap x (r + d))
    (rightCapped : ForwardUnderCap cap y (s + e))
    (escape : Escapes cap m) :
    FirstMeeting x y m (r + d) (s + e) := by
  have left : T^[r + d] x = m := by
    rw [Nat.add_comm r d, Function.iterate_add_apply, startsLeft, meet.1]
  have right : T^[s + e] y = m := by
    rw [Nat.add_comm s e, Function.iterate_add_apply, startsRight, meet.2.1]
  have leftSimple := forward_simple_if_escape leftCapped (escapes_predecessor left escape)
  have rightSimple := forward_simple_if_escape rightCapped (escapes_predecessor right escape)
  refine firstMeeting_of_disjoint_parents left right ?_ ?_ ?_
  · intro i early hit
    exact (Nat.ne_of_lt early)
      (leftSimple (Set.mem_Iic.mpr (Nat.le_of_lt early)) (Set.mem_Iic.mpr le_rfl)
        (hit.trans left.symm))
  · intro j early hit
    exact (Nat.ne_of_lt early)
      (rightSimple (Set.mem_Iic.mpr (Nat.le_of_lt early)) (Set.mem_Iic.mpr le_rfl)
        (hit.trans right.symm))
  · rw [show r + d - 1 = (d - 1) + r by omega,
      show s + e - 1 = (e - 1) + s by omega,
      Function.iterate_add_apply, Function.iterate_add_apply, startsLeft, startsRight]
    intro same
    exact (by omega : d - 1 ≠ d)
      (meet.2.2 (d - 1) (by omega) (e - 1) (by omega) same).1

def RichArm (cap m parent minimum x : ℕ) : Prop :=
  ∃ d, 0 < d ∧ UpperSeed cap x ∧ T^[d] x = m ∧
    (∀ i < d, T^[i] x ≠ m) ∧ ForwardUnderCap cap x d ∧
    T^[d - 1] x = parent ∧ d ≤ (Nat.clog 2 cap)^2 ∧
    minimum < lowCount cap x d

private theorem distinct_arms {cap m a b x p q : ℕ} (split : a ≠ b)
    (left : RichArm cap m a p x) (right : RichArm cap m b q x) : False := by
  obtain ⟨d, _, _, ld, firstLeft, _, ldParent, _, _⟩ := left
  obtain ⟨e, _, _, re, firstRight, _, reParent, _, _⟩ := right
  have same : d = e := by
    rcases lt_trichotomy d e with less | eq | greater
    · exact (firstRight d less ld).elim
    · exact eq
    · exact (firstLeft e greater re).elim
  apply split
  rw [← ldParent, ← reParent, same]

private theorem arm_pair_member {cap w m a b x y p q : ℕ}
    (split : a ≠ b) (tail : FirstExitBy cap w m)
    (hp : Nat.log 2 cap / 8 ≤ p) (hq : Nat.log 2 cap / 8 ≤ q)
    (hsum : Nat.log 2 cap / 2 ≤ p + q + 1)
    (left : RichArm cap m a p x) (right : RichArm cap m b q y) : (x, y) ∈ pairFiber cap w := by
  classical
  have different : x ≠ y := by
    intro h
    subst y
    exact distinct_arms split left right
  obtain ⟨d, _, upperX, atX, firstX, safeX, parentX, clockX, oddsX⟩ := left
  obtain ⟨e, _, upperY, atY, firstY, safeY, parentY, clockY, oddsY⟩ := right
  have meeting : FirstMeeting x y m d e :=
    firstMeeting_of_disjoint_parents atX atY firstX firstY (by simpa [parentX, parentY] using split)
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_product.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le upperX.2),
    Finset.mem_range.mpr (Nat.lt_succ_of_le upperY.2)⟩, ?_⟩
  change RichPair cap w x y
  refine ⟨different, upperX, upperY,
    prepend_to_first_exit atX safeX tail, prepend_to_first_exit atY safeY tail,
    m, d, e, meeting, safeX, safeY, clockX, clockY, ?_, ?_, ?_⟩ <;> omega

/-- Two rich incoming seed sets give twice their cross product as distinct
ordered pairs in one admissible exit. The shared tail has free duration. -/
theorem two_arm_lower_bound {cap w m a b p q : ℕ}
    (gate : Admissible cap w) (tail : FirstExitBy cap w m)
    (split : a ≠ b) (thresholdLeft : Nat.log 2 cap / 8 ≤ p)
    (thresholdRight : Nat.log 2 cap / 8 ≤ q)
    (hsum : Nat.log 2 cap / 2 ≤ p + q + 1) (left right : Finset ℕ)
    (leftBranch : ∀ x ∈ left, RichArm cap m a p x)
    (rightBranch : ∀ x ∈ right, RichArm cap m b q x) :
    2 * left.card * right.card ≤ R4 cap := by
  classical
  have disjointArms : Disjoint left right := Finset.disjoint_left.mpr fun x hx hy =>
    distinct_arms split (leftBranch x hx) (rightBranch x hy)
  have crossDisjoint : Disjoint (left ×ˢ right) (right ×ˢ left) := by
    apply Finset.disjoint_left.mpr
    intro p hp hq
    exact Finset.disjoint_left.mp disjointArms (Finset.mem_product.mp hp).1
      (Finset.mem_product.mp hq).1
  have cross : (left ×ˢ right) ∪ (right ×ˢ left) ⊆ pairFiber cap w := by
    intro p hp
    rcases Finset.mem_union.mp hp with hp | hp
    · exact arm_pair_member split tail thresholdLeft thresholdRight hsum
        (leftBranch _ (Finset.mem_product.mp hp).1)
        (rightBranch _ (Finset.mem_product.mp hp).2)
    · apply arm_pair_member split.symm tail thresholdRight thresholdLeft
      · omega
      · exact rightBranch _ (Finset.mem_product.mp hp).1
      · exact leftBranch _ (Finset.mem_product.mp hp).2
  have card := Finset.card_le_card cross
  rw [Finset.card_union_of_disjoint crossDisjoint, Finset.card_product, Finset.card_product,
    Nat.mul_comm right.card left.card] at card
  have capped : w ∈ admissibleRoots cap := by
    refine Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨?_, gate.1.2⟩, gate⟩
    exact gate.1.1
  have top : (pairFiber cap w).card ≤ R4 cap :=
    Finset.le_sup (f := fun r => (pairFiber cap r).card) capped
  calc
    _ = left.card * right.card + left.card * right.card := by ring
    _ ≤ _ := card.trans top

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1000000 in
theorem given_pair_R4_ge_two : 2 ≤ R4 (2 ^ 32) := by
  have gate : Admissible (2 ^ 32) 3306077855 := by
    refine ⟨⟨by decide, by decide⟩, by decide, 4, by decide⟩
  have tail : FirstExitBy (2 ^ 32) 3306077855 979578623 := by
    refine ⟨3, by decide, ?_, by decide⟩
    intro i hi
    interval_cases i <;> constructor <;> decide
  have hleft : RichArm (2 ^ 32) 979578623 1959157246 7 2174386144 := by
    refine ⟨17, by decide, ⟨by decide, by decide⟩, by decide, ?_, ?_,
      by decide, by decide, by decide⟩
    · intro i hi
      interval_cases i <;> decide
    · intro i hi
      interval_cases i <;> constructor <;> decide
  have hright : RichArm (2 ^ 32) 979578623 653052415 10 2899181440 := by
    refine ⟨19, by decide, ⟨by decide, by decide⟩, by decide, ?_, ?_,
      by decide, by decide, by decide⟩
    · intro i hi
      interval_cases i <;> decide
    · intro i hi
      interval_cases i <;> constructor <;> decide
  have h := two_arm_lower_bound (p := 7) (q := 10) gate tail
    (by decide : (1959157246 : ℕ) ≠ 653052415) (by decide) (by decide) (by decide)
    {2174386144} {2899181440} (by simpa using hleft) (by simpa using hright)
  simpa using h

#print axioms firstMeeting_of_disjoint_parents
#print axioms extend_firstMeeting
#print axioms two_arm_lower_bound
#print axioms given_pair_R4_ge_two
end CollatzShadowing.R4Pairs
