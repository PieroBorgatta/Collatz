# Cap intervals and mergers near the upper meeting boundary

24 November 2026. Use the shortcut map and the rich pair statistic
from the [R4 note](../post_v7_research_2026-11-24_r4/README_EN.md).
The cap interval and density-one estimate near \(m=X/4\) are
paper deductions. [R4CapStability.lean](verification/R4CapStability.lean)
checks the shared higher exit, uniqueness of the first-exit root,
uniqueness of both first-meeting clocks, and the even-arm cap
obstruction used below.

## A first meeting fixed throughout a dyadic interval

Take \(N=2^j\) and \(N\le X\le2N\). If an ordered pair
qualifies at any such \(X\), both sources have the same
first exit at cap \(2N\). Indeed their two paths through
their meeting stay under \(X\), and their shared tail has
a later vertex greater than \(4X\ge 4N\). Both paths at
cap \(2N\) therefore continue through that meeting and
then leave via the same edge. This cap-\(2N\) tree supplies
one first meeting \(m\) and one pair of clocks \(d,e\) to
use for the entire interval. The argument needs no
uniqueness assertion about first meetings in a full orbit
that has already run around a cycle.

Fix two distinct positive starts in a common cap-\(2N\)
exit tree. Let \(m,d,e\) be the first meeting and clocks
there. Let \(H\) be the largest vertex on the two prefixes
through their meeting. Let \(P\) be the supremum of the
shared future values from \(m\), with \(P=\infty\) if that
future is unbounded. For \(X\in(N,2N)\) the clock bound
is \((j+1)^2\), and both low-count thresholds are constant
throughout the interval. The low odd counts are step
functions of the cap. Their jumps are at \(3u+1\), with
\(u\) an odd departure strictly before the meeting.

Let \(D_i\) be the \((\lfloor j/8\rfloor+1)\)-st smallest
jump on arm \(i\), and let \(D_{12}\) be the
\((\lfloor j/2\rfloor+1)\)-st smallest among both arms.
Use \(\infty\) if a jump is missing. With
\(D=\max(D_1,D_2,D_{12})\), the cap interval for this pair
is exactly
\[
(N,2N)\cap[\max(H,D),\,\min(2\min(a,b),P/4))
\]
when both clocks pass. At \(X=N\), use the smaller clock
\(j^2\). At \(X=2N\), the clock remains \((j+1)^2\)
and the two low-count floors use \(h=j+1\).
The physical prefix bound includes the upper
bound on both sources, and the strict endpoints express
the upper-half band and the gate. In particular, any
intermediate returns under \(X\) are allowed. The exit
root at cap \(X\) depends on the first crossing of that
cap by the shared tail. It can change within the interval
even when the pair stays qualified.

## A power bound at almost every cap near the boundary

Let \(R_{\rm edge}(X;D_0)\) be the largest, over one
admissible exit, number of ordered rich pairs with
\(0\le X-4m\le D_0\). For integer \(X\in[N,2N]\),
\[
\sum_{X=N}^{2N}R_{\rm edge}(X;D_0)
\le (2N)^2\bigl(\lfloor D_0\rfloor+1\bigr).
\]
One may replace the maximum by the sum over all exits.
Each pair is counted for at most that many caps, because
it has a unique \(m\) throughout the block and the cap
is in \([4m,4m+D_0]\). There are at most \((2N)^2\)
ordered pairs of source integers. For real caps replace
the sum by an integral and \(\lfloor D_0\rfloor+1\)
by \(D_0\).

For \(D_0=X^\theta\) with \(0\le\theta<\xi-1\), where
\(\xi=1.828033181604\ldots\), fix
\(1+\theta<\lambda<\xi\). In a dyadic interval the
number of integer caps with
\(R_{\rm edge}(X;X^\theta)\ge X^\lambda\) is
\(O(N^{2+\theta-\lambda})=o(N)\). Thus the desired
power saving holds at density one of integer caps in
this range of meeting heights. For exact equality
\(m=X/4\) there are at most \(O(N^{2-\lambda})\) caps
with count at least \(X^\lambda\). This result controls
frequency in the cap parameter. At a fixed fraction
below the boundary, the elementary interval length is
of order \(X\) and gives no such saving.

## Joint support across the whole dyadic block

