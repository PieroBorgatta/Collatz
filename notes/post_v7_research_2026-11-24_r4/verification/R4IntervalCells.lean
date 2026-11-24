import Mathlib.Order.Interval.Set.OrdConnected
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.OrderIso
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Find
import Mathlib.Data.Nat.Log
import Mathlib.Data.Nat.ModEq
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega

/-!
A list of disjoint interval cells gains at most one nonempty piece when
refined by two ordered domains. This is the finite counting step in the
real-itinerary argument for the capped free inverse path.
-/

namespace R4IntervalCells

variable {α : Type*} [LinearOrder α]

noncomputable def pieceCount (left right : α) (s : Set α) : Nat := by
  classical
  exact (if (s ∩ Set.Iic left).Nonempty then 1 else 0) +
    (if (s ∩ Set.Ici right).Nonempty then 1 else 0)

private theorem pieceCount_le_two (left right : α) (s : Set α) :
    pieceCount left right s ≤ 2 := by
  classical
  unfold pieceCount
  split <;> split <;> omega

private theorem pieceCount_le_one_away {left right : α} {s : Set α}
    (gap : left ≤ right) (connected : s.OrdConnected) (away : left ∉ s) :
    pieceCount left right s ≤ 1 := by
  classical
  unfold pieceCount
  split
  · rename_i hasLeft
    split
    · rename_i hasRight
      obtain ⟨a, ha, haLeft⟩ := hasLeft
      obtain ⟨b, hb, hbRight⟩ := hasRight
      exact (away (connected.out ha hb ⟨haLeft, gap.trans hbRight⟩)).elim
    · omega
  · split <;> omega

private theorem sum_pieces_le_length_away (cells : List (Set α)) {left right : α}
    (gap : left ≤ right) (connected : ∀ s ∈ cells, s.OrdConnected)
    (away : ∀ s ∈ cells, left ∉ s) :
    (cells.map (pieceCount left right)).sum ≤ cells.length := by
  induction cells with
  | nil => simp
  | cons s cells ih =>
      have headBound := pieceCount_le_one_away gap
        (connected s (List.mem_cons_self)) (away s (List.mem_cons_self))
      have tailBound :=
        ih (fun t ht => connected t (List.mem_cons_of_mem _ ht))
          (fun t ht => away t (List.mem_cons_of_mem _ ht))
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      omega

/-- At most one of finitely many disjoint interval cells can split at the gap. -/
theorem sum_pieces_le_length_add_one (cells : List (Set α)) {left right : α}
    (gap : left ≤ right) (connected : ∀ s ∈ cells, s.OrdConnected)
    (disjoint : cells.Pairwise Disjoint) :
    (cells.map (pieceCount left right)).sum ≤ cells.length + 1 := by
  induction cells with
  | nil => simp
  | cons s cells ih =>
      rcases List.pairwise_cons.mp disjoint with ⟨disjointHead, disjointTail⟩
      have connectedTail : ∀ t ∈ cells, t.OrdConnected :=
        fun t ht => connected t (List.mem_cons_of_mem _ ht)
      by_cases inside : left ∈ s
      · have away : ∀ t ∈ cells, left ∉ t :=
          fun t ht => Set.disjoint_left.mp (disjointHead t ht) inside
        have tailBound := sum_pieces_le_length_away cells gap connectedTail away
        have headBound := pieceCount_le_two left right s
        simp only [List.map_cons, List.sum_cons, List.length_cons]
        omega
      · have tailBound := ih connectedTail disjointTail
        have headBound := pieceCount_le_one_away gap
          (connected s List.mem_cons_self) inside
        simp only [List.map_cons, List.sum_cons, List.length_cons]
        omega

noncomputable def clippedImages (cells : List (Set α)) (side : Set α)
    (step : α ≃o α) : List (Set α) := by
  classical
  exact (cells.filter fun s => decide ((s ∩ side).Nonempty)).map (fun s => step '' (s ∩ side))

noncomputable def refineCells (cells : List (Set α)) (left right : α)
    (leftStep rightStep : α ≃o α) : List (Set α) :=
  clippedImages cells (Set.Iic left) leftStep ++ clippedImages cells (Set.Ici right) rightStep

private theorem length_refineCells (cells : List (Set α)) (left right : α)
    (leftStep rightStep : α ≃o α) :
    (refineCells cells left right leftStep rightStep).length =
      (cells.map (pieceCount left right)).sum := by
  classical
  induction cells with
  | nil => simp [refineCells, clippedImages]
  | cons s cells ih =>
      by_cases hasLeft : (s ∩ Set.Iic left).Nonempty <;>
        by_cases hasRight : (s ∩ Set.Ici right).Nonempty <;>
        simp [refineCells, clippedImages, pieceCount, hasLeft, hasRight] at ih ⊢ <;> omega

private theorem source_of_clipped_image {cells : List (Set α)} {side : Set α}
    {step : α ≃o α} {out : Set α} (member : out ∈ clippedImages cells side step) :
    ∃ s ∈ cells, out = step '' (s ∩ side) := by
  classical
  unfold clippedImages at member
  obtain ⟨s, hs, rfl⟩ := List.mem_map.mp member
  exact ⟨s, (List.mem_filter.mp hs).1, rfl⟩

private theorem clipped_images_pairwise_disjoint {cells : List (Set α)}
    (disjoint : cells.Pairwise Disjoint) (side : Set α) (step : α ≃o α) :
    (clippedImages cells side step).Pairwise Disjoint := by
  classical
  unfold clippedImages
  apply List.pairwise_map.mpr
  apply (disjoint.filter _).imp
  intro s t separate
  exact Set.disjoint_image_of_injective step.injective
    (separate.mono Set.inter_subset_left Set.inter_subset_left)

