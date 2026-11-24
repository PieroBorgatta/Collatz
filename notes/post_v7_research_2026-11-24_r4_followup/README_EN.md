# Rich Collatz pairs after the first-label cut

24 November 2026. This is a local continuation of the
[first R4 session](../post_v7_research_2026-11-24_r4/README_EN.md).
It uses the positive shortcut map and the same statistic \(R_4(X)\).
The pairs are ordered, the starts lie in \((X/2,X]\), and both
first-meeting clocks are at most \(L=\lceil\log_2X\rceil^2\).
An exit is admissible if its future is strictly above \(4X\) at
some time, with all reentries allowed. The low odd test uses
\(3u+1\le X\) and ends before the departure from the first meeting.
The first label below a wall is a separate, physical height test.

## Lower bounds and the two comparison walls

The earlier [local level-20 certificate](../post_v7_research_2026-11-24_r4/KL_LEVEL18_EN.md)
gives the reference exponent \(\xi=1.828033181604\ldots\)
used in several deletions below and the auxiliary wall \(Y=X^{0.173}\).
The [new level-20 certificate](LOCAL_KL_EN.md), replayed with two
integer implementations, improves the local conditional exponent
to \(\xi_{\rm loc}=1.829611541514\ldots\).
An unbounded positive orbit supplies this power in one admissible
exit, with all selected pairs first meeting at one fixed vertex
with that unbounded future.

