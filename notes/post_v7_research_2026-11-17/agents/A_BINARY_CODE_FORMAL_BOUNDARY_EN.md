# Finite binary-code harmonic budget: formal boundary

17 November 2026. Companion to `B_CODE_LENGTH_MASS_BARRIER_EN.md` and
`A_PREFIX_FREE_TEMPLATE_ENCODING_EN.md`. The standalone source is
`../verification/A_BinaryCodeHarmonicBudget.lean`.

The checked interface is finite throughout. Put

`dyadic(n)=2^(-n)` and `E_p(M)=2^(-floor(M/p)-2)+2^(-M)`.

For every positive integer `p`, nonnegative integer `h`, and finite band set
`T` with `M>=p*h` for all `M in T`, the source proves

`sum_(M in T) E_p(M) <= (p/2+2)*2^(-h)`.

The proof groups the first term into full blocks of `p` and bounds both
ordinary geometric sums before any infinite summation. It retains the
`2^(-M)` arithmetic-progression remainder. For arbitrary finite `T`, its
maximum supplies a finite enclosing interval; no common band cutoff is a
premise.

For a finite set `S` of actual binary lists, the source invokes Mathlib's
`InformationTheory.kraft_mcmillan_inequality`, rather than assuming a scalar
Kraft bound. With uniquely decodable `S`, any integer overhead `c>=0`, and
finite word-dependent band sets satisfying

`p*max(length(code)-c,0) <= M`,

it proves

`sum_(code in S) sum_(M in bands(code)) E_p(M) <= (p/2+2)*2^c`.

Every chosen code is one complete binary list. The code can have any length;
there is no maximum-length premise and no free source-band, target, or index
argument in the codebook. Mathlib's uniquely-decodable predicate excludes the
empty binary string. This is sufficient for the explicit global encoder,
whose gamma-coded headers are nonempty. The paper Kraft theorem also permits
the trivial prefix code consisting only of the empty string; that special
case is not needed for this interface.

The following bridges are deliberately outside this source: the explicit
gamma encoder and its prefix parsing proof; the standard implication from
nonempty prefix-free codes to unique decodability; the mapping from full
exponent words to chosen binary strings; exact Collatz source cylinders; the
incidence uniqueness from an injective observed path; the inequality
`Gamma<=b*P0/source`; and the shallow occupation estimate. B's separate
`B_ExactCylinderBand.lean` discharges the actual exact-cylinder to
reciprocal-envelope bridge. The checked `A_ActualCodedCylinderBudget.lean`
composes those components, and `A_CodedDeepGammaBudget.lean` checks the full
deep moving-target Gamma bound. The shallow addition and the encoder's
prefix parsing remain paper; see their separate final boundary notes.

All three audited roots passed the pinned Lean 4.29.1 compiler with only
`propext`, `Classical.choice`, and `Quot.sound`. Source/log/overlay hashes and
the exact command are bound in `A_BinaryCodeHarmonicBudget_receipt.json`.
No claim of a current independent kernel or cold build is made.