private theorem clipped_image_properties {cells : List (Set α)} {side ambient : Set α}
    {step : α ≃o α} (sideConnected : side.OrdConnected)
    (cellProperties : ∀ s ∈ cells, s.OrdConnected ∧ s ⊆ ambient)
    (keepsAmbient : step '' (ambient ∩ side) ⊆ ambient) :
    ∀ out ∈ clippedImages cells side step, out.OrdConnected ∧ out ⊆ ambient := by
  intro out member
  obtain ⟨s, hs, rfl⟩ := source_of_clipped_image member
  obtain ⟨connected, inAmbient⟩ := cellProperties s hs
  letI : (s ∩ side).OrdConnected := connected.inter sideConnected
  exact ⟨Set.ordConnected_image step,
    (Set.image_mono (Set.inter_subset_inter_left _ inAmbient)).trans keepsAmbient⟩

noncomputable def imageCells (ambient : Set α) (left right : α)
    (leftStep rightStep : α ≃o α) : Nat → List (Set α)
  | 0 => [ambient]
  | n + 1 => refineCells (imageCells ambient left right leftStep rightStep n)
      left right leftStep rightStep

/-- The final image of a reverse-listed itinerary, with the last
chronological letter at the head of the list. -/
def itineraryImage (ambient : Set α) (left right : α)
    (leftStep rightStep : α ≃o α) : List Bool → Set α
  | [] => ambient
  | false :: rest =>
      leftStep '' (itineraryImage ambient left right leftStep rightStep rest ∩ Set.Iic left)
  | true :: rest =>
      rightStep '' (itineraryImage ambient left right leftStep rightStep rest ∩ Set.Ici right)

private theorem clipped_image_mem {cells : List (Set α)} {side : Set α}
    {step : α ≃o α} {s : Set α} (member : s ∈ cells) (nonempty : (s ∩ side).Nonempty) :
    step '' (s ∩ side) ∈ clippedImages cells side step := by
  classical
  unfold clippedImages
  exact List.mem_map.mpr ⟨s, List.mem_filter.mpr ⟨member, decide_eq_true nonempty⟩, rfl⟩

theorem itineraryImage_mem_cells (ambient : Set α) (left right : α)
    (leftStep rightStep : α ≃o α) (word : List Bool)
    (nonempty : (itineraryImage ambient left right leftStep rightStep word).Nonempty) :
    itineraryImage ambient left right leftStep rightStep word ∈
      imageCells ambient left right leftStep rightStep word.length := by
  induction word with
  | nil => simp [itineraryImage, imageCells]
  | cons bit rest ih =>
      cases bit
      · obtain ⟨_, u, hu, _⟩ := nonempty
        have previous := ih ⟨u, hu.1⟩
        exact List.mem_append.mpr (Or.inl (clipped_image_mem previous ⟨u, hu⟩))
      · obtain ⟨_, u, hu, _⟩ := nonempty
        have previous := ih ⟨u, hu.1⟩
        exact List.mem_append.mpr (Or.inr (clipped_image_mem previous ⟨u, hu⟩))

private theorem itineraryImage_subset (ambient : Set α) (left right : α)
    (leftStep rightStep : α ≃o α)
    (keepsLeft : leftStep '' (ambient ∩ Set.Iic left) ⊆ ambient)
    (keepsRight : rightStep '' (ambient ∩ Set.Ici right) ⊆ ambient) (word : List Bool) :
    itineraryImage ambient left right leftStep rightStep word ⊆ ambient := by
  induction word with
  | nil => exact Set.Subset.rfl
  | cons bit _ ih =>
      cases bit
      · exact (Set.image_mono (Set.inter_subset_inter_left _ ih)).trans keepsLeft
      · exact (Set.image_mono (Set.inter_subset_inter_left _ ih)).trans keepsRight

private theorem distinct_itineraryImages_disjoint (ambient : Set α) (left right : α)
    (leftStep rightStep : α ≃o α)
    (keepsLeft : leftStep '' (ambient ∩ Set.Iic left) ⊆ ambient)
    (keepsRight : rightStep '' (ambient ∩ Set.Ici right) ⊆ ambient)
    (separate : Disjoint (leftStep '' (ambient ∩ Set.Iic left))
      (rightStep '' (ambient ∩ Set.Ici right))) {a b : List Bool}
    (sameLength : a.length = b.length) (distinct : a ≠ b) :
    Disjoint (itineraryImage ambient left right leftStep rightStep a)
      (itineraryImage ambient left right leftStep rightStep b) := by
  induction a generalizing b with
  | nil =>
      have bNil : b = [] := List.length_eq_zero_iff.mp sameLength.symm
      exact (distinct bNil.symm).elim
  | cons x xs ih =>
      cases b with
      | nil => simp at sameLength
      | cons y ys =>
          have shorterLength : xs.length = ys.length := Nat.succ.inj sameLength
          have subsetXs := itineraryImage_subset ambient left right leftStep rightStep
            keepsLeft keepsRight xs
          have subsetYs := itineraryImage_subset ambient left right leftStep rightStep
            keepsLeft keepsRight ys
          cases x <;> cases y
          · have smaller := ih shorterLength (fun eq => distinct (congrArg (false :: ·) eq))
            exact Set.disjoint_image_of_injective leftStep.injective
              (smaller.mono Set.inter_subset_left Set.inter_subset_left)
          · exact separate.mono
              (Set.image_mono (Set.inter_subset_inter_left _ subsetXs))
              (Set.image_mono (Set.inter_subset_inter_left _ subsetYs))
          · exact separate.symm.mono
              (Set.image_mono (Set.inter_subset_inter_left _ subsetXs))
              (Set.image_mono (Set.inter_subset_inter_left _ subsetYs))
          · have smaller := ih shorterLength (fun eq => distinct (congrArg (true :: ·) eq))
            exact Set.disjoint_image_of_injective rightStep.injective
              (smaller.mono Set.inter_subset_left Set.inter_subset_left)

