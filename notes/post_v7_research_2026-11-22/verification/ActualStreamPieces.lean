import StreamDeepMass

/-! A full departure word assembled from shared streams supplies its own
finite mask. Truncation may stop inside a piece. -/

namespace PostV7.ActualStreamPieces

open CollatzShadowing WeightedVisits
open PostV7.CodedDeepGammaBudget PostV7.FirstArrivalMultiplicity
open PostV7.ExactDeparturePrefix PostV7.SourceParityBands PostV7.StreamPrefixCount
open scoped BigOperators

private theorem take_flatten {K : ℕ} (stream : Fin K → ℕ → Bool)
    (chunks : List (Chunk K)) (L : ℕ) :
    ∃ parts : List (Chunk K), parts.length ≤ chunks.length ∧
      flatten stream parts = (flatten stream chunks).take L := by
  induction chunks generalizing L with
  | nil => exact ⟨[], by simp, by simp [flatten]⟩
  | cons chunk rest ih =>
      obtain ⟨tag, extra⟩ := chunk
      cases L with
      | zero => exact ⟨[], by simp, by simp [flatten]⟩
      | succ L =>
          by_cases hcut : L + 1 ≤ extra + 1
          · refine ⟨[(tag, L)], by simp, ?_⟩
            have hfull : L + 1 ≤ (((List.range' 0 (extra + 1)).map (stream tag))).length := by
              simpa only [List.length_map, List.length_range'] using hcut
            simp only [flatten, List.append_nil]
            rw [List.take_append_of_le_length hfull, ← List.map_take,
              List.take_range'_of_length_ge hcut]
          · obtain ⟨tail, hlen, htail⟩ := ih (L + 1 - (extra + 1))
            refine ⟨(tag, extra) :: tail, by simpa using hlen, ?_⟩
            have hstay : extra + 1 ≤ L + 1 := by omega
            rw [flatten, flatten, List.take_append, List.length_map, List.length_range',
              ← List.map_take, List.take_range'_of_length_le hstay, htail]

/-- The actual departure words use at most the stated number of shared
stream chunks in each source band. The mask is built internally from
all length-band prefixes with that budget. -/
theorem actual_deep_mass_of_stream_pieces
    (C : Finset (ℕ × ℕ)) (b J : ℕ) (w : ℕ × ℕ → List ℕ)
    (hb : 0 < b) (hbodd : Odd b)
    (hfirst : ∀ i < J, S^[i] b ≠ S^[J] b)
    (hindex : ∀ a ∈ C, a.1 ≤ J)
    (hsource : ∀ a ∈ C, 0 < a.2 ∧ Odd a.2)
    (hmatch : ∀ a ∈ C, SyracuseWordMatchesFrom (w a) a.2)
    (harrival : ∀ a ∈ C, OffFirstArrival S b a.2 a.1 (w a).length)
    (hdeep : ∀ a ∈ C, 2 ^ Nat.log 2 (S^[a.1] b) < 3 ^ (w a).length)
    (K P s : ℕ → ℕ) (hK : ∀ M, 4 * K M ≤ 2 ^ P M) (hs : ∀ M, 2 * (P M * s M) ≤ M)
    (stream : (M : ℕ) → Fin (K M) → ℕ → Bool)
    (hpieces : ∀ a ∈ C, ∃ c, c.length ≤ s (Nat.log 2 a.2) ∧
      flatten (stream (Nat.log 2 a.2)) c = wordDepartureBits (w a)) :
    (∑ a ∈ C, relativeGain (w a) b a.1) ≤ (104 / 7 : ℝ) * b * Real.exp 27 := by
  classical
  let mask (M : ℕ) := (Finset.univ : Finset (Fin M → Bool)).filter
    (fun p => ∃ c, c.length ≤ s M ∧ flatten (stream M) c = List.ofFn p)
  apply StreamDeepMass.actual_deep_stream_mass C b J w hb hbodd hfirst hindex hsource
    hmatch harrival hdeep K P s hK hs stream mask
  · intro M p hp
    exact (Finset.mem_filter.mp hp).2
  · intro a ha
    let M := Nat.log 2 a.2
    have ht : evalSyracuseWord (w a) a.2 = S^[a.1] b :=
      (evalSyracuseWord_eq_iterate_of_matches _ _ (hmatch a ha)).trans (harrival a ha).arrival
    have hprec := full_source_precision (w a) a.2 (hsource a ha).1 (hmatch a ha)
      (by rw [ht]; exact hdeep a ha)
    have hbits : (wordDepartureBits (w a)).take M = List.ofFn (parityPrefix a.2 M) := by
      rw [← departureBits_eq_word (w a) a.2 (hsource a ha).2 (hmatch a ha),
        departureBits_take _ hprec]
      rfl
    refine ⟨parityPrefix a.2 M, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩, hbits⟩
    obtain ⟨c, hlen, hflat⟩ := hpieces a ha
    obtain ⟨parts, hparts, hflat'⟩ := take_flatten (stream M) c M
    exact ⟨parts, hparts.trans hlen, hflat'.trans ((congrArg (List.take M) hflat).trans hbits)⟩

#print axioms actual_deep_mass_of_stream_pieces

end PostV7.ActualStreamPieces
