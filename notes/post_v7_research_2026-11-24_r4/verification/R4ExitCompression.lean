import R4IntervalCells
import CollatzShadowing.ShortcutCoverage
import Mathlib.Logic.Relation
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
Finite capped inverse paths for the shortcut Collatz map. Counted odd
edges divide each path into free trunks. This file supplies the cardinal
reduction to generations of compressed counted edges.
-/

namespace CollatzShadowing.R4ExitCompression

open ShortcutCoverage
open scoped BigOperators

def InCap (cap v : Nat) : Prop := 0 < v ∧ v ≤ cap

abbrev FreeEdge := R4IntervalCells.crownFreeStep

def LowEdge (cap parent child : Nat) : Prop :=
  2 * parent ≤ cap ∧ parent % 3 = 2 ∧ child = (2 * parent - 1) / 3

abbrev FreeReach (cap : Nat) := Relation.ReflTransGen (FreeEdge cap)

def LowJump (cap parent child : Nat) : Prop :=
  ∃ branchpoint, FreeReach cap parent branchpoint ∧ LowEdge cap branchpoint child

def CappedReverse (cap parent child : Nat) : Prop := InCap cap child ∧ T child = parent

theorem shortcut_of_even_inverse (parent : Nat) : T (2 * parent) = parent := by
  unfold T
  split_ifs <;> omega

theorem shortcut_of_odd_inverse {parent : Nat} (residue : parent % 3 = 2) :
    T ((2 * parent - 1) / 3) = parent := by
  unfold T
  split_ifs <;> omega

theorem free_edge_capped_reverse {cap parent child : Nat} (height : InCap cap parent)
    (edge : FreeEdge cap parent child) : CappedReverse cap parent child := by
  rcases height with ⟨positive, bounded⟩
  rcases edge with ⟨capGate, rfl⟩ | ⟨capGate, residue, rfl⟩
  · exact ⟨⟨by omega, capGate⟩, shortcut_of_even_inverse parent⟩
  · exact ⟨⟨by omega, by omega⟩, shortcut_of_odd_inverse residue⟩

theorem low_edge_capped_reverse {cap parent child : Nat}
    (edge : LowEdge cap parent child) : CappedReverse cap parent child := by
  rcases edge with ⟨capGate, residue, rfl⟩
  exact ⟨⟨by omega, by omega⟩, shortcut_of_odd_inverse residue⟩

theorem split_capped_reverse {cap parent child : Nat} (edge : CappedReverse cap parent child) :
    FreeEdge cap parent child ∨ LowEdge cap parent child := by
  rcases edge with ⟨⟨positive, bounded⟩, value⟩
  by_cases even : child % 2 = 0
  · have childEq : child = 2 * parent := by
      simp only [T, even, if_true] at value
      omega
    exact Or.inl (Or.inl ⟨by omega, childEq⟩)
  · simp only [T, even, if_false] at value
    have residue : parent % 3 = 2 := by omega
    have childEq : child = (2 * parent - 1) / 3 := by omega
    by_cases underHalf : 2 * parent ≤ cap
    · exact Or.inr ⟨underHalf, residue, childEq⟩
    · exact Or.inl (Or.inr ⟨by omega, residue, childEq⟩)

theorem free_not_low_departure {cap parent child : Nat} (edge : FreeEdge cap parent child) :
    ¬ (child % 2 = 1 ∧ 3 * child + 1 ≤ cap) := by
  rcases edge with ⟨capGate, value⟩ | ⟨capGate, residue, value⟩ <;> omega

theorem low_is_low_departure {cap parent child : Nat} (edge : LowEdge cap parent child) :
    child % 2 = 1 ∧ 3 * child + 1 ≤ cap := by
  rcases edge with ⟨capGate, residue, value⟩
  constructor <;> omega

/-- The number of low odd departures through the first d transitions.
The endpoint of the path is excluded. -/
def lowCount (cap : Nat) : Nat → Nat → Nat
  | _, 0 => 0
  | source, d + 1 =>
      lowCount cap (T source) d + (if source % 2 = 1 ∧ 3 * source + 1 ≤ cap then 1 else 0)

def ForwardUnderCap (cap source d : Nat) : Prop :=
  ∀ i ≤ d, InCap cap (T^[i] source)

private theorem extend_capped_forward {cap parent child d : Nat}
    (step : CappedReverse cap parent child) (previous : ForwardUnderCap cap parent d) :
    ForwardUnderCap cap child (d + 1) := by
  intro i hi
  cases i with
  | zero => exact step.1
  | succ i =>
      rw [Function.iterate_succ_apply, step.2]
      exact previous i (by omega)

inductive Route (cap root : Nat) : Nat → Nat → Prop
  | atRoot : Route cap root root 0
  | free {parent child k} :
      Route cap root parent k → FreeEdge cap parent child → Route cap root child k
  | low {parent child k} :
      Route cap root parent k → LowEdge cap parent child → Route cap root child (k + 1)

