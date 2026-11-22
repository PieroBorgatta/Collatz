import Mathlib.Data.Finset.Card
import Mathlib.Data.List.Basic
import Lean.Elab.Tactic.Omega

/-!
The deterministic comparison behind the sharp binary automaton tail.
A decreasing preferred move is specified by a shortest-distance rank.
The relabeling is injective and maps every surviving word to a word with
no run of as many preferred moves as there are available rank levels.
-/

namespace PostV7.RunDomination

variable {State : Type*}

/-- The state after all letters are read from left to right. -/
def follow (step : State → Bool → State) (state : State) : List Bool → State
  | [] => state
  | bit :: rest => follow step (step state bit) rest

/-- Relabel each letter by whether it uses the current preferred move. -/
def markMoves (step : State → Bool → State) (preferred : State → Bool)
    (state : State) : List Bool → List Bool
  | [] => []
  | bit :: rest => (bit == preferred state) :: markMoves step preferred (step state bit) rest

/-- Recover the original letter from its preferred-move marker. -/
def originalBit (preferred marker : Bool) : Bool :=
  if marker then preferred else !preferred

/-- Invert the online relabeling by reconstructing the state along the way. -/
def readMoves (step : State → Bool → State) (preferred : State → Bool)
    (state : State) : List Bool → List Bool
  | [] => []
  | marker :: rest =>
      let bit := originalBit (preferred state) marker
      bit :: readMoves step preferred (step state bit) rest

private theorem originalBit_mark (preferred bit : Bool) :
    originalBit preferred (bit == preferred) = bit := by
  cases preferred <;> cases bit <;> rfl

theorem readMoves_markMoves (step : State → Bool → State) (preferred : State → Bool)
    (state : State) (word : List Bool) :
    readMoves step preferred state (markMoves step preferred state word) = word := by
  induction word generalizing state with
  | nil => rfl
  | cons bit rest ih =>
      simp only [markMoves, readMoves, originalBit_mark, ih]

theorem markMoves_length (step : State → Bool → State) (preferred : State → Bool)
    (state : State) (word : List Bool) :
    (markMoves step preferred state word).length = word.length := by
  induction word generalizing state with
  | nil => rfl
  | cons bit rest ih => simp [markMoves, ih]

private theorem followed_readMoves_append
    (step : State → Bool → State) (preferred : State → Bool)
    (state : State) (first last : List Bool) :
    follow step state (readMoves step preferred state (first ++ last)) =
      follow step (follow step state (readMoves step preferred state first))
        (readMoves step preferred (follow step state (readMoves step preferred state first)) last) := by
  induction first generalizing state with
  | nil => rfl
  | cons marker rest ih =>
      simp only [List.cons_append, readMoves, follow]
      exact ih _

private theorem rank_after_good_moves
    (step : State → Bool → State) (preferred : State → Bool) (rank : State → ℕ)
    (hstep : ∀ s, rank (step s (preferred s)) ≤ rank s - 1) (state : State) (n : ℕ) :
    rank (follow step state (readMoves step preferred state (List.replicate n true))) ≤
      rank state - n := by
  induction n generalizing state with
  | zero => simp [readMoves, follow]
  | succ n ih =>
      have hnext := hstep state
      have htail := ih (step state (preferred state))
      simp only [List.replicate_succ, readMoves, originalBit, if_true, follow]
      omega

private theorem dead_stays_dead
    (step : State → Bool → State) (rank : State → ℕ)
    (hdead : ∀ s bit, rank s = 0 → rank (step s bit) = 0)
    (state : State) (word : List Bool) (hstate : rank state = 0) :
    rank (follow step state word) = 0 := by
  induction word generalizing state with
  | nil => exact hstate
  | cons bit rest ih => exact ih _ (hdead state bit hstate)

/-- A surviving word cannot contain a complete run of preferred moves in
its relabeling. The preferred-edge and absorbing-death hypotheses are
satisfied by shortest distance to death in the transient live graph. -/
theorem surviving_word_avoids_run
    (step : State → Bool → State) (preferred : State → Bool) (rank : State → ℕ)
    (hstep : ∀ s, rank (step s (preferred s)) ≤ rank s - 1)
    (hdead : ∀ s bit, rank s = 0 → rank (step s bit) = 0)
    (m : ℕ) (hbound : ∀ s, rank s ≤ m)
    (state : State) (word : List Bool) (hsurvive : 0 < rank (follow step state word)) :
    ∀ first last : List Bool,
      markMoves step preferred state word ≠ first ++ List.replicate m true ++ last := by
  intro first last he
  have hdecoded := congrArg (readMoves step preferred state) he
  rw [readMoves_markMoves, List.append_assoc] at hdecoded
  let startRun := follow step state (readMoves step preferred state first)
  let endRun := follow step startRun (readMoves step preferred startRun (List.replicate m true))
  have hEndRank : rank endRun = 0 := by
    have hr := rank_after_good_moves step preferred rank hstep startRun m
    have hb := hbound startRun
    change rank endRun ≤ rank startRun - m at hr
    omega
  have hfinal :
      follow step state word =
        follow step endRun (readMoves step preferred endRun last) := by
    rw [hdecoded, followed_readMoves_append, followed_readMoves_append]
  rw [hfinal, dead_stays_dead step rank hdead _ _ hEndRank] at hsurvive
  omega

/-- A cardinality comparison for finite masks. The set of words avoiding
the preferred run can be taken as the full length-n avoidance mask. -/
theorem card_surviving_le_avoidance
    (step : State → Bool → State) (preferred : State → Bool) (rank : State → ℕ)
    (hstep : ∀ s, rank (step s (preferred s)) ≤ rank s - 1)
    (hdead : ∀ s bit, rank s = 0 → rank (step s bit) = 0)
    (m n : ℕ) (hbound : ∀ s, rank s ≤ m) (state : State)
    (survivors avoidance : Finset (List Bool))
    (hsurvive : ∀ w ∈ survivors, w.length = n ∧ 0 < rank (follow step state w))
    (havoidance : ∀ w : List Bool, w.length = n →
      (∀ first last : List Bool, w ≠ first ++ List.replicate m true ++ last) →
      w ∈ avoidance) :
    survivors.card ≤ avoidance.card := by
  apply Finset.card_le_card_of_injOn (markMoves step preferred state)
  · intro w hw
    exact havoidance _ ((markMoves_length step preferred state w).trans (hsurvive w hw).1)
      (surviving_word_avoids_run step preferred rank hstep hdead m hbound state w
        (hsurvive w hw).2)
  · exact (Function.LeftInverse.injective (readMoves_markMoves step preferred state)).injOn

#print axioms readMoves_markMoves
#print axioms surviving_word_avoids_run
#print axioms card_surviving_le_avoidance

end PostV7.RunDomination
