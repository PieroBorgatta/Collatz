/- Parity moments on a short interval and a finite overcover of the meetings. -/
import CollatzShadowing.OrbitReciprocal

namespace CollatzShadowing.R4PortSupport

open ShortcutCoverage PrefixOptimality

private theorem mod_injOn_shortInterval (pool : Finset ℕ) (start n : ℕ)
    (band : ∀ p ∈ pool, start ≤ p ∧ p < start + 2 ^ n) :
    Set.InjOn (fun p => p % 2 ^ n) (↑pool : Set ℕ) := by
  intro a ha b hb hab
  have left := band a ha
  have right := band b hb
  have residues : a ≡ b [MOD 2 ^ n] := hab
  have offsets := residues.sub left.1 right.1 (Nat.ModEq.refl start)
  have leftSmall : a - start < 2 ^ n := by omega
  have rightSmall : b - start < 2 ^ n := by omega
  change (a - start) % 2 ^ n = (b - start) % 2 ^ n at offsets
  rw [Nat.mod_eq_of_lt leftSmall, Nat.mod_eq_of_lt rightSmall] at offsets
  omega

/-- A parity-moment tail bound on an interval no wider than its parity modulus. -/
theorem card_oddRich_shortInterval_le (pool : Finset ℕ) (start n r : ℕ) {q : ℚ}
    (hq : 1 ≤ q) (band : ∀ p ∈ pool, start ≤ p ∧ p < start + 2 ^ n)
    (enough : ∀ p ∈ pool, r ≤ J p n) :
    (pool.card : ℚ) * q ^ r ≤ (1 + q) ^ n := by
  let residues := (Finset.range (2 ^ n)).filter (fun s => r ≤ J s n)
  have cardLe : pool.card ≤ residues.card := by
    apply Finset.card_le_card_of_injOn (fun p => p % 2 ^ n)
    · intro p hp
      have residue : p ≡ p % 2 ^ n [MOD 2 ^ n] := by
        change p % 2 ^ n = p % 2 ^ n % 2 ^ n
        rw [Nat.mod_mod]
      exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.mod_lt _ (by positivity)),
        (J_eq_of_modEq residue) ▸ enough p hp⟩
    · exact mod_injOn_shortInterval pool start n band
  have qPos : 0 ≤ q := zero_le_one.trans hq
  calc
    _ ≤ (residues.card : ℚ) * q ^ r :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast cardLe) (pow_nonneg qPos _)
    _ = ∑ _s ∈ residues, q ^ r := by simp
    _ ≤ ∑ s ∈ residues, q ^ J s n := by
      exact Finset.sum_le_sum (fun s hs => pow_le_pow_right₀ hq (Finset.mem_filter.mp hs).2)
    _ ≤ ∑ s ∈ Finset.range (2 ^ n), q ^ J s n :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
        (fun s _ _ => pow_nonneg qPos _)
    _ = _ := OrbitReciprocal.parity_moment q n

/-- A crossing covers at most L+1 candidate meetings along its path. -/
theorem card_meetings_of_crossings_le (meetings crossings : Finset ℕ) (L : ℕ)
    (covered : ∀ m ∈ meetings, ∃ p ∈ crossings, ∃ i ≤ L, T^[i] p = m) :
    meetings.card ≤ crossings.card * (L + 1) := by
  let pairs := crossings.product (Finset.range (L + 1))
  let visit : ℕ × ℕ → ℕ := fun (p, i) => T^[i] p
  have contained : meetings ⊆ pairs.image visit := by
    intro m hm
    obtain ⟨p, hp, i, hi, arrives⟩ := covered m hm
    exact Finset.mem_image.mpr ⟨(p, i),
      Finset.mem_product.mpr ⟨hp, Finset.mem_range.mpr (Nat.lt_succ_of_le hi)⟩,
      arrives⟩
  exact (Finset.card_le_card contained).trans
    (Finset.card_image_le.trans (by simp [pairs]))

end CollatzShadowing.R4PortSupport

#print axioms CollatzShadowing.R4PortSupport.card_oddRich_shortInterval_le
#print axioms CollatzShadowing.R4PortSupport.card_meetings_of_crossings_le