/-- Iterating the two-domain refinement produces at most one new
nonempty interval cell per letter when the two images stay separated. -/
theorem length_imageCells_le (ambient : Set α) {left right : α}
    (leftStep rightStep : α ≃o α) (gap : left ≤ right) (ambientConnected : ambient.OrdConnected)
    (keepsLeft : leftStep '' (ambient ∩ Set.Iic left) ⊆ ambient)
    (keepsRight : rightStep '' (ambient ∩ Set.Ici right) ⊆ ambient)
    (separate : Disjoint (leftStep '' (ambient ∩ Set.Iic left))
      (rightStep '' (ambient ∩ Set.Ici right))) (n : Nat) :
    (imageCells ambient left right leftStep rightStep n).length ≤ n + 1 := by
  have claim (k : Nat) :
      let cells := imageCells ambient left right leftStep rightStep k
      (∀ s ∈ cells, s.OrdConnected ∧ s ⊆ ambient) ∧
        cells.Pairwise Disjoint ∧ cells.length ≤ k + 1 := by
    induction k with
    | zero => simpa [imageCells] using ambientConnected
    | succ k ih =>
        let cells := imageCells ambient left right leftStep rightStep k
        change (∀ s ∈ cells, s.OrdConnected ∧ s ⊆ ambient) ∧
          cells.Pairwise Disjoint ∧ cells.length ≤ k + 1 at ih
        obtain ⟨properties, disjoint, lengthBound⟩ := ih
        have leftProperties := clipped_image_properties Set.ordConnected_Iic properties keepsLeft
        have rightProperties := clipped_image_properties Set.ordConnected_Ici properties keepsRight
        change (∀ s ∈ refineCells cells left right leftStep rightStep,
            s.OrdConnected ∧ s ⊆ ambient) ∧
          (refineCells cells left right leftStep rightStep).Pairwise Disjoint ∧
          (refineCells cells left right leftStep rightStep).length ≤ k + 1 + 1
        refine ⟨?_, ?_, ?_⟩
        · simp only [refineCells, List.mem_append]
          intro out member
          exact member.elim (leftProperties out) (rightProperties out)
        · unfold refineCells
          refine List.pairwise_append.mpr
            ⟨clipped_images_pairwise_disjoint disjoint _ _,
              clipped_images_pairwise_disjoint disjoint _ _, ?_⟩
          intro l hl r hr
          obtain ⟨s, hs, rfl⟩ := source_of_clipped_image hl
          obtain ⟨t, ht, rfl⟩ := source_of_clipped_image hr
          exact separate.mono
            (Set.image_mono (Set.inter_subset_inter_left _ (properties s hs).2))
            (Set.image_mono (Set.inter_subset_inter_left _ (properties t ht).2))
        · rw [length_refineCells]
          have refineBound :=
            sum_pieces_le_length_add_one cells gap (fun s hs => (properties s hs).1) disjoint
          omega
  exact (claim n).2.2

theorem card_realizable_words_le (ambient : Set α) {left right : α}
    (leftStep rightStep : α ≃o α) (gap : left ≤ right) (ambientConnected : ambient.OrdConnected)
    (keepsLeft : leftStep '' (ambient ∩ Set.Iic left) ⊆ ambient)
    (keepsRight : rightStep '' (ambient ∩ Set.Ici right) ⊆ ambient)
    (separate : Disjoint (leftStep '' (ambient ∩ Set.Iic left))
      (rightStep '' (ambient ∩ Set.Ici right))) {n : Nat} (words : Finset (List Bool))
    (sameLength : ∀ w ∈ words, w.length = n)
    (realizable : ∀ w ∈ words, (itineraryImage ambient left right leftStep rightStep w).Nonempty) :
    words.card ≤ n + 1 := by
  classical
  let imageWord := itineraryImage ambient left right leftStep rightStep
  let cells := imageCells ambient left right leftStep rightStep n
  have mapsTo : Set.MapsTo imageWord (↑words) (↑cells.toFinset) := by
    intro word member
    have here := itineraryImage_mem_cells ambient left right leftStep rightStep word
      (realizable word member)
    rw [sameLength word member] at here
    exact List.mem_toFinset.mpr here
  have injectiveOn : Set.InjOn imageWord (↑words) := by
    intro a ha b hb equal
    by_contra distinct
    have disjoint := distinct_itineraryImages_disjoint ambient left right leftStep rightStep
      keepsLeft keepsRight separate ((sameLength a ha).trans (sameLength b hb).symm) distinct
    obtain ⟨endpt, reached⟩ := realizable a ha
    have reachedB : endpt ∈ imageWord b := by
      rw [← equal]
      exact reached
    exact (Set.disjoint_left.mp disjoint reached) reachedB
  calc
    words.card ≤ cells.toFinset.card := Finset.card_le_card_of_injOn imageWord mapsTo injectiveOn
    _ ≤ cells.length := List.toFinset_card_le cells
    _ ≤ n + 1 := length_imageCells_le ambient leftStep rightStep gap ambientConnected
      keepsLeft keepsRight separate n

def evenInverse : ℚ ≃o ℚ := OrderIso.mulLeft₀ 2 (by norm_num)

def oddInverse : ℚ ≃o ℚ :=
  (evenInverse.trans (OrderIso.addRight (-1))).trans (OrderIso.divRight₀ 3 (by norm_num))

@[simp] theorem evenInverse_apply (x : ℚ) : evenInverse x = 2 * x := by
  rfl

@[simp] theorem oddInverse_apply (x : ℚ) : oddInverse x = (2 * x - 1) / 3 := by
  simp [oddInverse, sub_eq_add_neg]

def affineCrown (cap : Nat) : Set ℚ :=
  Set.Icc ((2 * (↑(cap / 2) : ℚ) + 1) / 3) (↑cap)

