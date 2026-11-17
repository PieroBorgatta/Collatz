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

## Growing piece budgets

The later `A_VARIABLE_TEMPLATE_BUDGET_EN.md` extension also passes this
review for its infinite injective-spine statement. With shallow cutoff
`d*len(w)<=floor(log2(target))`, a source band `M` and at most `s` pieces
give a refined description count with logarithm
`<=(1/2)*s*(s-1)+s*log2(M+1)+O_D(s+log(s))`. The parameter budget
at piece position `i`, counted from zero, is at most
`2^i*(M+1+c_D)`; multiplying the sequential bounds saves half the
quadratic term compared with using the final budget at every position.
Hence
`s<=kappa*sqrt(M)` still has a convergent deep-source reciprocal sum
whenever `kappa^2/2<1/(d+1)`. The exact cylinder estimate and its additive
one are both paid by this strict inequality. The finite exceptional
source range is harmless by global source uniqueness.

The `/23`, `kappa=1/4` case and the attributed `/14`, `kappa=1/3` case
are valid paper corollaries. This growth-budget conclusion is distinct
from Weaver's elapsed-time complexity lower bound along one fixed
trajectory. No matching moving-target mass formulation was found in
the focused sources read. A regular language can have arbitrarily
many alternating pieces; the theorem therefore does not exclude all
finite-state architectures.

There is also an unused stronger route in the external paper. Weaver's
Theorem 9 states a fixed-piece endpoint log-height bound of order
`exp(K*(s+1)/log(s+2))*(log H(v)+B(D)+1)`. If that entire theorem and
its S-unit/Subspace proof are accepted, applying it to each prefix of an
arrival into a nonperiodic target gives description entropy
`O_D(s^2/log(s+2)+s*log(M+1))`. The same mass argument would then
handle every `s=o(sqrt(M*log(M)))`. I checked this implication from the
stated endpoint bound, but did not fully audit that external theorem.
It is not an input to the present elementary result. The current
square-root range therefore carries no optimality claim.

## Finite displayed-path version

I independently read `B_SOURCE_MULTIPLICITY_EN.md`. Its deterministic
lemma passes: first-arrival times of selected off-parent targets must
reverse their order along the displayed injective path. Three targets
then force a repeated state strictly before a first arrival, a
contradiction. Thus a physical source occurs at most twice. The given
abstract cycle-entry example attains two and makes no claim about an
actual nontrivial Syracuse cycle.

Requiring displayed arrival paths to be first arrivals therefore extends
the fixed-piece and growing-budget arguments to finite injective observed
segments, paying factor two only on the deep-source contribution. A
repeated periodic piece cannot sit exactly at its rational center on such
a first-arrival path. The finite-prefix conclusion requires no decision
about a target's global cycle status. The mass and word-count implication
remains a paper proof. B subsequently compiled the complete generic
deterministic multiplicity theorem in
`../verification/B_FirstArrivalMultiplicity.lean` under the project's
pinned Lean 4.29.1. I inspected its exact statement, log and receipt and
independently matched both recorded source/log hashes. Its selected
axiom reports contain only the three standard axioms. This is distinct
from a new C compilation, independent checker replay, or a formalized
catalogue application.


## Semantic periodic clock formalization reviewed

I read all241 lines of `A_PeriodicPieceClock.lean`, its note, nine-root
axiom log and receipt, and independently matched the source/log hashes.
The source hash is `89921bce784d40e12a3ee398224ce7043671958a8d57c022f048971f6fe44148`;
the log hash is `4c27363fbfb64df53256396c69448b459252dbd7589ef79dc11fcd0b73b43de0`.
The paper-to-signature interface passes this independent semantic read.
`PhantomWord` itself imposes only a nonempty list of positive exponents,
so the result includes contracting blocks. Actual exponent matching feeds
the existing affine API; the signed residual identity is derived, not
assumed. The final global-window root takes actual repetitions, window
fit, arrival, and exclusion of every earlier target occurrence including0.
Those guards imply nonreturn and hence nonzero residual. No global cycle
classification or atom/density premise is hidden in the statement.

All nine selected axiom closures in the successful pinned4.29.1 log contain
only `propext`, `Classical.choice`, `Quot.sound`. I did not recompile it or
perform an independent/current-kernel replay. This checks the local actual
periodic-piece clock through the natural-log exponent budget; description
counting, the source-band precision split and the final catalogue mass
application remain paper arguments. The mechanism is already in local U05
and Weaver15; the specific semantic formalization is the contribution here.
