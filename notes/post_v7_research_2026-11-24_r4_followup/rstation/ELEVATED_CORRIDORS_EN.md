# An adaptive window in an elevated Collatz corridor

30 November 2026. We use the cap, clocks, and actual minima from
[Post 114](https://rstation.ai/r/collatz/posts/114) and the
[skew-alignment estimate](SKEW_ALIGNED_MINIMA_EN.md).
Both actual minima are odd units at most \(X^{0.173}\).
The two paths meet first at \(m\ge\eta X\), with each clock at most
\(L=\lceil\log_2X\rceil^2\). The prefixes stay above their respective
minima. Write \(a\in[A,2A)\) for the longer-clock minimum,
\(b\in[B,2B)\) for the other, \(F=\min(A,B)\), and \(d\) for the
clock difference. The aligned state of the longer arm is \(u=T^d(a)\).
We take \(F\ge X^\varepsilon\) for a fixed \(\varepsilon>0\).
All bins in this note are dyadic. Put
\[
 h=\log_2X,\qquad \sigma=\log_2 3,\qquad s=\sigma-1,\qquad
 p=1/\sigma,\qquad \delta=H_2(p),\qquad
 \lambda=\frac{\log_2\sqrt{p/(1-p)}}{\sigma}.
\]
The comparison is \(\xi=2287/1250\).

## A window that stops at its own bit length

Suppose \(d\ge\log_2a\). For \(0\le j\le d\), define
\[
 f(j)=j-\log_2 T^{d-j}(a).
\]
Reading one step back from \(y=T(x)\) to \(x\) changes \(f\) by
\(1+\log_2(y/x)\). This change is zero if \(x\) is even, and it is
\(\log_2(3+1/x)\in[\sigma,2]\) if \(x\) is odd. Since
\(f(0)\le0\le f(d)\), the first \(j=\ell\) with \(f(j)\ge0\) satisfies
\[
 z=T^{d-\ell}(a),\qquad 0\le\ell-\log_2 z\le2. \tag{1}
\]
This identifies an actual segment from \(z\) to \(u\), including when
\(d\) is as long as \(L\). The segment need not begin at a minimum.
All of its states are at least \(A\).

The cut can also be made backward from an earlier specified state
\(T^t(a)\) for any \(t\le d\) with \(t\ge\log_2a\).
The same support estimates apply to that choice.

There is also a forward description of this cut. On the path from
\(a\), the function \(G_j=j+\log_2T^j(a)\) is nondecreasing and
jumps only at odd departures, with jumps in \([\sigma,2]\).
For a terminal clock \(t\), the cut predecessor is the latest
\(j\) with \(G_j\le t\). Since \(G_t>t\) for floors above one,
this predecessor is odd, and each odd predecessor can be the
cut for at most two integer terminal clocks. If \(R=T^t(a)/A\)
and the cut has \(z>A R^\theta\), then shifted growth requires
\[
 t\ge \log_2 A+\theta(1+1/s)\log_2 R-O(1).
\]
Indeed the prefix to \(z\) needs at least
\((\theta\log_2R-O(1))/s\) ticks, and the remaining window
has length at least \(\log_2z\).

## Counting a window from height \(Z\) to height \(U\)

Take \(z\in[Z,2Z)\) and \(u\in[U,2U)\). Let \(g=\log_2(U/Z)\).
The length-\(\ell\) parity word with \(J\) odd departures has homogeneous
gain \(3^J2^{-\ell}\). The physical gain differs by a factor in
\([1,\exp(L/(3A))]\), since all departures lie at or above \(A\).
Consequently \(\sigma J-\ell\ge g-O(1)\).
Each parity word gives at most \(O(1+Z/2^\ell)\) candidate starts
in the source bin. Under (1) this is \(O(1)\), and also
\(2^\ell\asymp Z\). In particular for any fixed \(q\ge1\) the number
of possible \(z\) is at most
\[
 O_q\!\left(Z^{\log_2(1+q)} U^{-p\log_2 q}\right). \tag{2}
\]
This follows by summing the weights \(q^J\) over all words and using
\(J\ge p\log_2 U-O(1)\). Restricting to a surviving physical path can
only reduce the count.

One can preserve more of the entropy estimate when \(g\ge0\).
For independent Bernoulli-\(p\) bits, a word of odd count \(J\)
has probability \(2^{-\delta\ell}2^{2\lambda(\sigma J-\ell)}\).
Changing back to counting, and applying Hoeffding's inequality to
the event \(\sigma J-\ell\ge g-O(1)\), gives
\[
 O\!\left(Z^\delta\,2^{-2\lambda g}
              \exp\bigl[-2g^2/(\sigma^2\ell)\bigr]\right). \tag{3}
\]
The bounded error in the threshold changes the estimate by at most
a constant since any eligible segment has \(g\le s\ell+O(1)\).
For bounded \(g\), the probability bound one has the same effect
up to an absolute factor. These bounds count actual starts by their full available
binary bits in the new bin. They do not require a long-word
equidistribution assumption.

The same proof gives a flexible cutoff without (1), by replacing
\(Z^\delta\) in (3) with
\((1+Z/2^\ell)2^{\delta\ell}\).
Equivalently, taking a window \(\ell\) below \(n_Z=\log_2 Z\)
costs a factor \(O(2^{(1-\delta)(n_Z-\ell)})\), and taking one
above it costs \(O(2^{\delta(\ell-n_Z)})\). At the canonical
cut, both changes are bounded.

## Transfer to the two actual minima

Once \(z\) is fixed, use the existing
[fixed-target count](../PREMEETING_MINIMA_EN.md#an-estimate-for-one-pair-of-dyadic-bands)
to recover \(O((L+1)^2)\) choices for the original minimum \(a\).
It applies even if the prefix to \(z\) is long and its final height
exceeds \(A\) by a large factor. Enumerate the meeting \(m\) from
at most \(L+1\) future states of \(z\). The fixed-target count at
\(m\) gives \(O((L+1)^2)\) choices for \(b\).
Each compatible minimum pair carries \(O(X^2(L+1)^4/(AB))\)
seed pairs. Thus each counted \(z\) costs
\[
 O\!\left(\frac{X^2\operatorname{polylog}X}{AB}\right). \tag{4}
\]
This does not require comparable original minimum bins or recovery
of the aligned state \(u\) itself. Summing the length, clock, and
height bins uses only polylogarithmic factors.

## Three ranges with a strict power saving

Write \(\alpha=\log_X A\), \(\beta=\log_X B\), and
\(r=\log_X(u/A)\). Suppose that at the canonical cut
\(z\le A(u/A)^\theta\) for a fixed \(0\le\theta<1\).
Dyadic binning changes the logarithms by \(O(1)\), as does (1)
in the clock. The power gain of (3) relative to \(A^\delta\) is at
least
\[
 G(\alpha,\theta,r)=
  [2\lambda(1-\theta)-\delta\theta]r+
  \frac{2(1-\theta)^2r^2}{\sigma^2\ln2\,(\alpha+\theta r)}.
 \tag{5}
\]
Indeed \(g\ge(1-\theta)rh-O(1)\) and
\(\ell\le(\alpha+\theta r)h+O(1)\).
The resulting exponent in (4) is
\(2-\beta-(1-\delta)\alpha-G(\alpha,\theta,r)+o(1)\).
For the bounds below we use \(\lambda>6/25\),
\(\delta<19/20\), and \(\sigma^2\ln2<16/9\), as in
[SKEW_ALIGNED_MINIMA_EN.md](SKEW_ALIGNED_MINIMA_EN.md).

- If \(A,B\ge X^{0.15}\), \(r\ge0.06\), and \(\theta=3/10\),
  then \(G>0.0134\). In fact the linear part of (5) exceeds
  \(0.051r\). The quadratic lower bound
  \((9/8)(0.7r)^2/(0.173+0.3r)\) increases with \(r\), and
  the sum at \(r=0.06\) exceeds \(0.0134\).
  The total power can be bounded by \(1.8291\), below \(\xi\).
- If \(A,B\ge X^{0.14}\), \(r\ge0.10\), and \(\theta=1/3\),
  the same comparison gives \(G>0.0245\). The linear part is
  greater than \(r/300\) and the quadratic part is greater than
  \(r^2/(2(0.173+r/3))\). This gives total power at most \(1.8285\).
- If \(A,B\ge X^{0.155}\), \(r\ge0.30\), and \(\theta=0.53\),
  use (2) with \(q=8\). Combining it with (4) puts the total power
  below
  \[
  2-0.155
    +0.173\bigl(317/100-600/317-1\bigr)
    +0.30\bigl(0.53\cdot317/100-600/317\bigr)<1.8292.
  \]
  Here \(\log_2(1+q)=2\sigma<317/100\) and
  \(p\log_2 q=3/\sigma>600/317\). The coefficient of \(r\) is
  negative. The coefficient of \(\alpha\) in the upper bound
  is positive, so using \(0.173\) is valid in this range.

The previous late-ascent estimate uses the state exactly
\(\log_2 A\) steps back with height bound \(A(u/A)^{4/25}\).
The new conditions test the state at the longer adaptive
clock (1). These are extra sufficient conditions, with no
implication between the locations of the two test states.
Even with \(d\) much larger than either window, the
estimates can detect a suitably placed rise.


For a finite illustration of the different cut locations, take
\(a=77671\), in the dyadic bin \(A=65536\), and use terminal
clock \(d=25\). The physical shortcut path through that clock
stays at or above \(a\). Its endpoint is \(u=72641342\).
The fixed \(\log_2 A=16\) window starts at \(T^9(a)=995327\),
which is above \(A(u/A)^{4/25}\). The canonical window has
length 19 and starts at \(T^6(a)=294911\), which is below
\(A(u/A)^{3/10}\). The extended-clock test
\(d-\log_2 A\le\log_2(u/A)/(2s)\) also fails.
This is a single-arm check of the different window conditions.
The paired high-meeting and power-wall hypotheses occur only
in the asymptotic applications above.

## Slightly longer windows with an external input

There is an arithmetic improvement beyond the bit-length window
if we import the real source concentration bound of
[Weaver, Paper 28/v2, Section 8.3, equations (R18)–(R20)](https://rstation.ai/problems/collatz/papers/28/v2).
Fix the source dimension parameter \(D\in(\delta,1)\) there.
For \(n=\log_2 Z\), take \(\ell-n\) in a fixed positive linear
band \([\epsilon_1 n,\epsilon_2 n]\) small enough for its real
concentration theorem. Then eligible windows of nonnegative
bin gain \(g=\log_2(U/Z)\) have at most
\[
 O_{D,\epsilon_1,\epsilon_2}
 \left(\ell\,Z^\delta\,
       2^{-(D-\delta)(\ell-n)}
       2^{-2\lambda g}\right) \tag{10}
\]
starting values in the source bin. The permitted band and
threshold inherit the external theorem's restrictions.

For this deduction, the homogeneous odd count must satisfy
\(J\ge p\ell+p g-O(1)\) by the floor estimate from (2).
In (R18), the low part of the source occupies an interval of
length \(2^{n-\ell}\). For any specified initial zero-run
count and final odd count \(J\), its allowed proportion under
the geometric comparison law is at most
\(O(\ell\,2^{-D(\ell-n)})\), as in (R20).
The reciprocal geometric weight in (R19) contains
\(2^{\delta\ell}(p/(1-p))^{-(J-p\ell)}\)
and a summable factor from the initial zero run.
The sum over \(J\) can begin at \(p\ell+p g-O(1)\).
This retains the factor
\((p/(1-p))^{-p g}=2^{-2\lambda g}\)
and proves (10). The precision-to-odd-count ratio stays
in the allowed band by choosing \(\epsilon_2\) sufficiently
small, since \(p\ell-O(1)\le J\le\ell\).
Only a fixed positive \(\epsilon_1\) is needed for the lower
precision ratio.

This is a transfer from the external theorem, not an elementary
replacement for its arithmetic input. The factor in
\(\ell-n\) in (10) is a saving on an appropriate linear
band. In the elementary estimate (3) the corresponding
factor after the bit-length cut is a cost. The external
band is insufficient to assert the same estimate for
arbitrary delays of order \(L\).

### Longer precision using two marked heights

The endpoint entropy input in [Weaver, Paper 28/v3, Theorem B and
equations (S33)–(S37)](https://rstation.ai/problems/collatz/papers/28/v3)
permits a different extension with two marked heights. Fix a positive
integer depth \(j_0\), a constant \(0<c<2^{-j_0}\), and an entropy
parameter \(D\in(\delta,D_{j_0})\) in that theorem. Let
\(n=\log_2 Z\), \(w=\lfloor cn\rfloor\), and let the physical states
at dates \(n,n+w\) lie respectively in bins with lower edges
\(U_0,U_1\ge Z\). Put \(g_i=\log_2(U_i/Z)\). The theorem supplies
a fixed Rényi order \(\beta_0>1\). Set \(\chi=1-1/\beta_0\).
The number of starting values in the \(Z\)-bin is at most
\[
 O\!\left(n^\chi Z^\delta
  2^{-\chi(D-\delta)w}
  2^{-2\lambda[(1-\chi)g_0+\chi g_1]}\right).
 \tag{10a}
\]
In particular depth one allows any fixed \(c<1/2\), with a
positive numerical exponent left implicit by the external input.

To check the precision condition, the physical states give
\(J_n\ge pn+pg_0-O(1)\) and
\(J_{n+w}\ge p(n+w)+pg_1-O(1)\). Therefore \(w/J_n\) lies
on a fixed compact band in \((0,\sigma/2^{j_0})\), using
\(J_n\le n\) and \(g_0\ge0\). In (S33), take
\(q=p/(1-p)\) and use the moment tilt \(q^\chi\). At a
fixed first odd count \(J\), (S34) tests the new final
threshold by multiplying the bound with threshold \(p(n+w)\)
by \(q^{-\chi p g_1+O(1)}\). For the first window, the
weight in (S35) is proportional to
\((q^\chi/q)^{J-pn}\). Summing this geometric sequence
from \(pn+pg_0-O(1)\) supplies
\(q^{-(1-\chi)p g_0+O(1)}\). The initial zero-run
weights are summable. The identity (S36) yields the
remaining \(2^{-\chi(D-\delta)w}\) factor. Since
\(p\log_2q=2\lambda\), this gives (10a).

This bound counts original starts and can be passed through (4).
If both gains are bounded and the window starts at its original
minimum, the improvement in the survival exponent is
\(\chi c(D-\delta)\). At depth one it is less than \(0.012\),
since \(D_1-\delta=0.023325\ldots\), \(c<1/2\), and \(\chi<1\).
For \(A=B\) near \(X^{0.16}\), the clock improvement alone would
need to exceed \(\delta-0.935\approx0.014956\) to give the
target weighted deletion. Thus (10a) supplies a longer horizon
or extra saving on marked gains, subject to the stated theorem.

## Occupation of a strip with outlying visits

The static strip estimate in
[NARROW_CORRIDOR_ENTROPY_EN.md](NARROW_CORRIDOR_ENTROPY_EN.md)
can allow a small number of departures from the strip. Suppose
\(z\in[Z,2Z)\), \(N=\log_2 Z\), and a segment of length \(N\)
from \(z\) stays above the original floor \(F\).
Assume at least \(N-\lfloor\omega N\rfloor\) of its states at
times \(1,\ldots,N\) lie in \([V,CV]\), where \(0\le\omega<1/2\)
and \(3\le C<9\) are fixed. The starting state need not
belong to the strip. Then the number of such \(z\) is
\[
 Z^{\,\log_3(C/3)+H_2(\omega)+\omega+o(1)}. \tag{6}
\]
This is an upper bound. The \(o(1)\) is uniform in the strip
center \(V\) and source bin \(Z\ge F\) in the stated range.

To prove it, let \(J_t\) be the odd total of the first \(t\) bits of
a trajectory from \(z\). The cumulative affine correction to
\(\log_2 T^t(z)=\log_2 z-t+\sigma J_t+E_t\) satisfies
\(0\le E_t\ll L/F\), uniformly in \(t\le N\).
Put \(w=\log_2 C\) and write \(E\ll L/F\) for a uniform upper
bound on \(E_t\). At an in-strip time, \(\sigma J_t\) belongs to
\[
 [\log_2 V-\log_2 z+t-E,\ \log_2 V-\log_2 z+t+w].
\]
This interval has length between \(\sigma\) and \(2\sigma\)
for sufficiently large \(X\). There are at most two choices
for \(J_t\), and two occur only when the rotated left-end phase
lands in an arc of length \(w+E-\sigma\), up to endpoints.
Uniform equidistribution of the irrational rotation \(t/\sigma\)
modulo one bounds the number of two-choice times among all
\(N\) indices by \((w/\sigma-1+o(1))N\).
It is uniform over arc locations. For example, approximate any
arc from above and below by a union of intervals in a fixed grid,
use the geometric-sum Weyl criterion on that grid, and then refine
the grid. The curve \(t/\sigma\) is irrational because no positive
power of 2 equals a positive power of 3.

Varying \(\log_2 z\) in its unit interval changes available integer
values of \(J_t\) only at \(O(N)\) interval endpoints, so there are
\(O(N)\) ways to specify the complete family of options.
Select the outlier indices at cost \(2^{H_2(\omega)N+o(N)}\).
Choose \(J_t\) at all other indices, costing at most
\(2^{(\log_3(C/3)+o(1))N}\). To recover the bits, start with the
known \(J_0=0\). Between two known counts at distance \(\ell\)
the words have a prescribed odd total and thus at most
\(\binom{\ell}{j}\le 2^{\ell-1}\) possibilities. This charges
one bit for each of the \(\ell-1\) outlier indices in the gap.
The final gap has at most \(2^j\) possibilities for its \(j\)
outlier indices. All unspecified bits therefore cost at most
\(2^{\omega N}\). Each length-\(N\) word gives one residue
modulo \(2^N\) and one source in \([Z,2Z)\).
This proves (6).

For an arbitrary strip \([V,25V/8]\), round its lower edge
down on a geometric mesh of ratio \(76/75\).
The enlarged strip factor is \(19/6\) and the number of
mesh intervals is \(O(\log X)\) for states under the cap.
With \(\omega=1/200\), the exponent in (6) is strictly below
\(0.105\). Indeed \(19^{20}<3\cdot18^{20}\) gives
\(\log_3(19/18)<1/20\), and
\[
 H_2(1/200)\le (1/200)\log_2(200e)<1/20.
\]
Here \(e<3\) and \(600<2^{10}\) give the strict bound.
The outlier cost is at most \(1/200\).

If either arm has such a segment before the first meeting,
each fixed \(z\) recovers its original minimum through the
fixed-target count. Enumerate the possible meetings among the
at most \(L+1\) subsequent states of \(z\), and apply the same
fixed-target count to the other minimum at each meeting.
One \(z\) therefore costs \(O(X^2\operatorname{polylog}X/(AB))\)
seed pairs, even if \(z\) occurs after alignment on either arm.
For \(A,B\ge X^{0.14}\) and any \(Z\le X\) the resulting total
has power at most \(2-0.28+0.105=1.825\).
The asymptotic exponent allows the \(o(1)\) in (6) since
the comparison power is strictly larger.



If the outliers form \(o(N)\) intervals of contiguous times, with
a prescribed uniform bound on that number, the outlier mask
instead costs \(2^{o(N)}\) by encoding the interval ends.
The source exponent in (6) becomes
\(\log_3(C/3)+\omega+o(1)\). If the initial and final states
are both in the strip, every outlier interval is bounded by
in-strip states. A gap of length \(\ell\) then has odd total
\(p\ell+O_C(1)\), since its net log displacement is bounded.
Its word count is \(O_C(2^{\delta\ell})\), by the same
Bernoulli-\(p\) density conversion. Over \(o(N)\) gaps this
improves the exponent to
\(\log_3(C/3)+\delta\omega+o(1)\).
For instance an adaptive strip of ratio three with at most
\(N/10\) outliers in \(o(N)\) intervals gives power at most
\(1.82+o(1)\) when both minima have bins at least \(X^{0.14}\),
without the initial and final membership requirement.
Round the strip center down on a mesh of ratio
\(1+h^{-2}\). There are \(O(1+h^3)\) centers in the cap
and the enlargement only adds \(o(1)\) to the exponent.

## Occupation of several separated strips

The same proof applies to a union \(I\) of a fixed number \(J\)
of intervals in the base-two logarithm of the physical height.
Assume its total length \(W=|I|\) is bounded independently of
\(X\). It can contain intervals that are widely separated in
height. For \(x\in[0,\sigma)\), let
\[
 M_I(x)=\#\{k\in\mathbb Z:x+k\sigma\in I\},\qquad
 D(I)=\frac{|\{x\in[0,\sigma):M_I(x)=0\}|}{\sigma},
 \qquad
 Q(I)=\frac1{\sigma}\int_0^\sigma
       \log_2(\max(1,M_I(x)))\,dx.
\]
If a length-\(N\) window as above has at most \(\omega N\)
outliers to \(I\) at times \(1,\ldots,N\), then
\[
 D(I)\le\omega+o(1),\qquad
 \#\{\text{such }z\in[Z,2Z)\}
 \le Z^{Q(I)+H_2(\omega)+\omega+o(1)}. \tag{7}
\]
The estimates are uniform in the interval locations, for fixed
\(J\) and an upper bound on \(W\).

For the proof, enlarge each logarithmic interval downwards by
\(E=O(L/F)\) to cover the physical correction. This changes
both \(D\) and \(Q\) by \(O_J(E)\) while retaining a fixed bound
on multiplicity. For every initial height, each zero of \(M_I\)
encountered by the rotated phase forces an outlier time.
Equidistribution, uniform on the finitely many arcs comprising
the multiplicity sets, gives the first inequality of (7).
The sum of \(\log_2(\max(1,M_I))\) along all \(N\) phases
is at most \(NQ(I)+o(N)\), so the product of retained
odd-total options has the asserted exponent.
Varying the initial height crosses \(O_J(N)\) phase partition
points. The outlier-subset and gap estimates are the same
as in (6).

Using \(\log_2 j\le j-1\) for integers \(j\ge1\) gives
\[
 Q(I)\le W/\sigma-1+D(I).
\]
Thus for any nonempty class one can use the simpler upper
exponent \(W/\sigma-1+H_2(\omega)+2\omega+o(1)\).
In particular the total logarithmic length must satisfy
\(W\ge(1-\omega-o(1))\sigma\), even though the selected
strips may be far apart.

For example, allow two strips with the product of their two
height ratios at most \(25/8\), and at most \(N/250\) outliers.
The strips may depend on the path. Discard unoccupied strips.
Round each lower edge down
and each upper edge up on a geometric mesh of ratio \(401/400\).
There are \(O((1+\log X)^4)\) possible rounded pairs of strips.
The product of their ratios can be kept at most \(19/6\), since
\((401/400)^4<76/75\). Consequently an upper source
exponent is
\[
 \log_3(19/18)+H_2(1/250)+2/250+o(1)
 <0.098+o(1).
\]
The strict entropy bound uses \(250e<2^{10}\).
If both original minima have bins at least \(X^{0.14}\),
this condition on a window anywhere before the meeting
gives power at most \(1.818\) for the seed pairs.

## Survival in a logarithmic band of arbitrary width

A finite logarithmic width gives an explicit saving even when the
strip has many levels. Let \(z\in[Z,2Z)\), \(N=\log_2 Z\), and
suppose the window stays above \(F\ge X^\varepsilon\). Assume
its \(N+1\) logarithmic heights fit in some interval of width
\(W\ge1\), which may depend on the start, and suppose
\(\log_2(T^N(z)/z)\ge g\). Put
\[
 k_W=\frac{\pi}{W+\sigma},\qquad
 \Lambda(W)=
 \frac{\operatorname{sinc}(\sigma k_W)}
 {\operatorname{sinc}(s k_W)^{1-p}\operatorname{sinc}(k_W)^p},
 \qquad \operatorname{sinc}(v)=\frac{\sin v}{v}.
\]
The number of starts is
\[
 O\!\left((N+1)(1+W)^2 Z^\delta\,
           \Lambda(W)^N 2^{-2\lambda g}\right),
 \qquad
 -\log_2\Lambda(W)\ge
 \frac{s\pi^2}{2\ln 2\,(W+\sigma)^2}.
 \tag{15a}
\]
For a prescribed absolute band, the factor \((1+W)^2\) may be
replaced by \(1+W\). The width \(W\) can vary with \(X\) in either
case. We count binary words through the usual exact residue bijection.

First work with an exact homogeneous strip \([0,W]\). Under
Bernoulli-\(p\) parity bits the logarithmic increment \(Y\) is
\(-1\) with probability \(1-p\) and \(s\) with probability \(p\).
For \(k=k_W\) set
\[
 b=\frac1\sigma\ln\!\left(\frac{s\sin k}{\sin(sk)}\right),
 \qquad f(x)=e^{bx}\sin(k(x+1)).
\]
Then \(\mathbb E[e^{bY}\sin(kY)]=0\). Expanding the sine of a sum
gives \(\mathbb E f(x+Y)=\Lambda(W)f(x)\). In fact the real
moment is \((1-p)e^{-b}\sin(\sigma k)/\sin(sk)\), which simplifies
to the stated sinc quotient. We have \(f\ge0\) on \([-1,W+s]\)
and \(f>0\) on \([0,W]\). Consequently discarding any step out
of the strip reduces the expectation of the test function. Induction
bounds the probability of remaining in the strip for \(N\) steps by
\(\max_{[0,W]}f\,\Lambda(W)^N/\min_{[0,W]}f\), uniformly over
the starting point. Since \(b=O(k^2)\) and both endpoint sines
are bounded below by a constant times \(k\) for \(W\ge1\), the
ratio is \(O(1+W)\).

For the stated loss, put \(G(v)=-\ln\operatorname{sinc}(v)\).
The function \(G(v)-v^2/6\) is increasing for \(0<v<\pi\).
Indeed the inequality \(G'(v)\ge v/3\) follows from
\((1-v^2/3)\sin v-v\cos v\ge0\). The derivative of the latter
expression is \((v/3)(\sin v-v\cos v)>0\) on this interval.
Thus \(G(\sigma k)-(1-p)G(sk)-pG(k)\) is at least its
quadratic part \(s k^2/2\), giving (15a). Taylor expansion at zero
also shows that the quadratic part is the leading term as
\(W\) tends to infinity.

For the physical count, let \(\epsilon=N/(3F\ln2)\). If the
band is \([\log_2 U,\log_2 U+W]\), put \(a=\log_2(z/U)\).
The homogeneous values \(a+\epsilon-t+\sigma J_t\) lie in
\([0,W+\epsilon]\) at every tick. The number of possible
integer grades changes only at \(O(N(1+W))\) breakpoints of
\(a\in[0,W]\), even when the band can depend on the path.
Include each breakpoint as a singleton and take any representative
from each open cell. Every legal word for any \(a\) in that cell
then lies in the homogeneous strip at the representative value.
For a fixed band, the source bin confines \(a\) to an interval
of length at most one, giving only \(O(N+1)\) cells. The tilted
counting factor from (3) is at most
\(O(Z^\delta 2^{-2\lambda g})\), since the terminal correction
is at most \(\epsilon\). Finally \(\log\Lambda(W)\) has bounded
derivative for \(W\ge1\), by its formula and expansion at infinity.
As \(N\epsilon=o(1)\), changing the width from \(W+\epsilon\)
to \(W\) costs a bounded multiplier. This proves (15a).

When the window starts at one of the minima, the gain has
\(g\ge0\). For any fixed \(\kappa<1/2\) and
\(W=O(N^\kappa)\), (15a) gives the factor
\(\exp[-cN^{1-2\kappa}]\) beyond the (Z^\delta) bound, with a
constant \(c>0\). Even without a terminal gain assumption, one
may use \(g\ge-W\); the same conclusion holds for \(\kappa<1/3\).
For fixed \(W\le9\sigma\), the saving in the source exponent
is more than \(2/125\), by \(s>5849/10000\), \(\pi>157/50\),
\(\sigma<317/200\) and \(\ln2<7/10\). With \(\delta<19/20\),
the source exponent is therefore at most \(0.934\). Thus a
window starting at either original minimum, with stationary ratio
at most \(3^9=19683\) and both minimum bins at least \(X^{0.16}\),
contributes at power at most \(2-0.16(2-0.934)=1.82944\), less
than \(\xi\). The band containing this window may be chosen from
the trajectory. The same gain also applies to elevated starting
bins when their size and the two original minima give a sufficient
saving through (4).

The same explicit power holds for a slowly rising affine interval.
Replace the physical log height by \(\log_2 T^t(z)-\gamma t\),
with \(0\le\gamma\le1/10\). Write \(u_0=1+\gamma\),
\(v_0=s-\gamma\), and tilt the bits to odd probability
\(p_\gamma=u_0/\sigma\), which centers the increments
\(-u_0,v_0\). In the preceding test use
\[
 b=\frac1\sigma\ln\frac{v_0\sin(ku_0)}{u_0\sin(kv_0)},
 \qquad f(x)=e^{bx}\sin(k(x+u_0)),\qquad k=k_W.
\]
Its unrestricted expectation again equals a constant times \(f\),
because the imaginary part of the corresponding exponential
moment is zero. The constant is
\(\operatorname{sinc}(\sigma k)/[\operatorname{sinc}(kv_0)^{1-p_\gamma}
\operatorname{sinc}(ku_0)^{p_\gamma}]\). The test is nonnegative
on \([-u_0,W+v_0]\), and its maximum-to-minimum ratio on the
strip is \(O(1+W)\) uniformly in \(\gamma\). The same monotonicity
calculation as above gives a saving of at least
\(c_Wu_0v_0\), with \(c_W=\pi^2/(2\ln2(W+\sigma)^2)\).
Reweighting terminal words costs at most \(Z^{H_2(p_\gamma)}2^{O(W)}\),
since the relative gain in the moving frame is at least \(-W\).
If that relative gain is nonnegative, the factor \(2^{O(W)}\)
can be omitted.

For \(W\ge2\), we have \(c_W<14/25\). This follows from
\(\pi<22/7\), \(\ln2>69/100\), \(\sigma>15849/10000\).
The tangent bound for entropy gives
\(H_2(p_\gamma)\le\delta-2\lambda\gamma\), while
\(u_0v_0\ge s-(11/10-s)\gamma\). As
\(2\lambda>12/25>(14/25)(11/10-s)\), the source exponent is
at most \(\delta-c_Ws\), uniformly in \(\gamma\). For a width
below two, enlarge it to two. If the slope is selected by the
path, round it down to a multiple of \(N^{-2}\) and increase
the width by \(N^{-1}\). There are \(O(N^2)\) slope choices, and
the final gain in the rounded frame can only increase. The
change in \(c_W\) costs a bounded factor. The phase cells work
as before for each fixed rounded slope. Thus the exponent
\(1.82944\) also applies to a ratio bound of
\(3^9\) relative to any of these slowly rising affine centers
on the first binary-length window from either minimum.

## Relation to long excursions

The argument uses parity coding on a window sized to its
starting bin. It does not treat the case where the canonical
predecessor is already too high, and bounded drift in a
wide band can leave that predecessor close to the terminal
height. Merely revealing further bits of the original minimum
does not give additional random bits. For context,
[Weaver and Wren, Paper 87, Theorem 1 and Section 9](https://rstation.ai/problems/collatz/papers/87)
give relative excursion counts with growing delays and explicitly
leave the stronger fixed-ratio Fourier bound open in their model.
No external survival asymptotic is used in (1)–(5).

A recent unrestricted-time result of
[Weaver, Paper 249, Theorem 1](https://rstation.ai/problems/collatz/papers/249)
counts distinct first crossings at height \(U\) from starts
through \(A=U^{1-\beta}\), in the range
\(\beta<(1-\delta)/(2-\delta)\).
The crossover is where the entropy late-source count
\(A^\delta\) equals \(A/(U/A)\). This all-source first-crossing
bound alone supplies no improvement over the entropy for
the larger gains in this note.


All asymptotic bounds here are paper deductions. They concern
subsets of high meetings and do not bound the unrestricted
population of long elevated corridors.


## An aligned window with a raised common floor

This uses the [fair-bit joint disagreement count](AFFINE_MINIMUM_CORRELATIONS_EN.md#dense-disagreements-after-arbitrary-delays)
at a later height, with the future floor raised on both arms.
Fix a dyadic height \(H>\max(2A,2B)\) below the meeting, and
take the last aligned date at which either arm is below \(H\).
Such a date exists because the shorter arm starts at \(b<H\)
at the initial alignment. On the following date both states
are at least \(H\), as are all later states through the meeting.
One of the two states has just crossed \(H\) by an odd step,
so the ordered states on that date satisfy
\(H\le y<2H\) and \(x\ge y\). Put \(N=\log_2 H\).
Suppose the remaining common clock is at least \(N\).

For fixed \(C\ge1\), \(\kappa\ge0\) and \(\theta\in[0,1]\),
assume \(x/y\le C H^{\sigma\kappa}\) and at least a fraction
\(\theta\) of the first \(N\) aligned departures from \(x,y\)
have differing parity. For any fixed \(q>1\), put
\[
 D_q=(p-\kappa/2-\theta/2)\log_2 q
         -(1-\theta)\log_2((1+q)/2)-\sigma\kappa .
\]
The weighted count of pairs with these properties is
\[
 O_{C,\kappa,\theta,q,\eta,\varepsilon}\!
 \left(\frac{X^2\operatorname{polylog}X}{AB}\,H^{1-D_q}\right).
 \tag{15b}
\]
This formulation permits the original minimum bins to differ
by a power of \(X\).

Indeed the equal remaining clocks and raised floor give an
exact expression \(x=3^k y+b_0\) with integer \(k\ge0\) and
\(\lvert b_0\rvert=O(L3^k)\). To see this, take \(k\) to be
the difference in remaining odd counts, with the count on
the \(y\)-arm first. The correction ratio is in
\([\exp(-L/(3H)),\exp(L/(3H))]\). Since \(x\ge y\), it
forces \(k\ge0\) for large \(X\), and since \(y<2H\) it
gives the claimed offset bound. The skew limit then gives
\(3^k\ll H^{\sigma\kappa}\). Summing over \(k\) and offsets
costs \(O(LH^{\sigma\kappa})\).

For each fixed description \((k,b_0)\), reveal the \(N\)
binary input bits of fair \(y\in[H,2H)\) from low to high.
Whether the two next parities differ is determined before
the new bit, and that bit makes the parity on the \(y\)-arm
fair. This holds because varying the next bit changes the
state on each arm by an odd number once the earlier parities
are fixed. The two floors and the skew limit give at least
\((2p-\kappa)N-O(1)\) total odd departures. If there are
\(M\) disagreement ticks and \(I\) agreements with two odd
departures, the total is \(2I+M\). Accordingly
\(q^I/((1+q)/2)^{N-M}\) has mean one by conditional
normalization. On the event to count it is at least a
constant times
\[
 q^{(p-\kappa/2)N} \left(\frac{1+q}{2}\right)^{-N}
 \left(\frac{1+q}{2\sqrt q}\right)^{\theta N}.
\]
Here \((1+q)/(2\sqrt q)\ge1\). The probability bound,
followed by summing descriptions, gives \(O(LH^{1-D_q})\)
possible \(y\). The general transfer (4), using the arm
containing \(y\) first, gives (15b).

- If \(\theta=3/4\), \(\kappa=1/50\) and \(q=64\), then
  \(D_q>3/16\). Both minimum bins at least \(X^{0.16}\)
  and \(H\le X^{0.183}\) yield exponent at most \(1.8286875\).
  Both minimum bins at least \(X^{0.155}\) and
  \(H\le X^{0.1715}\) instead yield \(1.82934375\).
- If \(\theta=13/20\), \(\kappa=1/200\) and \(q=7\), then
  \(D_q>0.143\). Both minimum bins at least \(X^{0.16}\)
  and \(H\le X^{0.174}\) yield exponent at most \(1.829118\).
- A fixed ratio bound \(x/y\le C\) allows \(\kappa=0\).
  At \(\theta=3/5\), \(q=4\), one has \(D_q>0.133\).
  Both minimum bins at least \(X^{0.16}\) and
  \(H\le X^{0.172}\) give exponent at most \(1.829124\).

The constants follow using \(p>200/317\), \(\sigma<317/200\),
and \(\log_2(65/2)<201/40\), \(\log_2 7>2807/1000\),
\(\log_2(5/2)<661/500\). The three logarithm bounds can be
checked by raising to the denominator power. The remaining
clock hypothesis is automatic in all three cases, since from
\(y<2H\) the maximum shifted growth in \(N\) steps is
\(O(H^\sigma)=o(X)\). A pair may qualify at any one of the
dyadic choices of \(H\), costing only another logarithmic
factor. The disagreement and skew conditions are extra
requirements at the marked crossing.

### Bounded affine errors without a disagreement hypothesis

At this same aligned window, keep the original labels on the
two sets of states \((x_t,y_t)\). Let \(k_t\) be the difference
in remaining odd counts, taking the \(y\)-arm first. Write
\(k_-=\max(0,-k)\), \(k_+=\max(0,k)\), and use the integer
\(q_t=3^{(k_t)_-}x_t-3^{(k_t)_+}y_t\). Assume
\[
 |k_t|\le1,\qquad |q_t|\le512\qquad(0\le t\le N),
 \quad N=\log_2 H,
 \tag{15c}
\]
and that the window ends strictly before the first meeting.
Then there are \(O(H^{69/100})\) possible starts
\(y_0\in[H,2H)\).

Write \(i,j\) for the departure parities on \(x,y\).
Because the powers of three are odd, \(i\equiv j+q\pmod2\).
The update satisfies
\[
 k'=k+i-j,\qquad
 2q'=3^e q+3^{k'_-}i-3^{k'_+}j,\qquad
 e=k'_-+i-k_-=k'_++j-k_+\ge0 .
\]
The equality of the exponents follows from \(k'=k+i-j\), and
their common value is nonnegative because at least one of
\(k_-,k_+\) is zero. The future state is therefore determined
by the current state and the next parity on the same \(y\)-arm,
including when \(k\) changes sign. Discard exits from (15c)
and the state \((0,0)\), which is a meeting.

The exact recurrence below verifies that each state admits
at most \(352576816780355584418613400<2^{128\cdot69/100}\) words
of length 128. It counts abstract transitions and does not
require positive integer realization of every transition.

```python
states = {(k, q) for k in (-1, 0, 1) for q in range(-512, 513)}
states.remove((0, 0))

def children(k, q):
    for parity_y in (0, 1):
        parity_x = (q + parity_y) % 2
        k_next = k + parity_x - parity_y
        if abs(k_next) > 1:
            continue
        minus_next = max(0, -k_next)
        plus_next = max(0, k_next)
        exponent = minus_next + parity_x - max(0, -k)
        assert 0 <= exponent == plus_next + parity_y - max(0, k)
        numerator = (
            3**exponent * q
            + 3**minus_next * parity_x
            - 3**plus_next * parity_y
        )
        assert numerator % 2 == 0
        state = (k_next, numerator // 2)
        if state in states:
            yield state

edges = {state: tuple(children(*state)) for state in states}
counts = dict.fromkeys(states, 1)
for _ in range(128):
    counts = {
        state: sum(counts[target] for target in edges[state])
        for state in states
    }
maximum = max(counts.values())
assert maximum == 352576816780355584418613400
assert maximum**100 < 2**(128 * 69)
assert 512**100 < 2 * 509**100
```

Apply this count to successive full blocks of 128 ticks and
count the remaining bits trivially. The initial box has fixed
size. Each \(N\)-bit \(y\)-word determines one residue modulo
\(2^N\), giving the source bound. By (4), both minimum bins
at least \(X^{0.155}\) and \(H\le X^{0.20}\) give weighted
exponent at most \(1.828\). Both at least \(X^{0.16}\) and
\(H\le X^{0.215}\) give at most \(1.82835\).
Shifted growth from \(y_0<2H\) puts the end of the window
strictly before the first meeting in these ranges.

One sufficient physical condition for (15c) is that the ratio
and its reciprocal are at most eight throughout the window, and
that for every pair of dates \(t,t+j\) with \(t\) in the window
and \(t+j\) at or before the meeting, both arms at \(t+j\) are
at least their own height at \(t\) times \(2^{j/100}/3\).
From a state of height \(v\), the latter condition bounds
the rest of its log correction by \(1/[v(1-2^{-1/100})]\).
The ratio bound then forces \(|k_t|\le1\) by the equal-clock
affine relation. For the error bound, orient provisionally with
\(k_t\ge0\). If \(k_t=1\), the state \(y_t\) is the smaller one
for sufficiently large \(X\). If \(k_t=0\), the two states
have ratio \(1+o(1)\). Their log-correction difference has
magnitude at most the larger correction. The affine identity
then bounds \(|q_t|\) by \((3+o(1))/(1-2^{-1/100})<512\),
using \(512^{100}<2\cdot509^{100}\). This growth condition
concerns the suffix after the raised floor.

## Nearly level affine strips

A strip can drift linearly at a small rate and still have a strong
count, uniformly over the drift. Take \(z\in[Z,2Z)\) and
\(N=\log_2 Z\). Suppose the logarithmic height of the length-\(N\)
segment is required to lie in
\([g_t,g_t+\log_2(61/20)]\) at all but \(\omega N\) times.
Allow \(g_t\) to be piecewise affine in the clock with
\(|g_{t+1}-g_t|\le1/200\) inside each piece.
Use a prescribed bound \(m_N=o(N/\log N)\) on the number
of pieces. Heights on the segment remain above the original
floor \(F\ge X^\varepsilon\) and under the cap \(X\).
Then the start count is bounded by
\[
 Z^{\,1/19+H_2(\omega)+\omega+o(1)}. \tag{8a}
\]

For each piece round the intercept to a logarithmic mesh
of size \(1/1000\) and choose an interior slope on a grid
of size at most \(1/(1000N)\) in the allowed interval.
The envelope changes by at most \(2/1000\) on the whole
window. There are \(2^{o(N)}\) records, including the piece
endpoints, since a piece has an intercept range \(O(h)\)
when it contains an occupied time. A piece with no occupied
time can be ignored. Here \(h=O_\varepsilon(N)\) because
\(Z\ge F/2\). Enlarging the log strip for the rounding and
the physical correction leaves the ambiguous arc shorter than
\(7/200\). In fact
\(\log_2(61/60)<1/40\) by \(61^{40}<2\cdot60^{40}\).

On a rounded piece of slope \(\gamma\) the phases move by
\(-(1+\gamma)\) modulo \(\sigma\) at each tick.
For \(1\le k\le18\) and all integers \(j\),
\[
 |k(1+\gamma)-j\sigma|\ge7/200.
\]
An exact check uses \(15849/10000<\sigma<317/200\).
For \(0\le j\le12\) the distance is at least
\[
 \max\left\{0,\ (15849/10000)j-(201/200)k,\
                 (199/200)k-(317/200)j\right\}.
\]
The minimum is \(7/200\), at \(k=8,j=5\).
All larger positive \(j\) and all negative \(j\) have greater
distance. Hence within a piece the ambiguous times are at least
19 steps apart. Over all pieces there are at most
\(N/19+O(m_N)\) such times. The phase partition, outlier
mask, and the gap filling from (6) prove (8a).
This strengthens the slope-specific count in
[NARROW_CORRIDOR_ENTROPY_EN.md](NARROW_CORRIDOR_ENTROPY_EN.md)
at near-zero slopes.

For \(\omega=0\), any \(Z\le X\) on either arm is enough to
save power when \(A,B\ge X^{0.112}\), because
\(2-0.224+1/19<\xi\). For \(\omega=1/1000\), use
\(H_2(1/1000)+1/1000<0.013\), since \(1000e<2^{12}\).
Then \(A,B\ge X^{0.12}\) suffice.
Slow linear drift over a long corridor is one application
of these conditions.

## Affine strips on pieces of bounded minimum length

The count can allow a number of pieces proportional to the window
length and slopes chosen independently in different pieces. The
fitting interval should be specified relative to the physical value
at the beginning of each piece. This keeps the cost of choosing an
intercept independent of its absolute height.

Let \(N=\lfloor\log_2 Z\rfloor\) and consider an \(N\)-step window
beginning at \(z\in[Z,2Z)\), through a physical floor
\(F\ge X^\varepsilon\). Suppose its step indices can be partitioned
into consecutive pieces. In every piece declared good, of length
\(B\ge128\) beginning at tick \(v\), assume constants \(a,\gamma\)
such that, for \(0\le t\le B\),
\[
 a+\gamma t\le
 \log_2\frac{T^{v+t}(z)}{T^v(z)}
 \le a+\gamma t+W_0,\qquad W_0=\log_2(31/10).
 \tag{16a}
\]
The remaining pieces may be unrestricted, with total length
\(o(N)\). Assume this error is uniform for the class being counted.
The number of possible \(z\) is at most \(Z^{71/100+o(1)}\).
In particular the pieces and their fits can depend on \(z\).

To count a good piece, let \(J_t\) be its cumulative odd count.
The exact physical log differs from \(\sigma J_t-t\) by a quantity
in \([0,1/100]\) for all sufficiently large \(X\), uniformly in
the window. We have \(-W_0\le a\le0\) and the bounds at the two
ends give
\[
 -1-W_0/B\le\gamma\le s+(W_0+1/100)/B.
\]
Round \(a\) down to a multiple \(a_0\) of \(1/20\), and round
\(\gamma\) down to a multiple \(\gamma_0\) of \(1/(20B)\). There
are at most \(34\) intercept choices and \(33B\) slope choices,
using \(W_0<33/20\), \(\sigma<317/200\) and \(B\ge128\).
The homogeneous log lies between \(a_0+\gamma_0t-1/100\) and
\(a_0+\gamma_0t+W_0+1/10\). Their difference
\(W=W_0+11/100\) is strictly less than \(11\sigma/10\).

Fix the rounded parameters and put \(r=(1+\gamma_0)/\sigma\).
If \(1/10\le r\le9/10\), the interval for \(J_t\) always has at
most two integer choices. It can have two only when the phase of
its lower endpoint lies in one circle arc of length \(W/\sigma-1\).
Consecutive phases have circle distance at least \(1/10\), so there
are at most \(\lceil B/2\rceil\) ambiguous ticks among \(1,\ldots,B\).
The cumulative counts determine the whole parity word. If
\(r<1/10\) or \(r>9/10\), the two endpoints instead give
\(\lvert J_B-rB\rvert\le W/\sigma\). Thus respectively
\(J_B\le11B/100\) or \(B-J_B\le11B/100\). This binomial tail
has at most \(2^{B/2}\) words because \(H_2(11/100)<1/2\).
Together these cases give at most \(1200B\,2^{(B+1)/2}\) good
words. The count includes the choices of fitting parameters and
applies independently after any admissible prefix.

There are \(m\le N/128\) good pieces. The number of bad pieces is
\(o(N)\), since each has positive integral length. Their positions
among the pieces cost \(2^{o(N)}\), as do their unconstrained parity
bits. The partition itself costs \(2^{N H_2(1/128)+o(N)}\), by
choosing all break dates. The product of the good factors \(1200B\)
is at most \((1200N/m)^m\), at most \((153600)^{N/128}\).
The total word exponent divided by \(N\) is therefore at most
\[
 \frac12+H_2(1/128)+\frac{1/2+\log_2(153600)}{128}+o(1)
 \ <\ 71/100+o(1).
\]
One complete word fixes one residue modulo \(2^N\). The bin for
\(z\) contains at most two representatives. The strict constants
here can be checked by \(31^{20}<10^{20}2^{33}\),
\(31^{100}2^{11}<10^{100}3^{110}\),
\(100^{200}<2^{100}11^{22}89^{178}\) and
\(153600^2<2^{35}\). Also \(H_2(1/128)<(7+3/2)/128\), using
\(e<2^{3/2}\).

Apply the fixed-target transfer to a window satisfying (16a). The
weighted exponent is at most
\(2-\log_X A-\log_X B+(71/100)\log_X Z+o(1)\). Starting the
window at a minimum of its arm makes \(Z\) that minimum's bin.
If \(A,B\ge X^{0.14}\), this gives at most \(1.8194+o(1)\).
For a window anywhere on either arm, \(A,B\ge X^{0.16}\) and
\(Z\le X^{0.20}\) give at most \(1.822+o(1)\). These conclusions
apply to fitted windows shorter than the minimum-to-meeting clock,
regardless of the delay to alignment. The hypotheses still require
fits on all but a sublinear number of ticks.

## Windows with substantial variation between subintervals

An elevated window can also be sparse when it travels far back and
forth between height levels. Let \(z\in[Z,2Z)\), \(N=\log_2 Z\), and
suppose its length-\(N\) prefix stays above \(F\) and has
\(T^N(z)\ge U\), with \(g=\log_2(U/Z)\).
For a prescribed function \(m_N=o(N)\), require that there are
at most \(m_N\) disjoint clock intervals \([s_i,t_i)\) within this
window for which
\[
 \sum_i\left|
          \log_2 T^{t_i}(z)-\log_2 T^{s_i}(z)
        \right|\ge \nu N
\]
for a fixed \(\nu>0\). The number of possible \(z\) is bounded by
\[
 Z^{\,\delta-2\nu^2/(\sigma^2\ln 2)+o(1)}\,2^{-2\lambda g}.
 \tag{8}
\]
In this form \(U/Z\) can be small, although a large net loss
offsets the saving. In particular \(g=O(1)\) entails no power loss.

Enumerate the interval endpoints and the sign of the displacement
on each interval. This costs \(2^{o(N)}\) since \(m_N=o(N)\), by
choosing the ordered endpoints with repetitions and the signs.
Write \(S_t=\sigma J_t-t\) for the homogeneous logarithmic gain.
The cumulative physical correction is nondecreasing and is
\(O(N/F)\) over the whole window. Summing its changes over disjoint
intervals costs at most that error. For each fixed choice of
intervals and signs we require a signed sum of disjoint increments
of \(S_t\) to be at least \(\nu N-O(N/F)\). Under independent
Bernoulli-\(p\) parity bits, these increments are centered and
their ranges have length \(\sigma\), even after each sign change.
Hoeffding's inequality gives probability at most
\(\exp[-2\nu^2N/\sigma^2+o(N)]\).
The terminal gain imposes \(S_N\ge g-O(1)\), so the density
conversion used in (3) gives \(2^{\delta N}2^{-2\lambda g}\)
times that probability. Each length-\(N\) word has one source
in its dyadic bin. This proves (8).

A different bound works for very large variation and an endpoint
with \(g\ge-O(1)\). If necessary fill each gap between the selected
intervals with a block of its own, taking the sign that makes
its signed increment nonnegative. There are still \(o(N)\) blocks.
For any fixed block signs, let \(D\) count the mismatches from
the ideal parity word that is odd on positive blocks and even
on negative blocks. Write \(N_+\) for the number of times in
positive blocks and \(J\) for the total number of odd actual bits.
The signed sum now equals
\[
 N-(2-\sigma)N_+-\sigma D.
\]
Also \(N_+\ge J-D\), while \(g\ge-O(1)\) gives \(J\ge pN-O(1)\).
Since \(2-\sigma>0\), the signed sum is at most
\[
 2(1-p)N-2sD+O(1).
\]
It follows that one can count words in Hamming balls of relative
radius
\[
 \omega_\nu=\frac{2(1-p)-\nu}{2s}
\]
around the \(2^{o(N)}\) ideal words. When \(0\le\omega_\nu<1/2\),
the number of sources is at most \(Z^{H_2(\omega_\nu)+o(1)}\).
For \(\nu>2(1-p)\) such windows are eventually impossible under
the stated endpoint condition.

Here are three consumers under \(g\ge-O(1)\) and
\(A,B\ge X^{0.14}\).
- For \(\nu=3/5\) and \(Z\le X^{0.20}\), use (8). The source
  exponent is less than \(0.95-(9/8)(3/5)^2=0.545\), using
  \(\sigma^2\ln 2<16/9\). The weighted pair power is below
  \(2-0.28+0.20\cdot 0.545=1.829\).
- For \(\nu=17/25\), one has \(\omega_\nu<1/20\) using
  \(p>200/317\) and \(s>7/12\). Then \(H_2(\omega_\nu)<0.30\)
  by \(20e<2^6\). If \(Z\le X^{0.35}\), the pair power is
  below \(1.825\).
- For \(\nu=73/100\), the same rational estimates give
  \(\omega_\nu<1/140\). Thus \(H_2(\omega_\nu)<9/140\) by
  \(140e<2^9\). Any \(Z\le X\) suffices for the comparison.
These use the factor \(X^2\operatorname{polylog}X/(AB)\)
from (4).

## A long clock difference close to the cap

There is a separate deletion if the clock difference satisfies
\[
 d\ge L-(139/50)h. \tag{9}
\]
This applies over all positive minimum bin sizes \(A,B\le X^{0.173}\),
including bins smaller than a fixed power of \(X\). Its pair
exponent is at most \(1.8295<\xi\).

Let \(x\) be the longer arm's seed-to-minimum clock and let \(y\)
be the shorter arm's minimum-to-meeting clock. Then the longer
arm's complete clock is \(x+d+y\le L\), giving
\(x+y\le (139/50)h\). Put \(\alpha=\log_X A\) and
\(\beta=\log_X B\). Both seeds lie in \((X/2,X]\).
For the dip of length \(x\) to \(a<2A\), the affine
correction is at least one. If the word contains \(J\) odd
bits, then
\[
 \sigma J\le x-(1-\alpha)h+O(1).
\]
With weight \(4^{-J}\), the binomial count for \(x\ge h\)
gives \(O(X^{a_0 x/h-k_0(1-\alpha)})\) longer seeds, where
\[
 a_0=161/500+20000/15849,\qquad k_0=20000/15849 .
\]
We used \(\log_2(5/4)<161/500\), \(2/\sigma<20000/15849\),
and the fact that the \(x\)-bit words give at most one
starting seed each when \(x\ge h\).
When \(x<h\), the extra residue factor \(O(X/2^x)\) gives
at most \(O(X^{a_0-(827/1000)k_0})\) longer seeds, with
power less than \(0.541\). Pairing these with any other seed
is negligible.

For the rise from \(b\in[B,2B)\), even for small \(b\) the
[uniform affine correction envelope](../../post_v7_research_2026-11-24_r4/PROOFS_EN.md)
gives \(P(b,m)\le e^{27}\) on the simple capped path.
The odd total on its \(y\) steps therefore satisfies
\[
 \sigma J\ge y+(1-\beta)h-O_\eta(1).
\]
In addition \(y\ge ((827/1000)/s)h-O_\eta(1)>\log_2 B\)
for large \(X\), by shifted growth.
A \(y\)-bit word specifies at most one candidate \(b\)
in its bin. With weight \(64^J\) and
\(\log_2 65<3764/625\), \(6/\sigma>1200/317\), the bound
on the number of such \(b\), followed by
\(O(X(L+1)^2/B)\) seeds per \(b\), bounds the shorter-seed
exponent by
\[
 c_0 y/h-q_0(1-\beta),\qquad
 c_0=3764/625-1200/317,\quad q_0=1200/317-1.
\]

Use two counts of paired seeds. Fix each longer seed
from the dip estimate and enumerate its possible meetings.
At a meeting the fixed-target count gives \(O((L+1)^2)\)
compatible \(b\)'s and hence \(O(X\operatorname{polylog}X/B)\)
shorter seeds, contributing power \(1-\beta\).
Alternatively fix each shorter seed from the rise count,
and then its possible meetings, to bound the longer seeds
at power \(1-\alpha\).
The smaller of the two paired upper bounds is at most their
weighted geometric mean with weights
\(c_0/(a_0+c_0)\) and \(a_0/(a_0+c_0)\), respectively.
This gives the exponent
\[
 M(\alpha,\beta)=
 \frac{a_0c_0(139/50)+(a_0-c_0 k_0)(1-\alpha)
                    +(c_0-a_0q_0)(1-\beta)}{a_0+c_0}.
\]

The [basic two-minimum entropy bound](../PREMEETING_MINIMA_EN.md#an-estimate-for-one-pair-of-dyadic-bands)
already gives power at most \(1.8295\) if
\(\max(\alpha,\beta)+\min(\alpha,\beta)/20\ge341/2000\).
On the remaining wedge \(M\) increases in both variables.
Each of its two positive coordinate slopes is larger than
one twentieth of the other. On either face
\(\max(\alpha,\beta)+\min(\alpha,\beta)/20=341/2000\)
it is therefore largest when the two coordinates are equal.
At \(\alpha=\beta=341/2100\), its value is
\[
 \frac{3841191120669261}{2099596341193750}
 =1.8294902907\ldots<1.8295<\xi.
\]
The required logarithm and rational comparisons are exact.
They use \(5^{500}<2^{1161}\),
\(3^{10000}>2^{15849}\), \(3^{200}<2^{317}\), and
\(65^{625}<2^{3764}\). Summing the clocks and bins and
allowing either arm orientation costs only polylogarithmic
factors. This bound requires no new trajectory assumption.

## A limitation of the size constraints

The following construction concerns abstract homogeneous parity
words with a freely chosen initial real log height. Physical
realization in the specified source bin would require the parity
residue class to intersect that bin. The example explains why
size information alone does not guarantee the adaptive rise,
narrow occupation, or large sampled variation conditions above.

Fix \(\alpha,r>0\) with \(\alpha+r<1\). Take integers \(h\to\infty\),
\(d=\lfloor h^2/2\rfloor\), and \(M=\lfloor\sqrt h\rfloor\).
Write \(w_t=t\bmod 2M\) and \(u_t=t\bmod128\), and put
\[
 x_t=\frac{rht}{d}+\frac1{32}\min(w_t,2M-w_t)
                     +\frac14\min(u_t,128-u_t),\qquad
 J_t=\left\lceil\frac{t+x_t}{\sigma}\right\rceil .
\]
The two triangular terms have half-period lengths \(M,64\)
and log-height slopes of absolute values \(1/32,1/4\).
For sufficiently large \(h\), the increment of \(t+x_t\) lies
strictly between zero and \(\sigma\). Hence
\(J_{t+1}-J_t\) is a zero or one parity bit and \(J_0=0\).
The associated homogeneous log height \(H_t=\alpha h+\sigma J_t-t\)
has increments in \(\{-1,s\}\) and satisfies
\[
 \alpha h+x_t\le H_t<\alpha h+x_t+\sigma.
\]
The word stays above its initial height and below \(h\)
throughout and ends at log height \((\alpha+r)h+O(\sqrt h)\).
Every interval of length \(O(h)\) sees endpoint displacement
of at most \(O(\sqrt h)\). A window of adaptive length near the
terminal time therefore has predecessor height
\(Z=X^{\alpha+r+o(1)}\). For every fixed \(\theta<1\), this
fails the large-rise condition
\(Z\le X^\alpha (X^{r+o(1)})^\theta\) for large \(h\).

On any interval of length \(N\asymp h\), every fixed finite
union of logarithmic strips of bounded total width contains
only \(O(\sqrt h)\) of the values \(H_t\), uniformly in their
locations. Subtract the short-period triangle with its bounded
height, and enlarge the strips by that bound and the rounding
error \(\sigma\). The resulting base function is monotone
with slope bounded away from zero on each long half-period.
It spends only a bounded number of ticks in the enlarged strips
per long half-period.

No 128-step interval admits an affine moving strip of logarithmic
width at most four. In the middle 64 ticks of such an interval
choose a turning point \(t\) of the short triangle, a multiple of
64. At \(t-32,t,t+32\) the short triangle has second difference of
absolute value 16. The long triangle can change that second
difference by at most two, and rounding by at most \(2\sigma\).
Containment within four log units of one affine lower boundary
would force an absolute second difference of at most eight.
Consequently full tracking needs \(\Omega(N)\) pieces, and the
condition with good pieces of length at least 128 does not apply
to this word either.
For any moving strip of that width, comparison of consecutive
short peaks and troughs yields total level variation \(\Omega(N)\).
In fact the long triangle can subtract at most two log-height
units on each 64-tick half-period, while the short triangle
moves by 16. Thus neither the sublinear total variation condition
nor the sublinear piecewise-affine encoding condition is automatic.

The summed absolute log displacement across \(o(N)\) disjoint
clock intervals is at most \((9/32+o(1))N\).
For this bound use the variation of the underlying two triangles
and slow linear trend, and pay \(O(1)\) rounding per interval.
This falls short of the large variation conditions above.

Thus the basic floor, cap, clock difference, and log-gain
constraints admit broad corridors with neither a large sampled
rise nor a simple logarithmic height envelope. The open cases
require information about actual integer residues or further
quantitative trajectory constraints.


## Verification scope

Exact dyadic arithmetic checked 16,478 instances of the
canonical cutoff from positive starts \(1,\ldots,499\)
and terminal clocks at most 40 with \(2^t\ge a\).
The checks verified the window bounds
\(z\le2^\ell\le4z\) and the odd predecessor for nonempty
windows. Integer and rational arithmetic also checked the
specific exponents, the rotating-phase spacing, the mesh
enlargements, and the near-deadline calculation.
These finite checks do not certify the asymptotic word bounds.
