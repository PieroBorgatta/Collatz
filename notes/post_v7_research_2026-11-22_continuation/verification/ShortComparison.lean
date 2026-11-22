import MarkedFirstHit

/-!
The local forest argument uses a short reachability relation
among selected states. A medium-clock exclusion makes this
short relation transitive.
-/

namespace PostV7.Continuation.ShortComparison

variable {α : Type*}

def Near (f : α → α) (keep : α → Prop) (J : ℕ) (x y : α) : Prop :=
  keep x ∧ keep y ∧ ∃ n, 0 < n ∧ n ≤ J ∧ f^[n] x = y

theorem near_trans_of_no_medium_return
    (f : α → α) (keep : α → Prop) (J : ℕ)
    (hmedium : ∀ x, keep x → ∀ n, J < n → n ≤ 2 * J → ¬keep (f^[n] x))
    {x y z : α} (hxy : Near f keep J x y) (hyz : Near f keep J y z) :
    Near f keep J x z := by
  obtain ⟨hx, _, n, hn, hnJ, hnx⟩ := hxy
  obtain ⟨_, hz, m, hm, hmJ, hmy⟩ := hyz
  have hpath : f^[m + n] x = z := by
    rw [Function.iterate_add_apply, hnx, hmy]
  have hshort : m + n ≤ J := by
    apply Nat.le_of_not_gt
    intro hlarge
    apply hmedium x hx (m + n) hlarge (by omega)
    rwa [hpath]
  exact ⟨hx, hz, m + n, by omega, hshort, hpath⟩

theorem first_later_vertex_orders_short_successors
    (f : α → α) (keep : α → Prop) (J n m : ℕ)
    (x y z : α) (hy : keep y) (hz : keep z)
    (hn : n ≤ m) (hm : m ≤ J)
    (hxy : f^[n] x = y) (hxz : f^[m] x = z) :
    y = z ∨ Near f keep J y z := by
  by_cases heq : n = m
  · left
    rw [heq, hxz] at hxy
    exact hxy.symm
  · right
    refine ⟨hy, hz, m - n, by omega, by omega, ?_⟩
    have hsum : m - n + n = m := by omega
    rw [← hxy, ← Function.iterate_add_apply, hsum]
    exact hxz

#print axioms near_trans_of_no_medium_return
#print axioms first_later_vertex_orders_short_successors

end PostV7.Continuation.ShortComparison
