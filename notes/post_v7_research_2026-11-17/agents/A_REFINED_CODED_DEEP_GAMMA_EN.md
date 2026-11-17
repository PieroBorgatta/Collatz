# Retaining one numerator bit per odd step

17 November 2026. Standalone extension `A_RefinedCodedDeepGamma.lean`;
the ten earlier accepted sources and receipts are unchanged.

For an actual positive-source word of length ell and total A ending at n,
let M=floor(log2(v)). If d is a positive integer and
`floor(log2(n))<d*ell`, then n<2^(d*ell). The exact affine identity gives

`2^(M+ell)<=2^ell*v<=3^ell*v<=2^A*n<2^(A+d*ell)`.

Consequently `M+ell<A+d*ell`. Since ell<=A and d>=1,

`M<A+(d-1)*ell<=d*A`.

The exact source cylinder therefore has the stronger usable precision

`floor(M/d)+2<=A+1`.

The earlier p=d+1 statement remains valid. This extension uses p=d in
the already checked finite AP-envelope/tail and binary Kraft machinery.
For full binary codes with injective uniquely-decodable image, paid cap

`d*max(length(code(w))-c,0)<=floor(log2(v))`,

the actual coded-incidence harmonic bound is

`sum 1/v <= (d/2+2)*2^c`.

Composing the unchanged checked Gamma helper and the full observed first-
arrival guard (including time zero) gives

`sum Gamma <= (d/2+2)*2^c*b*exp(27)`.

All actual word/source/target, positivity and observed-index conditions are
retained from the earlier deep theorem. There is no assumed scalar AP,
Kraft, harmonic or Gamma bound. Alternative first arrival, different last
parent and source injectivity are still unnecessary. Code parsing and
shallow addition remain separate paper bridges.

All three audit roots passed the pinned Lean 4.29.1 compiler with only
`propext`, `Classical.choice`, and `Quot.sound`. The exact source/log/olean
and imported accepted source hashes are bound by
`A_RefinedCodedDeepGamma_receipt.json`. No old source, receipt or cached
import was altered. Cached canonical/Mathlib imports were reused; this is
not a cold rebuild or independent kernel replay.