private theorem affine_crown_domains (cap : Nat) :
    let left := (↑(cap / 2) : ℚ)
    let right := left + 1
    let ambient := affineCrown cap
    (evenInverse '' (ambient ∩ Set.Iic left) ⊆ ambient) ∧
      (oddInverse '' (ambient ∩ Set.Ici right) ⊆ ambient) ∧
      Disjoint (evenInverse '' (ambient ∩ Set.Iic left)) (oddInverse '' (ambient ∩ Set.Ici right)) := by
  let half : ℚ := ↑(cap / 2)
  let top : ℚ := ↑cap
  let floor : ℚ := (2 * half + 1) / 3
  have hHalf : 0 ≤ half := Nat.cast_nonneg _
  have hTop : 0 ≤ top := Nat.cast_nonneg _
  have lowerNat : 2 * (cap / 2) ≤ cap := by omega
  have upperNat : cap ≤ 2 * (cap / 2) + 1 := by omega
  have lowerTop : 2 * half ≤ top := by
    dsimp [half, top]
    exact_mod_cast lowerNat
  have upperTop : top ≤ 2 * half + 1 := by
    dsimp [half, top]
    exact_mod_cast upperNat
  change (evenInverse '' (Set.Icc floor top ∩ Set.Iic half) ⊆ Set.Icc floor top) ∧
    (oddInverse '' (Set.Icc floor top ∩ Set.Ici (half + 1)) ⊆ Set.Icc floor top) ∧
    Disjoint (evenInverse '' (Set.Icc floor top ∩ Set.Iic half))
      (oddInverse '' (Set.Icc floor top ∩ Set.Ici (half + 1)))
  refine ⟨?_, ?_, ?_⟩
  · rintro _ ⟨v, ⟨⟨above, _⟩, lside⟩, rfl⟩
    change v ≤ half at lside
    simp only [evenInverse_apply, Set.mem_Icc]
    dsimp [floor] at above ⊢
    exact ⟨by linarith, by linarith⟩
  · rintro _ ⟨v, ⟨⟨_, below⟩, rside⟩, rfl⟩
    change half + 1 ≤ v at rside
    simp only [oddInverse_apply, Set.mem_Icc]
    dsimp [floor]
    exact ⟨by linarith, by linarith⟩
  · apply Set.disjoint_left.mpr
    rintro _ ⟨v, ⟨⟨above, _⟩, _⟩, rfl⟩ ⟨u, ⟨⟨_, below⟩, _⟩, same⟩
    simp only [evenInverse_apply, oddInverse_apply] at same
    dsimp [floor] at above
    linarith

theorem length_affine_crown_cells_le (cap n : Nat) :
    (imageCells (affineCrown cap) (↑(cap / 2) : ℚ) (↑(cap / 2) + 1)
      evenInverse oddInverse n).length ≤ n + 1 := by
  obtain ⟨keepsLeft, keepsRight, separate⟩ := affine_crown_domains cap
  exact length_imageCells_le (affineCrown cap) evenInverse oddInverse (by linarith)
    Set.ordConnected_Icc keepsLeft keepsRight separate n

/-- Actual non-low inverse words starting within the high interval.
The word lists the last chronological step first. -/
def naturalWordRun (cap source : Nat) : List Bool → Nat → Prop
  | [], x => x = source ∧ 2 * (cap / 2) + 1 ≤ 3 * x ∧ x ≤ cap
  | false :: rest, x =>
      ∃ v, naturalWordRun cap source rest v ∧ 2 * v ≤ cap ∧ x = 2 * v
  | true :: rest, x =>
      ∃ v, naturalWordRun cap source rest v ∧ cap < 2 * v ∧ v % 3 = 2 ∧ x = (2 * v - 1) / 3

theorem natural_word_in_affine_image {cap source : Nat} {word : List Bool} {x : Nat}
    (realized : naturalWordRun cap source word x) :
    (x : ℚ) ∈ itineraryImage (affineCrown cap) (↑(cap / 2) : ℚ) (↑(cap / 2) + 1)
      evenInverse oddInverse word := by
  induction word generalizing x with
  | nil =>
      rcases realized with ⟨_, lower, upper⟩
      change (2 * (↑(cap / 2) : ℚ) + 1) / 3 ≤ (x : ℚ) ∧ (x : ℚ) ≤ (cap : ℚ)
      have lowerQ : 2 * (↑(cap / 2) : ℚ) + 1 ≤ 3 * (x : ℚ) := by exact_mod_cast lower
      exact ⟨by linarith, by exact_mod_cast upper⟩
  | cons bit rest ih =>
      cases bit
      · obtain ⟨v, previous, bound, rfl⟩ := realized
        refine ⟨(v : ℚ), ⟨ih previous, ?_⟩, ?_⟩
        · change (v : ℚ) ≤ (↑(cap / 2) : ℚ)
          exact_mod_cast (show v ≤ cap / 2 by omega)
        · simp
      · obtain ⟨v, previous, bound, residue, image⟩ := realized
        refine ⟨(v : ℚ), ⟨ih previous, ?_⟩, ?_⟩
        · change (↑(cap / 2) : ℚ) + 1 ≤ (v : ℚ)
          exact_mod_cast (show cap / 2 + 1 ≤ v by omega)
        · have naturalEquation : 2 * v = 3 * x + 1 := by omega
          have rationalEquation : 2 * (v : ℚ) = 3 * (x : ℚ) + 1 := by
            exact_mod_cast naturalEquation
          simp only [oddInverse_apply]
          linarith

/-- At most one more itinerary than the number of ticks can be realized
by high-band integer paths with no low odd inverse. -/
theorem card_natural_crown_words_le (cap n : Nat) (words : Finset (List Bool))
    (sameLength : ∀ w ∈ words, w.length = n)
    (realizable : ∀ w ∈ words, ∃ source x, naturalWordRun cap source w x) :
    words.card ≤ n + 1 := by
  obtain ⟨keepsLeft, keepsRight, separate⟩ := affine_crown_domains cap
  apply card_realizable_words_le (affineCrown cap) evenInverse oddInverse (by linarith)
    Set.ordConnected_Icc keepsLeft keepsRight separate words sameLength
  intro w member
  obtain ⟨_, x, hx⟩ := realizable w member
  exact ⟨(x : ℚ), natural_word_in_affine_image hx⟩

def oddCount : List Bool → Nat
  | [] => 0
  | false :: rest => oddCount rest
  | true :: rest => oddCount rest + 1

theorem oddCount_le_length (word : List Bool) : oddCount word ≤ word.length := by
  induction word with
  | nil => simp [oddCount]
  | cons bit rest ih => cases bit <;> simp [oddCount] <;> omega

