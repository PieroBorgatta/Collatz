# Different cuts for the two incoming populations

This paper reduction uses both the support bound and the pair
weights. It yields a sufficient asymmetric merger-height estimate.
It still requires an upper bound on actual short mergers of small
positive labels.

Fix \(0<\eta<1/4\), a cap \(X\), and an admissible exit \(w\).
For a first meeting \(m\ge\eta X\), let \(A_m,B_m\) be the numbers
of band seeds on its two incoming sides that reach it under cap
in at most \(L=\lceil\log_2 X\rceil^2\) ticks. The two sides exist
when the pair statistic is positive, since both rich branches
are nonempty and the first meeting forbids a shared predecessor.
We allow all such clocked seeds in the counts \(A_m,B_m\).
The ordered rich count at \(m\) is at most \(2A_mB_m\).
Every seed is counted for at most \(L+1\) vertices, so
\[
\sum_m (A_m+B_m)\le X(L+1).
\]

## The heavier side gives a smaller crossing wall

At any prescribed endpoint \(m\), the number of eligible band
seeds with every departure at or above \(Z\) is
\[
O\bigl((L+1)+X(L+1)^2/Z\bigr),\qquad Z\ge L.
\]
For a fixed clock, all their homogeneous start values lie
between \(X/2\) and \(e^{1/3}X\), because their affine
correction is at most \(\exp(L/(3Z))\).
Only \(O(1)\) odd counts give a homogeneous start value
in this interval. For each count the difference between
the actual and homogeneous source is \(O(XL/Z)\).
This is the one-endpoint version of the earlier
[no-deep-dip count](../post_v7_research_2026-11-24_r4/PROOFS_EN.md#high-meetings-and-bounds-on-their-pair-weights).

Bin the \(m\)'s by dyadic size on both sides and order the
sides for this argument. In a bin let the larger population
belong to \([U,2U)\) and the smaller to \([V,2V)\), \(U\ge V\).
Take
\[
Z_U=C X(L+1)^2/U,\qquad Z_V=C X(L+1)^2/V
\]
for a fixed sufficiently large absolute \(C\).
When \(U,V\gg L\), the preceding count ensures a branch
with a premeeting departure below \(Z_U\) on the larger
side and a branch with a premeeting departure below
\(Z_V\) on the smaller. In fact a positive proportion
of each side has the indicated dip.
When \(L\ll Z_U\le X^\kappa\), \(\kappa<1/\log_2 3\),
the [sparse crossing bound](PORT_WEIGHTS_EN.md#sparse-last-crossings-and-high-meeting-locations)
therefore confines this bin to \(O((L+1)Z_U^\delta)\)
possible meetings, with
\(\delta=H_2(1/\log_2 3)=0.9499555271\ldots\).
In particular its rich mass is at most
\[
O((L+1) UV Z_U^\delta).
\]
Here the smaller of the two walls controls support, while
both populations enter the weight.

## A necessary condition for heavy high meetings

Suppose the high rich count in one exit is \(\ge cX^\xi\),
where \(2-1/\log_2 3<\xi<2\) and \(c>0\) is fixed.
There is a bin with \(\gg_c X^\xi/(1+\log X)^2\) pairs.
The total population inequality bounds its mass by
\(O(VX(L+1))\), so \(V\gg_c X^{\xi-1}/(L+1)^2\).
In particular \(V\gg L\), \(Z_U,Z_V\ll
X^{2-\xi}(L+1)^4\), and the sparse crossing bound applies.
Its bound on that bin's mass gives
\[
Z_V\, Z_U^{\,1-\delta}
\ll_c X^{\,2-\xi}(L+1)^6 .
\]
One may take \(a,b\) as the first vertices below their
respective walls on the two selected branches. They are
positive incomparable labels strictly before the meeting,
and both label-to-meeting clocks are at most \(L\).
Their merger cap is at most \(X\) and their shared future
exceeds \(4X\). Since
\(\max(a,b)\le Z_V\) and \(\min(a,b)\le Z_U\), they satisfy
\[
\max(a,b)\min(a,b)^{\,1-\delta}
\ll_c X^{\,2-\xi}(L+1)^6.
\]
The construction uses the two projections of the pair
population. The chosen witness pair only needs the merger
and the gate. The sum of its two low counts is unrestricted.

Thus a uniform pointwise upper bound
\[
 m\ll_\eta
\bigl(\max(a,b)\min(a,b)^{1-\delta}\bigr)^r
\]
for the indicated short gated mergers, with \(r<(2-\xi)^{-1}\),
would give a uniform power saving below \(X^\xi\) for
high-meeting mass in every exit. The strict margin allows
the same argument at a slightly smaller comparison exponent.
When the two labels have comparable height \(Y\), the
allowed height exponent in \(Y\) is now any fixed value
strictly below \((2-\delta)/(2-\xi)\), about \(6.106\)
at the local level-20 comparison and \(8.407\) at the
external comparison \(1.8751\). For very unequal labels
the weighted expression retains the need to control the
larger label. A bound proved only for comparable labels
would still leave the unequal ones.

## Many small labels on each side of the same meeting

The argument yields a set-valued alternative to a bound on
every short label pair. In the heavy bin above take
\(\Lambda=X^\epsilon\), with fixed \(0<\epsilon<\xi-1\),
and enlarge the two walls to \(\Lambda Z_U,\Lambda Z_V\).
All the selected dipping seeds now have first labels at
the enlarged walls strictly before \(m\), for all large \(X\).
The first-label ceiling \(O((L+1)^2X/(\Lambda Z_U))\)
is \(O(U/\Lambda)\), with the analogous bound
\(O(V/\Lambda)\) on the other side. Each side therefore
has \(\gg\Lambda\) distinct actual first labels below its
enlarged wall, all clocked to the same \(m\). Every pair
across the two sets is incomparable and has first meeting
\(m\), with the shared gate unchanged. Every such label
pair satisfies
\[
\max(a,b)\min(a,b)^{\,1-\delta}
\ll_c X^{\,2-\xi+(2-\delta)\epsilon}(L+1)^6 .
\]
This condition comes from a heavy high bin and leaves the
low-count sums of lifted label pairs unrestricted.
To bound weighted high mass it would suffice to exclude
two such label cohorts at one high meeting, leaving
isolated exceptional label pairs possible.

## A weighted converse with external first-landing inputs

For an admissible exit \(w\), consider any finite set of
distinct meetings \(m\) and select one pair of incomparable
unit labels \(a_m,b_m\) in that exit for each meeting.
Suppose for a fixed \(\kappa<1-\log_2(4/3)/4\) that
\(a_m,b_m\le X^\kappa\), and that the physical clocks from
the labels to \(m\) are at most \(L-C\ln X\) for a sufficiently
large absolute constant \(C\). The
[linear capped first-landing bound](../post_v7_research_2026-11-24_r4/LABEL_CONSTANT_CUT_EN.md)
applies separately at walls \(a_m+1\) and \(b_m+1\).
It gives \(\gg X/a_m\) and \(\gg X/b_m\) band starts on the
two sides, each using \(O(\ln X)\) ticks before its label.
Each already has more than \(h/4\) low odd departures by
then, by the strict restriction on \(\kappa\).
The clock allowance and incomparability give rich pairs
whose first meeting is \(m\). The pairs for different \(m\)
are disjoint even if a seed is reused. Summing gives
\[
R_4(X;w)\gg X^2\sum_m \frac{1}{a_m b_m}.
\]
The same bound holds for the high part if all selected
meetings are high. The constants are uniform in the labels
and exit. The underlying first-landing estimate uses the
external mixing inputs stated in its source note.

A single deep pair with \(a_m b_m\ll X^{2-\xi}\) and these
clock and unit conditions therefore forces at least a
constant times \(X^\xi\) high rich pairs. The remaining gap
between the two bounds includes the extra factor in the
smaller label, arbitrary surviving merger clocks, and
the absence of a uniform upper estimate on such cohorts.

Weaver's growing-block synchronization bounds apply to
nearby Haar starts and, in a separate theorem, to selectors
and weights determined by short source prefixes. Here the
two cohorts can lie in separated bands, and their membership
uses complete physical paths to the meeting or exit. An
additional transfer would be needed to use the synchronization
estimate for these weighted populations. [Weaver, Paper 124, Theorems 1 and 7](https://rstation.ai/problems/collatz/papers/124)
