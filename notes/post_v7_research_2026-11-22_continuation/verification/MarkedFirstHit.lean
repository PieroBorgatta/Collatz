import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega

/-!
Deterministic first-entry and raw-clock interfaces for the marked
catalogue. No synchronization rate or passage law is assumed here.
-/

namespace PostV7.Continuation.MarkedFirstHit

variable {α : Type*}

structure FirstAt (f : α → α) (mark : α → Prop) (x : α) (t : ℕ) : Prop where
  hit : mark (f^[t] x)
  before : ∀ i < t, ¬ mark (f^[i] x)

private theorem iterate_along (f : α → α) (x : α) (m n : ℕ) :
    f^[m + n] x = f^[n] (f^[m] x) := by
  rw [Nat.add_comm m n, Function.iterate_add_apply]

/-- A first entrance into a containing mark and the first target hit
from that entrance concatenate to an exact first hit. -/
theorem first_at_after_entrance
    (f : α → α) (cut target : α → Prop) (x : α) (entrance suffix : ℕ)
    (hsub : ∀ v, target v → cut v)
    (hcut : FirstAt f cut x entrance)
    (hfinish : FirstAt f target (f^[entrance] x) suffix) :
    FirstAt f target x (entrance + suffix) := by
  constructor
  · rw [iterate_along]
    exact hfinish.hit
  · intro i hi htarget
    by_cases he : i < entrance
    · exact hcut.before i he (hsub _ htarget)
    · have hindex : i = entrance + (i - entrance) := by omega
      have hlt : i - entrance < suffix := by omega
      have hstate : f^[i] x = f^[i - entrance] (f^[entrance] x) := by
        exact (congrArg (fun n => f^[n] x) hindex).trans
          (iterate_along f x entrance (i - entrance))
      rw [hstate] at htarget
      exact hfinish.before (i - entrance) hlt htarget

/-- The exact suffix clock can also be read from an already verified
first hit. The entrance may itself be the target. -/
theorem suffix_first_at
    (f : α → α) (cut target : α → Prop) (x : α) (entrance hit : ℕ)
    (hsub : ∀ v, target v → cut v)
    (hcut : FirstAt f cut x entrance) (hfirst : FirstAt f target x hit) :
    entrance ≤ hit ∧ FirstAt f target (f^[entrance] x) (hit - entrance) := by
  have he : entrance ≤ hit := by
    by_contra hbad
    exact hcut.before hit (by omega) (hsub _ hfirst.hit)
  have hindex : entrance + (hit - entrance) = hit := by omega
  refine ⟨he, ?_, ?_⟩
  · rw [← iterate_along, hindex]
    exact hfirst.hit
  · intro i hi htarget
    rw [← iterate_along] at htarget
    exact hfirst.before (entrance + i) (by omega) htarget

/-- Once the target has no positive return, a nonempty first hit
uses a different last parent precisely when the path avoids the
specified parent at all times. -/
theorem off_parent_iff_avoids
    (f : α → α) (source target parent : α) (hit : ℕ)
    (hpos : 0 < hit) (hparent : f parent = target)
    (hnonreturn : ∀ n, 0 < n → f^[n] target ≠ target)
    (hfirst : FirstAt f (· = target) source hit) :
    f^[hit - 1] source ≠ parent ↔ ∀ r, f^[r] source ≠ parent := by
  constructor
  · intro hdiff r hr
    have htarget : f^[r + 1] source = target := by
      rw [iterate_along, Function.iterate_one, hr, hparent]
    by_cases hbefore : r < hit
    · have heq : r + 1 = hit := by
        by_contra hbad
        exact hfirst.before (r + 1) (by omega) htarget
      have hidx : r = hit - 1 := by omega
      rw [hidx] at hr
      exact hdiff hr
    · have hidx : hit + (r - hit) = r := by omega
      have hfirstEq : f^[hit] source = target := hfirst.hit
      have hlate : f^[r - hit] target = parent := by
        rw [← hfirstEq, ← iterate_along, hidx]
        exact hr
      apply hnonreturn (r - hit + 1) (by omega)
      rw [iterate_along, Function.iterate_one, hlate, hparent]
  · intro h
    exact h (hit - 1)

/-- A common state at the same clock gives equal later states. -/
theorem iterate_eq_after_merge
    (f : α → α) (x x' : α) (meeting i : ℕ)
    (hmerge : f^[meeting] x = f^[meeting] x') (hi : meeting ≤ i) :
    f^[i] x = f^[i] x' := by
  have hindex : meeting + (i - meeting) = i := by omega
  rw [← hindex, iterate_along, iterate_along, hmerge]

/-- Before the common clock neither path has entered the mark.
Both paths then have the same exact first entrance clock and state. -/
theorem matched_first_entry
    (f : α → α) (mark : α → Prop) (x x' : α) (meeting t : ℕ)
    (hmerge : f^[meeting] x = f^[meeting] x')
    (hx : ∀ i < meeting, ¬ mark (f^[i] x))
    (hx' : ∀ i < meeting, ¬ mark (f^[i] x'))
    (h : FirstAt f mark x t) :
    FirstAt f mark x' t ∧ f^[t] x = f^[t] x' := by
  have ht : meeting ≤ t := by
    by_contra hbad
    exact hx t (by omega) h.hit
  have heq := iterate_eq_after_merge f x x' meeting t hmerge ht
  refine ⟨⟨?_, ?_⟩, heq⟩
  · rw [← heq]
    exact h.hit
  · intro i hi hmark
    by_cases hlow : i < meeting
    · exact hx' i hlow hmark
    · rw [← iterate_eq_after_merge f x x' meeting i hmerge (by omega)] at hmark
      exact h.before i hi hmark

#print axioms first_at_after_entrance
#print axioms suffix_first_at
#print axioms off_parent_iff_avoids
#print axioms matched_first_entry

end PostV7.Continuation.MarkedFirstHit