theorem route_forward {cap root source k : Nat} (rootInCap : InCap cap root)
    (route : Route cap root source k) :
    ∃ d, T^[d] source = root ∧ ForwardUnderCap cap source d ∧ lowCount cap source d = k := by
  induction route with
  | atRoot =>
      refine ⟨0, rfl, ?_, rfl⟩
      intro i bound
      have : i = 0 := by omega
      subst i
      exact rootInCap
  | @free parent child k previous edge ih =>
      obtain ⟨d, arrives, underCap, count⟩ := ih
      have step : CappedReverse cap parent child :=
        free_edge_capped_reverse (by simpa using underCap 0 (Nat.zero_le _)) edge
      refine ⟨d + 1, ?_, extend_capped_forward step underCap, ?_⟩
      · rw [Function.iterate_succ_apply, step.2, arrives]
      · simp only [lowCount, step.2, if_neg (free_not_low_departure edge), count, Nat.add_zero]
  | low previous edge ih =>
      obtain ⟨d, arrives, underCap, count⟩ := ih
      have step := low_edge_capped_reverse edge
      refine ⟨d + 1, ?_, extend_capped_forward step underCap, ?_⟩
      · rw [Function.iterate_succ_apply, step.2, arrives]
      · simp only [lowCount, step.2, if_pos (low_is_low_departure edge), count]

theorem forward_route {cap root source d : Nat} (arrives : T^[d] source = root)
    (underCap : ForwardUnderCap cap source d) :
    Route cap root source (lowCount cap source d) := by
  induction d generalizing source with
  | zero =>
      change source = root at arrives
      subst source
      exact Route.atRoot
  | succ d ih =>
      have previousCap : ForwardUnderCap cap (T source) d := by
        intro i bound
        rw [← Function.iterate_succ_apply]
        exact underCap (i + 1) (by omega)
      have previous := ih (by simpa only [Function.iterate_succ_apply] using arrives) previousCap
      rcases split_capped_reverse (show CappedReverse cap (T source) source from
        ⟨underCap 0 (Nat.zero_le _), rfl⟩) with free | low
      · simpa only [lowCount, if_neg (free_not_low_departure free), Nat.add_zero] using
          (Route.free previous free)
      · simpa only [lowCount, if_pos (low_is_low_departure low)] using (Route.low previous low)

theorem route_iff_forward {cap root source k : Nat} (rootInCap : InCap cap root) :
    Route cap root source k ↔
      ∃ d, T^[d] source = root ∧ ForwardUnderCap cap source d ∧ lowCount cap source d = k := by
  constructor
  · exact route_forward rootInCap
  · rintro ⟨d, arrives, underCap, rfl⟩
    exact forward_route arrives underCap

theorem route_in_cap {cap root source k : Nat} (rootInCap : InCap cap root)
    (route : Route cap root source k) : InCap cap source := by
  obtain ⟨d, _, underCap, _⟩ := route_forward rootInCap route
  exact underCap 0 (Nat.zero_le d)

theorem extend_route_by_free {cap root start finish k : Nat} (initial : Route cap root start k)
    (tail : FreeReach cap start finish) : Route cap root finish k := by
  induction tail with
  | refl => exact initial
  | tail previous edge ih => exact Route.free ih edge

theorem free_reach_route {cap start finish : Nat} (reach : FreeReach cap start finish) :
    Route cap start finish 0 := extend_route_by_free Route.atRoot reach

theorem free_reach_in_cap {cap start finish : Nat} (startInCap : InCap cap start)
    (reach : FreeReach cap start finish) : InCap cap finish :=
  route_in_cap startInCap (free_reach_route reach)

noncomputable def nextLow (cap parent : Nat) : Finset Nat := by
  classical
  exact (Finset.Icc 1 cap).filter (LowJump cap parent)

noncomputable def freeTrunk (cap root : Nat) : Finset Nat := by
  classical
  exact (Finset.Icc 1 cap).filter (FreeReach cap root)

noncomputable def generation (cap root : Nat) : Nat → Finset Nat
  | 0 => {root}
  | k + 1 => (generation cap root k).biUnion (nextLow cap)

theorem mem_nextLow_iff {cap parent child : Nat} :
    child ∈ nextLow cap parent ↔ InCap cap child ∧ LowJump cap parent child := by
  classical
  simp [nextLow, InCap, Nat.succ_le_iff]

theorem mem_freeTrunk_iff {cap root v : Nat} :
    v ∈ freeTrunk cap root ↔ InCap cap v ∧ FreeReach cap root v := by
  classical
  simp [freeTrunk, InCap, Nat.succ_le_iff]

