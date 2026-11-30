/-
  Local-to-global induction for finite shortcut-Collatz peak bounds.
  The large odd-anchor scan is an external input to the final theorem.
  The three exceptional orbit prefixes are evaluated separately below.
-/
import CollatzShadowing.ShortcutCoverage

namespace CollatzShadowing.FirstDescentEnvelope

open ShortcutCoverage

/-- A finite prefix stays within its envelope and reaches a smaller anchor. -/
def DescentCertificate (f : ℕ → ℕ) (a bound : ℕ) : Prop :=
  ∃ d : ℕ, f^[d] a < a ∧ ∀ i < d, f^[i] a ≤ bound

private theorem iterate_positive (f : ℕ → ℕ)
    (positive : ∀ {a}, 0 < a → 0 < f a) {a : ℕ} (ha : 0 < a) (t : ℕ) :
    0 < f^[t] a := by
  induction t with
  | zero => simpa using ha
  | succ t ih => simpa only [Function.iterate_succ_apply'] using positive ih

/-- A monotone envelope transfers through strictly descending anchors.
A local certificate may instead supply a bound for the entire orbit. -/
theorem finite_envelope_of_descent (f bound : ℕ → ℕ) (ceiling : ℕ)
    (positive : ∀ {a}, 0 < a → 0 < f a)
    (monotone : Monotone bound)
    (localCertificate : ∀ a, 0 < a → a ≤ ceiling →
      (∀ t : ℕ, f^[t] a ≤ bound a) ∨ DescentCertificate f a (bound a)) :
    ∀ a, 0 < a → a ≤ ceiling → ∀ t : ℕ, f^[t] a ≤ bound a := by
  intro a
  induction a using Nat.strong_induction_on with
  | h a ih =>
      intro ha hceiling t
      rcases localCertificate a ha hceiling with complete | ⟨d, lower, prefixBound⟩
      · exact complete t
      by_cases hbefore : t < d
      · exact prefixBound t hbefore
      have tail := ih (f^[d] a) lower (iterate_positive f positive ha d)
        ((le_of_lt lower).trans hceiling) (t - d)
      calc
        f^[t] a = f^[t - d] (f^[d] a) := by
          rw [← Function.iterate_add_apply, Nat.sub_add_cancel (le_of_not_gt hbefore)]
        _ ≤ bound (f^[d] a) := tail
        _ ≤ bound a := monotone (le_of_lt lower)

private theorem orbit_of_one (t : ℕ) : T^[t] 1 = 1 ∨ T^[t] 1 = 2 := by
  induction t with
  | zero => simp
  | succ t ih =>
      rw [Function.iterate_succ_apply']
      rcases ih with firstEq | secondEq
      · right
        rw [firstEq]
        decide
      · left
        rw [secondEq]
        decide

/-- A checked arrival at 1 and the height bound on every preceding tick. -/
def ArrivalCertificate (a d bound : ℕ) : Prop :=
  T^[d] a = 1 ∧ ∀ i : Fin (d + 1), T^[i.val] a ≤ bound

/-- Arrival at 1 extends the finite prefix bound by the two-cycle. -/
theorem envelope_of_arrival {a d bound : ℕ} (certificate : ArrivalCertificate a d bound)
    (lower : 2 ≤ bound) : ∀ t : ℕ, T^[t] a ≤ bound := by
  intro t
  by_cases hbefore : t ≤ d
  · exact certificate.2 ⟨t, by omega⟩
  rw [show t = t - d + d by omega, Function.iterate_add_apply, certificate.1]
  rcases orbit_of_one (t - d) with firstEq | secondEq
  · rw [firstEq]
    omega
  · rw [secondEq]
    exact lower

theorem arrival_27 : ArrivalCertificate 27 70 4616 := by
  unfold ArrivalCertificate
  native_decide

theorem arrival_31 : ArrivalCertificate 31 67 4616 := by
  unfold ArrivalCertificate
  native_decide

theorem arrival_319804831 : ArrivalCertificate 319804831 374 707118223359971240 := by
  unfold ArrivalCertificate
  native_decide

/-- Supply the nonexceptional odd-anchor scan externally. Even anchors and
the three exceptional orbits are handled here. -/
theorem shortcut_quadratic_envelope (ceiling : ℕ)
    (oddCertificates : ∀ a, 1 < a → a ≤ ceiling → a % 2 = 1 →
      a ≠ 27 → a ≠ 31 → a ≠ 319804831 → DescentCertificate T a (4 * a ^ 2)) :
    ∀ a, 0 < a → a ≤ ceiling → ∀ t : ℕ, T^[t] a ≤ 7 * a ^ 2 := by
  apply finite_envelope_of_descent T (fun a => 7 * a ^ 2) ceiling T_pos
  · intro a b hab
    exact Nat.mul_le_mul_left 7 (Nat.pow_le_pow_left hab 2)
  intro a ha hceiling
  by_cases one : a = 1
  · subst a
    left
    intro t
    rcases orbit_of_one t with firstEq | secondEq
    · rw [firstEq]
      decide
    · rw [secondEq]
      decide
  by_cases heven : a % 2 = 0
  · right
    refine ⟨1, ?_, ?_⟩
    · simp only [Function.iterate_one, T, if_pos heven]
      omega
    · intro i strictly
      have : i = 0 := by omega
      subst i
      simp only [Function.iterate_zero_apply]
      calc
        a ≤ a ^ 2 := by
          simpa [pow_two] using Nat.mul_le_mul_left a (show 1 ≤ a by omega)
        _ ≤ 7 * a ^ 2 := by omega
  by_cases firstEq : a = 27
  · subst a
    exact Or.inl fun t => (envelope_of_arrival arrival_27 (by decide) t).trans (by decide)
  by_cases secondEq : a = 31
  · subst a
    exact Or.inl fun t => (envelope_of_arrival arrival_31 (by decide) t).trans (by decide)
  by_cases thirdEq : a = 319804831
  · subst a
    exact Or.inl fun t => (envelope_of_arrival arrival_319804831 (by decide) t).trans (by decide)
  · obtain ⟨d, lower, prefixBound⟩ := oddCertificates a (by omega) hceiling (by omega)
      firstEq secondEq thirdEq
    exact Or.inr ⟨d, lower, fun i hi =>
      (prefixBound i hi).trans (Nat.mul_le_mul_right _ (by decide : 4 ≤ 7))⟩

end CollatzShadowing.FirstDescentEnvelope