private theorem source_in_crown {cap source x : Nat} {word : List Bool}
    (run : naturalWordRun cap source word x) : 2 * (cap / 2) + 1 ≤ 3 * source ∧ source ≤ cap := by
  induction word generalizing x with
  | nil =>
      obtain ⟨rfl, lower, upper⟩ := run
      exact ⟨lower, upper⟩
  | cons bit _ ih =>
      cases bit <;> obtain ⟨_, previous, _⟩ := run <;> exact ih previous

private theorem endpoint_in_crown {cap source x : Nat} {word : List Bool}
    (run : naturalWordRun cap source word x) : 2 * (cap / 2) + 1 ≤ 3 * x ∧ x ≤ cap := by
  induction word generalizing x with
  | nil => exact run.2
  | cons bit _ ih =>
      cases bit
      · obtain ⟨_, previous, capGate, rfl⟩ := run
        have bounds := ih previous
        omega
      · obtain ⟨_, previous, capGate, residue, rfl⟩ := run
        have bounds := ih previous
        omega

private theorem same_word_difference {cap a b x y : Nat} {word : List Bool}
    (fromA : naturalWordRun cap a word x) (fromB : naturalWordRun cap b word y) :
    (3 : ℤ) ^ oddCount word * ((y : ℤ) - x) =
      (2 : ℤ) ^ word.length * ((b : ℤ) - a) := by
  induction word generalizing x y with
  | nil =>
      obtain ⟨rfl, _⟩ := fromA
      obtain ⟨rfl, _⟩ := fromB
      simp [oddCount]
  | cons bit rest ih =>
      cases bit
      · obtain ⟨v, pathV, _, rfl⟩ := fromA
        obtain ⟨w, pathW, _, rfl⟩ := fromB
        simp only [oddCount, List.length_cons, Nat.cast_mul, Nat.cast_ofNat, pow_succ (2 : ℤ)]
        calc
          3 ^ oddCount rest * (2 * (w : ℤ) - 2 * (v : ℤ)) =
              2 * (3 ^ oddCount rest * ((w : ℤ) - v)) := by ring
          _ = 2 * (2 ^ rest.length * ((b : ℤ) - a)) := by rw [ih pathV pathW]
          _ = 2 ^ rest.length * 2 * ((b : ℤ) - a) := by ring
      · obtain ⟨v, pathV, gateV, residueV, imageV⟩ := fromA
        obtain ⟨w, pathW, gateW, residueW, imageW⟩ := fromB
        have stepV : 2 * v = 3 * x + 1 := by omega
        have stepW : 2 * w = 3 * y + 1 := by omega
        have castV : 2 * (v : ℤ) = 3 * (x : ℤ) + 1 := by exact_mod_cast stepV
        have castW : 2 * (w : ℤ) = 3 * (y : ℤ) + 1 := by exact_mod_cast stepW
        have stepDifference : 3 * ((y : ℤ) - x) = 2 * ((w : ℤ) - v) := by omega
        simp only [oddCount, List.length_cons, pow_succ]
        calc
          3 ^ oddCount rest * 3 * ((y : ℤ) - x) =
              2 * (3 ^ oddCount rest * ((w : ℤ) - v)) := by
            rw [mul_assoc, stepDifference]
            ring
          _ = 2 * (2 ^ rest.length * ((b : ℤ) - a)) := by rw [ih pathV pathW]
          _ = 2 ^ rest.length * 2 * ((b : ℤ) - a) := by ring

/-- Two starting roots of the same inverse word lie in the same ternary class. -/
theorem same_natural_word_start_modEq {cap a b x y : Nat} {word : List Bool}
    (fromA : naturalWordRun cap a word x) (fromB : naturalWordRun cap b word y) :
    a ≡ b [MOD 3 ^ oddCount word] := by
  have coprime : IsCoprime (3 : ℤ) 2 := ⟨1, -1, by decide⟩
  rw [Nat.modEq_iff_dvd]
  push_cast
  apply (coprime.pow (m := oddCount word) (n := word.length)).dvd_of_dvd_mul_left
  exact ⟨(y : ℤ) - x, (same_word_difference fromA fromB).symm⟩

private theorem correction_power_bound (t : ℚ) (nonneg : 0 ≤ t) (n : Nat) :
    (1 + t) ^ n * (1 - (n : ℚ) * t) ≤ 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
      have correctionStep : (1 + t) * (1 - ((n + 1 : Nat) : ℚ) * t) ≤ 1 - (n : ℚ) * t := by
        push_cast
        nlinarith [mul_nonneg (show 0 ≤ (n : ℚ) + 1 by positivity) (sq_nonneg t)]
      calc
        (1 + t) ^ (n + 1) * (1 - ((n + 1 : Nat) : ℚ) * t) =
            (1 + t) ^ n * ((1 + t) * (1 - ((n + 1 : Nat) : ℚ) * t)) := by rw [pow_succ, mul_assoc]
        _ ≤ (1 + t) ^ n * (1 - (n : ℚ) * t) :=
          mul_le_mul_of_nonneg_left correctionStep (pow_nonneg (by linarith) _)
        _ ≤ 1 := ih