theorem route_decomposes {cap root source k : Nat} (route : Route cap root source k) :
    ∃ z ∈ generation cap root k, FreeReach cap z source := by
  induction route with
  | atRoot => exact ⟨root, by simp [generation], Relation.ReflTransGen.refl⟩
  | free previous edge ih =>
      obtain ⟨z, hz, tail⟩ := ih
      exact ⟨z, hz, tail.tail edge⟩
  | @low parent child k previous edge ih =>
      obtain ⟨z, hz, trunk⟩ := ih
      refine ⟨child, ?_, Relation.ReflTransGen.refl⟩
      apply Finset.mem_biUnion.mpr
      exact ⟨z, hz, mem_nextLow_iff.mpr ⟨(low_edge_capped_reverse edge).1, parent, trunk, edge⟩⟩

theorem generation_route {cap root k z : Nat} (member : z ∈ generation cap root k) :
    Route cap root z k := by
  induction k generalizing z with
  | zero =>
      have equal : z = root := by simpa [generation] using member
      subst z
      exact Route.atRoot
  | succ k ih =>
      obtain ⟨p, hp, lowMember⟩ := Finset.mem_biUnion.mp member
      obtain ⟨_, branchpoint, free, low⟩ := mem_nextLow_iff.mp lowMember
      exact Route.low (extend_route_by_free (ih hp) free) low

def Escapes (cap source : Nat) : Prop := ∃ d, cap < T^[d] source

theorem escapes_predecessor {cap root source d : Nat} (arrives : T^[d] source = root)
    (escape : Escapes cap root) : Escapes cap source := by
  obtain ⟨elapsed, exceeds⟩ := escape
  exact ⟨elapsed + d, by simpa only [Function.iterate_add_apply, arrives] using exceeds⟩

theorem route_escapes {cap root source k : Nat} (rootInCap : InCap cap root)
    (route : Route cap root source k) (escape : Escapes cap root) : Escapes cap source := by
  obtain ⟨_, arrives, _, _⟩ := route_forward rootInCap route
  exact escapes_predecessor arrives escape

/-- Repeating a state in a capped prefix makes the first later exit
impossible. Shift that exit back by the difference of the two dates. -/
theorem forward_simple_if_escape {cap source d : Nat} (bounded : ForwardUnderCap cap source d)
    (escape : Escapes cap source) : Set.InjOn (fun i => T^[i] source) (Set.Iic d) := by
  intro i hi j hj equal
  let first := Nat.find escape
  have exits : cap < T^[first] source := Nat.find_spec escape
  have afterPrefix : d < first := by
    by_contra notAfter
    have within := (bounded first (by omega)).2
    omega
  have noRepeat (a b : Nat) (ltDates : a < b) (before : b ≤ d)
      (sameState : T^[a] source = T^[b] source) : False := by
    have sameTail : T^[first - b + a] source = T^[first - b + b] source := by
      simp only [Function.iterate_add_apply, sameState]
    have sameExit : first - b + b = first := by omega
    rw [sameExit] at sameTail
    have earlierExit : cap < T^[first - b + a] source := by rwa [sameTail]
    exact (Nat.find_min escape (by omega)) earlierExit
  rcases lt_trichotomy i j with less | equalDates | greater
  · exact (noRepeat i j less hj equal).elim
  · exact equalDates
  · exact (noRepeat j i greater hi equal.symm).elim

theorem free_reach_forward {cap root source : Nat} (rootInCap : InCap cap root)
    (reach : FreeReach cap root source) :
    ∃ d, T^[d] source = root ∧ ForwardUnderCap cap source d ∧
      ∀ i < d, FreeEdge cap (T^[i + 1] source) (T^[i] source) := by
  induction reach with
  | refl =>
      refine ⟨0, rfl, ?_, fun i hi => (by omega : False).elim⟩
      intro i bound
      have : i = 0 := by omega
      subst i
      exact rootInCap
  | @tail parent child previous edge ih =>
      obtain ⟨d, arrives, underCap, forwardEdges⟩ := ih
      have step : CappedReverse cap parent child :=
        free_edge_capped_reverse (by simpa using underCap 0 (Nat.zero_le _)) edge
      refine ⟨d + 1, ?_, extend_capped_forward step underCap, ?_⟩
      · rw [Function.iterate_succ_apply, step.2, arrives]
      · intro i within
        cases i with
        | zero => simpa only [Function.iterate_succ_apply, step.2, Function.iterate_zero,
            id_eq] using edge
        | succ i => simpa only [Function.iterate_succ_apply, step.2] using
            (forwardEdges i (by omega))

