/-
Finite kernel checks for the R4 research note, 24 November 2026.
The executable Python censuses establish the reported finite maxima.
This file checks individual orbit witnesses and uses the project's shortcut map.
-/
import CollatzShadowing.OrbitReciprocal

namespace CollatzShadowing.R4Witness

open ShortcutCoverage PrefixOptimality

/-- The two finite forward paths have the same departure parities in order. -/
def SameParityWord (x y : ℕ) : ℕ → Prop
  | 0 => True
  | d + 1 => x % 2 = y % 2 ∧ SameParityWord (T x) (T y) d

private theorem stepDifference {x y : ℕ} (h : x % 2 = y % 2) :
    2 * ((T x : ℤ) - (T y : ℤ)) =
      (3 : ℤ) ^ (x % 2) * ((x : ℤ) - (y : ℤ)) := by
  by_cases hx : x % 2 = 0
  · have hy : y % 2 = 0 := h.symm.trans hx
    simp only [T, hx, hy, if_true, pow_zero, one_mul]
    omega
  · have hx' : x % 2 = 1 := by omega
    have hy : y % 2 = 1 := h.symm.trans hx'
    simp only [T, hx', hy, if_false, Nat.one_ne_zero, pow_one]
    omega

private theorem wordDifference {x y d : ℕ} (h : SameParityWord x y d) :
    (2 : ℤ) ^ d * ((T^[d] x : ℤ) - (T^[d] y : ℤ)) =
      (3 : ℤ) ^ J x d * ((x : ℤ) - (y : ℤ)) := by
  induction d generalizing x y with
  | zero => simp [J]
  | succ d ih =>
      rcases h with ⟨hfirst, hrest⟩
      simp only [Function.iterate_succ_apply, J, pow_succ (2 : ℤ), pow_add]
      calc
        2 ^ d * 2 * ((T^[d] (T x) : ℤ) - (T^[d] (T y) : ℤ)) =
            2 * (2 ^ d * ((T^[d] (T x) : ℤ) - (T^[d] (T y) : ℤ))) := by ring
        _ = 2 * (3 ^ J (T x) d * ((T x : ℤ) - (T y : ℤ))) := by rw [ih hrest]
        _ = 3 ^ J (T x) d * (2 * ((T x : ℤ) - (T y : ℤ))) := by ring
        _ = 3 ^ (x % 2) * 3 ^ J (T x) d * ((x : ℤ) - (y : ℤ)) := by
          rw [stepDifference hfirst]
          ring

/-- The roots of two realizations of a finite inverse word agree modulo
three to the number of odd letters. -/
theorem same_word_endpoint_modEq {x y d : ℕ} (h : SameParityWord x y d) :
    T^[d] x ≡ T^[d] y [MOD 3 ^ J x d] := by
  have hcop : IsCoprime (3 : ℤ) 2 := ⟨1, -1, by decide⟩
  rw [Nat.modEq_iff_dvd]
  push_cast
  apply (hcop.pow (m := J x d) (n := d)).dvd_of_dvd_mul_left
  refine ⟨(y : ℤ) - (x : ℤ), ?_⟩
  linear_combination -wordDifference h

/-- The dyadic divisibility of `m+1` programs an exact forward odd run. -/
theorem prescribed_odd_run (k z m : ℕ) (h : m + 1 = 2 ^ k * z) :
    T^[k] m + 1 = 3 ^ k * z ∧ ∀ j < k, (T^[j] m) % 2 = 1 := by
  induction k generalizing z m with
  | zero => simpa using h
  | succ k ih =>
      rw [pow_succ] at h
      have hm : m % 2 = 1 := by
        rw [show 2 ^ k * 2 * z = 2 * (2 ^ k * z) by ring] at h
        omega
      have hstep : 2 * (T m + 1) = 3 * (m + 1) := by
        simp only [T, hm, Nat.one_ne_zero, if_false]
        omega
      have hnext : T m + 1 = 2 ^ k * (3 * z) := by
        rw [h, show 3 * (2 ^ k * 2 * z) = 2 * (2 ^ k * (3 * z)) by ring] at hstep
        omega
      obtain ⟨hend, hodd⟩ := ih (3 * z) (T m) hnext
      constructor
      · rw [Function.iterate_succ_apply, hend, pow_succ]
        ring
      · intro j hj
        cases j with
        | zero => simpa using hm
        | succ j =>
            rw [Function.iterate_succ_apply]
            exact hodd j (by omega)

/-- Ternary divisibility gives a source for the corresponding all-odd inverse word. -/
theorem all_odd_predecessor {r z x : ℕ} (h : x + 1 = 3 ^ r * z) :
    ∃ n, n + 1 = 2 ^ r * z ∧ T^[r] n = x ∧ ∀ j < r, (T^[j] n) % 2 = 1 := by
  have hz : 0 < z := Nat.pos_of_ne_zero (by
    intro hz
    simp [hz] at h)
  let n := 2 ^ r * z - 1
  have hp : 0 < 2 ^ r * z := by positivity
  have hn : n + 1 = 2 ^ r * z := Nat.sub_add_cancel (by omega)
  obtain ⟨hend, hodd⟩ := prescribed_odd_run r z n hn
  exact ⟨n, hn, by omega, hodd⟩

/-- The two stated short connectors enter the split through different parents. -/
theorem split_arms {m : ℕ} (hm : m % 3 = 2) :
    T (4 * m) = 2 * m ∧ T (2 * m) = m ∧
    T ((4 * m - 2) / 3) = (2 * m - 1) / 3 ∧
    T ((2 * m - 1) / 3) = m ∧ 2 * m ≠ (2 * m - 1) / 3 := by
  have hEven : (4 * m - 2) / 3 = 2 * ((2 * m - 1) / 3) := by omega
  have hOdd : ((2 * m - 1) / 3) % 2 = 1 := by omega
  rw [hEven]
  simp only [T, hOdd, Nat.one_ne_zero, if_false]
  split_ifs <;> omega

/-- Above one quarter of the cap, the even arm of a genuine split
has no in-cap predecessor of its own. -/
theorem no_capped_parent_of_high_even_arm {cap m n : ℕ}
    (hm : m % 3 = 2) (hhigh : cap < 4 * m) (hn : n ≤ cap) :
    T n ≠ 2 * m := by
  intro heq
  unfold T at heq
  split_ifs at heq <;> omega

/-- A common vertex of two first-arrival paths has the same remaining
distance to the stopped vertex on both paths. -/
theorem aligned_remaining_of_first_visit {A : Type*} (f : A → A)
    {x y w : A} {a b i j : ℕ} (hi : i ≤ a) (hj : j ≤ b)
    (ha : f^[a] x = w) (hb : f^[b] y = w)
    (hfirstX : ∀ t < a, f^[t] x ≠ w) (hfirstY : ∀ t < b, f^[t] y ≠ w)
    (hcommon : f^[i] x = f^[j] y) : a - i = b - j := by
  have hTail (d : ℕ) : f^[d + i] x = f^[d + j] y := by
    simp only [Function.iterate_add_apply, hcommon]
  by_contra hd
  rcases lt_or_gt_of_ne hd with hlt | hgt
  · have hs : a - i + i = a := by omega
    have he := hTail (a - i)
    rw [hs, ha] at he
    exact hfirstY _ (by omega) he.symm
  · have hs : b - j + j = b := by omega
    have he := hTail (b - j)
    rw [hs, hb] at he
    exact hfirstX _ (by omega) he

/-- A repeated state in a bounded prefix confines every later state to
that prefix. This is the rejection rule of the finite future gate. -/
theorem all_allowed_of_repeat {A : Type*} (f : A → A) (allowed : A → Prop)
    {x : A} {i j : ℕ} (hij : i < j) (heq : f^[i] x = f^[j] x)
    (hprefix : ∀ t < j, allowed (f^[t] x)) :
    ∀ t, allowed (f^[t] x) := by
  intro t
  induction t using Nat.strong_induction_on with
  | h t ih =>
      by_cases ht : t < j
      · exact hprefix t ht
      · have hsplit : t - j + j = t := by omega
        have hshift : f^[t] x = f^[t - j + i] x := by
          calc
            f^[t] x = f^[t - j] (f^[j] x) := by rw [← Function.iterate_add_apply, hsplit]
            _ = f^[t - j] (f^[i] x) := by rw [heq]
            _ = f^[t - j + i] x := by rw [Function.iterate_add_apply]
        rw [hshift]
        exact ih _ (by omega)

/-- A positive in-cap anchor has a dyadic multiple in the strict upper shell. -/
theorem exists_upper_dyadic_multiple {x cap : ℕ} (hx : 0 < x) (hcap : x ≤ cap) :
    ∃ d, cap < 2 * (2 ^ d * x) ∧ 2 ^ d * x ≤ cap := by
  let d := Nat.log 2 (cap / x)
  have hq : 0 < cap / x := Nat.div_pos hcap hx
  have hbelow : 2 ^ d ≤ cap / x := Nat.pow_log_le_self 2 (by omega)
  have habove : cap / x < 2 ^ (d + 1) := Nat.lt_pow_succ_log_self (by decide) (cap / x)
  refine ⟨d, ?_, (Nat.le_div_iff_mul_le hx).1 hbelow⟩
  have habove' := (Nat.div_lt_iff_lt_mul hx).1 habove
  simpa [pow_succ, mul_assoc, mul_left_comm, mul_comm] using habove'

/-- Quotients inject a fixed residue class into the stated finite range. -/
theorem residue_count_le (cap modulus r : ℕ) :
    ((Finset.Icc 1 cap).filter (fun x => x % modulus = r % modulus)).card ≤
      cap / modulus + 1 := by
  let roots := (Finset.Icc 1 cap).filter (fun x => x % modulus = r % modulus)
  have hinj : Set.InjOn (fun x => x / modulus) (↑roots : Set ℕ) := by
    intro a ha b hb heq
    change a / modulus = b / modulus at heq
    have har : a % modulus = r % modulus := (Finset.mem_filter.mp ha).2
    have hbr : b % modulus = r % modulus := (Finset.mem_filter.mp hb).2
    calc
      a = a % modulus + modulus * (a / modulus) := (Nat.mod_add_div a modulus).symm
      _ = b % modulus + modulus * (b / modulus) := by rw [har, hbr, heq]
      _ = b := Nat.mod_add_div b modulus
  have hsub : roots.image (fun x => x / modulus) ⊆ Finset.range (cap / modulus + 1) := by
    intro q hq
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hq
    have hxcap := (Finset.mem_Icc.mp (Finset.mem_filter.mp hx).1).2
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.div_le_div_right hxcap))
  change roots.card ≤ cap / modulus + 1
  rw [← Finset.card_image_of_injOn hinj, ← Finset.card_range (cap / modulus + 1)]
  exact Finset.card_le_card hsub

