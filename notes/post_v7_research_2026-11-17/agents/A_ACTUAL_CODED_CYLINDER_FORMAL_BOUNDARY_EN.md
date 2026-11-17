# Actual coded-cylinder harmonic core

17 November 2026. Standalone source:
`../verification/A_ActualCodedCylinderBudget.lean`.

This checked composition closes the semantic gap between the actual
source-cylinder calculation and the finite binary-code calculation. Its finite-catalogue
root concerns a finite set `C` of distinct pairs `(w,v)`, where `w` is a
nonempty list of positive Syracuse exponents and `v>0` is an actual source
matching that word. It assumes:

- a full binary code `code(w)` that is injective on the words occurring in C;
- actual Mathlib unique decodability of the finite image of those binary codes;
- a fixed positive integer p and a fixed nonnegative integer overhead c;
- for each pair, `floor(log2(v))/p+2 <= sum(w)+1`, where the division is integer;
- for each pair, `p*max(length(code(w))-c,0) <= floor(log2(v))`.

The checked conclusion is

`sum_((w,v) in C) 1/v <= (p/2+2)*2^c`.

Sources may repeat across different words. The finite set excludes repeated
identical pairs. No first-arrival, nonperiodicity, different-parent, observed
path, unit-source restriction, or inverse-path prefix-free premise occurs. The code consists of actual
binary lists and is one function for the whole finite catalogue, rather
than a separately reset code assignment at each target or source band. There is no assumed scalar Kraft sum or assumed per-word
harmonic bound in the final root.

The proof first treats one actual word and partitions its finite source set
by `Nat.log 2`. The actual-cylinder theorem in `B_ExactCylinderBand.lean`
(see `B_EXACT_CYLINDER_BAND_FORMAL_BOUNDARY_EN.md`) bounds each source-band
reciprocal sum by

`2^(-floor(M/p)-2)+2^(-M)`.

The positive-source guard supplies the exact dyadic lower endpoint; the
upper endpoint follows from the natural logarithm theorem. A member of each
occupied band supplies the required source-precision inequality. The finite
tail theorem from `A_BinaryCodeHarmonicBudget.lean` then pays the complete
source set, including its arithmetic-progression remainder. Finally the
actual binary code image and code injectivity let Mathlib's Kraft theorem
pay the word sum. A literal finite pair-catalogue wrapper proves the finite
sum reindexing, rather than assuming an incidence-count identity.

A fourth, final root derives the source-precision premise from actual
endpoint deepness

`floor(log2(evalSyracuseWord(w,v))) < d*length(w)`.

It sets `p=d+1` and proves the full deep coded-cylinder harmonic conclusion.
Thus source precision is not an assumed desired scalar bound in that root.

The source has four audit roots: the one-word reciprocal estimate, the
finite-family word/source estimate, the literal pair-catalogue estimate,
and the actual-deepness pair-catalogue estimate.
The two imported session modules are built in a work overlay; their source,
log and olean hashes are recorded before this composition is accepted.
`A_compile_code_overlay.py`, run through `lake env`, adds only that overlay
to the project's normal Lean search path.

This source itself does not assert a Gamma bound. The later checked module
`A_CodedDeepGammaBudget.lean` derives `Gamma<=b*exp(27)/v`, observed-index
uniqueness, and the full deep Gamma sum from actual first arrival and the
present coded-cylinder core; see `A_CODED_DEEP_GAMMA_FORMAL_BOUNDARY_EN.md`.
Choosing words/codes from the explicit global encoder or another machine,
prefix-free parsing to unique decodability, and the shallow catalogue
addition remain paper. No Collatz convergence claim follows.

All four roots passed the pinned Lean 4.29.1 compiler on the first
composition check. Their transitive axiom reports contain only `propext`,
`Classical.choice`, and `Quot.sound`. The receipt
`A_ActualCodedCylinderBudget_receipt.json` binds this source/log and both
accepted source/log/olean dependencies. No cold-build or independent current
checker claim is made.

For a local replay, create `work/post_v7_research_2026-11-17/code_overlay`
under the repository. From `lean/`, compile A and B separately with
`lake env lean --memory=4096 --threads=1`, setting
`--root=../notes/post_v7_research_2026-11-17/verification` and writing each
`-o` file to the overlay with its basename. Then run
`lake env python3 ../notes/post_v7_research_2026-11-17/verification/A_compile_code_overlay.py`
with the same root, output and input arguments for
`A_ActualCodedCylinderBudget.lean`. This uses the project's pinned
Mathlib/Collatz imports; it does not add session files to the canonical
library or silently change the package configuration.
