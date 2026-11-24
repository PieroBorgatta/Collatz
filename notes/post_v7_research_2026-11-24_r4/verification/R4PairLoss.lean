/-
Finite counting reductions for the separate low-count deletions. The upper
sets may include repeated sources or meetings after an earlier intersection.
-/
import R4Pairs

namespace CollatzShadowing.R4PairLoss

open ShortcutCoverage R4ExitCompression

open scoped BigOperators

structure ClockedArms (cap clock x y m d e : ℕ) : Prop where
  leftArrival : T^[d] x = m
  rightArrival : T^[e] y = m
  leftCapped : ForwardUnderCap cap x d
  rightCapped : ForwardUnderCap cap y e
  leftClock : d ≤ clock
  rightClock : e ≤ clock
  future : Escapes cap m

theorem escapes_at_capped_visit {cap w x m d : ℕ}
    (firstExit : FirstExitBy cap w x) (atMeeting : T^[d] x = m)
    (capped : ForwardUnderCap cap x d) : Escapes cap m := by
  obtain ⟨e, _, _, outside⟩ := firstExit
  have d_before_exit : d ≤ e := by
    by_contra! bad
    exact (not_lt_of_ge (capped (e + 1) (by omega)).2) outside
  refine ⟨e + 1 - d, ?_⟩
  rw [← atMeeting, ← Function.iterate_add_apply, show e + 1 - d + d = e + 1 by omega]
  exact outside

noncomputable def escapingVertices (cap : ℕ) : Finset ℕ := by
  classical
  exact (Finset.Icc 1 cap).filter (Escapes cap)

theorem mem_escapingVertices {cap m : ℕ} :
    m ∈ escapingVertices cap ↔ InCap cap m ∧ Escapes cap m := by
  classical
  simp [escapingVertices, InCap, Nat.succ_le_iff]

noncomputable def clockSlots (cap clock : ℕ) : Finset (ℕ × ℕ) :=
  Finset.range (cap + 1) ×ˢ Finset.range (clock + 1)

noncomputable def poorRow (cap q : ℕ) (slot : ℕ × ℕ) : Finset (ℕ × ℕ) := by
  classical
  let m := T^[slot.2] slot.1
  exact if m ∈ escapingVertices cap
    then predecessorsAtMost cap m q ×ˢ {slot.1}
    else ∅

noncomputable def poorLeft (cap clock q : ℕ) : Finset (ℕ × ℕ) := by
  classical
  let sources := Finset.range (cap + 1)
  exact (sources ×ˢ sources).filter fun p =>
    ∃ m d e, ClockedArms cap clock p.1 p.2 m d e ∧ lowCount cap p.1 d ≤ q

/-- Charge one poor arm to the other source and one of its possible clock
slots. A uniform predecessor bound at that visit bounds the row. -/
theorem card_poorLeft_le {cap clock q A : ℕ}
    (bound : ∀ m ∈ escapingVertices cap, (predecessorsAtMost cap m q).card ≤ A) :
    (poorLeft cap clock q).card ≤ (cap + 1) * (clock + 1) * A := by
  classical
  let slots := clockSlots cap clock
  have covered : poorLeft cap clock q ⊆ slots.biUnion (poorRow cap q) := by
    rintro ⟨x,y⟩ member
    obtain ⟨sourcePair, m, d, e, arms, sparse⟩ := Finset.mem_filter.mp member
    have yBound := (Finset.mem_product.mp sourcePair).2
    have slot : (y,e) ∈ slots := Finset.mem_product.mpr
      ⟨yBound, Finset.mem_range.mpr (Nat.lt_succ_of_le arms.rightClock)⟩
    have height : InCap cap m := arms.leftArrival ▸ arms.leftCapped d le_rfl
    have escape := mem_escapingVertices.mpr ⟨height, arms.future⟩
    have arrives := mem_predecessorsAtMost_iff_forward height |>.mpr
      ⟨d, arms.leftArrival, arms.leftCapped, sparse⟩
    refine Finset.mem_biUnion.mpr ⟨(y,e), slot, ?_⟩
    simp [poorRow, arms.rightArrival, escape, arrives]
  have boundsForRows : ∀ slot ∈ slots, (poorRow cap q slot).card ≤ A := by
    intro slot _
    dsimp only [poorRow]
    split_ifs with h
    · simpa using bound _ h
    · simp
  calc
    _ ≤ (slots.biUnion (poorRow cap q)).card := Finset.card_le_card covered
    _ ≤ ∑ slot ∈ slots, (poorRow cap q slot).card := Finset.card_biUnion_le
    _ ≤ ∑ _slot ∈ slots, A := Finset.sum_le_sum boundsForRows
    _ = _ := by simp [slots, clockSlots]

noncomputable def totalSlots (cap q : ℕ) : Finset (ℕ × ℕ) :=
  escapingVertices cap ×ˢ Finset.range (q + 1)

noncomputable def totalRow (cap q : ℕ) (slot : ℕ × ℕ) : Finset (ℕ × ℕ) :=
  predecessorsAtMost cap slot.1 slot.2 ×ˢ predecessorsAtMost cap slot.1 (q - slot.2)

noncomputable def smallTotal (cap clock q : ℕ) : Finset (ℕ × ℕ) := by
  classical
  let sources := Finset.range (cap + 1)
  exact (sources ×ˢ sources).filter fun p => ∃ m d e,
    ClockedArms cap clock p.1 p.2 m d e ∧
    lowCount cap p.1 d + lowCount cap p.2 e ≤ q

/-- Summing over the meeting and the allocation of the total odd count gives
a product of predecessor counts at each slot. -/
theorem card_smallTotal_le (cap clock q : ℕ) :
    (smallTotal cap clock q).card ≤
      ∑ slot ∈ totalSlots cap q,
        (predecessorsAtMost cap slot.1 slot.2).card *
        (predecessorsAtMost cap slot.1 (q - slot.2)).card := by
  classical
  let slots := totalSlots cap q
  have covered : smallTotal cap clock q ⊆ slots.biUnion (totalRow cap q) := by
    rintro ⟨x,y⟩ member
    obtain ⟨_, m, d, e, arms, sparse⟩ := Finset.mem_filter.mp member
    let j := lowCount cap x d
    change j + lowCount cap y e ≤ q at sparse
    have height : InCap cap m := arms.leftArrival ▸ arms.leftCapped d le_rfl
    have escape := mem_escapingVertices.mpr ⟨height, arms.future⟩
    have slot : (m,j) ∈ slots := Finset.mem_product.mpr
      ⟨escape, Finset.mem_range.mpr (by omega)⟩
    refine Finset.mem_biUnion.mpr ⟨(m,j), slot, Finset.mem_product.mpr ⟨?_, ?_⟩⟩
    · exact (mem_predecessorsAtMost_iff_forward height).mpr
        ⟨d, arms.leftArrival, arms.leftCapped, le_rfl⟩
    · exact (mem_predecessorsAtMost_iff_forward height).mpr
        ⟨e, arms.rightArrival, arms.rightCapped, by simpa only [Prod.snd] using
          (show lowCount cap y e ≤ q - j by omega)⟩
  calc
    _ ≤ (slots.biUnion (totalRow cap q)).card := Finset.card_le_card covered
    _ ≤ ∑ slot ∈ slots, (totalRow cap q slot).card := Finset.card_biUnion_le
    _ = _ := by simp [slots, totalRow]

#print axioms escapes_at_capped_visit
#print axioms card_poorLeft_le
#print axioms card_smallTotal_le

end CollatzShadowing.R4PairLoss
