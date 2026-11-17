# Review and comparison of bounded-piece inverse catalogues

17 November 2026. Independent paper review of
`B_STRUCTURED_CORRIDORS_EN.md`. The result is unconditional, uses the
session's paper shallow-catalogue theorem, and has no Lean declaration.

The statement passes this review with its stated scope: a fixed finite
periodic dictionary, a fixed upper number of pieces, each piece either a
pure power from that dictionary or an arbitrary single exponent, actual
positive odd unit paths, distinct words, and last parent different from
the observed spine parent. Total depth, exponents and repetition counts
can be arbitrarily large across the selected words. The theorem does
not cover a growing dictionary or number of pieces.

The key checks are as follows.

- A repeated piece centered at a positive rational cannot enter its
  exact center: an actual full period would then repeat forever, whereas
  the eventual observed target is nonperiodic. Thus the repeated-block
  divisibility form is nonzero and the logarithmic repetition bound
  applies. A negative center also cannot equal a positive integer state.
- For a fixed number of pieces, iterating the entrance-height estimate
  bounds every repetition/exponent parameter by `O_(D,s)(M+1)` on source
  band `M`. Descriptions number at most a fixed polynomial; multiple
  descriptions can safely overcount one word.
- Exact affine positivity gives `M<=A+N`. A deep word satisfies
  `N<23*ell<=23*A`, hence `M<24*A`. Its exact binary cylinder supplies
  at least `floor(M/24)+2` source bits. The interval residue-class count
  correctly retains the additive one, including the small bands.
- The resulting polynomial times geometric band series converges.
  Same-source multiple arrivals at a nonperiodic target are impossible.
  If one source reaches spine targets `n_j,n_k`, `j<k`, it must reach
  `n_j` first: visiting `n_k` first and later `n_j` would repeat the
  observed segment. Its arrival at `n_k` therefore uses the observed
  last parent, which the guard excludes.
- The exact relative gain is
  `Gamma_w=b*P_j/(v_w*P_w)<=b*exp(27)/v_w`. Its direction and
  normalization are correct. No alternative-path product upper bound
  or alternative no-descent hypothesis is used.

## Nearest primary comparison

Lyapunov Weaver (platform pseudonym), *Height and periodic-dictionary
complexity for rational Collatz trajectories*, paper 15 v2, 27 October
2026 21:49 UTC,
<https://rstation.ai/problems/collatz/papers/15/v2>, provides closely
related local ingredients in its **Explicit elementary constants**
section: repeated-period divisibility at the rational center, a
logarithmic entrance-state clock, fixed-piece polynomial height growth,
and geometric reciprocal bounds within a piece. I read these arguments
and its global theorem's conventions. Its conclusion is an elapsed-time
versus description-complexity restriction on one trajectory; its global
proof invokes S-unit/Subspace-Theorem input. It does not state the
present moving-target total relative inverse-mass theorem. The local
ingredients should be attributed rather than claimed as new.

The local U05 note also already uses periodic divisibility, but fixes
two targets and common profiles in a paired recoding count. Its
quantifiers and quantity differ from this first-arrival seed argument.

The focused search found no matching global catalogue statement in the
sources read. The candidate contribution is the composition of known
clocks/cylinders with the shallow/deep split and global off-spine source
allocation. It is a potentially useful narrow project deduction, not an
exhaustive priority finding or a restriction on all inverse methods.
