import CollatzShadowing.PrefixOptimality

/-! Verification of the seventeen actual shortcut transition rows.
The loop, terminal gate and peak composition remain paper deductions. -/

namespace PostV7.CountedHalfTransitions

open CollatzShadowing.PrefixOptimality CollatzShadowing.ShortcutCoverage

structure Alignment where
  lead : ℤ
  observedMultiplier : ℤ
  companionMultiplier : ℤ
  offset : ℤ

def aligned (state : Alignment) (y z : ℕ) : Prop :=
  state.observedMultiplier * (y : ℤ) = state.companionMultiplier * (z : ℤ) + state.offset

structure ResidueData where
  representative : ℕ
  oddCount : ℕ
  endpoint : ℕ

structure Transition where
  initial : Alignment
  clock : ℕ
  observed : ResidueData
  companion : ResidueData
  result : Alignment

def transitions : List Transition :=
  [⟨⟨1, 1, 3, 10⟩, 3, ⟨3, 2, 4⟩, ⟨3, 2, 4⟩, ⟨1, 1, 3, 10⟩⟩,
   ⟨⟨1, 1, 3, 10⟩, 5, ⟨25, 3, 22⟩, ⟨5, 2, 2⟩, ⟨2, 1, 9, 4⟩⟩,
   ⟨⟨2, 1, 9, 4⟩, 3, ⟨3, 2, 4⟩, ⟨7, 3, 26⟩, ⟨1, 1, 3, -2⟩⟩,
   ⟨⟨1, 1, 3, -2⟩, 3, ⟨3, 2, 4⟩, ⟨7, 3, 26⟩, ⟨0, 1, 1, -4⟩⟩,
   ⟨⟨1, 1, 3, -2⟩, 5, ⟨25, 3, 22⟩, ⟨9, 4, 26⟩, ⟨0, 1, 1, -4⟩⟩,
   ⟨⟨0, 1, 1, -4⟩, 5, ⟨25, 3, 22⟩, ⟨29, 3, 26⟩, ⟨0, 1, 1, -4⟩⟩,
   ⟨⟨0, 1, 1, -4⟩, 3, ⟨3, 2, 4⟩, ⟨7, 3, 26⟩, ⟨-1, 3, 1, -14⟩⟩,
   ⟨⟨-1, 3, 1, -14⟩, 5, ⟨25, 3, 22⟩, ⟨25, 3, 22⟩, ⟨-1, 3, 1, -10⟩⟩,
   ⟨⟨-1, 3, 1, -10⟩, 3, ⟨3, 2, 4⟩, ⟨3, 2, 4⟩, ⟨-1, 3, 1, -10⟩⟩,
   ⟨⟨-1, 3, 1, -10⟩, 5, ⟨25, 3, 22⟩, ⟨21, 1, 2⟩, ⟨1, 1, 3, -2⟩⟩,
   ⟨⟨-1, 3, 1, -14⟩, 3, ⟨3, 2, 4⟩, ⟨7, 3, 26⟩, ⟨-2, 9, 1, -44⟩⟩,
   ⟨⟨-2, 9, 1, -44⟩, 3, ⟨3, 2, 4⟩, ⟨7, 3, 26⟩, ⟨-3, 27, 1, -134⟩⟩,
   ⟨⟨-3, 27, 1, -134⟩, 5, ⟨25, 3, 22⟩, ⟨9, 4, 26⟩, ⟨-4, 81, 1, -269⟩⟩,
   ⟨⟨-4, 81, 1, -269⟩, 5, ⟨25, 3, 22⟩, ⟨22, 3, 20⟩, ⟨-4, 81, 1, -155⟩⟩,
   ⟨⟨-4, 81, 1, -155⟩, 3, ⟨3, 2, 4⟩, ⟨6, 2, 8⟩, ⟨-4, 81, 1, -125⟩⟩,
   ⟨⟨-4, 81, 1, -125⟩, 3, ⟨3, 2, 4⟩, ⟨0, 0, 0⟩, ⟨-2, 9, 1, -10⟩⟩,
   ⟨⟨-2, 9, 1, -10⟩, 3, ⟨3, 2, 4⟩, ⟨5, 1, 2⟩, ⟨-1, 3, 1, -2⟩⟩]

def Transition.Valid (row : Transition) : Prop :=
  ∀ y z : ℕ, y % 2 ^ row.clock = row.observed.representative →
    aligned row.initial y z →
    z % 2 ^ row.clock = row.companion.representative ∧
    (J y row.clock : ℤ) - J z row.clock = row.result.lead - row.initial.lead ∧
    aligned row.result (T^[row.clock] y) (T^[row.clock] z)

private theorem residue_lift {x a residue : ℕ} (h : x % 2 ^ a = residue) :
    J x a = J residue a ∧
      T^[a] x = T^[a] residue + 3 ^ J residue a * (x / 2 ^ a) := by
  have hl := iterate_lift (x % 2 ^ a) a (x / 2 ^ a)
  rw [Nat.mod_add_div, h] at hl
  exact hl

private def liftedResult (x a : ℕ) (data : ResidueData) : ℕ :=
  data.endpoint + 3 ^ data.oddCount * (x / 2 ^ a)

private def ResidueData.Correct (data : ResidueData) (a : ℕ) : Prop :=
  J data.representative a = data.oddCount ∧ T^[a] data.representative = data.endpoint

private theorem verified_of_residue_and_affine (row : Transition)
    (hobs : row.observed.Correct row.clock)
    (halt : row.companion.Correct row.clock)
    (hr : ∀ y z : ℕ, y % 2 ^ row.clock = row.observed.representative →
      aligned row.initial y z → z % 2 ^ row.clock = row.companion.representative)
    (hcount : (row.observed.oddCount : ℤ) -
      row.companion.oddCount = row.result.lead - row.initial.lead)
    (ha : ∀ y z : ℕ, y % 2 ^ row.clock = row.observed.representative →
      aligned row.initial y z →
      z % 2 ^ row.clock = row.companion.representative →
      aligned row.result
        (liftedResult y row.clock row.observed)
        (liftedResult z row.clock row.companion)) :
    row.Valid := by
  intro y z hy hstate
  have hz := hr y z hy hstate
  obtain ⟨hjy, hty⟩ := residue_lift hy
  obtain ⟨hjz, htz⟩ := residue_lift hz
  refine ⟨hz, ?_, ?_⟩
  · rw [hjy, hjz, hobs.1, halt.1]
    exact hcount
  · rw [hty, htz, hobs.1, hobs.2, halt.1, halt.2]
    exact ha y z hy hstate hz

set_option maxHeartbeats 1000000 in
/-- The observed residue forces the companion residue, the exact odd-count
change and the next relation on the actual shortcut map. -/
theorem transition_valid (row : Transition) (hrow : row ∈ transitions) : row.Valid := by
  simp only [transitions, List.mem_cons, List.not_mem_nil, or_false] at hrow
  rcases hrow with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  all_goals subst row
  all_goals apply verified_of_residue_and_affine
  all_goals try (unfold ResidueData.Correct; decide)
  all_goals try decide
  all_goals intro y z hy hstate
  all_goals try intro hz
  all_goals norm_num [aligned, liftedResult] at *
  all_goals omega

#print axioms transition_valid

end PostV7.CountedHalfTransitions
