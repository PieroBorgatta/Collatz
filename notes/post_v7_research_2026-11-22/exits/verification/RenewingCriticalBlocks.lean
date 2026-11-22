import CollatzShadowing.LastExponentTransport
import Mathlib.Tactic

/-!
The critical f3 and f4 return blocks restore the original gap of two
at equal physical and odd clocks. The f3 expansion length is arbitrary.
-/

namespace PostV7.RenewingCriticalBlocks

open CollatzShadowing

def releaseWord : List ℕ := [1, 1, 1, 1, 1, 1, 1, 1, 4]

def returnWord : List ℕ := [2, 1, 2, 1, 2, 1, 2, 3, 1]

def f3Observed (run : ℕ) (tail : List ℕ) : List ℕ :=
  ([1, 1, 1] ++ List.replicate run 1) ++ tail

def f3Alternate (run : ℕ) (tail : List ℕ) : List ℕ :=
  ([3] ++ List.replicate run 1) ++ tail

private theorem append_constant (left right : List ℕ) :
    syracuseWordConst (left ++ right) =
      3 ^ right.length * syracuseWordConst left + 2 ^ left.sum * syracuseWordConst right := by
  induction left with
  | nil => simp [syracuseWordConst]
  | cons exponent left ih =>
    simp only [List.cons_append, syracuseWordConst, List.length_append, List.sum_cons, pow_add, ih]
    ring

private theorem append_numerator (left right : List ℕ) (source : ℕ) :
    syracuseWordAffineNumerator (left ++ right) source =
      3 ^ right.length * syracuseWordAffineNumerator left source +
        2 ^ left.sum * syracuseWordConst right := by
  simp only [syracuseWordAffineNumerator, List.length_append, append_constant, pow_add]
  ring

private theorem ones_constant (run : ℕ) :
    syracuseWordConst (List.replicate run 1) + 2 ^ run = 3 ^ run := by
  induction run with
  | zero => decide
  | succ run ih =>
    simp only [List.replicate_succ, syracuseWordConst, List.length_replicate, pow_succ]
    omega

private theorem f3_prefix_pair (run source : ℕ) :
    syracuseWordAffineNumerator ([1, 1, 1] ++ List.replicate run 1) (source + 2) =
      9 * syracuseWordAffineNumerator ([3] ++ List.replicate run 1) source +
        8 * 2 ^ (3 + run) := by
  simp only [append_numerator, List.length_replicate]
  norm_num [syracuseWordAffineNumerator, syracuseWordConst, pow_add]
  have h := ones_constant run
  nlinarith only [h]

private theorem return_of_numerator (observed alternate : List ℕ) (source : ℕ)
    (hobs : 0 < observed.length) (halt : alternate ≠ [])
    (hpos : ∀ e ∈ alternate, 0 < e) (hclock : observed.sum = alternate.sum)
    (haff : syracuseWordAffineNumerator observed (source + 2) =
      syracuseWordAffineNumerator alternate source + 2 ^ alternate.sum * 2)
    (hm : SyracuseWordMatchesFrom observed (source + 2)) :
    SyracuseWordMatchesFrom alternate source ∧
      evalSyracuseWord observed (source + 2) = evalSyracuseWord alternate source + 2 := by
  let y := evalSyracuseWord observed (source + 2)
  have hyodd : Odd y := evalSyracuseWord_odd_of_matches hm hobs
  have hvalue : 2 ^ observed.sum * y = syracuseWordAffineNumerator observed (source + 2) :=
    evalSyracuseWord_mul_pow_sum_eq_affine_of_matches observed (source + 2) hm
  rw [hclock, haff] at hvalue
  have hpositive : 0 < syracuseWordAffineNumerator alternate source := by
    unfold syracuseWordAffineNumerator
    exact Nat.add_pos_right _ (syracuseWordConst_pos_of_ne_nil halt)
  have hy : 2 < y := by
    by_contra! h
    have hm := Nat.mul_le_mul_left (2 ^ alternate.sum) h
    omega
  have hshift : y - 2 + 2 = y := by omega
  have hyshift : Odd (y - 2) := Nat.odd_iff.mpr (by have := Nat.odd_iff.mp hyodd; omega)
  have heq : syracuseWordAffineNumerator alternate source = 2 ^ alternate.sum * (y - 2) := by
    have h : 2 ^ alternate.sum * y = 2 ^ alternate.sum * (y - 2) + 2 ^ alternate.sum * 2 := by
      rw [← mul_add, hshift]
    exact Nat.add_right_cancel (hvalue.symm.trans h)
  obtain ⟨hm', htarget⟩ := LastExponentTransport.matches_and_endpoint_of_affine
    alternate source (y - 2) halt hpos hyshift heq
  exact ⟨hm', htarget ▸ hshift.symm⟩