/-- The first `length` vertices, including the seed when the list is nonempty. -/
def orbit (seed length : ℕ) : List ℕ :=
  match length with
  | 0 => []
  | length + 1 => seed :: orbit (T seed) length

/-- Count the low odd departures from the supplied departure list. -/
def lowOdds (cap : ℕ) (departures : List ℕ) : ℕ :=
  (departures.filter fun x => x % 2 == 1 && 3 * x + 1 <= cap).length

private def disjointVertices (left right : List ℕ) : Bool :=
  left.all fun x => !(right.contains x)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1000000 in
theorem given_pair_branches :
    let cap := 2 ^ 32
    let left := orbit 2174386144 17
    let right := orbit 2899181440 19
    cap / 2 < 2174386144 ∧ 2174386144 ≤ cap ∧
    cap / 2 < 2899181440 ∧ 2899181440 ≤ cap ∧
    T^[17] 2174386144 = 979578623 ∧ T^[19] 2899181440 = 979578623 ∧
    disjointVertices left right = true ∧
    !(left.contains 979578623) = true ∧ !(right.contains 979578623) = true ∧
    left.all (· ≤ cap) = true ∧ right.all (· ≤ cap) = true ∧
    lowOdds cap left = 8 ∧ lowOdds cap right = 11 := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1000000 in
