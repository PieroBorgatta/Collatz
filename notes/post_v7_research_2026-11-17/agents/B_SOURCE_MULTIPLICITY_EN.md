# At most two off-spine first arrivals from one source

17 November 2026. An elementary finite deterministic lemma supporting the
structured-corridor theorem. It makes no decision about the cycle status
of the displayed path and uses no density or analytic input. The factor2
is related to the exceptional cycle-entry index already isolated in v7;
no general-priority claim is made.

## Lemma

Let `f` be a map and let `n_0,...,n_J` be a finite actual path with distinct
states. Fix a source `v`. At each selected index `1<=j<=J`, suppose there
is a nonempty actual path from `v` to `n_j` which is its first arrival at
`n_j` and whose last parent differs from `n_(j-1)`.
First arrival excludes every earlier hit, including time zero; a positive
first return to the starting target is not a first arrival in this sense.

Then at most two indices can be selected. At one index the first-arrival
word is unique, so the same factor2 bounds the multiplicity of a source
in any such collection of distinct word certificates. Prefix freedom is
not required.

## Proof

Write `tau_j` for the first arrival time from `v` to a selected target.
For two selected indices `j<k`, one must have `tau_k<tau_j`. Indeed,
if `tau_j<tau_k`, determinism makes the subsequent states through `n_k`
exactly the displayed path `n_j,n_(j+1),...,n_k`. Distinctness of these
states implies `tau_k=tau_j+k-j`; its last parent would be `n_(k-1)`,
contrary to the selection guard. Equal times cannot give distinct targets.

Suppose three indices `j<k<l` were selected. Their first arrival times
therefore satisfy `tau_l<tau_k<tau_j`. After time `tau_k`, the path follows
the displayed segment from `n_k` to `n_l`, reaching `n_l` again at time
`tau_k+l-k`. None of these states is `n_j`, so

`tau_j>tau_k+l-k`.

Thus the path from `v` repeats `n_l` before its first arrival at `n_j`.
That is impossible: any repeated state before a target's first arrival
would, by determinism, yield an earlier arrival at that same target.
This contradiction proves the lemma. QED.

## Sharpness in the abstract setting

Take a path `a,c0,c1,c2` with `a->c0` and the cycle
`c0->c1->c2->c0`. A new source `v` with `v->c1` first reaches `c1`
through an off-path parent, and first reaches `c0` through parent `c2`
rather than the observed parent `a`. Both first-arrival words are legal
off-spine certificates. Thus the factor2 cannot be reduced for arbitrary
finite injective displayed segments when their future cycle status is
unrestricted. This is an abstract example, not an assertion that a
nontrivial Syracuse cycle exists.

## Consequence for structured catalogues

In `B_STRUCTURED_CORRIDORS_EN.md`, replace the infinite injective orbit by
an arbitrary finite injective observed segment, and require every chosen
structured arrival to be a first arrival. Then every chosen word is
injective through its endpoint. The repeated-piece zero residual is
therefore still impossible, and the source-band word-count and exact
binary-cylinder arguments remain unchanged.

The shallow part is bounded by the finite form of the same discounted
occupation proof. The deep sparse-source estimate is now paid at most
twice per source. Consequently the uniform finite relative-mass bound is

`sum_j sum_w Gamma_w <= [19844+2*H_(D,s)]*b*exp(27)`.

All guards in this finite version concern displayed finite paths. No
decision that a target is globally nonperiodic is needed. When the
observed orbit is infinite and injective, the sharper source multiplicity1
and constant `19844+H_(D,s)` of the original theorem apply.

## Checked declaration boundary

The complete deterministic statement, including the first-arrival and
different-last-parent hypotheses, is checked in the standalone file
`verification/B_FirstArrivalMultiplicity.lean`. Its main declaration is
`PostV7.FirstArrivalMultiplicity.card_off_first_arrivals_le_two`.
The reversed-time and no-three helper roots use only `propext` and
`Quot.sound`; the finite cardinality root additionally uses
`Classical.choice`. The log and hash-bound receipt record a successful
single-file check on pinned Lean4.29.1 with reused Mathlib artifacts.
This is not an independent current-checker replay, main-library
integration, or formalization of the structured-word/mass applications.
