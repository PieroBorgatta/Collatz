/-
Actual halved-companion gates through arbitrary repeated 12 preloads.
The project exact-cylinder theorem supplies all intermediate valuations.
-/
import CollatzShadowing.ExactCylinders
import Mathlib.Tactic

namespace PostV7.HalvedCompanionGates

open CollatzShadowing

/-- Concatenate a given exponent block a specified number of times. -/
def repeatBlock (block : List ℕ) : ℕ → List ℕ
  | 0 => []
  | k+1 => block ++ repeatBlock block k

private theorem actual_of_affine (w : List ℕ) (s y : ℕ)
    (hw : w ≠ []) (hpos : ∀ a ∈ w, 0 < a) (hy : Odd y)
    (haff : 2^w.sum*y = syracuseWordAffineNumerator w s) :
    SyracuseWordMatchesFrom w s ∧ evalSyracuseWord w s = y := by
  have hm : SyracuseWordMatchesFrom w s := by
    apply (syracuseWordMatches_iff_exactResidue w s hw hpos).mpr
    have hmod : syracuseWordExactResidueModulus w = 2^w.sum*2 := by
      simp [syracuseWordExactResidueModulus, pow_succ]
    rw [← haff, hmod]
    rcases hy with ⟨z, rfl⟩
    rw [Nat.mul_mod_mul_left]
    simp [Nat.add_mod]
  refine ⟨hm, ?_⟩
  have h : 2^w.sum*evalSyracuseWord w s = syracuseWordAffineNumerator w s :=
    evalSyracuseWord_mul_pow_sum_eq_affine_of_matches w s hm
  rw [← haff] at h
  exact mul_left_cancel₀ (Nat.ne_of_gt (pow_pos (by norm_num) _)) h

private theorem source_odd_of_match (w : List ℕ) (s : ℕ)
    (hw : w ≠ []) (hpos : ∀ e ∈ w, 0 < e)
    (hm : SyracuseWordMatchesFrom w s) : Odd s := by
  cases w with
  | nil => exact False.elim (hw rfl)
  | cons e rest =>
      have h : syracuseExponent s = e := hm.1
      have he : 0 < e := hpos e (by simp)
      have hd : 2^e ∣ 3*s+1 := by
        rw [← h]
        simpa [syracuseExponent, syracuseNumerator, nu2Nat] using
          (pow_padicValNat_dvd (p := 2) (n := 3*s+1))
      have htwo : 2 ∣ 3*s+1 := (dvd_pow_self 2 (Nat.ne_of_gt he)).trans hd
      have hmod := Nat.dvd_iff_mod_eq_zero.mp htwo
      exact Nat.odd_iff.mpr (by omega)

private theorem half_source_eq (b d : ℕ) (hb : Odd b) (hd : Odd d) (hbd : d < b) :
    2*((b-d)/2)+d = b := by
  have hbmod := Nat.odd_iff.mp hb
  have hdmod := Nat.odd_iff.mp hd
  omega

private theorem source_gt_after_preload
    (gate : List ℕ) (k b d : ℕ) (hd : d ≤ 9)
    (hgate : SyracuseWordMatchesFrom gate b → d < b)
    (hm : SyracuseWordMatchesFrom (repeatBlock [1, 2] k ++ gate) b) : d < b := by
  cases k with
  | zero => exact hgate hm
  | succ k =>
      change SyracuseWordMatchesFrom (([1, 2] ++ repeatBlock [1, 2] k) ++ gate) b at hm
      rw [List.append_assoc] at hm
      have hp := (SyracuseWordMatchesFrom_append [1, 2] _ b hm).1
      have ho := evalSyracuseWord_odd_of_matches hp (by decide)
      have hh := evalSyracuseWord_mul_pow_sum_eq_affine_of_matches [1, 2] b hp
      obtain ⟨z, hz⟩ := ho
      rw [hz] at hh
      norm_num [syracuseWordConst] at hh
      omega

private theorem repeat_positive (block tail : List ℕ) (k : ℕ)
    (hblock : ∀ e ∈ block, 0 < e) (htail : ∀ e ∈ tail, 0 < e) :
    ∀ e ∈ repeatBlock block k ++ tail, 0 < e := by
  induction k with
  | zero => simpa [repeatBlock] using htail
  | succ k ih =>
      intro e he
      rw [repeatBlock, List.append_assoc, List.mem_append] at he
      exact he.elim (hblock e) (ih e)

