# Weighted bounds from the two premeeting minima

Fix \(0<\eta<1/4\), a real cap \(X\), and
\(L=\lceil\log_2 X\rceil^2\). Consider admissible rich pairs
with first meeting \(m\ge\eta X\). On each arm take its
minimum over the path from the band seed through \(m\).
For the pairs that remain after the
[no-deep-dip deletion](../post_v7_research_2026-11-24_r4/PROOFS_EN.md#high-meetings-and-bounds-on-their-pair-weights),
both minima \(a,b\) lie below a wall \(Y=X^\tau\), with
\(\tau<1/\log_2 3\). In particular they occur strictly before
\(m\). Their suffixes to \(m\) each stay at or above their own
start. These two vertices are incomparable and their shared
future exceeds \(4X\).

A premeeting minimum is odd, since halving an even one
would reach a smaller value on the same path. If \(3\mid a\),
the band seed reaching \(a\) can only be a dyadic lift of \(a\).
Indeed the first odd departure enters a unit modulo three
and subsequent steps preserve that property. There is at
most one lift of each \(a\) in \((X/2,X]\). Hence pairs with
a nonunit minimum on either arm cost \(O(XY)\) across all
exits. This is negligible at both comparisons below, where
\(1+\tau<\xi\). The retained minima are odd units.

## An estimate for one pair of dyadic bands

Take \(a\in[A,2A)\), \(b\in[B,2B)\), with \(A,B\ge1\) and
\(A,B\le Y\). Write \(\sigma=\log_2 3\) and
\(\delta=H_2(1/\sigma)<19/20\), using the same entropy and
exact bound as in the
[sparse crossing count](PORT_WEIGHTS_EN.md#sparse-last-crossings-and-high-meeting-locations).

First count the possible minima in the \(A\)-band over all
high meetings. The first \(n=\lfloor\log_2 A\rfloor\) steps
from \(a\) are before \(m\), since even the shifted maximum
growth through that clock is \(O(A^\sigma)=o(X)\) uniformly
over this range. These states are at least \(a\). Thus the
affine identity gives \(1\le 3^j2^{-n}P\), where \(j\) is
their odd count and \(1\le P\le\exp(n/(3A))\). In particular
\(j\ge n/\sigma-O(1)\). Each parity word fixes one residue
modulo \(2^n\) and so at most two integers in the \(A\)-band.
The binomial tail gives \(O(A^\delta)\) possible minima.
This also holds for bounded \(A\), with a uniform constant.
Each such minimum supplies at most \(L+1\) vertices on its
forward path. Applying this to the smaller of the bands gives
\(O((L+1)\min(A,B)^\delta)\) possible meetings in the bin.

For fixed \(m\), there are \(O((L+1)^2)\) possible minima in
the \(A\)-band. If \(A<L\), the band cardinality suffices.
Otherwise fix the clock \(d\le L\) from \(a\) to \(m\). In
\(aP=2^d m/3^j\) we have \(P\le\exp(L/(3A))\).
The possible values of \(aP\) have ratio at most
\(2e^{1/3}<3\). At most one odd total \(j\) is possible.
At each such \(j\) the candidate integers \(a\) lie in an
interval of length \(O(L)\), since the homogeneous start
value is \(O(A)\). Sum over the clocks.

Each such minimum can receive at most \(O(X(L+1)^2/A)\)
band seeds. On the prefix from the seed to its minimum, all
departures are at least \(a\ge A\). For \(A\ge L\), use the
same affine calculation with prescribed endpoint \(a\) and
start in \((X/2,X]\). Each clock has at most one odd total
and an interval of length \(O(XL/A)\). For \(A<L\), the
trivial band bound already suffices. The two sides can be
counted independently for an upper estimate.

At fixed cap, a meeting vertex \(m\) can contribute to at
most one exit, the first exit prescribed by its forward
path. Consequently the ordered bin count over **all** exits
is
\[
 O\!\left(\frac{X^2(L+1)^9}
          {\max(A,B)\min(A,B)^{1-\delta}}\right).
\]
This combines the meeting count, the minimum counts per
meeting, and the seed counts per minimum on both sides.
The bins use the physical clocks and cap visits.

## Consequences at the two comparison exponents

There are \(O((1+\log X)^2)\) band pairs. For any fixed
\(\epsilon>0\), the high-pair population with
\[
 \max(a,b)\min(a,b)^{1-\delta}>X^{2-\xi+\epsilon}
\]
costs \(o(X^\xi)\), since replacing \(a,b\) by their band
endpoints changes the expression by at most a constant.
This conclusion is for every retained pair. The separate
[adaptive-cut reduction](ADAPTIVE_CUT_EN.md) supplies large
sets of first labels when the load in one exit is large.
For high meetings, a uniform bound of the form
\[
 m\ll_\eta
   \bigl(\max(a,b)\min(a,b)^{1-\delta}\bigr)^r,
 \qquad r<(2-\xi)^{-1},
\]
would suffice on the two capped, floor-preserving suffixes
from odd units. Choose \(\epsilon\) so that
\(r(2-\xi+\epsilon)<1\), and compare with \(m\ge\eta X\).

At the local level-20 exponent \(\xi=1.828033181604\ldots\),
delete pairs where both minima are at least \(X^{0.164}\).
Their cost is \(O(X^{1.8278}\operatorname{polylog}X)\) by
\(\delta<0.95\), using the bin bound and summing the bands.
Every remaining high meeting has one arm below this new wall.
Taking that arm's last crossing of \(X^{0.164}\) gives at
most \(O((L+1)X^{0.1558})\) high meeting locations, uniformly
over all exits. With the external comparison \(\xi'=1.8751\),
use \(X^{0.119}\), giving the cost
\(O(X^{1.87505}\operatorname{polylog}X)\) and at most
\(O((L+1)X^{0.11305})\) high locations. The prior unit and
deep-odd deletions can be imposed at the same time. The
smaller wall here requires a dip on at least one arm.
The [new local level-20 certificate](LOCAL_KL_EN.md) permits
comparison at \(\xi_{\rm loc}=1.829611541514\ldots\).
At this comparison the minimum wall \(X^{0.1624}\)
costs \(O(X^{1.82948}\operatorname{polylog}X)\).
Since \(0.1624\log_2 3<0.258\), the moving-floor proof below
then gives \(O((L+1)X^{0.15428})\) remaining locations
for \(m\ge X^{0.258}\).

## Meetings at a moving lower height

The argument extends to meetings \(m\ge M\) when
\(M\ge8\max(A,B)\). Put \(s=\log_2(3/2)\), take \(A\le B\),
and shorten the parity prefix from the smaller minimum to
\[
 n=\left\lfloor\min\left(\log_2 A,
        \frac{\log_2(M/(2A+1))}{s}-1\right)\right\rfloor.
\]
Its entire trajectory precedes the meeting by the shifted
growth bound, and all its states stay at least the minimum.
Each parity word now represents \(O(A/2^n)\) possible
minima. With \(D=\min\{A,(M/A)^{1/s}\}\), the same tail bound confines this
bin to \(O((L+1)A D^{\delta-1})\) meeting locations.
The ordered pair count becomes
\[
 O\!\left(\frac{X^2(L+1)^9}{B D^{1-\delta}}\right).
\]
For \(B\ge A\) its denominator is at least
\(A\min\{A,(M/A)^{1/s}\}^{1-\delta}\), increasing with \(A\).
On the first part its exponent in \(A\) is \(2-\delta\),
and on the other it is \(1-(1-\delta)/s>0\), since
\(s>1/2\) and \(\delta>1/2\).

At \(M=X^{0.260}\), the usual local deletion first places
both minima below \(X^{0.173}\), which is \(o(M)\).
If both minima are at least \(X^{0.164}\), evaluate the
increasing denominator at \(A=X^{0.164}/2\). There \(D=A\)
since \(0.260>\sigma\cdot0.164\). This gives the same negligible
bin cost as before. The one-arm last-crossing count at
\(X^{0.164}\) also has its full sparse exponent up to this
smaller meeting threshold. Thus the local support bound
\(O((L+1)X^{0.1558})\) holds for surviving \(m\ge X^{0.260}\).
At the external comparison use \(M=X^{0.189}\), initial wall
\(X^{1/8}\), and last-crossing wall \(X^{0.119}\). The same
argument gives support \(O((L+1)X^{0.11305})\).
[Shortened crossing prefixes](PORT_WEIGHTS_EN.md#meeting-heights-below-a-fixed-fraction-of-the-cap)

The same argument gives the limiting power with a logarithmic
factor. Put \(\zeta_*=(2-\xi)/(2-\delta)\) and use the new
wall \(X^{\zeta_*}(L+1)^{11}\). The sum over the dyadic bins
on which both minima exceed this wall is
\(O(X^\xi(L+1)^{10-11(2-\delta)})=o(X^\xi)\).
For every fixed \(\beta>\max(\tau,\sigma\zeta_*)\), the shortened
prefix argument and the full last-crossing bound apply to
\(m\ge X^\beta\). The surviving support is
\(O(X^{\delta\zeta_*}(L+1)^{1+11\delta})\).
The power \(\delta\zeta_*\) is about \(0.1555752\) at the
previous local comparison, \(0.1541473\) at the new local
comparison, and \(0.1129947\) at the external comparison
\(1.8751\). For the new local rows, \(\sigma\zeta_*<0.258\),
so the same meeting cutoff applies with this larger logarithmic factor.

## A dependence on the minimum-to-meeting clock

For \(m\ge\eta X\), if the suffix from \(a\in[A,2A)\) to
\(m\) has at most \(D\) ticks, the parity count at
\(n=\lfloor\log_2 A\rfloor\) also uses the remaining growth
budget. With \(s=\log_2(3/2)\), the shifted height at its
meeting is at most \((3/2)^{D-n}(T^n(a)+1)\).
The preceding affine estimate now gives
\[
 j\ge
 \max\left\{\frac n\sigma,\ n+
    \frac{\log_2(X/A)-sD}{\sigma}\right\}-O_\eta(1).
\]
Replace \(A^\delta\) in the bin support by the number of
parity words above this threshold, namely the corresponding
binomial tail. The minimum weights at a fixed \(m\) are
unchanged. For example, take the smaller minimum in
\([X^{1/10},X^{401/4000}]\) and its clock at most
\((387/250)\log_2 X\). The inequalities
\(19/12<\sigma<317/200\) give \(j\ge(24/25)n\) for large
\(X\). The entropy there is below \(1/4\), by
\(25^{100}<2^{25}24^{96}\). Since \(B\ge A\) and
\(A\gg X^{1/10}\), this class contributes at most
\(O(X^{1.825}\operatorname{polylog}X)\) across all exits.

These are paper bounds on weighted deletions and the remaining
support. The bin estimate leaves the simultaneous weights
of two very small incomparable minima in one exit open.

## Exact weights at selected finite meetings

The [minimum-pair replay](verification/check_minima_receipts.py)
groups the clocked rich pairs of five fixed meetings by their
two actual minima, with both first labels strictly before
the meeting at each stated wall. In the high tree with
\(m=33{,}679{,}722{,}225{,}359\) and \(Y=2^{32}\),
there are 21 possible minimum pairs before and after raising
the cap from \(X=4m\) to immediately below the strict peak
boundary. The pair \((1{,}873{,}524{,}827,2{,}667{,}577{,}343)\)
alone carries \(6{,}152{,}922{,}480\) and
\(24{,}772{,}302{,}702\) ordered seed pairs at the two caps.
The respective totals at this meeting are \(11{,}478{,}830{,}672\)
and \(46{,}747{,}908{,}204\).

In the low meeting in the cap-\(2^{52}\) tree at \(Y=2^{36}\),
the largest of four minimum pairs carries \(50{,}544{,}456{,}014\)
of \(84{,}312{,}003{,}088\) ordered pairs. One of its minima
is the meeting itself. This last case is outside the high-meeting
floor reduction. All these counts are finite and use wider walls.
