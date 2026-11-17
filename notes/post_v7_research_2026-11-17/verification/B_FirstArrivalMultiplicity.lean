import Mathlib.Logic.Function.Iterate
import Mathlib.Data.Finset.Card
import Lean.Elab.Tactic.Omega

/-!
A standalone post-v7 deterministic finite-source multiplicity theorem.
No global nonperiodicity, density, or Collatz conjecture is assumed.
First arrival excludes all earlier times, including time zero.
The structured-word counting and mass application remain paper proofs.
-/

namespace PostV7.FirstArrivalMultiplicity

variable {α : Type*}

/-- The same elementary deterministic argument as the existing project
`FirstArrivalBudget.first_arrival_injective`, kept local to avoid importing
the entire Collatz arithmetic dependency closure. -/
theorem first_arrival_injective (f : α → α) (x y : α) (L : ℕ)
    (harrival : f^[L] x = y) (hfirst : ∀ i < L, f^[i] x ≠ y) :
    ∀ i ≤ L, ∀ j ≤ L, f^[i] x = f^[j] x → i = j := by
  have no_lt : ∀ i ≤ L, ∀ j ≤ L,
      f^[i] x = f^[j] x → i < j → False := by
    intro i hi j hj hij hlt
    have h := congrArg (f^[L - j]) hij
    simp only [← Function.iterate_add_apply] at h
    have hjend : L - j + j = L := by omega
    rw [hjend, harrival] at h
    exact hfirst (L - j + i) (by omega) h
  intro i hi j hj hij
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · exact no_lt i hi j hj hij hlt
  · exact no_lt j hj i hi hij.symm hgt

/-- A nonempty first arrival at an observed state, with a different last parent. -/
structure OffFirstArrival (f : α → α) (b v : α) (j t : ℕ) : Prop where
  index_pos : 0 < j
  time_pos : 0 < t
  arrival : f^[t] v = f^[j] b
  first : ∀ r < t, f^[r] v ≠ f^[j] b
  off_parent : f^[t - 1] v ≠ f^[j - 1] b

theorem shift_hit (f : α → α) (b v : α) {a j : ℕ}
    (h : f^[a] v = f^[j] b) (r : ℕ) :
    f^[a + r] v = f^[j + r] b := by
  calc
    f^[a + r] v = f^[r] (f^[a] v) := by
      rw [Nat.add_comm a r, Function.iterate_add_apply]
    _ = f^[r] (f^[j] b) := congrArg (f^[r]) h
    _ = f^[j + r] b := by
      rw [← Function.iterate_add_apply, Nat.add_comm r j]

/-- At two different off-spine first arrivals, arrival-time order is reversed. -/
theorem times_reverse (f : α → α) (b v : α) (J j k tj tk : ℕ)
    (hinj : ∀ a ≤ J, ∀ c ≤ J, f^[a] b = f^[c] b → a = c)
    (hjJ : j ≤ J) (hkJ : k ≤ J) (hjk : j < k)
    (hj : OffFirstArrival f b v j tj)
    (hk : OffFirstArrival f b v k tk) : tk < tj := by
  by_contra hnot
  have hle : tj ≤ tk := by omega
  have hevent : f^[tj + (k - j)] v = f^[k] b := by
    rw [shift_hit f b v hj.arrival]
    congr 1
    omega
  have hup : tk ≤ tj + (k - j) := by
    by_contra hbad
    have hlt : tj + (k - j) < tk := by omega
    exact hk.first _ hlt hevent
  have htime : tk = tj + (k - j) := by
    by_contra hne
    have hlt : tk < tj + (k - j) := by omega
    have hh : f^[j + (tk - tj)] b = f^[k] b := by
      have hs := shift_hit f b v hj.arrival (tk - tj)
      have ht : tj + (tk - tj) = tk := by omega
      rw [ht, hk.arrival] at hs
      exact hs.symm
    have hi : j + (tk - tj) = k := hinj _ (by omega) _ hkJ hh
    omega
  have hparent : f^[tk - 1] v = f^[k - 1] b := by
    calc
      f^[tk - 1] v = f^[tj + (k - j - 1)] v := by congr 1 <;> omega
      _ = f^[j + (k - j - 1)] b := shift_hit f b v hj.arrival _
      _ = f^[k - 1] b := by congr 1 <;> omega
  exact hk.off_parent hparent