The [clocked Krasikov transfer](CLOCKED_KL_EN.md) gives
\(\Omega((X/a)^\gamma)\) upper-half leaves in
\(O(1+\log X)\) shortcut steps from feasible positive rows
at exponent \(\gamma\), uniformly for nonperiodic class-two roots
\(a\le X/2\). It uses a uniform probability contraction
in each consecutive pair of arms. Applying it to the
reported external level-25 rows gives the conditional exponent
\(2\log_2(1915297/10^6)=1.8751363\ldots\).
For comparison with upper bounds this permits
\(\xi'=1.8751\) and \(Y=X^{1/8}\). The earlier
[quadratic limit](../post_v7_research_2026-11-24_r4/EXTERNAL_LIMIT_EN.md)
uses separate external analytic theorems.

## Uniform deletions and high-meeting support

- The [parity and odd-record codebooks](PAIR_CODEBOOK_EN.md)
  remove \(o(X^\xi)\) pairs with a sufficiently short description
  of either arm, including asynchronous arrival clocks and
  meetings at any height. The description can use parity
  disagreements, their runs, edit operations, or odd records.
- The [second height cut](DEEP_ODDS_EN.md) shows that every
  remaining label suffix on both arms can be required to have
  a growing number of odd departures below \(X^{0.1725}\)
  at the local comparison, or below \(X^{0.12495}\) at the
  external comparison. Both statements are weighted deletions
  of negligible order over all exits.
- The [joint clock bound](CLOCK_BUDGET_EN.md) removes high
  meetings if the two dips and first rebounds together cost
  at most \(5.353\log_2 X\) ticks at the local wall.
  The corresponding figure is \(5.605\log_2 X\) at the smaller
  wall. It also gives separate exclusions for one short arm.
- A [last-crossing graph](PORT_WEIGHTS_EN.md) confines the
  surviving high meetings after the second height cut to
  \(O(LX^{0.164})\) locations at the local comparison
  or \(O(LX^{0.119})\) at the smaller wall, over all exits.
  Its weighted form shows that a large count in any one exit
  requires two compatible, heavily loaded, incomparable
  crossings at every intermediate wall. The support argument
  also applies at meeting heights below a fixed fraction
  of the cap, down to the corresponding power cutoffs.
- The [premeeting minima](PREMEETING_MINIMA_EN.md) strengthen
  this support bound to \(O(LX^{0.1558})\) at the local
  comparison or \(O(LX^{0.11305})\) at the external comparison,
  after a further weighted deletion. Each remaining pair has two
  odd unit minima whose suffixes stay above their respective
  minima. If those minima are \(a,b\), the retained asymmetric
  constraint is \(\max(a,b)\min(a,b)^{1-\delta}\le
  X^{2-\xi+\epsilon}\) for any prescribed fixed \(\epsilon>0\),
  using the selected comparison exponent. With the new local
  rows, the support bound improves to \(O(LX^{0.15428})\)
  for \(m\ge X^{0.258}\).
- The [two-wall reduction](ADAPTIVE_CUT_EN.md) selects
  different height cuts from the two incoming populations.
  It takes multiplicity into account by bounding the meeting
  support in each population range. It gives an asymmetric
  sufficient target involving \(\max(a,b)\min(a,b)^{1-\delta}\),
  and a version that only needs to exclude two large label sets
  meeting at the same high vertex.
- Exact [cap intervals](CAP_INTERVALS_EN.md) keep the two
  first-meeting clocks fixed across a dyadic cap range.
  They give a power bound on the mass near \(m=X/4\) at a
  density-one set of caps. Uniform control of individual
  caps needs a different estimate.

## Arithmetic and finite tests

[Coalescence bounds](COALESCENCE_EN.md) treat bounded numbers of
alignment edits and bounded runs of disagreeing parities. The
elementary arguments use the binary divisibility of a common run
and the change of the product of the two states on opposite
parities. The stronger fixed-edit exponents use the external
\(p\)-adic Subspace Theorem.

The [arithmetic counterexamples](COUNTEREXAMPLES_EN.md) give
all-scale families at wider power walls that retain many parity
disagreements and odd records, a deep dip, and the strict future
gate. The explicit CRT and repeated-block obstructions explain
why those constructions cannot simply be moved to the narrow
walls.

[Independent finite audits](NUMERICS_EN.md) compare full inverse
trees and forward physical paths, sweep real caps up to a strict
future-peak boundary, and test the weight carried by a few labels
or crossings. The selected trees and finite screens have their
own scope. They supply neither a uniform upper bound nor a
counterexample at \(X^{0.173}\) or \(X^{1/8}\). The independently
reviewed [finite peak envelope](../../work/post_v7_research_2026-11-24_r4/LOW_LABEL_PEAK_SEARCH_EN.md)
through label \(2^{34}\) excludes even one such first label in
an admissible exit for real caps through \(2^{196}\) and
\(2^{272}\), respectively.

## Verification and the open step

The checked Lean declarations cover parity-word injectivity and
the finite Hamming count, the odd-floor correction and block
fiber, the common higher exit and unique first-meeting clocks,
decay of the capped inverse flow, and the parity-moment
overcover of meetings. The asymptotic deletions,
the support and weight estimates, and the row transfer remain
paper deductions. The fixed-edit bounds using the Subspace
Theorem, the external rows, and the external density consequences
retain the provenance of their inputs.

From the project root, replay the Lean modules and exact clock
constants with the following commands.

~~~sh
verification=notes/post_v7_research_2026-11-24_r4_followup/verification
sh "$verification/check_lean.sh"
python3 -OB "$verification/check_clock_constants.py"
python3 -OB "$verification/check_coalescence.py"
python3 -OB "$verification/mixed_shadow_replay.py"
python3 -OB "$verification/synchronized_label_replay.py"
python3 -OB "$verification/check_numerics.py"
python3 -OB "$verification/check_minima_receipts.py"
~~~

The first open uniform estimate is the simultaneous load of two
compatible crossings in one exit with a high first meeting,
or the coalescence height of the two floor-preserving suffixes
from the actual minima. A bound at just one intermediate wall
per exit would suffice for the crossing approach. At a fixed small meeting the
convergent target 5 already admits large incoming weights, so a
bound for the entire statistic must use the future overshoot
or otherwise control the corresponding low-meeting concentration.

[Session record](SESSION_LOG_EN.md)
