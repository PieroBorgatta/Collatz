import TaggedPrefixCount

/-!
An explicit code for concatenations of nonempty prefixes of deterministic
streams. A chunk stores a stream label and its length minus one.
-/

namespace PostV7.StreamPrefixCount

open PostV7.TaggedPrefixCount

abbrev Chunk (K : ℕ) := Fin K × ℕ

/-- Bits of the stream chunks, read from each stream's beginning. -/
def flatten {K : ℕ} (stream : Fin K → ℕ → Bool) : List (Chunk K) → List Bool
  | [] => []
  | (tag, extra) :: rest => ((List.range' 0 (extra + 1)).map (stream tag)) ++ flatten stream rest

/-- Put a label at the beginning of each chunk and no labels inside. -/
def encode {K : ℕ} : List (Chunk K) → List (Option (Fin K))
  | [] => []
  | (tag, extra) :: rest => some tag :: (List.replicate extra none ++ encode rest)

/-- Read code slots, restarting a stream when a new label appears. -/
def decode {K : ℕ} (stream : Fin K → ℕ → Bool)
    (active : Option (Fin K)) (offset : ℕ) : List (Option (Fin K)) → List Bool
  | [] => []
  | none :: rest => active.elim false (fun tag => stream tag offset) ::
      decode stream active (offset + 1) rest
  | some tag :: rest => stream tag 0 :: decode stream (some tag) 1 rest

private theorem decode_none {K : ℕ} (stream : Fin K → ℕ → Bool) (tag : Fin K)
    (offset count : ℕ) (rest : List (Option (Fin K))) :
    decode stream (some tag) offset (List.replicate count none ++ rest) =
      ((List.range' offset count).map (stream tag)) ++
        decode stream (some tag) (offset + count) rest := by
  induction count generalizing offset with
  | zero => simp
  | succ count ih =>
      simp only [List.replicate_succ, List.cons_append, List.range'_succ, List.map_cons,
        decode, Option.elim_some, ih]
      rw [show offset + 1 + count = offset + (count + 1) by omega]

theorem decode_encode {K : ℕ} (stream : Fin K → ℕ → Bool)
    (active : Option (Fin K)) (offset : ℕ) (chunks : List (Chunk K)) :
    decode stream active offset (encode chunks) = flatten stream chunks := by
  induction chunks generalizing active offset with
  | nil => rfl
  | cons chunk rest ih =>
      obtain ⟨tag, extra⟩ := chunk
      simp only [encode, decode, decode_none, flatten, List.range'_succ, List.map_cons,
        List.cons_append, Nat.zero_add, ih]

theorem encode_length {K : ℕ} (stream : Fin K → ℕ → Bool) (chunks : List (Chunk K)) :
    (encode chunks).length = (flatten stream chunks).length := by
  induction chunks with
  | nil => rfl
  | cons chunk rest ih =>
      obtain ⟨tag, extra⟩ := chunk
      simp [encode, flatten, ih, Nat.add_comm, Nat.add_assoc, Nat.add_left_comm]

private theorem starts_none {K : ℕ} (n : ℕ) (rest : List (Option (Fin K))) :
    starts (List.replicate n none ++ rest) = starts rest := by
  induction n with
  | zero => rfl
  | succ n ih => simpa only [List.replicate_succ, List.cons_append, starts] using ih

theorem starts_encode {K : ℕ} (chunks : List (Chunk K)) :
    starts (encode chunks) = chunks.length := by
  induction chunks with
  | nil => rfl
  | cons chunk rest ih =>
      obtain ⟨tag, extra⟩ := chunk
      simp [encode, starts, starts_none, ih]

/-- Counting all words of a common length assembled from at most `s`
nonempty pieces of the shared streams. -/
theorem stream_prefix_card_mul_weight_le {K n s : ℕ} {z : ℝ} (h0 : 0 ≤ z) (h1 : z ≤ 1)
    (stream : Fin K → ℕ → Bool) (prefixes : Finset (List Bool))
    (hlen : ∀ p ∈ prefixes, p.length = n)
    (hchunks : ∀ p ∈ prefixes, ∃ chunks, chunks.length ≤ s ∧ flatten stream chunks = p) :
    (prefixes.card : ℝ) * z ^ s ≤ (1 + (K : ℝ) * z) ^ n := by
  apply decoded_card_mul_weight_le h0 h1 (decode stream none 0) prefixes
  intro p hp
  obtain ⟨chunks, hn, hp'⟩ := hchunks p hp
  exact ⟨encode chunks, (encode_length stream chunks).trans (hp' ▸ hlen p hp),
    (starts_encode chunks).trans_le hn, (decode_encode stream none 0 chunks).trans hp'⟩

#print axioms decode_encode
#print axioms stream_prefix_card_mul_weight_le

end PostV7.StreamPrefixCount
