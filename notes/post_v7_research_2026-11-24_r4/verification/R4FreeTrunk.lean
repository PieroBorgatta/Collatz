import Lean.Elab.Tactic.Omega

/-!
The arithmetic gates of a capped inverse path after removing odd edges with
low departure. The real itinerary interval count and the asymptotic bound
on the path length remain paper arguments.
-/

namespace R4FreeTrunk

/-- The least possible integer image of an odd inverse above the half cap. -/
def crownFloor (cap : Nat) : Nat := (2 * (cap / 2) + 3) / 3

def InCrown (cap x : Nat) : Prop := crownFloor cap ≤ x ∧ x ≤ cap

/-- The two possible pieces of the capped inverse with low odd edges removed. -/
def FreeStep (cap x y : Nat) : Prop :=
  (2 * x ≤ cap ∧ y = 2 * x) ∨
    (cap < 2 * x ∧ x % 3 = 2 ∧ y = (2 * x - 1) / 3)

theorem high_odd_enters_crown {cap x : Nat} (height : x ≤ cap) (aboveHalf : cap < 2 * x)
    (residue : x % 3 = 2) :
    InCrown cap ((2 * x - 1) / 3) := by
  unfold InCrown crownFloor
  omega

theorem free_step_stays_in_crown {cap x y : Nat} (height : InCrown cap x)
    (step : FreeStep cap x y) : InCrown cap y := by
  rcases step with ⟨evenCap, rfl⟩ | ⟨aboveHalf, residue, rfl⟩
  · unfold InCrown at *
    omega
  · exact high_odd_enters_crown height.2 aboveHalf residue

theorem crown_even_image_above_odd_image {cap x z : Nat}
    (heightX : crownFloor cap ≤ x) (heightZ : z ≤ cap) :
    (2 * z - 1) / 3 < 2 * x := by
  unfold crownFloor at heightX
  omega

theorem free_step_injective {cap x z y : Nat}
    (stepX : FreeStep cap x y) (stepZ : FreeStep cap z y) : x = z := by
  rcases stepX with ⟨evenCapX, evenImageX⟩ | ⟨aboveHalfX, residueX, oddImageX⟩ <;>
    rcases stepZ with ⟨evenCapZ, evenImageZ⟩ | ⟨aboveHalfZ, residueZ, oddImageZ⟩ <;>
    omega

/-- A low odd choice met after entering the crown is the last low choice on
the free trunk, since its even successor admits no further free edge. -/
theorem late_low_choice_forces_stop {cap x : Nat} (height : InCrown cap x)
    (evenCap : 2 * x ≤ cap) (residue : x % 3 = 2) :
    FreeStep cap x (2 * x) ∧ ∀ y, ¬ FreeStep cap (2 * x) y := by
  refine ⟨Or.inl ⟨evenCap, rfl⟩, ?_⟩
  intro y nextStep
  rcases nextStep with ⟨nextEvenCap, _⟩ | ⟨_, nextResidue, _⟩ <;>
    unfold InCrown crownFloor at height <;> omega

/-- The initial low branchpoint's class-two odd child prevents a late
choice after the two subsequent doublings through the half cap. -/
theorem class_two_initial_child_blocks_late {q u : Nat}
    (oddChild : u = (2 * q - 1) / 3) (targetResidue : q % 3 = 2)
    (childResidue : u % 3 = 2) :
    (2 * (4 * q) - 1) / 3 = 4 * u + 1 ∧ (4 * u + 1) % 3 = 0 := by
  omega

theorem multiple_of_three_cannot_branch {cap x y : Nat} (residue : x % 3 = 0)
    (step : FreeStep cap x y) : y % 3 = 0 := by
  rcases step with ⟨_, rfl⟩ | ⟨_, targetResidue, _⟩ <;> omega

end R4FreeTrunk

#print axioms R4FreeTrunk.crown_even_image_above_odd_image
#print axioms R4FreeTrunk.free_step_injective
#print axioms R4FreeTrunk.late_low_choice_forces_stop
#print axioms R4FreeTrunk.class_two_initial_child_blocks_late