theorem given_pair_tail :
    let cap := 2 ^ 32
    (orbit 979578623 4).all (· ≤ cap) = true ∧
    T^[3] 979578623 = 3306077855 ∧ T 3306077855 = 4959116783 ∧
    cap < 4959116783 ∧
    (orbit 4959116783 4).all (· ≤ 4 * cap) = true ∧
    T^[4] 4959116783 = 25105528718 ∧ 4 * cap < 25105528718 ∧
    T^[248] 979578623 = 5 ∧ T^[252] 979578623 = 1 := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1000000 in
theorem equality_at_31313 :
    let w := 22841
    T^[34] w = 125252 ∧ 4 * 31312 < 125252 ∧ 125252 = 4 * 31313 ∧
    (orbit w 95).all (· ≤ 125252) = true ∧
    T^[94] w = 1 ∧ T 1 = 2 ∧ T 2 = 1 := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1000000 in
theorem meeting_at_quarter_cap :
    let cap := 24056
    let left := orbit 12473 28
    let right := orbit 12668 9
    cap / 2 < 12473 ∧ 12473 ≤ cap ∧ cap / 2 < 12668 ∧ 12668 ≤ cap ∧
    T^[28] 12473 = 6014 ∧ T^[9] 12668 = 6014 ∧ 4 * 6014 = cap ∧
    disjointVertices left right = true ∧
    !(left.contains 6014) = true ∧ !(right.contains 6014) = true ∧
    left.all (· ≤ cap) = true ∧ right.all (· ≤ cap) = true ∧
    lowOdds cap left = 13 ∧ lowOdds cap right = 3 ∧
    (orbit 6014 7).all (· ≤ cap) = true ∧ T^[6] 6014 = 22841 ∧
    cap < T 22841 ∧ T^[34] 22841 = 125252 ∧ 4 * cap < 125252 := by
  decide

#print axioms given_pair_branches
#print axioms given_pair_tail
#print axioms equality_at_31313
#print axioms same_word_endpoint_modEq
#print axioms prescribed_odd_run
#print axioms all_odd_predecessor
#print axioms split_arms
#print axioms no_capped_parent_of_high_even_arm
#print axioms aligned_remaining_of_first_visit
#print axioms all_allowed_of_repeat
#print axioms exists_upper_dyadic_multiple
#print axioms residue_count_le
#print axioms meeting_at_quarter_cap
end CollatzShadowing.R4Witness
