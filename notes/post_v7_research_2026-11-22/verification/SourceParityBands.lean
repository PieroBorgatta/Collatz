import CollatzShadowing.OrbitReciprocal

/-!
Finite source-band counts for literal shortcut parity prefixes.
The parity-prefix bijection is classical (Terras and Everett). The upper
bound counts actual sources in an aligned dyadic band with no rounding loss.
-/

namespace PostV7.SourceParityBands

open CollatzShadowing ShortcutCoverage PrefixOptimality OrbitReciprocal
open scoped BigOperators

/-- Chronological departure bits; the endpoint bit is beyond this prefix. -/
def parityPrefix (source length : ℕ) (i : Fin length) : Bool :=
  decide ((T^[i.val] source) % 2 = 1)

/-- Exposed bits are unchanged under lifts by their full modulus. -/
theorem parityPrefix_lift (source length quotient : ℕ) :
    parityPrefix (source + 2 ^ length * quotient) length =
      parityPrefix source length := by
  funext i
  have hpow : 2 ^ length * quotient =
      2 ^ i.val * (2 ^ (length - i.val) * quotient) := by
    rw [← Nat.mul_assoc, ← pow_add, Nat.add_sub_of_le i.isLt.le]
  have heven : 2 ^ (length - i.val) = 2 * 2 ^ (length - i.val - 1) := by
    rw [← pow_succ']
    congr 1
    omega
  simp only [parityPrefix, hpow, (iterate_lift _ _ _).2]
  rw [heven]
  have hmul : 3 ^ J source i.val * (2 * 2 ^ (length - i.val - 1) * quotient) =
      2 * (3 ^ J source i.val * 2 ^ (length - i.val - 1) * quotient) := by ring
  rw [hmul, Nat.add_mul_mod_self_left]

/-- The actual prefix depends only on the residue of its source. -/
theorem parityPrefix_mod (source length : ℕ) :
    parityPrefix (source % 2 ^ length) length = parityPrefix source length := by
  have h := parityPrefix_lift (source % 2 ^ length) length
    (source / 2 ^ length)
  rw [Nat.mod_add_div] at h
  exact h.symm

private theorem same_lastBit_of_same_prefix {x y length : ℕ}
    (h : parityPrefix x (length + 1) = parityPrefix y (length + 1)) :
    (T^[length] x) % 2 = (T^[length] y) % 2 := by
  have hl := congrFun h ⟨length, Nat.lt_succ_self _⟩
  simp only [parityPrefix, decide_eq_decide] at hl
  have hx := Nat.mod_lt (T^[length] x) (by decide : 0 < 2)
  have hy := Nat.mod_lt (T^[length] y) (by decide : 0 < 2)
  omega

/-- Terras--Everett uniqueness on the least nonnegative representatives. -/
theorem parityPrefix_injective_in_residue (length : ℕ) :
    ∀ x < 2 ^ length, ∀ y < 2 ^ length,
      parityPrefix x length = parityPrefix y length → x = y := by
  induction length with
  | zero =>
      intro x hx y hy _
      simp at hx hy
      omega
  | succ length ih =>
      intro x hx y hy he
      have hprefix : parityPrefix x length = parityPrefix y length := by
        funext i
        exact congrFun he ⟨i.val, i.isLt.trans (Nat.lt_succ_self _)⟩
      have hp : 0 < 2 ^ length := by positivity
      have hr : x % 2 ^ length = y % 2 ^ length := ih _ (Nat.mod_lt _ hp)
        _ (Nat.mod_lt _ hp) (by simpa only [parityPrefix_mod] using hprefix)
      have hqx : x / 2 ^ length < 2 := by
        exact (Nat.div_lt_iff_lt_mul hp).mpr (by simpa [pow_succ'] using hx)
      have hqy : y / 2 ^ length < 2 := by
        exact (Nat.div_lt_iff_lt_mul hp).mpr (by simpa [pow_succ'] using hy)
      have hxrep := (Nat.mod_add_div x (2 ^ length)).symm
      have hyrep := (Nat.mod_add_div y (2 ^ length)).symm
      have hq : x / 2 ^ length = y / 2 ^ length := by
        by_contra hne
        have hqx0 := Nat.zero_le (x / 2 ^ length)
        have hqy0 := Nat.zero_le (y / 2 ^ length)
        have hcases : (x / 2 ^ length = 0 ∧ y / 2 ^ length = 1) ∨
            (x / 2 ^ length = 1 ∧ y / 2 ^ length = 0) := by omega
        have hlast := same_lastBit_of_same_prefix he
        rcases hcases with ⟨h0, h1⟩ | ⟨h1, h0⟩
        · rw [hr, h0, Nat.mul_zero, Nat.add_zero] at hxrep
          rw [h1, Nat.mul_one] at hyrep
          have hlast' := (congrArg (fun v => (T^[length] v) % 2) hxrep).symm.trans
            (hlast.trans (congrArg (fun v => (T^[length] v) % 2) hyrep))
          change (T^[length] (y % 2 ^ length)) % 2 =
            (T^[length] (y % 2 ^ length + 2 ^ length)) % 2 at hlast'
          have hflip := last_bit_complement (y % 2 ^ length) length
          rw [← hlast'] at hflip
          omega
        · rw [← hr, h0, Nat.mul_zero, Nat.add_zero] at hyrep
          rw [h1, Nat.mul_one] at hxrep
          have hlast' := (congrArg (fun v => (T^[length] v) % 2) hxrep).symm.trans
            (hlast.trans (congrArg (fun v => (T^[length] v) % 2) hyrep))
          change (T^[length] (x % 2 ^ length + 2 ^ length)) % 2 =
            (T^[length] (x % 2 ^ length)) % 2 at hlast'
          have hflip := last_bit_complement (x % 2 ^ length) length
          rw [hlast'] at hflip
          omega
      calc
        x = x % 2 ^ length + 2 ^ length * (x / 2 ^ length) := hxrep
        _ = y % 2 ^ length + 2 ^ length * (y / 2 ^ length) := by rw [hr, hq]
        _ = y := hyrep.symm

/-- Equal exposed prefixes force equal source residues. -/
theorem residue_eq_of_parityPrefix_eq {x y length : ℕ}
    (h : parityPrefix x length = parityPrefix y length) :
    x % 2 ^ length = y % 2 ^ length := by
  have hp : 0 < 2 ^ length := by positivity
  exact parityPrefix_injective_in_residue length _ (Nat.mod_lt _ hp) _
    (Nat.mod_lt _ hp) (by simpa only [parityPrefix_mod])

/-- Count distinct actual sources with a specified finite set of allowed
prefixes in an aligned dyadic band. -/
theorem sourceBand_card_le (U : Finset ℕ) (M L : ℕ) (hLM : L ≤ M)
    (P : Finset (Fin L → Bool))
    (hband : ∀ v ∈ U, 2 ^ M ≤ v ∧ v < 2 ^ (M + 1))
    (hprefix : ∀ v ∈ U, parityPrefix v L ∈ P) :
    U.card ≤ P.card * 2 ^ (M - L) := by
  classical
  let key := fun v : ℕ => (parityPrefix v L, (v - 2 ^ M) / 2 ^ L)
  have hpos : 0 < 2 ^ L := by positivity
  have hsplit : 2 ^ M = 2 ^ L * 2 ^ (M - L) := by
    rw [← pow_add, Nat.add_sub_of_le hLM]
  have hm : Set.MapsTo key (↑U : Set ℕ)
      (↑(P ×ˢ Finset.range (2 ^ (M - L))) : Set ((Fin L → Bool) × ℕ)) := by
    intro v hv
    apply Finset.mem_product.mpr
    refine ⟨hprefix v hv, Finset.mem_range.mpr ?_⟩
    apply (Nat.div_lt_iff_lt_mul hpos).mpr
    rw [Nat.mul_comm, ← hsplit]
    have hv' := (hband v hv).2
    rw [pow_succ] at hv'
    omega
  have hi : Set.InjOn key (↑U : Set ℕ) := by
    intro x hx y hy he
    have hqx := congrArg Prod.snd he
    have hr := residue_eq_of_parityPrefix_eq (congrArg Prod.fst he)
    have hxr : (x - 2 ^ M) % 2 ^ L = x % 2 ^ L := by
      calc
        _ = (x - 2 ^ M + 2 ^ M) % 2 ^ L := by
          rw [hsplit, Nat.add_mul_mod_self_left]
        _ = _ := by rw [Nat.sub_add_cancel (hband x hx).1]
    have hyr : (y - 2 ^ M) % 2 ^ L = y % 2 ^ L := by
      calc
        _ = (y - 2 ^ M + 2 ^ M) % 2 ^ L := by
          rw [hsplit, Nat.add_mul_mod_self_left]
        _ = _ := by rw [Nat.sub_add_cancel (hband y hy).1]
    change (x - 2 ^ M) / 2 ^ L = (y - 2 ^ M) / 2 ^ L at hqx
    have hdiff : x - 2 ^ M = y - 2 ^ M := by
      calc
        x - 2 ^ M = (x - 2 ^ M) % 2 ^ L + 2 ^ L * ((x - 2 ^ M) / 2 ^ L) :=
          (Nat.mod_add_div _ _).symm
        _ = (y - 2 ^ M) % 2 ^ L + 2 ^ L * ((y - 2 ^ M) / 2 ^ L) := by
          rw [hxr, hyr, hr, hqx]
        _ = y - 2 ^ M := Nat.mod_add_div _ _
    have hx' := (hband x hx).1
    have hy' := (hband y hy).1
    omega
  simpa only [Finset.card_product, Finset.card_range] using
    Finset.card_le_card_of_injOn key hm hi

/-- The fair-bit probability of the prefix set pays the harmonic
sum of all distinct sources it permits in this one band. -/
theorem sourceBand_reciprocal_le (U : Finset ℕ) (M L : ℕ) (hLM : L ≤ M)
    (P : Finset (Fin L → Bool))
    (hband : ∀ v ∈ U, 2 ^ M ≤ v ∧ v < 2 ^ (M + 1))
    (hprefix : ∀ v ∈ U, parityPrefix v L ∈ P) :
    ∑ v ∈ U, (1 / (v : ℝ)) ≤ (P.card : ℝ) / (2 : ℝ) ^ L := by
  have hcard := sourceBand_card_le U M L hLM P hband hprefix
  have hsplit : (2 : ℝ) ^ M = 2 ^ L * 2 ^ (M - L) := by
    rw [← pow_add, Nat.add_sub_of_le hLM]
  calc
    _ ≤ ∑ _v ∈ U, (1 / (2 : ℝ) ^ M) := by
      apply Finset.sum_le_sum
      intro v hv
      exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast (hband v hv).1)
    _ = (U.card : ℝ) / (2 : ℝ) ^ M := by simp [div_eq_mul_inv]
    _ ≤ ((P.card : ℝ) * (2 : ℝ) ^ (M - L)) / (2 : ℝ) ^ M := by
      apply div_le_div_of_nonneg_right _ (by positivity)
      exact_mod_cast hcard
    _ = _ := by
      rw [hsplit]
      field_simp

#print axioms parityPrefix_injective_in_residue
#print axioms sourceBand_card_le
#print axioms sourceBand_reciprocal_le

end PostV7.SourceParityBands