private theorem local_half_gate (w v : List ℕ) (b s d : ℕ)
    (hv : v ≠ []) (hpos : ∀ e ∈ v, 0 < e)
    (hlen : v.length = w.length) (hwlen : 0 < w.length)
    (hsum : w.sum = v.sum+1)
    (hc : 2*syracuseWordConst v = d*3^w.length+syracuseWordConst w)
    (hb : 2*s+d=b) (hm : SyracuseWordMatchesFrom w b) :
    SyracuseWordMatchesFrom v s ∧ evalSyracuseWord v s = evalSyracuseWord w b := by
  let y := evalSyracuseWord w b
  have hy : Odd y := evalSyracuseWord_odd_of_matches hm hwlen
  have ho : 2^w.sum*y = 3^w.length*b+syracuseWordConst w :=
    evalSyracuseWord_mul_pow_sum_eq_affine_of_matches w b hm
  rw [hsum, pow_succ, ← hb] at ho
  apply actual_of_affine v s y hv hpos hy
  unfold syracuseWordAffineNumerator
  rw [hlen]
  nlinarith only [ho, hc]

private theorem lift_half_gate
    (block obsGate altGate : List ℕ) (d : ℕ)
    (hblockLen : block.length = 2) (hblockSum : block.sum = 3)
    (hblockConst : 2*syracuseWordConst block = d+5)
    (hblockPos : ∀ e ∈ block, 0 < e)
    (hgate : altGate ≠ []) (hgatePos : ∀ e ∈ altGate, 0 < e)
    (hd : Odd d)
    (hlocal : ∀ b s, 2*s+d=b → SyracuseWordMatchesFrom obsGate b →
      SyracuseWordMatchesFrom altGate s ∧
        evalSyracuseWord altGate s = evalSyracuseWord obsGate b)
    (k b : ℕ) (hb : Odd b) (hbd : d < b)
    (hm : SyracuseWordMatchesFrom (repeatBlock [1, 2] k ++ obsGate) b) :
    let s := (b-d)/2
    SyracuseWordMatchesFrom (repeatBlock block k ++ altGate) s ∧
      evalSyracuseWord (repeatBlock block k ++ altGate) s =
        evalSyracuseWord (repeatBlock [1, 2] k ++ obsGate) b := by
  induction k generalizing b with
  | zero =>
      exact hlocal b ((b-d)/2) (half_source_eq b d hb hd hbd) hm
  | succ k ih =>
      let obsTail := repeatBlock [1, 2] k ++ obsGate
      let altTail := repeatBlock block k ++ altGate
      change SyracuseWordMatchesFrom (([1, 2] ++ repeatBlock [1, 2] k) ++ obsGate) b at hm
      rw [List.append_assoc] at hm
      obtain ⟨hprefix, htail⟩ := SyracuseWordMatchesFrom_append [1, 2] obsTail b hm
      let x := evalSyracuseWord [1, 2] b
      have hx : Odd x := evalSyracuseWord_odd_of_matches hprefix (by decide)
      have hxb : 8*x = 9*b+5 := by
        simpa [x, syracuseWordConst] using
          evalSyracuseWord_mul_pow_sum_eq_affine_of_matches [1, 2] b hprefix
      have hxd : d < x := by omega
      let s := (b-d)/2
      let t := (x-d)/2
      have hsb : 2*s+d=b := half_source_eq b d hb hd hbd
      have htx : 2*t+d=x := half_source_eq x d hx hd hxd
      obtain ⟨haltTail, heqTail⟩ := ih x hx hxd htail
      have ht : Odd t := source_odd_of_match altTail t
        (by simp [altTail, hgate]) (repeat_positive block altGate k hblockPos hgatePos) haltTail
      have hbpos : block ≠ [] := by
        intro h
        simp [h] at hblockLen
      have haff : 2^block.sum*t = syracuseWordAffineNumerator block s := by
        unfold syracuseWordAffineNumerator
        rw [hblockLen, hblockSum]
        norm_num
        omega
      obtain ⟨hfirst, heqFirst⟩ := actual_of_affine block s t hbpos hblockPos ht haff
      change SyracuseWordMatchesFrom ((block ++ repeatBlock block k) ++ altGate) s ∧
        evalSyracuseWord ((block ++ repeatBlock block k) ++ altGate) s =
          evalSyracuseWord (([1, 2] ++ repeatBlock [1, 2] k) ++ obsGate) b
      rw [List.append_assoc, List.append_assoc]
      constructor
      · exact SyracuseWordMatchesFrom_append_of_matches block altTail s hfirst
          (heqFirst ▸ haltTail)
      · change evalSyracuseWord (block ++ altTail) s =
          evalSyracuseWord ([1, 2] ++ obsTail) b
        rw [evalSyracuseWord_append block altTail s,
          evalSyracuseWord_append [1, 2] obsTail b, heqFirst]
        exact heqTail

