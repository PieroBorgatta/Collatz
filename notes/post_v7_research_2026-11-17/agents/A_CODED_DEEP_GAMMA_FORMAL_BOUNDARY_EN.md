# Complete finite deep coded Gamma bound

17 November 2026. Checked source:
`../verification/A_CodedDeepGammaBudget.lean`.

The final theorem assumes one actual positive odd observed orbit through
its first arrival at its final endpoint. The guard is

`forall i<J, S^i(b) != S^J(b)`.

It includes time zero. No general absence of positive cycles is assumed.
The existing deterministic first-arrival theorem makes this full segment
injective. Two helper roots prove that every earlier observed endpoint is
itself reached for the first time and that an actual alternative endpoint
has a unique observed index in the window.

A finite catalogue is a set of distinct `(word,source)` pairs, with a
selector assigning each pair an observed index at most J. Each nonempty
positive-exponent word must actually match its positive source and end at
that selected observed state. The sources may repeat across different
words. No alternative first-arrival, different-last-parent, unit-source,
or inverse-path prefix-free hypothesis is required.

Let `Omega(w)=3^length(w)/2^sum(w)` and
`Omega_j=3^j/2^exponentSum(b,j)`. The source defines
`Gamma(w,j)=Omega(w)/Omega_j`. It proves, rather than assuming,

`Gamma(w,j)<=b*exp(27)/source`.

Actual affine positivity gives `Omega(w)*source<=target`. The existing
actual first-arrival reciprocal estimate `<81`, composed with the checked
word-inflation theorem, gives `target<=b*exp(27)*Omega_j`. Both the
reciprocal budget and the observed inflation bound are discharged inside
the new source, using the actual observed first-arrival guard.

The full binary code is one function on all catalogue words, injective on
the word projection. Its actual finite binary image satisfies Mathlib
unique decodability. With fixed integers `d,c>=0`, every pair must satisfy

`floor(log2(target)) < d*length(word)`,

`(d+1)*max(length(code(word))-c,0) <= floor(log2(source))`.

The final checked conclusion is

`sum Gamma <= ((d+5)/2)*2^c*b*exp(27)`.

Thus the deep constant is 9 when d=13,c=0 and 14 when d=23,c=0. The
complete actual coded-cylinder theorem is imported through the accepted
hashed overlay. Source precision, the arithmetic-progression remainder,
finite tail summation, actual binary Kraft, the Gamma reciprocal bound,
and catalogue summation are all checked components of this deep theorem.
No desired scalar Kraft, AP, harmonic, inflation, or Gamma inequality is a
premise of the final root.

All five audited roots passed Lean 4.29.1 with only `propext`,
`Classical.choice`, and `Quot.sound`. The source/log/olean, overlay imports,
runner, and direct canonical dependency hashes are bound by
`A_CodedDeepGammaBudget_receipt.json`. Pinned cached canonical and Mathlib
imports were reused; this is neither a cold aggregate build nor an
independent current-checker replay.

The remaining paper bridges are the shallow catalogue mass estimate and
its addition to the deep bound, choosing codewords from the explicit
unconditional gamma encoder or a fixed prefix machine, and proving its
prefix parsing/unique-decodability property. Mathlib's unique-decodability
premise excludes an empty binary string. The explicit gamma encoder has
nonempty headers, so it satisfies that restriction; the paper's possible
singleton-empty prefix code is outside this formal statement.

This is an upper mass obstruction. It constructs no new actual inverse
arrival, lower mass allocation, or divergent orbit, and it does not solve
the Collatz conjecture.
