/- Lift stopped paths to a common cap and compare their first meetings. -/
import R4Pairs

namespace CollatzShadowing.R4CapStability

open ShortcutCoverage R4ExitCompression R4Pairs

private theorem exists_firstExit {cap x : ℕ} (inside : InCap cap x)
    (escape : Escapes cap x) : ∃ root, FirstExitBy cap root x := by
  let tick := Nat.find escape
  have outside : cap < T^[tick] x := Nat.find_spec escape
  have positive : 0 < tick := by
    by_contra! no
    have atZero : tick = 0 := by omega
    rw [atZero] at outside
    exact (not_lt_of_ge inside.2) outside
  have iterPositive (i : ℕ) : 0 < T^[i] x := by
    induction i with
    | zero => simpa using inside.1
    | succ i ih => simpa only [Function.iterate_succ_apply'] using T_pos ih
  refine ⟨T^[tick - 1] x, tick - 1, rfl, ?_, ?_⟩
  · intro i hi
    refine ⟨iterPositive i, Nat.le_of_not_gt (Nat.find_min escape ?_)⟩
    change i < tick
    omega
  · simpa only [show tick - 1 + 1 = tick by omega] using outside

/-- The strict gate allows the stopped paths to be embedded in any
comparison cap between the original cap and four times that cap. -/
theorem common_higher_exit {cap upper w a b : ℕ} (lower : cap ≤ upper)
    (upperBound : upper ≤ 4 * cap) (gate : Admissible cap w)
    (left : FirstExitBy cap w a) (right : FirstExitBy cap w b) :
    ∃ root, FirstExitBy upper root a ∧ FirstExitBy upper root b := by
  have escape : Escapes upper w := by
    obtain ⟨j, high⟩ := gate.2.2
    refine ⟨j + 1, ?_⟩
    rw [Function.iterate_succ_apply]
    exact lt_of_le_of_lt upperBound high
  obtain ⟨root, tail⟩ := exists_firstExit ⟨gate.1.1, gate.1.2.trans lower⟩ escape
  obtain ⟨d, atLeft, leftBound, _⟩ := left
  obtain ⟨e, atRight, rightBound, _⟩ := right
  exact ⟨root, prepend_to_first_exit atLeft (fun i hi =>
    ⟨(leftBound i hi).1, (leftBound i hi).2.trans lower⟩) tail,
    prepend_to_first_exit atRight (fun i hi =>
      ⟨(rightBound i hi).1, (rightBound i hi).2.trans lower⟩) tail⟩

private theorem capped_clock_le_exit {cap x d n : ℕ} (stays : ForwardUnderCap cap x d)
    (leaves : cap < T^[n + 1] x) : d ≤ n := by
  by_contra! late
  exact (not_lt_of_ge (stays (n + 1) (by omega)).2) leaves

private theorem no_earlier_root {cap x w n : ℕ} (arrives : T^[n] x = w)
    (stays : ForwardUnderCap cap x n) (leaves : cap < T^[n + 1] x) :
    ∀ i < n, T^[i] x ≠ w := by
  intro i early same
  rw [Function.iterate_succ_apply', arrives] at leaves
  have bound := (stays (i + 1) (by omega)).2
  rw [Function.iterate_succ_apply', same] at bound
  exact (not_lt_of_ge bound) leaves

theorem firstExit_root_unique {cap x v w : ℕ} (left : FirstExitBy cap v x)
    (right : FirstExitBy cap w x) : v = w := by
  obtain ⟨d, atLeft, staysLeft, leavesLeft⟩ := left
  obtain ⟨e, atRight, staysRight, leavesRight⟩ := right
  have de : d = e := le_antisymm (capped_clock_le_exit staysLeft leavesRight)
    (capped_clock_le_exit staysRight leavesLeft)
  rw [de] at atLeft
  exact atLeft.symm.trans atRight

/-- Both indices of a first intersection are fixed inside one exit tree. -/
theorem firstMeeting_clocks_unique {cap a b w m n d e s t : ℕ}
    (left : FirstExitBy cap w a) (right : FirstExitBy cap w b)
    (first : FirstMeeting a b m d e) (later : FirstMeeting a b n s t)
    (firstLeft : ForwardUnderCap cap a d) (firstRight : ForwardUnderCap cap b e)
    (laterLeft : ForwardUnderCap cap a s) (laterRight : ForwardUnderCap cap b t) :
    d = s ∧ e = t ∧ m = n := by
  obtain ⟨da, atA, staysA, leavesA⟩ := left
  obtain ⟨db, atB, staysB, leavesB⟩ := right
  have firstA := no_earlier_root atA staysA leavesA
  have firstB := no_earlier_root atB staysB leavesB
  have fd := capped_clock_le_exit firstLeft leavesA
  have fe := capped_clock_le_exit firstRight leavesB
  have ls := capped_clock_le_exit laterLeft leavesA
  have lt := capped_clock_le_exit laterRight leavesB
  have sameFirst := first.1.trans first.2.1.symm
  have sameLater := later.1.trans later.2.1.symm
  have alignedFirst := R4Witness.aligned_remaining_of_first_visit T fd fe atA atB
    firstA firstB sameFirst
  have alignedLater := R4Witness.aligned_remaining_of_first_visit T ls lt atA atB
    firstA firstB sameLater
  have de : d = s := by
    rcases lt_trichotomy d s with h | h | h
    · exact (Nat.ne_of_lt h (later.2.2 d (by omega) e (by omega) sameFirst).1).elim
    · exact h
    · exact (Nat.ne_of_lt h (first.2.2 s (by omega) t (by omega) sameLater).1).elim
  have eqRight : e = t := by omega
  refine ⟨de, eqRight, ?_⟩
  rw [de] at first
  exact first.1.symm.trans later.1

/-- A low start on the even side of a two-child meeting forces the
comparison cap to include the vertex four times that meeting. -/
theorem four_mul_le_cap_of_low_even_side {cap a m d : ℕ}
    (below : a < 2 * m) (time : 0 < d) (twoChildren : m % 3 = 2)
    (parent : T^[d - 1] a = 2 * m) (capped : ForwardUnderCap cap a d) :
    4 * m ≤ cap := by
  have enough : 2 ≤ d := by
    by_contra! no
    have one : d = 1 := by omega
    rw [one] at parent
    have eq : a = 2 * m := by simpa using parent
    omega
  by_contra! higher
  have bounded := (capped (d - 2) (by omega)).2
  have step : T (T^[d - 2] a) = 2 * m := by
    calc
      T (T^[d - 2] a) = T^[d - 2 + 1] a :=
        (Function.iterate_succ_apply' T (d - 2) a).symm
      _ = T^[d - 1] a := by rw [show d - 2 + 1 = d - 1 by omega]
      _ = 2 * m := parent
  exact R4Witness.no_capped_parent_of_high_even_arm twoChildren higher bounded step

end CollatzShadowing.R4CapStability

#print axioms CollatzShadowing.R4CapStability.common_higher_exit
#print axioms CollatzShadowing.R4CapStability.firstExit_root_unique
#print axioms CollatzShadowing.R4CapStability.firstMeeting_clocks_unique
#print axioms CollatzShadowing.R4CapStability.four_mul_le_cap_of_low_even_side
