import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Option
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Option
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
A label starts a new deterministic bit stream. An empty mark continues the
previous stream. Counting marked words supplies a uniform finite upper
bound for every family obtained by decoding such words.
-/

namespace PostV7.TaggedPrefixCount

open scoped BigOperators

/-- All words of `n` slots, with `none` allowed independently in each slot. -/
def codes (K : ℕ) : ℕ → Finset (List (Option (Fin K)))
  | 0 => {[]}
  | n + 1 => ((Finset.univ : Finset (Option (Fin K))) ×ˢ codes K n).image
      (fun p => p.1 :: p.2)

/-- The number of stream starts. -/
def starts {K : ℕ} : List (Option (Fin K)) → ℕ
  | [] => 0
  | none :: rest => starts rest
  | some _ :: rest => starts rest + 1

theorem mem_codes_iff {K n : ℕ} {word : List (Option (Fin K))} :
    word ∈ codes K n ↔ word.length = n := by
  induction n generalizing word with
  | zero => simp [codes]
  | succ n ih =>
      cases word with
      | nil => simp [codes]
      | cons tag rest =>
          simp [codes, Finset.mem_image, ih]

/-- The exact weight enumerator for the free choice at each slot. -/
theorem weight_sum (K n : ℕ) (z : ℝ) :
    (∑ c ∈ codes K n, z ^ starts c) = (1 + (K : ℝ) * z) ^ n := by
  induction n with
  | zero => simp [codes, starts]
  | succ n ih =>
      rw [codes, Finset.sum_image (by
        intro p _ q _ he
        have hp := List.cons.inj he
        exact Prod.ext hp.1 hp.2), Finset.sum_product, univ_option, Finset.sum_insertNone]
      have hsome (tag : Fin K) :
          (∑ c ∈ codes K n, z ^ starts (some tag :: c)) = (1 + (K : ℝ) * z) ^ n * z := by
        simp only [starts, pow_succ, ← Finset.sum_mul, ih]
      rw [pow_succ]
      simp only [hsome, show ∀ c : List (Option (Fin K)), starts (none :: c) = starts c
        from fun _ => rfl, ih, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      ring

/-- Charging `z^s` for each code with at most `s` starts. -/
theorem card_mul_weight_le (K n s : ℕ) {z : ℝ} (h0 : 0 ≤ z) (h1 : z ≤ 1) :
    (((codes K n).filter (fun c => starts c ≤ s)).card : ℝ) * z ^ s ≤
      (1 + (K : ℝ) * z) ^ n := by
  let C := (codes K n).filter (fun c => starts c ≤ s)
  calc
    (C.card : ℝ) * z ^ s = ∑ _ ∈ C, z ^ s := by simp
    _ ≤ ∑ c ∈ C, z ^ starts c := by
      apply Finset.sum_le_sum
      intro c hc
      exact pow_le_pow_of_le_one h0 h1 (Finset.mem_filter.mp hc).2
    _ ≤ ∑ c ∈ codes K n, z ^ starts c :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) (by
        intro c _ _
        exact pow_nonneg h0 _)
    _ = _ := weight_sum K n z

/-- Any deterministic decoder can only reduce the number of possible words. -/
theorem decoded_card_mul_weight_le {K n s : ℕ} {z : ℝ} (h0 : 0 ≤ z) (h1 : z ≤ 1)
    (decode : List (Option (Fin K)) → List Bool) (prefixes : Finset (List Bool))
    (hencode : ∀ p ∈ prefixes, ∃ c, c.length = n ∧ starts c ≤ s ∧ decode c = p) :
    (prefixes.card : ℝ) * z ^ s ≤ (1 + (K : ℝ) * z) ^ n := by
  let C := (codes K n).filter (fun c => starts c ≤ s)
  have hsubset : prefixes ⊆ C.image decode := by
    intro p hp
    obtain ⟨c, hn, hs, hd⟩ := hencode p hp
    exact Finset.mem_image.mpr ⟨c, Finset.mem_filter.mpr ⟨mem_codes_iff.mpr hn, hs⟩, hd⟩
  have hcard : (prefixes.card : ℝ) ≤ C.card := by
    exact_mod_cast (Finset.card_le_card hsubset).trans Finset.card_image_le
  exact (mul_le_mul_of_nonneg_right hcard (pow_nonneg h0 s)).trans
    (card_mul_weight_le K n s h0 h1)

#print axioms weight_sum
#print axioms decoded_card_mul_weight_le

end PostV7.TaggedPrefixCount
