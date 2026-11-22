import RunDomination
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Nat.Find

/-! The shortest-path rank in a transient binary automaton. The live states
have type `Fin m` and `none` is the absorbing dead state. -/

namespace PostV7.FiniteDFA

open PostV7.RunDomination

variable {m : ℕ}

abbrev Step (m : ℕ) := Option (Fin m) → Bool → Option (Fin m)

private theorem follow_append (step : Step m) (x : Option (Fin m))
    (a b : List Bool) : follow step x (a ++ b) = follow step (follow step x a) b := by
  induction a generalizing x with
  | nil => rfl
  | cons bit rest ih =>
      simp only [List.cons_append, follow, ih]

abbrev ReachesDeath (step : Step m) :=
  ∀ x, ∃ word : List Bool, follow step x word = none

private theorem length_exists (step : Step m) (hr : ReachesDeath step)
    (x : Option (Fin m)) :
    ∃ n : ℕ, ∃ w : List Bool, w.length = n ∧ follow step x w = none := by
  obtain ⟨w, hw⟩ := hr x
  exact ⟨w.length, w, rfl, hw⟩

private noncomputable def dist (step : Step m) (hr : ReachesDeath step)
    (x : Option (Fin m)) : ℕ := by
  classical
  exact Nat.find (length_exists step hr x)

private theorem dist_witness (step : Step m) (hr : ReachesDeath step)
    (x : Option (Fin m)) :
    ∃ w : List Bool, w.length = dist step hr x ∧ follow step x w = none := by
  classical
  exact Nat.find_spec (length_exists step hr x)

private theorem dist_le (step : Step m) (hr : ReachesDeath step)
    (x : Option (Fin m)) (w : List Bool) (hw : follow step x w = none) :
    dist step hr x ≤ w.length := by
  classical
  exact Nat.find_min' (length_exists step hr x) ⟨w, rfl, hw⟩

private theorem dist_eq_zero_iff (step : Step m) (hr : ReachesDeath step)
    (x : Option (Fin m)) : dist step hr x = 0 ↔ x = none := by
  constructor
  · intro hx
    obtain ⟨w, hw, he⟩ := dist_witness step hr x
    rw [hx] at hw
    rw [List.eq_nil_of_length_eq_zero hw] at he
    exact he
  · rintro rfl
    exact Nat.eq_zero_of_le_zero (dist_le step hr none [] rfl)

private theorem dist_le_live_card (step : Step m) (hr : ReachesDeath step)
    (x : Option (Fin m)) : dist step hr x ≤ m := by
  classical
  obtain ⟨w, hw, hdead⟩ := dist_witness step hr x
  let prefixState (i : ℕ) := follow step x (w.take i)
  let I := Finset.range (dist step hr x)
  have hm : ∀ i ∈ I, prefixState i ≠ none := by
    intro i hi he
    have hi' := Finset.mem_range.mp hi
    have hmin := dist_le step hr x (w.take i) he
    rw [List.length_take, hw, Nat.min_eq_left (Nat.le_of_lt hi')] at hmin
    omega
  have hstrict (i j : ℕ) (hi : i ∈ I) (hj : j ∈ I) (hij : i < j)
      (he : prefixState i = prefixState j) : False := by
    have hi' := Finset.mem_range.mp hi
    have hj' := Finset.mem_range.mp hj
    have hshort : follow step x ((w.take i) ++ (w.drop j)) = none := by
      rw [follow_append]
      change follow step (prefixState i) (w.drop j) = none
      rw [he]
      change follow step (follow step x (w.take j)) (w.drop j) = none
      rw [← follow_append, List.take_append_drop, hdead]
    have hmin := dist_le step hr x _ hshort
    rw [List.length_append, List.length_take, List.length_drop, hw,
      Nat.min_eq_left (Nat.le_of_lt hi')] at hmin
    omega
  have hinj : Set.InjOn prefixState (↑I : Set ℕ) := by
    intro i hi j hj he
    rcases lt_trichotomy i j with hij | hij | hji
    · exact (hstrict i j hi hj hij he).elim
    · exact hij
    · exact (hstrict j i hj hi hji he.symm).elim
  have hsubset : I.image prefixState ⊆ (Finset.univ : Finset (Option (Fin m))).erase none := by
    intro y hy
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hy
    exact Finset.mem_erase.mpr ⟨hm i hi, Finset.mem_univ _⟩
  have hc := Finset.card_le_card hsubset
  rw [Finset.card_image_of_injOn hinj, Finset.card_erase_of_mem (Finset.mem_univ _),
    Finset.card_univ, Fintype.card_option, Fintype.card_fin] at hc
  simpa [I] using hc

private theorem decreases_at_live (step : Step m) (hr : ReachesDeath step)
    (x : Option (Fin m)) (hx : 0 < dist step hr x) :
    ∃ bit : Bool, dist step hr (step x bit) ≤ dist step hr x - 1 := by
  obtain ⟨w, hw, he⟩ := dist_witness step hr x
  cases w with
  | nil => simp at hw; omega
  | cons bit tail =>
      have ht : tail.length = dist step hr x - 1 := by simp at hw; omega
      exact ⟨bit, ht ▸ dist_le step hr (step x bit) tail he⟩

/-- Every finite collection of surviving words injects into the same-length
words avoiding a run of `m` preferred bits. -/
theorem dfa_survival_le_run (step : Step m) (hr : ReachesDeath step)
    (hdead : ∀ bit, step none bit = none) (x : Option (Fin m)) (n : ℕ)
    (survivors avoidance : Finset (List Bool))
    (hsurvive : ∀ w ∈ survivors, w.length = n ∧ follow step x w ≠ none)
    (havoidance : ∀ w : List Bool, w.length = n →
      (∀ a b : List Bool, w ≠ a ++ List.replicate m true ++ b) → w ∈ avoidance) :
    survivors.card ≤ avoidance.card := by
  classical
  let preferred (u : Option (Fin m)) :=
    if hu : 0 < dist step hr u then Classical.choose (decreases_at_live step hr u hu)
    else false
  apply card_surviving_le_avoidance step preferred (dist step hr) _ _ m n
    (dist_le_live_card step hr) x survivors avoidance _ havoidance
  · intro u
    by_cases hu : 0 < dist step hr u
    · simpa only [preferred, dif_pos hu] using
        Classical.choose_spec (decreases_at_live step hr u hu)
    · have hzero : dist step hr u = 0 := by omega
      have he := (dist_eq_zero_iff step hr u).mp hzero
      simp only [he, hdead, (dist_eq_zero_iff step hr none).mpr rfl, Nat.zero_sub, le_rfl]
  · intro u bit hu
    rw [(dist_eq_zero_iff step hr u).mp hu, hdead]
    exact (dist_eq_zero_iff step hr none).mpr rfl
  · intro w hw
    refine ⟨(hsurvive w hw).1, Nat.pos_of_ne_zero ?_⟩
    exact fun hz => (hsurvive w hw).2 ((dist_eq_zero_iff step hr _).mp hz)

#print axioms dfa_survival_le_run

end PostV7.FiniteDFA