theorem reverse_trajectory {cap root source : Nat} (rootInCap : InCap cap root)
    (reach : FreeReach cap root source) :
    ∃ (d : Nat) (states : Nat → Nat), states 0 = root ∧ states d = source ∧
      (∀ i ≤ d, InCap cap (states i)) ∧
      ∀ i < d, FreeEdge cap (states i) (states (i + 1)) := by
  obtain ⟨d, arrives, underCap, forwardEdges⟩ := free_reach_forward rootInCap reach
  let states (i : Nat) := T^[d - i] source
  refine ⟨d, states, ?_, ?_, fun i _ => underCap (d - i) (Nat.sub_le _ _), ?_⟩
  · simpa [states] using arrives
  · simp [states]
  · intro i within
    have index : d - (i + 1) < d := by omega
    have reverseIndex : d - (i + 1) + 1 = d - i := by omega
    have step := forwardEdges (d - (i + 1)) index
    rw [reverseIndex] at step
    exact step

/-- Totalized free successor. Its values outside the domain of a genuine
free edge are only used to count an overcover of possible trunk depths. -/
def nextFree (cap parent : Nat) : Nat :=
  if 2 * parent ≤ cap then 2 * parent else (2 * parent - 1) / 3

theorem free_edge_eq_nextFree {cap parent child : Nat} (edge : FreeEdge cap parent child) :
    nextFree cap parent = child := by
  rcases edge with ⟨gate, rfl⟩ | ⟨gate, _, rfl⟩
  · simp [nextFree, gate]
  · simp [nextFree, show ¬ 2 * parent ≤ cap by omega]