private theorem odd_smaller_of_half_match (w : List ℕ) (b d : ℕ)
    (hbd : d < b) (hw : w ≠ []) (hpos : ∀ e ∈ w, 0 < e)
    (hm : SyracuseWordMatchesFrom w ((b-d)/2)) :
    let s := (b-d)/2
    0 < s ∧ s < b ∧ Odd s := by
  have hodd := source_odd_of_match w ((b-d)/2) hw hpos hm
  have hmod := Nat.odd_iff.mp hodd
  exact ⟨by omega, by omega, hodd⟩

private theorem distinct_last_parents (w v : List ℕ) (b s e f : ℕ)
    (hwo : SyracuseWordMatchesFrom (w ++ [e]) b)
    (hva : SyracuseWordMatchesFrom (v ++ [f]) s) (hef : e ≠ f) :
    evalSyracuseWord w b ≠ evalSyracuseWord v s := by
  have h1 : syracuseExponent (evalSyracuseWord w b) = e :=
    (SyracuseWordMatchesFrom_append w [e] b hwo).2.1
  have h2 : syracuseExponent (evalSyracuseWord v s) = f :=
    (SyracuseWordMatchesFrom_append v [f] s hva).2.1
  intro h
  rw [h] at h1
  exact hef (h1.symm.trans h2)

/-- The full f3 gate, including exact legality and distinct last parents. -/
theorem f3_halved_companion (k a b : ℕ) (hb : Odd b)
    (hm : SyracuseWordMatchesFrom (repeatBlock [1, 2] k ++ [1, 1, 1, a+7]) b) :
    let s := (b-9)/2
    0 < s ∧ s < b ∧ Odd s ∧
    SyracuseWordMatchesFrom (repeatBlock [2, 1] k ++ [1, 4, 3, a+1]) s ∧
    evalSyracuseWord (repeatBlock [2, 1] k ++ [1, 4, 3, a+1]) s =
      evalSyracuseWord (repeatBlock [1, 2] k ++ [1, 1, 1, a+7]) b ∧
    evalSyracuseWord (repeatBlock [1, 2] k ++ [1, 1, 1]) b ≠
      evalSyracuseWord (repeatBlock [2, 1] k ++ [1, 4, 3]) s := by
  let obs := [1, 1, 1, a+7]
  let alt := [1, 4, 3, a+1]
  have hbd : 9 < b := by
    apply source_gt_after_preload obs k b 9 (by decide) _ hm
    intro h
    have hp := (SyracuseWordMatchesFrom_append [1, 1, 1] [a+7] b h).1
    have ho := evalSyracuseWord_odd_of_matches hp (by decide)
    have hh := evalSyracuseWord_mul_pow_sum_eq_affine_of_matches [1, 1, 1] b hp
    obtain ⟨z, hz⟩ := ho
    rw [hz] at hh
    norm_num [syracuseWordConst] at hh
    omega
  have hpos : ∀ e ∈ alt, 0 < e := by
    simp [alt]
  have hlocal : ∀ b s, 2*s+9=b → SyracuseWordMatchesFrom obs b →
      SyracuseWordMatchesFrom alt s ∧ evalSyracuseWord alt s = evalSyracuseWord obs b := by
    intro x t hxt hx
    apply local_half_gate obs alt x t 9 (by simp [alt]) hpos (by simp [alt, obs])
      (by simp [obs]) _ (by norm_num [alt, obs, syracuseWordConst]) hxt hx
    simp [alt, obs]
    omega
  obtain ⟨halt, heq⟩ := lift_half_gate [2, 1] obs alt 9
    (by decide) (by decide) (by decide) (by simp) (by simp [alt]) hpos
    (by decide) hlocal k b hb hbd hm
  have hsmall := odd_smaller_of_half_match (repeatBlock [2, 1] k ++ alt) b 9 hbd
    (by simp [alt]) (repeat_positive [2, 1] alt k (by simp) hpos) halt
  refine ⟨hsmall.1, hsmall.2.1, hsmall.2.2, halt, heq, ?_⟩
  apply distinct_last_parents _ _ _ _ (a+7) (a+1) _ _ (by omega)
  · simpa [List.append_assoc] using hm
  · simpa [List.append_assoc, alt] using halt