private theorem f3_from_tails (run source : ℕ) (observed alternate : List ℕ)
    (hposTail : ∀ e ∈ alternate, 0 < e)
    (hclock : observed.sum = alternate.sum)
    (hcount : alternate.length = observed.length + 2)
    (hconst : 8 * 3 ^ observed.length + syracuseWordConst observed =
      syracuseWordConst alternate + 2 ^ alternate.sum * 2)
    (hm : SyracuseWordMatchesFrom (f3Observed run observed) (source + 2)) :
    SyracuseWordMatchesFrom (f3Alternate run alternate) source ∧
      evalSyracuseWord (f3Observed run observed) (source + 2) =
        evalSyracuseWord (f3Alternate run alternate) source + 2 ∧
      (f3Observed run observed).length = (f3Alternate run alternate).length ∧
      (f3Observed run observed).sum = (f3Alternate run alternate).sum := by
  have hsum : (f3Observed run observed).sum = (f3Alternate run alternate).sum := by
    simp [f3Observed, f3Alternate, List.sum_replicate, hclock]
    omega
  have hlen : (f3Observed run observed).length = (f3Alternate run alternate).length := by
    simp [f3Observed, f3Alternate, hcount]
    omega
  have hn : syracuseWordAffineNumerator (f3Observed run observed) (source + 2) =
      syracuseWordAffineNumerator (f3Alternate run alternate) source +
        2 ^ (f3Alternate run alternate).sum * 2 := by
    have hobsSum : ([1, 1, 1] ++ List.replicate run 1 : List ℕ).sum = 3 + run := by
      simp [List.sum_replicate]
      omega
    have haltSum : ([3] ++ List.replicate run 1 : List ℕ).sum = 3 + run := by
      simp [List.sum_replicate]
    have hfullSum : (([3] ++ List.replicate run 1) ++ alternate).sum =
        (3 + run) + alternate.sum := by
      rw [List.sum_append, haltSum]
    unfold f3Observed f3Alternate
    rw [append_numerator _ observed _, append_numerator _ alternate _, f3_prefix_pair, hcount,
      hfullSum, hobsSum, haltSum,
      pow_add (3 : ℕ) observed.length 2, pow_add (2 : ℕ) (3 + run)]
    norm_num
    have hp := congrArg (fun n : ℕ => n * 2 ^ (3 + run)) hconst
    nlinarith only [hp]
  have hpos : ∀ e ∈ f3Alternate run alternate, 0 < e := by
    intro e he
    change e ∈ ([3] ++ List.replicate run 1) ++ alternate at he
    rcases List.mem_append.mp he with hp | ht
    · rcases List.mem_append.mp hp with hthree | hone
      · simpa using List.mem_singleton.mp hthree ▸ (by decide : 0 < (3 : ℕ))
      · simp only [List.mem_replicate] at hone
        omega
    · exact hposTail _ ht
  obtain ⟨ha, he⟩ := return_of_numerator _ _ source (by simp [f3Observed])
    (by simp [f3Alternate]) hpos hsum hn hm
  exact ⟨ha, he, hlen, hsum⟩

/-- Arbitrary f3 expansion, plus cancellation, and exact return. -/
theorem f3_plus_renewal (run source : ℕ)
    (hm : SyracuseWordMatchesFrom (f3Observed run ([9] ++ releaseWord)) (source + 2)) :
    let w := f3Observed run ([9] ++ releaseWord)
    let v := f3Alternate run ([4, 1, 1] ++ returnWord)
    SyracuseWordMatchesFrom v source ∧
      evalSyracuseWord w (source + 2) = evalSyracuseWord v source + 2 ∧
      w.length = v.length ∧ w.sum = v.sum := by
  apply f3_from_tails run source _ _ ?_ (by decide) (by decide) (by decide) hm
  simp [returnWord]

/-- Arbitrary f3 expansion, minus cancellation, and exact return. -/
theorem f3_minus_renewal (run source : ℕ)
    (hm : SyracuseWordMatchesFrom (f3Observed run ([3, 7] ++ releaseWord)) (source + 2)) :
    let w := f3Observed run ([3, 7] ++ releaseWord)
    let v := f3Alternate run ([3, 1, 2, 1] ++ returnWord)
    SyracuseWordMatchesFrom v source ∧
      evalSyracuseWord w (source + 2) = evalSyracuseWord v source + 2 ∧
      w.length = v.length ∧ w.sum = v.sum := by
  apply f3_from_tails run source _ _ ?_ (by decide) (by decide) (by decide) hm
  simp [returnWord]