/-- Three off-spine first arrivals from one source are impossible on a finite
injective observed prefix, even when its future cycle status is unknown. -/
theorem no_three (f : α → α) (b v : α) (J j k l tj tk tl : ℕ)
    (hinj : ∀ a ≤ J, ∀ c ≤ J, f^[a] b = f^[c] b → a = c)
    (hjJ : j ≤ J) (hkJ : k ≤ J) (hlJ : l ≤ J)
    (hjk : j < k) (hkl : k < l)
    (hj : OffFirstArrival f b v j tj)
    (hk : OffFirstArrival f b v k tk)
    (hl : OffFirstArrival f b v l tl) : False := by
  have hkj : tk < tj := times_reverse f b v J j k tj tk hinj hjJ hkJ hjk hj hk
  have hlk : tl < tk := times_reverse f b v J k l tk tl hinj hkJ hlJ hkl hk hl
  have hbefore : tk + (l - k) < tj := by
    by_contra hnot
    have hle : tj ≤ tk + (l - k) := by omega
    have hh : f^[k + (tj - tk)] b = f^[j] b := by
      have hs := shift_hit f b v hk.arrival (tj - tk)
      have ht : tk + (tj - tk) = tj := by omega
      rw [ht, hj.arrival] at hs
      exact hs.symm
    have hi : k + (tj - tk) = j := hinj _ (by omega) _ hjJ hh
    omega
  have hevent : f^[tk + (l - k)] v = f^[l] b := by
    rw [shift_hit f b v hk.arrival]
    congr 1
    omega
  have hrepeat : f^[tl] v = f^[tk + (l - k)] v :=
    hl.arrival.trans hevent.symm
  have hfirstinj := first_arrival_injective
    f v (f^[j] b) tj hj.arrival hj.first
  have hsame := hfirstinj tl (by omega) (tk + (l - k)) (by omega) hrepeat
  omega

/-- A single source pays at most two distinct selected target indices. -/
theorem card_off_first_arrivals_le_two (f : α → α) (b v : α)
    (J : ℕ) (I : Finset ℕ) (arrivalTime : ℕ → ℕ)
    (hinj : ∀ a ≤ J, ∀ c ≤ J, f^[a] b = f^[c] b → a = c)
    (hI : ∀ j ∈ I, j ≤ J ∧ OffFirstArrival f b v j (arrivalTime j)) :
    I.card ≤ 2 := by
  by_contra hnot
  have hcard : 2 < I.card := by omega
  obtain ⟨a, c, d, ha, hc, hd, hac, had, hcd⟩ := Finset.two_lt_card_iff.mp hcard
  have hno (i j k : ℕ) (hi : i ∈ I) (hj : j ∈ I) (hk : k ∈ I)
      (hij : i < j) (hjk : j < k) : False := by
    exact no_three f b v J i j k (arrivalTime i) (arrivalTime j) (arrivalTime k)
      hinj (hI i hi).1 (hI j hj).1 (hI k hk).1 hij hjk
      (hI i hi).2 (hI j hj).2 (hI k hk).2
  have hord :
      (a < c ∧ c < d) ∨ (a < d ∧ d < c) ∨
      (c < a ∧ a < d) ∨ (c < d ∧ d < a) ∨
      (d < a ∧ a < c) ∨ (d < c ∧ c < a) := by omega
  rcases hord with h | h | h | h | h | h
  all_goals rcases h with ⟨h1, h2⟩
  all_goals first
    | exact hno a c d ha hc hd h1 h2
    | exact hno a d c ha hd hc h1 h2
    | exact hno c a d hc ha hd h1 h2
    | exact hno c d a hc hd ha h1 h2
    | exact hno d a c hd ha hc h1 h2
    | exact hno d c a hd hc ha h1 h2

#print axioms times_reverse
#print axioms no_three
#print axioms card_off_first_arrivals_le_two

end PostV7.FirstArrivalMultiplicity