/-- The full f4 gate, including exact legality and distinct last parents. -/
theorem f4_halved_companion (k a b : ℕ) (hb : Odd b)
    (hm : SyracuseWordMatchesFrom (repeatBlock [1, 2] k ++ [1, 1, 2, a+5]) b) :
    let s := (b-5)/2
    0 < s ∧ s < b ∧ Odd s ∧
    SyracuseWordMatchesFrom (repeatBlock [1, 2] k ++ [2, 2, 3, a+1]) s ∧
    evalSyracuseWord (repeatBlock [1, 2] k ++ [2, 2, 3, a+1]) s =
      evalSyracuseWord (repeatBlock [1, 2] k ++ [1, 1, 2, a+5]) b ∧
    evalSyracuseWord (repeatBlock [1, 2] k ++ [1, 1, 2]) b ≠
      evalSyracuseWord (repeatBlock [1, 2] k ++ [2, 2, 3]) s := by
  let obs := [1, 1, 2, a+5]
  let alt := [2, 2, 3, a+1]
  have hbd : 5 < b := by
    apply source_gt_after_preload obs k b 5 (by decide) _ hm
    intro h
    have hp := (SyracuseWordMatchesFrom_append [1, 1, 2] [a+5] b h).1
    have ho := evalSyracuseWord_odd_of_matches hp (by decide)
    have hh := evalSyracuseWord_mul_pow_sum_eq_affine_of_matches [1, 1, 2] b hp
    obtain ⟨z, hz⟩ := ho
    rw [hz] at hh
    norm_num [syracuseWordConst] at hh
    omega
  have hpos : ∀ e ∈ alt, 0 < e := by
    simp [alt]
  have hlocal : ∀ b s, 2*s+5=b → SyracuseWordMatchesFrom obs b →
      SyracuseWordMatchesFrom alt s ∧ evalSyracuseWord alt s = evalSyracuseWord obs b := by
    intro x t hxt hx
    apply local_half_gate obs alt x t 5 (by simp [alt]) hpos (by simp [alt, obs])
      (by simp [obs]) _ (by norm_num [alt, obs, syracuseWordConst]) hxt hx
    simp [alt, obs]
    omega
  obtain ⟨halt, heq⟩ := lift_half_gate [1, 2] obs alt 5
    (by decide) (by decide) (by decide) (by simp) (by simp [alt]) hpos
    (by decide) hlocal k b hb hbd hm
  have hsmall := odd_smaller_of_half_match (repeatBlock [1, 2] k ++ alt) b 5 hbd
    (by simp [alt]) (repeat_positive [1, 2] alt k (by simp) hpos) halt
  refine ⟨hsmall.1, hsmall.2.1, hsmall.2.2, halt, heq, ?_⟩
  apply distinct_last_parents _ _ _ _ (a+5) (a+1) _ _ (by omega)
  · simpa [List.append_assoc] using hm
  · simpa [List.append_assoc, alt] using halt

/-- The f3 smaller companion inherits the source's unit status. -/
theorem f3_companion_unit (k a b : ℕ) (hb : Odd b) (hu : ¬ 3 ∣ b)
    (hm : SyracuseWordMatchesFrom (repeatBlock [1, 2] k ++ [1, 1, 1, a+7]) b) :
    ¬ 3 ∣ ((b-9)/2) := by
  have hpos := (f3_halved_companion k a b hb hm).1
  have heq := half_source_eq b 9 hb (by decide) (by omega)
  rintro ⟨m, h⟩
  apply hu
  exact ⟨2*m+3, by omega⟩