set_option maxHeartbeats 1200000 in
private theorem natural_word_growth_bound {cap source x : Nat} {word : List Bool}
    (capPositive : 0 < cap) (run : naturalWordRun cap source word x) :
    (2 : ℚ) ^ word.length * (source : ℚ) ≤
      (3 * (1 + 1 / (cap : ℚ))) ^ oddCount word * (x : ℚ) := by
  let factor : ℚ := 3 * (1 + 1 / (cap : ℚ))
  have capQ : (0 : ℚ) < (cap : ℚ) := by exact_mod_cast capPositive
  have reciprocalNonneg : 0 ≤ 1 / (cap : ℚ) := div_nonneg (by norm_num) capQ.le
  have factorNonneg : 0 ≤ factor :=
    mul_nonneg (by norm_num) (add_nonneg (by norm_num) reciprocalNonneg)
  change (2 : ℚ) ^ word.length * (source : ℚ) ≤ factor ^ oddCount word * (x : ℚ)
  induction word generalizing x with
  | nil =>
      obtain ⟨rfl, _⟩ := run
      simp [oddCount]
  | cons bit rest ih =>
      cases bit
      · obtain ⟨v, previous, _, rfl⟩ := run
        simp only [oddCount, List.length_cons, Nat.cast_mul, Nat.cast_ofNat, pow_succ (2 : ℚ)]
        calc
          2 ^ rest.length * 2 * (source : ℚ) =
              2 * (2 ^ rest.length * (source : ℚ)) := by ring
          _ ≤ 2 * (factor ^ oddCount rest * (v : ℚ)) :=
            mul_le_mul_of_nonneg_left (ih previous) (by norm_num)
          _ = factor ^ oddCount rest * (2 * (v : ℚ)) := by ring
      · have bounds := endpoint_in_crown run
        obtain ⟨v, previous, gate, residue, image⟩ := run
        have stepEq : 2 * v = 3 * x + 1 := by omega
        have stepRat : 2 * (v : ℚ) = 3 * (x : ℚ) + 1 := by exact_mod_cast stepEq
        have capTimes : cap ≤ 3 * x := by omega
        have capTimesRat : (cap : ℚ) ≤ 3 * (x : ℚ) := by exact_mod_cast capTimes
        have correction : (1 : ℚ) ≤ (3 * (x : ℚ)) / (cap : ℚ) := by
          apply (le_div_iff₀ capQ).2
          simpa using capTimesRat
        have stepInequality : 2 * (v : ℚ) ≤ factor * (x : ℚ) := by
          calc
            2 * (v : ℚ) = 3 * (x : ℚ) + 1 := stepRat
            _ ≤ 3 * (x : ℚ) + (3 * (x : ℚ)) / (cap : ℚ) := by linarith
            _ = factor * (x : ℚ) := by dsimp [factor]; ring
        simp only [oddCount, List.length_cons, pow_succ]
        calc
          2 ^ rest.length * 2 * (source : ℚ) =
              2 * (2 ^ rest.length * (source : ℚ)) := by ring
          _ ≤ 2 * (factor ^ oddCount rest * (v : ℚ)) :=
            mul_le_mul_of_nonneg_left (ih previous) (by norm_num)
          _ = factor ^ oddCount rest * (2 * (v : ℚ)) := by ring
          _ ≤ factor ^ oddCount rest * (factor * (x : ℚ)) :=
            mul_le_mul_of_nonneg_left stepInequality (pow_nonneg factorNonneg _)
          _ = factor ^ oddCount rest * factor * (x : ℚ) := by ring

/-- A long enough capped high-band word has ternary modulus larger
than the cap. It uses only a rational first-order correction bound. -/
theorem crown_word_modulus_gt_cap {cap source x : Nat} {word : List Bool}
    (capPositive : 0 < cap) (short : word.length ≤ cap / 2)
    (long : 6 * cap < 2 ^ word.length) (run : naturalWordRun cap source word x) :
    cap < 3 ^ oddCount word := by
  have capQ : (0 : ℚ) < (cap : ℚ) := by exact_mod_cast capPositive
  have rawGrowth := natural_word_growth_bound capPositive run
  rw [mul_pow] at rawGrowth
  have times := oddCount_le_length word
  have oddBudget : 2 * oddCount word ≤ cap := by omega
  have oddBudgetQ : 2 * (↑(oddCount word) : ℚ) ≤ (cap : ℚ) := by exact_mod_cast oddBudget
  have ratioBound : (↑(oddCount word) : ℚ) / (cap : ℚ) ≤ 1 / 2 := by
    apply (div_le_iff₀ capQ).2
    linarith
  have multiplierBound :
      (1 / 2 : ℚ) ≤ 1 - (↑(oddCount word) : ℚ) * (1 / (cap : ℚ)) := by
    rw [mul_one_div]
    linarith
  have reciprocalNonneg : 0 ≤ 1 / (cap : ℚ) := div_nonneg (by norm_num) capQ.le
  have localCorrection :=
    correction_power_bound (1 / (cap : ℚ)) reciprocalNonneg (oddCount word)
  have powerNonneg : 0 ≤ (1 + 1 / (cap : ℚ)) ^ oddCount word :=
    pow_nonneg (add_nonneg (by norm_num) reciprocalNonneg) _
  have correctionBound : (1 + 1 / (cap : ℚ)) ^ oddCount word ≤ 2 := by
    have twoSided := (mul_le_mul_of_nonneg_left multiplierBound powerNonneg).trans localCorrection
    linarith
  have startBound := (source_in_crown run).1
  have xBound := (endpoint_in_crown run).2
  have startAtLeast : cap ≤ 3 * source := by omega
  have startRat : (cap : ℚ) ≤ 3 * (source : ℚ) := by exact_mod_cast startAtLeast
  have xRat : (x : ℚ) ≤ (cap : ℚ) := by exact_mod_cast xBound
  have cleared : (2 : ℚ) ^ word.length * (cap : ℚ) ≤
      (6 * (3 : ℚ) ^ oddCount word) * (cap : ℚ) := by
    calc
      2 ^ word.length * (cap : ℚ) ≤ 2 ^ word.length * (3 * (source : ℚ)) :=
        mul_le_mul_of_nonneg_left startRat (by positivity)
      _ = 3 * (2 ^ word.length * (source : ℚ)) := by ring
      _ ≤ 3 * (3 ^ oddCount word * (1 + 1 / (cap : ℚ)) ^ oddCount word * (x : ℚ)) :=
        mul_le_mul_of_nonneg_left rawGrowth (by norm_num)
      _ ≤ 3 * (3 ^ oddCount word * 2 * (cap : ℚ)) := by
        gcongr
      _ = 6 * 3 ^ oddCount word * (cap : ℚ) := by ring
  have reduced := (mul_le_mul_iff_left₀ capQ).1 cleared
  have naturalBound : 2 ^ word.length ≤ 6 * 3 ^ oddCount word := by exact_mod_cast reduced
  omega