set_option maxRecDepth 8192 in
/-- The plus cancellation after `112` gives the same return. -/
theorem f4_plus_renewal (source : ℕ)
    (hm : SyracuseWordMatchesFrom ([1, 1, 2, 7] ++ releaseWord) (source + 2)) :
    let w := [1, 1, 2, 7] ++ releaseWord
    let v := [4, 2, 1, 1] ++ returnWord
    SyracuseWordMatchesFrom v source ∧
      evalSyracuseWord w (source + 2) = evalSyracuseWord v source + 2 ∧
      w.length = v.length ∧ w.sum = v.sum := by
  let w := [1, 1, 2, 7] ++ releaseWord
  let v := [4, 2, 1, 1] ++ returnWord
  have hn : syracuseWordAffineNumerator w (source + 2) =
      syracuseWordAffineNumerator v source + 2 ^ v.sum * 2 := by
    unfold syracuseWordAffineNumerator
    rw [show w.length = 13 by decide, show v.length = 13 by decide,
      show v.sum = 23 by decide, show syracuseWordConst w = 40699067 by decide,
      show syracuseWordConst v = 27110497 by decide, Nat.mul_add, Nat.add_assoc,
      show (3 : ℕ)^13 * 2 + 40699067 = 27110497 + 2^23 * 2 by decide,
      ← Nat.add_assoc]
  obtain ⟨ha, he⟩ := return_of_numerator w v source (by decide) (by decide)
    (by simp [v, returnWord]) (by decide) hn hm
  exact ⟨ha, he, by decide, by decide⟩

set_option maxRecDepth 8192 in
/-- The minus cancellation after `1121` also returns the gap of two. -/
theorem f4_minus_renewal (source : ℕ)
    (hm : SyracuseWordMatchesFrom ([1, 1, 2, 1, 7] ++ releaseWord) (source + 2)) :
    let w := [1, 1, 2, 1, 7] ++ releaseWord
    let v := [4, 1, 1, 2, 1] ++ returnWord
    SyracuseWordMatchesFrom v source ∧
      evalSyracuseWord w (source + 2) = evalSyracuseWord v source + 2 ∧
      w.length = v.length ∧ w.sum = v.sum := by
  let w := [1, 1, 2, 1, 7] ++ releaseWord
  let v := [4, 1, 1, 2, 1] ++ returnWord
  have hn : syracuseWordAffineNumerator w (source + 2) =
      syracuseWordAffineNumerator v source + 2 ^ v.sum * 2 := by
    unfold syracuseWordAffineNumerator
    rw [show w.length = 14 by decide, show v.length = 14 by decide,
      show v.sum = 24 by decide, show syracuseWordConst w = 83464849 by decide,
      show syracuseWordConst v = 59476355 by decide, Nat.mul_add, Nat.add_assoc,
      show (3 : ℕ)^14 * 2 + 83464849 = 59476355 + 2^24 * 2 by decide,
      ← Nat.add_assoc]
  obtain ⟨ha, he⟩ := return_of_numerator w v source (by decide) (by decide)
    (by simp [v, returnWord]) (by decide) hn hm
  exact ⟨ha, he, by decide, by decide⟩

open Lean Elab Command in
run_cmd do
  let names := #[
    `PostV7.RenewingCriticalBlocks.f3_plus_renewal,
    `PostV7.RenewingCriticalBlocks.f3_minus_renewal,
    `PostV7.RenewingCriticalBlocks.f4_plus_renewal,
    `PostV7.RenewingCriticalBlocks.f4_minus_renewal]
  let env ← getEnv
  for name in names do
    match env.find? name with
    | none => throwError "Missing audit root {name}"
    | some ci =>
      unless ci matches .thmInfo _ do
        throwError "Audit root is not a theorem: {name}"
      let axioms ← collectAxioms name
      for ax in axioms do
        unless #[`propext, `Classical.choice, `Quot.sound].contains ax do
          throwError "Forbidden transitive axiom {ax} in {name}"
      logInfo m!"CRITICAL_RENEWAL_ROOT_OK|{name}|{axioms}"

end PostV7.RenewingCriticalBlocks