theorem free_trajectory_iterates {cap root length : Nat} {states : Nat → Nat}
    (begins : states 0 = root)
    (edges : ∀ i < length, FreeEdge cap (states i) (states (i + 1))) :
    ∀ i ≤ length, (nextFree cap)^[i] root = states i := by
  intro i within
  induction i with
  | zero => simpa using begins.symm
  | succ i ih =>
      rw [Function.iterate_succ_apply', ih (by omega)]
      exact free_edge_eq_nextFree (edges i (by omega))

theorem same_free_prefix {cap root lengthA lengthB : Nat} {a b : Nat → Nat}
    (beginsA : a 0 = root) (beginsB : b 0 = root)
    (edgesA : ∀ i < lengthA, FreeEdge cap (a i) (a (i + 1)))
    (edgesB : ∀ i < lengthB, FreeEdge cap (b i) (b (i + 1))) {i : Nat}
    (withinA : i ≤ lengthA) (withinB : i ≤ lengthB) : a i = b i :=
  (free_trajectory_iterates beginsA edgesA i withinA).symm.trans
    (free_trajectory_iterates beginsB edgesB i withinB)

theorem high_free_edge_enters_crown {cap parent child : Nat}
    (gate : cap < 2 * parent) (edge : FreeEdge cap parent child) :
    2 * (cap / 2) + 1 ≤ 3 * child := by
  rcases edge with ⟨lowerGate, _⟩ | ⟨_, residue, value⟩ <;> omega

theorem free_edge_keeps_crown {cap parent child : Nat}
    (inCrown : 2 * (cap / 2) + 1 ≤ 3 * parent)
    (edge : FreeEdge cap parent child) : 2 * (cap / 2) + 1 ≤ 3 * child := by
  rcases edge with ⟨_, value⟩ | ⟨upperGate, residue, value⟩ <;> omega

theorem late_low_option_stops_trunk {cap q : Nat} (inCrown : 2 * (cap / 2) + 1 ≤ 3 * q)
    (residue : q % 3 = 2) : ∀ v, ¬ FreeEdge cap (2 * q) v := by
  intro v nextEdge
  rcases nextEdge with ⟨capGate, _⟩ | ⟨_, nextResidue, _⟩ <;> omega

theorem dyadic_free_reach {cap root j : Nat} (capGate : 2 ^ j * root ≤ cap) :
    FreeReach cap root (2 ^ j * root) := by
  induction j with
  | zero => simpa using (Relation.ReflTransGen.refl : FreeReach cap root root)
  | succ j ih =>
      rw [pow_succ,
        show 2 ^ j * 2 * root = 2 * (2 ^ j * root) by ring] at capGate ⊢
      exact (ih (by omega)).tail (Or.inl ⟨capGate, rfl⟩)

theorem nextFree_iterate_dyadic {cap root j : Nat} (capGate : 2 ^ j * root ≤ cap) :
    (nextFree cap)^[j] root = 2 ^ j * root := by
  induction j with
  | zero => simp
  | succ j ih =>
      rw [pow_succ, show 2 ^ j * 2 * root = 2 * (2 ^ j * root) by ring] at capGate ⊢
      rw [Function.iterate_succ_apply', ih (by omega), nextFree, if_pos capGate]

noncomputable def lowBranchpoints (cap root : Nat) : Finset Nat := by
  classical
  exact (Finset.Icc 1 cap).filter
    (fun q => FreeReach cap root q ∧ 2 * q ≤ cap ∧ q % 3 = 2)

theorem mem_lowBranchpoints_iff {cap root q : Nat} :
    q ∈ lowBranchpoints cap root ↔
      InCap cap q ∧ FreeReach cap root q ∧ 2 * q ≤ cap ∧ q % 3 = 2 := by
  classical
  simp [lowBranchpoints, InCap, Nat.succ_le_iff]

theorem nextLow_eq_branchpoint_image {cap root : Nat} (rootInCap : InCap cap root) :
    nextLow cap root = (lowBranchpoints cap root).image (fun q => (2 * q - 1) / 3) := by
  ext child
  constructor
  · intro member
    obtain ⟨_, q, free, low⟩ := mem_nextLow_iff.mp member
    exact Finset.mem_image.mpr ⟨q,
      mem_lowBranchpoints_iff.mpr ⟨free_reach_in_cap rootInCap free, free, low.1, low.2.1⟩,
      low.2.2.symm⟩
  · intro member
    obtain ⟨q, atBranch, rfl⟩ := Finset.mem_image.mp member
    obtain ⟨_, free, capGate, residue⟩ := mem_lowBranchpoints_iff.mp atBranch
    have low : LowEdge cap q ((2 * q - 1) / 3) := ⟨capGate, residue, rfl⟩
    exact mem_nextLow_iff.mpr ⟨(low_edge_capped_reverse low).1, q, free, low⟩

theorem low_inverse_inj_on_branchpoints (cap root : Nat) :
    Set.InjOn (fun q : Nat => (2 * q - 1) / 3) (↑(lowBranchpoints cap root)) := by
  intro q hq r hr equal
  change (2 * q - 1) / 3 = (2 * r - 1) / 3 at equal
  have left := shortcut_of_odd_inverse (mem_lowBranchpoints_iff.mp hq).2.2.2
  have right := shortcut_of_odd_inverse (mem_lowBranchpoints_iff.mp hr).2.2.2
  rw [equal, right] at left
  exact left.symm

noncomputable def arrivalDepth (root source : Nat) : Nat := by
  classical
  exact if found : ∃ d, T^[d] source = root then Nat.find found else 0

theorem arrivalDepth_eq {cap root source d : Nat} (reaches : T^[d] source = root)
    (underCap : ForwardUnderCap cap source d) (escapes : Escapes cap root) :
    arrivalDepth root source = d := by
  have found : ∃ i, T^[i] source = root := ⟨d, reaches⟩
  have simple := forward_simple_if_escape underCap (escapes_predecessor reaches escapes)
  unfold arrivalDepth
  rw [dif_pos found]
  exact simple (Nat.find_min' found reaches) (by simp) ((Nat.find_spec found).trans reaches.symm)

theorem concat_forward_under_cap {cap source parent a b : Nat}
    (reaches : T^[a] source = parent) (initial : ForwardUnderCap cap source a)
    (suffix : ForwardUnderCap cap parent b) : ForwardUnderCap cap source (a + b) := by
  intro i within
  by_cases starts : i ≤ a
  · exact initial i starts
  · have beyond : i - a ≤ b := by omega
    have shifted := suffix (i - a) beyond
    rw [show i = (i - a) + a by omega, Function.iterate_add_apply, reaches]
    exact shifted

theorem lowJump_route {cap root parent child k : Nat} (route : Route cap root parent k)
    (jump : LowJump cap parent child) : Route cap root child (k + 1) := by
  obtain ⟨_, free, low⟩ := jump
  exact Route.low (extend_route_by_free route free) low

/-- A compressed child arrives at the original root in one counted
tick, the intervening free trunk, then its parent's arrival depth. -/
theorem lowJump_arrivalDepth {cap root parent child k : Nat} (rootInCap : InCap cap root)
    (rootEscapes : Escapes cap root) (route : Route cap root parent k)
    (jump : LowJump cap parent child) :
    ∃ q d, LowEdge cap q child ∧ FreeReach cap parent q ∧ T^[d] q = parent ∧
      ForwardUnderCap cap q d ∧
      arrivalDepth root child = 1 + d + arrivalDepth root parent := by
  obtain ⟨q, free, low⟩ := jump
  obtain ⟨d, qToParent, underCapQ, _⟩ :=
    free_reach_forward (route_in_cap rootInCap route) free
  obtain ⟨a, parentToRoot, underCapParent, _⟩ := route_forward rootInCap route
  have childToQ := (low_edge_capped_reverse low).2
  have childToParent : T^[d + 1] child = parent := by
    rw [Function.iterate_succ_apply, childToQ, qToParent]
  have capToParent := extend_capped_forward (low_edge_capped_reverse low) underCapQ
  have capToRoot := concat_forward_under_cap childToParent capToParent underCapParent
  have childToRoot : T^[(d + 1) + a] child = root := by
    rw [Nat.add_comm (d + 1) a, Function.iterate_add_apply, childToParent, parentToRoot]
  refine ⟨q, d, low, free, qToParent, underCapQ, ?_⟩
  rw [arrivalDepth_eq childToRoot capToRoot rootEscapes,
    arrivalDepth_eq parentToRoot underCapParent rootEscapes]
  omega

theorem free_reach_depth_bound {cap root source : Nat} (large : 16 ≤ cap)
    (rootInCap : InCap cap root) (escape : Escapes cap root) (reach : FreeReach cap root source) :
    ∃ d ≤ 3 * Nat.log 2 cap + 9, (nextFree cap)^[d] root = source := by
  obtain ⟨d, arrives, underCap, forwardEdges⟩ := free_reach_forward rootInCap reach
  let states (i : Nat) := T^[d - i] source
  have bounded : ∀ i ≤ d, InCap cap (states i) :=
    fun i _ => underCap (d - i) (Nat.sub_le _ _)
  have forwardInj := forward_simple_if_escape underCap (escapes_predecessor arrives escape)
  have simple : Set.InjOn states (Set.Iic d) := by
    intro i hi j hj same
    change i ≤ d at hi
    change j ≤ d at hj
    have sameIndex := forwardInj
      (show d - i ≤ d by omega) (show d - j ≤ d by omega) same
    omega
  have reverseEdges (i : Nat) (within : i < d) : FreeEdge cap (states i) (states (i + 1)) := by
    have index : d - (i + 1) < d := by omega
    have reverseIndex : d - (i + 1) + 1 = d - i := by omega
    have step := forwardEdges (d - (i + 1)) index
    rw [reverseIndex] at step
    exact step
  have clock := R4IntervalCells.simple_free_trunk_length_le_log states large bounded simple reverseEdges
  have fromRoot (i : Nat) (within : i ≤ d) : (nextFree cap)^[i] root = states i := by
    induction i with
    | zero => simpa [states] using arrives.symm
    | succ i ih =>
        rw [Function.iterate_succ_apply', ih (by omega)]
        exact free_edge_eq_nextFree (reverseEdges i (by omega))
  exact ⟨d, clock, by simpa [states] using fromRoot d le_rfl⟩

theorem card_freeTrunk_le {cap root : Nat} (large : 16 ≤ cap)
    (rootInCap : InCap cap root) (escape : Escapes cap root) :
    (freeTrunk cap root).card ≤ 3 * Nat.log 2 cap + 10 := by
  let lengths := Finset.range (3 * Nat.log 2 cap + 10)
  let states := lengths.image (fun d => (nextFree cap)^[d] root)
  have covered : freeTrunk cap root ⊆ states := by
    intro source member
    obtain ⟨_, reach⟩ := mem_freeTrunk_iff.mp member
    obtain ⟨d, bound, value⟩ := free_reach_depth_bound large rootInCap escape reach
    exact Finset.mem_image.mpr ⟨d, Finset.mem_range.mpr (by omega), value⟩
  exact (Finset.card_le_card covered).trans (Finset.card_image_le.trans_eq (Finset.card_range _))

noncomputable def predecessorsAtMost (cap root k : Nat) : Finset Nat := by
  classical
  exact (Finset.Icc 1 cap).filter (fun source => ∃ j ≤ k, Route cap root source j)

theorem mem_predecessorsAtMost_iff_forward {cap root source k : Nat} (rootInCap : InCap cap root) :
    source ∈ predecessorsAtMost cap root k ↔
      ∃ d, T^[d] source = root ∧ ForwardUnderCap cap source d ∧ lowCount cap source d ≤ k := by
  classical
  constructor
  · intro member
    obtain ⟨_, j, atMost, route⟩ := Finset.mem_filter.mp member
    obtain ⟨d, arrives, underCap, count⟩ := route_forward rootInCap route
    exact ⟨d, arrives, underCap, count.symm ▸ atMost⟩
  · rintro ⟨d, arrives, underCap, atMost⟩
    obtain ⟨positive, bounded⟩ := underCap 0 (Nat.zero_le d)
    exact Finset.mem_filter.mpr
      ⟨Finset.mem_Icc.mpr ⟨positive, bounded⟩, lowCount cap source d, atMost,
        forward_route arrives underCap⟩

/-- A source exits for the first time by the edge from the named root. -/
def FirstExitBy (cap root source : Nat) : Prop :=
  ∃ d, T^[d] source = root ∧ ForwardUnderCap cap source d ∧ cap < T^[d + 1] source

theorem escapes_at_capped_visit {cap w x m d : ℕ}
    (firstExit : FirstExitBy cap w x) (arrives : T^[d] x = m)
    (capped : ForwardUnderCap cap x d) : Escapes cap m := by
  obtain ⟨e, _, _, outside⟩ := firstExit
  have beforeExit : d ≤ e := by
    by_contra! after
    exact (not_lt_of_ge (capped (e + 1) (by omega)).2) outside
  refine ⟨e + 1 - d, ?_⟩
  rw [← arrives, ← Function.iterate_add_apply, show e + 1 - d + d = e + 1 by omega]
  exact outside

theorem prepend_to_first_exit {cap source m root d : ℕ}
    (arrives : T^[d] source = m) (capped : ForwardUnderCap cap source d)
    (tail : FirstExitBy cap root m) : FirstExitBy cap root source := by
  obtain ⟨e, atRoot, stays, out⟩ := tail
  refine ⟨e + d, ?_, ?_, ?_⟩
  · rwa [Function.iterate_add_apply, arrives]
  · simpa only [Nat.add_comm e d] using concat_forward_under_cap arrives capped stays
  · rw [show e + d + 1 = (e + 1) + d by omega, Function.iterate_add_apply, arrives]
    exact out

theorem firstExitBy_iff_route_for_exit_root {cap root source : Nat} (rootInCap : InCap cap root)
    (exits : cap < T root) : FirstExitBy cap root source ↔ ∃ k, Route cap root source k := by
  constructor
  · rintro ⟨d, arrives, underCap, _⟩
    exact ⟨lowCount cap source d, forward_route arrives underCap⟩
  · rintro ⟨k, route⟩
    obtain ⟨d, arrives, underCap, _⟩ := route_forward rootInCap route
    refine ⟨d, arrives, underCap, ?_⟩
    rw [Function.iterate_succ_apply', arrives]
    exact exits

theorem card_predecessorsAtMost_le_generation {cap root k : Nat} (large : 16 ≤ cap)
    (rootInCap : InCap cap root) (escape : Escapes cap root) :
    (predecessorsAtMost cap root k).card ≤
      (3 * Nat.log 2 cap + 10) * ∑ j ∈ Finset.range (k + 1), (generation cap root j).card := by
  classical
  let counts := Finset.range (k + 1)
  let levelCover (j : Nat) := (generation cap root j).biUnion (freeTrunk cap)
  have covered : predecessorsAtMost cap root k ⊆ counts.biUnion levelCover := by
    intro source member
    obtain ⟨_, j, small, route⟩ := Finset.mem_filter.mp member
    obtain ⟨z, zMember, free⟩ := route_decomposes route
    refine Finset.mem_biUnion.mpr ⟨j, Finset.mem_range.mpr (by omega), ?_⟩
    exact Finset.mem_biUnion.mpr
      ⟨z, zMember, mem_freeTrunk_iff.mpr ⟨route_in_cap rootInCap route, free⟩⟩
  have levelBound (j : Nat) : (levelCover j).card ≤
      (3 * Nat.log 2 cap + 10) * (generation cap root j).card := by
    calc
      (levelCover j).card ≤ ∑ v ∈ generation cap root j, (freeTrunk cap v).card :=
        Finset.card_biUnion_le
      _ ≤ ∑ _v ∈ generation cap root j, (3 * Nat.log 2 cap + 10) := by
        refine Finset.sum_le_sum ?_
        intro v member
        have route := generation_route member
        exact card_freeTrunk_le large (route_in_cap rootInCap route)
          (route_escapes rootInCap route escape)
      _ = _ := by simp [Nat.mul_comm]
  calc
    (predecessorsAtMost cap root k).card ≤ (counts.biUnion levelCover).card :=
      Finset.card_le_card covered
    _ ≤ ∑ j ∈ counts, (levelCover j).card := Finset.card_biUnion_le
    _ ≤ ∑ j ∈ counts, (3 * Nat.log 2 cap + 10) * (generation cap root j).card :=
      Finset.sum_le_sum (fun j _ => levelBound j)
    _ = _ := by rw [Finset.mul_sum]

private theorem sum_biUnion_le_sum (parents : Finset Nat) (children : Nat → Finset Nat)
    (weight : Nat → ℝ) (nonneg : ∀ v, 0 ≤ weight v) :
    (∑ v ∈ parents.biUnion children, weight v) ≤
      ∑ a ∈ parents, ∑ v ∈ children a, weight v := by
  induction parents using Finset.induction_on with
  | empty => simp
  | insert parent rest absent ih =>
      rw [Finset.biUnion_insert, Finset.sum_insert absent]
      have inclusionExclusion := Finset.sum_union_inter (s₁ := children parent)
        (s₂ := rest.biUnion children) (f := weight)
      have intersectionNonneg :
          0 ≤ ∑ v ∈ children parent ∩ rest.biUnion children, weight v :=
        Finset.sum_nonneg (fun v _ => nonneg v)
      linarith

theorem generation_weight_bound (cap root : Nat) (weight : Nat → ℝ) (factor : ℝ)
    (nonneg : ∀ v, 0 ≤ weight v) (factorNonneg : 0 ≤ factor)
    (row : ∀ j p, p ∈ generation cap root j →
      (∑ v ∈ nextLow cap p, weight v) ≤ factor * weight p) (k : Nat) :
    (∑ v ∈ generation cap root k, weight v) ≤ factor ^ k * weight root := by
  induction k with
  | zero => simp [generation]
  | succ k ih =>
      calc
        (∑ v ∈ generation cap root (k + 1), weight v) ≤
            ∑ p ∈ generation cap root k, ∑ v ∈ nextLow cap p, weight v :=
          sum_biUnion_le_sum _ _ _ nonneg
        _ ≤ ∑ p ∈ generation cap root k, factor * weight p :=
          Finset.sum_le_sum (fun p member => row k p member)
        _ = factor * (∑ v ∈ generation cap root k, weight v) := by rw [Finset.mul_sum]
        _ ≤ factor * (factor ^ k * weight root) := mul_le_mul_of_nonneg_left ih factorNonneg
        _ = factor ^ (k + 1) * weight root := by rw [pow_succ]; ring

theorem generation_card_weighted_bound (cap root : Nat) (weight : Nat → ℝ) (factor floor : ℝ)
    (nonneg : ∀ v, 0 ≤ weight v) (factorNonneg : 0 ≤ factor) (floorPositive : 0 < floor)
    (row : ∀ j p, p ∈ generation cap root j →
      (∑ v ∈ nextLow cap p, weight v) ≤ factor * weight p)
    (floorBound : ∀ j v, v ∈ generation cap root j → floor ≤ weight v) (k : Nat) :
    ((generation cap root k).card : ℝ) ≤ factor ^ k * weight root / floor := by
  apply (le_div_iff₀ floorPositive).2
  calc
    ((generation cap root k).card : ℝ) * floor = ∑ _v ∈ generation cap root k, floor := by simp
    _ ≤ ∑ v ∈ generation cap root k, weight v :=
      Finset.sum_le_sum (fun v member => floorBound k v member)
    _ ≤ _ := generation_weight_bound cap root weight factor nonneg factorNonneg row k

/-- The physical predecessor count in terms of a verified compressed row
bound and a lower bound on positive endpoint weights. -/
theorem card_predecessorsAtMost_le_weighted {cap root k : Nat} (large : 16 ≤ cap)
    (rootInCap : InCap cap root) (escape : Escapes cap root)
    (weight : Nat → ℝ) (factor floor : ℝ) (nonneg : ∀ v, 0 ≤ weight v)
    (factorNonneg : 0 ≤ factor) (floorPositive : 0 < floor)
    (row : ∀ j p, p ∈ generation cap root j →
      (∑ v ∈ nextLow cap p, weight v) ≤ factor * weight p)
    (floorBound : ∀ j v, v ∈ generation cap root j → floor ≤ weight v) :
    ((predecessorsAtMost cap root k).card : ℝ) ≤
      ((3 * Nat.log 2 cap + 10 : Nat) : ℝ) *
        ((∑ j ∈ Finset.range (k + 1), factor ^ j) * (weight root / floor)) := by
  have naturalBound := card_predecessorsAtMost_le_generation (k := k) large rootInCap escape
  have realBound : ((predecessorsAtMost cap root k).card : ℝ) ≤
      ((3 * Nat.log 2 cap + 10 : Nat) : ℝ) *
        (∑ j ∈ Finset.range (k + 1), ((generation cap root j).card : ℝ)) := by
    exact_mod_cast naturalBound
  have generationsBound : (∑ j ∈ Finset.range (k + 1), ((generation cap root j).card : ℝ)) ≤
      ∑ j ∈ Finset.range (k + 1), factor ^ j * weight root / floor := by
    refine Finset.sum_le_sum ?_
    intro j _
    exact generation_card_weighted_bound cap root weight factor floor nonneg factorNonneg
      floorPositive row floorBound j
  calc
    ((predecessorsAtMost cap root k).card : ℝ) ≤
        ((3 * Nat.log 2 cap + 10 : Nat) : ℝ) *
          (∑ j ∈ Finset.range (k + 1), (factor ^ j * weight root / floor)) :=
      realBound.trans (mul_le_mul_of_nonneg_left generationsBound (by positivity))
    _ = _ := by simp [div_eq_mul_inv, Finset.sum_mul, mul_assoc]

end CollatzShadowing.R4ExitCompression

#print axioms CollatzShadowing.R4ExitCompression.route_iff_forward
#print axioms CollatzShadowing.R4ExitCompression.forward_simple_if_escape
#print axioms CollatzShadowing.R4ExitCompression.reverse_trajectory
#print axioms CollatzShadowing.R4ExitCompression.lowJump_arrivalDepth
#print axioms CollatzShadowing.R4ExitCompression.mem_predecessorsAtMost_iff_forward
#print axioms CollatzShadowing.R4ExitCompression.firstExitBy_iff_route_for_exit_root
#print axioms CollatzShadowing.R4ExitCompression.escapes_at_capped_visit
#print axioms CollatzShadowing.R4ExitCompression.prepend_to_first_exit
#print axioms CollatzShadowing.R4ExitCompression.card_predecessorsAtMost_le_generation
#print axioms CollatzShadowing.R4ExitCompression.card_predecessorsAtMost_le_weighted