theorem card_window_sources_le (cap n : Nat) (capPositive : 0 < cap) (short : n ≤ cap / 2)
    (long : 6 * cap < 2 ^ n) (starts : Finset Nat)
    (windows : ∀ s ∈ starts, ∃ word : List Bool,
      word.length = n ∧ ∃ x, naturalWordRun cap s word x) :
    starts.card ≤ n + 1 := by
  classical
  let code (v : {x // x ∈ starts}) := Classical.choose (windows v.1 v.2)
  have codeLength (v : {x // x ∈ starts}) : (code v).length = n :=
    (Classical.choose_spec (windows v.1 v.2)).1
  have codeRealizes (v : {x // x ∈ starts}) : ∃ x, naturalWordRun cap v.1 (code v) x :=
    (Classical.choose_spec (windows v.1 v.2)).2
  have uniqueCode : Function.Injective code := by
    intro a b same
    obtain ⟨x, fromA⟩ := codeRealizes a
    obtain ⟨y, fromB⟩ := codeRealizes b
    rw [← same] at fromB
    have modulus := crown_word_modulus_gt_cap capPositive
      (by rw [codeLength]; exact short) (by rw [codeLength]; exact long) fromA
    have congruence := same_natural_word_start_modEq fromA fromB
    change a.1 % (3 ^ oddCount (code a)) = b.1 % (3 ^ oddCount (code a)) at congruence
    rw [Nat.mod_eq_of_lt ((source_in_crown fromA).2.trans_lt modulus),
      Nat.mod_eq_of_lt ((source_in_crown fromB).2.trans_lt modulus)] at congruence
    exact Subtype.ext congruence
  let codes := starts.attach.image code
  have lengthAll : ∀ word ∈ codes, List.length word = n := by
    intro word member
    obtain ⟨v, _, rfl⟩ := Finset.mem_image.mp member
    exact codeLength v
  have realizations : ∀ word ∈ codes, ∃ source x, naturalWordRun cap source word x := by
    intro word member
    obtain ⟨v, _, rfl⟩ := Finset.mem_image.mp member
    obtain ⟨x, hx⟩ := codeRealizes v
    exact ⟨v.1, x, hx⟩
  calc
    starts.card = starts.attach.card := Finset.card_attach.symm
    _ = codes.card := (Finset.card_image_of_injective _ uniqueCode).symm
    _ ≤ n + 1 := card_natural_crown_words_le cap n codes lengthAll realizations

def crownFreeStep (cap x y : Nat) : Prop :=
  (2 * x ≤ cap ∧ y = 2 * x) ∨
    (cap < 2 * x ∧ x % 3 = 2 ∧ y = (2 * x - 1) / 3)

private theorem natural_run_of_steps (states : Nat → Nat) (cap start count : Nat)
    (height : 2 * (cap / 2) + 1 ≤ 3 * states start ∧ states start ≤ cap)
    (steps : ∀ j < count, crownFreeStep cap (states (start + j)) (states (start + j + 1))) :
    ∃ word : List Bool, word.length = count ∧
      naturalWordRun cap (states start) word (states (start + count)) := by
  induction count with
  | zero => exact ⟨[], rfl, rfl, height⟩
  | succ count ih =>
      obtain ⟨word, wordLength, run⟩ := ih (fun j hj => steps j (by omega))
      rcases steps count (Nat.lt_succ_self _) with left | right
      · exact ⟨false :: word, by simp [wordLength], states (start + count), run, left⟩
      · exact ⟨true :: word, by simp [wordLength], states (start + count), run, right⟩

/-- Every length-n window in a simple crown path has a distinct starting
integer. If the modulus bound applies, at most n+1 such windows exist. -/
theorem simple_crown_length_le (states : Nat → Nat) {cap length n : Nat}
    (capPositive : 0 < cap) (short : n ≤ cap / 2) (long : 6 * cap < 2 ^ n)
    (heights : ∀ i ≤ length, 2 * (cap / 2) + 1 ≤ 3 * states i ∧ states i ≤ cap)
    (simple : Set.InjOn states (Set.Iic length))
    (steps : ∀ i < length, crownFreeStep cap (states i) (states (i + 1))) :
    length ≤ 2 * n := by
  by_cases noWindow : length < n
  · omega
  have nLeLength : n ≤ length := by omega
  let startAtWindow (i : Fin (length + 1 - n)) := states i.val
  have injective : Function.Injective startAtWindow := by
    intro i j equal
    apply Fin.ext
    exact simple (show i.val ≤ length by have := i.isLt; omega)
      (show j.val ≤ length by have := j.isLt; omega) equal
  let starts := Finset.univ.image startAtWindow
  have windows : ∀ s ∈ starts, ∃ word : List Bool,
      word.length = n ∧ ∃ x, naturalWordRun cap s word x := by
    intro s member
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp member
    have iBound : i.val + n ≤ length := by have := i.isLt; omega
    obtain ⟨word, wordCount, run⟩ :=
      natural_run_of_steps states cap i.val n (heights i.val (by omega))
        (fun j hj => steps (i.val + j) (by omega))
    exact ⟨word, wordCount, states (i.val + n), run⟩
  have cardBound := card_window_sources_le cap n capPositive short long starts windows
  have exactCard : starts.card = length + 1 - n := by
    unfold starts
    rw [Finset.card_image_of_injective _ injective, Finset.card_univ, Fintype.card_fin]
  omega

private theorem two_mul_log_buffer_le_pow (k : Nat) : 2 * (4 + k + 4) ≤ 2 ^ (4 + k) := by
  induction k with
  | zero => decide
  | succ k ih =>
      rw [show 4 + (k + 1) = (4 + k) + 1 by omega, Nat.pow_succ]
      omega

/-- Explicit logarithmic clock for a simple high-band segment with
no low inverse odd step. The preceding doubling portion is separate. -/
theorem simple_crown_length_le_log (states : Nat → Nat) {cap length : Nat} (large : 16 ≤ cap)
    (heights : ∀ i ≤ length, 2 * (cap / 2) + 1 ≤ 3 * states i ∧ states i ≤ cap)
    (simple : Set.InjOn states (Set.Iic length))
    (steps : ∀ i < length, crownFreeStep cap (states i) (states (i + 1))) :
    length ≤ 2 * (Nat.log 2 cap + 4) := by
  have positive : 0 < cap := by omega
  let h := Nat.log 2 cap
  have hLarge : 4 ≤ h := Nat.le_log_of_pow_le (by decide) large
  have fits := two_mul_log_buffer_le_pow (h - 4)
  have exactIndex : 4 + (h - 4) = h := by omega
  rw [exactIndex] at fits
  have powerLe : 2 ^ h ≤ cap := Nat.pow_log_le_self 2 (by omega)
  have shorter : h + 4 ≤ cap / 2 := by omega
  have powerGt : cap < 2 ^ (h + 1) := Nat.lt_pow_succ_log_self (by decide) cap
  have scaledPower : 2 ^ (h + 4) = 8 * 2 ^ (h + 1) := by
    rw [show h + 4 = (h + 1) + 3 by omega, Nat.pow_add]
    omega
  have longer : 6 * cap < 2 ^ (h + 4) := by omega
  exact simple_crown_length_le states positive shorter longer heights simple steps

private theorem doubling_prefix_length_le (states : Nat → Nat) {cap length : Nat}
    (positive : 0 < states 0) (bounded : states length ≤ cap)
    (doubling : ∀ i < length, states (i + 1) = 2 * states i) :
    length ≤ Nat.log 2 cap := by
  have values (i : Nat) (bound : i ≤ length) : states i = 2 ^ i * states 0 := by
    induction i with
    | zero => simp
    | succ i ih =>
        rw [doubling i (by omega), ih (by omega), Nat.pow_succ]
        ring
  rw [values length le_rfl] at bounded
  exact Nat.le_log_of_pow_le (by decide)
    ((Nat.le_mul_of_pos_right _ positive).trans bounded)

/-- The whole free inverse trunk has logarithmic length. Before the
first high odd inverse it consists only of doublings. From the first
odd image onward it stays in the high interval. -/
theorem simple_free_trunk_length_le_log (states : Nat → Nat) {cap length : Nat}
    (large : 16 ≤ cap) (heights : ∀ i ≤ length, 0 < states i ∧ states i ≤ cap)
    (simple : Set.InjOn states (Set.Iic length))
    (steps : ∀ i < length, crownFreeStep cap (states i) (states (i + 1))) :
    length ≤ 3 * Nat.log 2 cap + 9 := by
  let isHigh (i : Nat) := i < length ∧ cap < 2 * states i
  by_cases hasOdd : ∃ i, isHigh i
  · let first := Nat.find hasOdd
    have firstHigh : isHigh first := Nat.find_spec hasOdd
    obtain ⟨firstWithin, highAtFirst⟩ := firstHigh
    have prefixDoublings (i : Nat) (before : i < first) : states (i + 1) = 2 * states i := by
      rcases steps i (before.trans firstWithin) with left | right
      · exact left.2
      · exact (Nat.find_min hasOdd before ⟨before.trans firstWithin, right.1⟩).elim
    have prefixBound := doubling_prefix_length_le states (heights 0 (by omega)).1
      (heights first firstWithin.le).2 prefixDoublings
    have firstInCrown : 2 * (cap / 2) + 1 ≤ 3 * states (first + 1) := by
      rcases steps first firstWithin with ⟨evenGate, _⟩ | ⟨oddGate, residue, value⟩ <;> omega
    let shifted (i : Nat) := states (first + 1 + i)
    let suffix := length - (first + 1)
    have crownHeights (i : Nat) (within : i ≤ suffix) :
        2 * (cap / 2) + 1 ≤ 3 * shifted i ∧ shifted i ≤ cap := by
      have position : first + 1 + i ≤ length := by
        dsimp [suffix] at within
        omega
      refine ⟨?_, (heights (first + 1 + i) position).2⟩
      induction i with
      | zero => exact firstInCrown
      | succ i ih =>
          have previousBound := ih (by omega) (by omega)
          rcases steps (first + 1 + i) (by omega) with left | right
          · obtain ⟨_, value⟩ := left
            change 2 * (cap / 2) + 1 ≤ 3 * states (first + 1 + i) at previousBound
            change 2 * (cap / 2) + 1 ≤ 3 * states (first + 1 + i + 1)
            omega
          · obtain ⟨gate, residue, value⟩ := right
            change 2 * (cap / 2) + 1 ≤ 3 * states (first + 1 + i + 1)
            omega
    have shiftedSimple : Set.InjOn shifted (Set.Iic suffix) := by
      intro i hi j hj same
      change i ≤ length - (first + 1) at hi
      change j ≤ length - (first + 1) at hj
      have originalSame := simple
        (show first + 1 + i ≤ length by omega)
        (show first + 1 + j ≤ length by omega) same
      omega
    have shiftedSteps (i : Nat) (within : i < suffix) :
        crownFreeStep cap (shifted i) (shifted (i + 1)) := by
      have position : first + 1 + i < length := by
        dsimp [suffix] at within
        omega
      exact steps (first + 1 + i) position
    have suffixBound :=
      simple_crown_length_le_log shifted large crownHeights shiftedSimple shiftedSteps
    dsimp [suffix] at suffixBound
    omega
  · have onlyDoubling (i : Nat) (within : i < length) : states (i + 1) = 2 * states i := by
      rcases steps i within with left | right
      · exact left.2
      · exact (hasOdd ⟨i, within, right.1⟩).elim
    have whole := doubling_prefix_length_le states (heights 0 (by omega)).1
      (heights length le_rfl).2 onlyDoubling
    omega

end R4IntervalCells

#print axioms R4IntervalCells.sum_pieces_le_length_add_one
#print axioms R4IntervalCells.length_imageCells_le
#print axioms R4IntervalCells.length_affine_crown_cells_le
#print axioms R4IntervalCells.card_natural_crown_words_le
#print axioms R4IntervalCells.same_natural_word_start_modEq
#print axioms R4IntervalCells.crown_word_modulus_gt_cap
#print axioms R4IntervalCells.simple_crown_length_le_log
#print axioms R4IntervalCells.simple_free_trunk_length_le_log