/-- Deleting the first step gives a smaller unit source for the f4 gate. -/
theorem f4_companion_repaired (k a b : ℕ) (hb : Odd b)
    (hm : SyracuseWordMatchesFrom (repeatBlock [1, 2] k ++ [1, 1, 2, a+5]) b) :
    let u := S ((b-5)/2)
    0 < u ∧ u < b ∧ Odd u ∧ ¬ 3 ∣ u ∧
    ∃ w : List ℕ, SyracuseWordMatchesFrom (w ++ [a+1]) u ∧
      evalSyracuseWord (w ++ [a+1]) u =
        evalSyracuseWord (repeatBlock [1, 2] k ++ [1, 1, 2, a+5]) b ∧
      evalSyracuseWord (repeatBlock [1, 2] k ++ [1, 1, 2]) b ≠
        evalSyracuseWord w u := by
  let s := (b-5)/2
  let u := S s
  let altPrefix := repeatBlock [1, 2] k ++ [2, 2, 3]
  obtain ⟨hs, _, _, hmatch, heval, hparent⟩ := f4_halved_companion k a b hb hm
  have hs_eq : 2*s+5=b := half_source_eq b 5 hb (by decide) (by omega)
  have hp : ∃ e rest, altPrefix = e :: rest ∧ 0 < e := by
    cases k with
    | zero => exact ⟨2, [2, 3], rfl, by decide⟩
    | succ k => exact ⟨1, 2 :: (repeatBlock [1, 2] k ++ [2, 2, 3]), rfl, by decide⟩
  obtain ⟨e, rest, hpre, he⟩ := hp
  have hmatch' : SyracuseWordMatchesFrom (altPrefix ++ [a+1]) s := by
    simpa [altPrefix, s, List.append_assoc] using hmatch
  rw [hpre] at hmatch'
  have hexp : syracuseExponent s = e := hmatch'.1
  have htail : SyracuseWordMatchesFrom (rest ++ [a+1]) u := hmatch'.2
  have hstep : syracuseStepWithExponent e s = u := by
    simp [syracuseStepWithExponent, S, syracuseNumerator, hexp, u]
  have hnum : 2^e*u = 3*s+1 := by
    simpa only [hstep] using pow_mul_syracuseStepWithExponent_eq_of_exponent hexp
  have hhalf : 2*u ≤ 3*s+1 := by
    rw [← hnum]
    have hpow : 2 ≤ (2 : ℕ)^e := by
      simpa using Nat.pow_le_pow_right (by decide : 1 ≤ (2 : ℕ)) he
    exact Nat.mul_le_mul_right u hpow
  have huodd : Odd u := by simpa [u] using syracuse_iterate_succ_odd 0 s
  have hupos : 0 < u := by
    obtain ⟨z, hz⟩ := huodd
    omega
  have hult : u < b := by omega
  have hunit : ¬ 3 ∣ u := by
    intro h
    have hd := dvd_mul_of_dvd_right h (2^e)
    rw [hnum] at hd
    exact (by omega : ¬ 3 ∣ 3*s+1) hd
  refine ⟨hupos, hult, huodd, hunit, rest, htail, ?_, ?_⟩
  · have heval' : evalSyracuseWord (altPrefix ++ [a+1]) s =
        evalSyracuseWord (repeatBlock [1, 2] k ++ [1, 1, 2, a+5]) b := by
      simpa [altPrefix, s, List.append_assoc] using heval
    rwa [hpre, List.cons_append, evalSyracuseWord, hstep] at heval'
  · change evalSyracuseWord (repeatBlock [1, 2] k ++ [1, 1, 2]) b ≠
      evalSyracuseWord altPrefix s at hparent
    rwa [hpre, evalSyracuseWord, hstep] at hparent

open Lean Elab Command in
run_cmd do
  let roots := #[
    `PostV7.HalvedCompanionGates.f3_halved_companion,
    `PostV7.HalvedCompanionGates.f4_halved_companion,
    `PostV7.HalvedCompanionGates.f3_companion_unit,
    `PostV7.HalvedCompanionGates.f4_companion_repaired]
  let env ← getEnv
  for name in roots do
    match env.find? name with
    | none => throwError "Missing audit root {name}"
    | some ci =>
      unless ci matches .thmInfo _ do
        throwError "Audit root is not a theorem: {name}"
      let axioms ← collectAxioms name
      for ax in axioms do
        unless #[`propext, `Classical.choice, `Quot.sound].contains ax do
          throwError "Forbidden transitive axiom {ax} in {name}"
      logInfo m!"HALVED_COMPANION_ROOT_OK|{name}|{axioms}"

end PostV7.HalvedCompanionGates