The [sparse crossing bound](PORT_WEIGHTS_EN.md#sparse-last-crossings-and-high-meeting-locations)
improves the exceptional-set bound after a uniform deletion.
In the whole block \(N\le X\le2N\) take the single comparison
wall \(Z_N=(2N)^\zeta\), with
\(2-\xi<\zeta<1/\log_2 3\).
At each \(X\) delete the \(o(X^\xi)\) pairs with one arm avoiding
departures below \(Z_N\). By the high-arm estimate the error
is \(O(XL^2+X^2L^3/Z_N)\), uniformly in the block.

For surviving pairs with \(m\ge\eta X\), the departure \(p\)
at the last crossing of \(Z_N\) lies in a fixed interval and
stays above the wall for its first \(\lfloor\log_2 Z_N\rfloor\)
steps. This fact uses only \(m\ge\eta N\). It holds jointly
for every cap in the block. The parity bound therefore gives
one collection of \(O(Z_N^\delta)\) possible crossings for the
entire block, with \(\delta=H_2(1/\log_2 3)\).
Take the union of their first \(L(2N)+1\) vertices. It gives
a single set of \(O(L(2N)N^{\zeta\delta})\) possible high
meetings throughout the block, even when their exit root changes.

If the boundary range is \(0\le X-4m\le N^\theta\) with
\(0\le\theta<1\), its meetings automatically satisfy any fixed
\(\eta<1/4\) for large \(N\). Such a surviving pair is possible
only in one of the intervals \([4m,4m+N^\theta]\) for that
one collection of meeting values. Thus outside
\[
O\bigl(L(2N)N^{\zeta\delta}(1+N^\theta)\bigr)
\]
integer caps, every pair near the meeting boundary comes from
the uniform deletion. The statement also holds for real caps,
with \(N^\theta\) in place of \(1+N^\theta\) as a length bound.
In particular, if \(\theta<1-(2-\xi)\delta\), one may choose
\(\zeta\) so the omitted caps have density zero.
The threshold for \(\theta\) is about \(0.8366\) for the local
comparison \(\xi=1.828033181604\ldots\) and \(0.8813\) for the
external comparison \(\xi'=1.8751\).

At equality \(m=X/4\) the exceptional set has at most
\(O(L(2N)N^{\zeta\delta})\) caps per block. Its exceptional
caps still have no uniform weight upper bound.

The [premeeting-minimum deletion](PREMEETING_MINIMA_EN.md)
permits a smaller wall for **one** arm of every survivor.
Take the fixed wall \(Z_N=(2N)^{0.164}\) at the local
comparison, or \(Z_N=(2N)^{0.119}\) at the external one.
Any pair with a minimum below the wall on at least one
arm supplies a crossing to the same uniform support
overcover of the block. Using \(\delta<19/20\), the
exceptional cap counts are
\(O(L(2N)N^{0.1558}(1+N^\theta))\) and
\(O(L(2N)N^{0.11305}(1+N^\theta))\), respectively.
The corresponding density-one ranges are
\(\theta<0.8442\) and \(\theta<0.88695\).
This improvement uses deletion of a set of pairs of
uniformly smaller order at each cap, even though the
exceptional cap set then holds jointly for the block.

## A larger comparison cap for the cross-cap identity

In the two-low-arm reduction take both first labels
below \(Y<2m\). If their first meeting is \(m\), the
even incoming arm uses \(2m\). A two-child meeting
has \(m\equiv2\pmod3\), so \(2m\equiv1\pmod3\) and
its only inverse child is \(4m\). Since the label lies
below \(2m\), this arm contains \(4m\). In particular
the physical merger cap of the label pair is at least
\(4m\), even if other excursions on either prefix are
allowed.

For \(m\ge\eta X\), \(Y<\eta X\), one may therefore
use any comparison cap \(Y\le Z<4\eta X\) in the
weighted cross-cap identity. Both label paths could
have the same lower exit only if their merger fit under
\(Z\). At integer \(X\) and exact meeting height \(X/4\),
take \(Z=X-1\). The resulting upper bound uses only
the merger jump at the last cap vertex. Earlier prefix
peaks can also make pairs with lower \(m\) contribute to
this jump. [Cross-cap equivalence and weight identity](../post_v7_research_2026-11-24_r4/EXIT_WEIGHT_EN.md#a-cross-cap-mass-identity-for-high-meetings)
