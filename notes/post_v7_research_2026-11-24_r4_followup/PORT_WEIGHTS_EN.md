# Compatible exit roots of an intermediate cap

This paper estimate gives a necessary condition at every intermediate
cap for one large high-meeting fiber. It uses the same exit tree,
source band, first labels, and clock \(L\) as the
[previous R4 note](../post_v7_research_2026-11-24_r4/README_EN.md).

Fix a cap \(X\), an admissible exit \(w\), a low wall \(Y=X^\tau\),
and an intermediate wall \(Z\) with \(Y\le Z\le\eta X\),
where \(0<\eta<1/4\) is fixed and \(0<\tau<1\).
For this note, a crossing at \(Z\) goes from below \(Z\) to
at least \(Z\). For a starting seed in \(B_X(w)\cap(X/2,X]\),
keep its pre-exit path and first label \(a<Y\) if there is one.
For each crossing departure \(p\), let \(J(p)\) be the number of
such seeds that reach \(p\) after the first label, by their
clock \(L\). Include the case in which \(p\) is the label.
Each seed supplies at most \(L+1\) visits, and the paths
are simple, so
\[
\sum_p J(p)\le (L+1)X.
\]
All crossing departures are odd and are in
\([(2Z-1)/3,Z)\). An admissible pair with both first labels below
\(Y\) and first meeting \(m\ge\eta X\) has a last crossing at \(Z\)
on each arm before that meeting. Denote these departures by \(p,q\).
They are distinct. After each departure, the corresponding path
stays at least \(Z\) until \(m\).

Join two departures \(p\ne q\) in a graph if their paths in this
exit tree first meet at or above \(Z\), within \(L\) steps from
each departure, and all vertices after both departures through
the meeting are at least \(Z\). The graph includes all last crossings
of the pairs under consideration. Two adjacent departures are
incomparable as vertices in the exit tree, so their source sets
are disjoint. Their first-label sets are disjoint as well.

For any fixed such meeting \(m\), at most \(O((L+1)^2)\) crossing
departures reach \(m\) this way. To see this, fix the clock
\(\ell\le L\) and write \(j\) for the odd count on the path.
By the affine correction identity,
\[
m=3^j2^{-\ell}pP,\qquad
1\le P\le\exp(O(\ell/Z)).
\]
The estimate follows since \(p\ge (2Z-1)/3\) and all subsequent
departures are at least \(Z\). For large \(X\), uniformly in \(Z\),
the possible values of \(pP\) span a multiplicative interval of
ratio less than 3. Thus at most one \(j\) is possible for this clock.
Also \(0\le pP-p=O(\ell)\), so there are \(O(\ell+1)\) possible
integers \(p\). Summing over \(\ell\) gives the asserted bound.

For the degree one can count neighbors without selecting their
meeting first. At an edge let \((d_p,j_p)\) and \((d_q,j_q)\)
be the clocks and odd counts from its departures to their first
meeting. Equality of their affine endpoints gives
\[
q=p\, 2^{d_q-d_p}3^{j_p-j_q}\,\frac{P_p}{P_q},
\qquad P_p/P_q=\exp(O(L/Z)).
\]
For a fixed \(p\) and a fixed clock difference, the possible
values of \(3^{j_p-j_q}\) span a multiplicative interval of
ratio less than 3, since \(q\in[(2Z-1)/3,Z)\).
Thus the odd-count difference is fixed when a neighbor exists.
The possible integer \(q\)'s lie within \(O(L)\) of the known
homogeneous value. There are at most \(2L+1\) clock
differences, giving maximum degree
\(\Delta=O((L+1)^2)\).

Let \(N_w\) be the number of eligible ordered pairs meeting at
\(m\ge\eta X\) with both first labels strictly before the meeting.
The graph yields two estimates, each uniform in \(Z\).
\[
\begin{aligned}
N_w &\le 2\sum_{\{p,q\}}J(p)J(q)
     \le \Delta\sum_p J(p)^2,\\
N_w &\le 2\Delta J_*(L+1)X,\qquad
J_*=\max_{\{p,q\}}\min(J(p),J(q)).
\end{aligned}
\]
The sums and maximum over pairs of departures are over graph edges.
Use \(J_*=0\) for an empty graph. The second inequality charges
each product to the larger endpoint weight. The smaller weight
is at most \(J_*\), and each vertex is charged at most \(\Delta\)
times. A single very large departure weight cannot make \(J_*\)
large.

At \(\tau=0.173\), suppose \(N_w\ge cX^\xi\) with
\(\xi=1.828033181604\ldots\) and fixed \(c>0\). Then **at every**
\(Z\in[Y,\eta X]\) the same exit has two adjacent departures
each with weight \(\gg_c X^{\xi-1}/(L+1)^3\).
By the first-label bound \(O((L+1)^2 X/Y)\), each departure needs
\[
\gg_c X^{\xi+\tau-2}/(L+1)^5
\]
distinct first labels, and these two sets of labels are disjoint.
Conversely a uniform \(J_*=o(X^{\xi-1}/(L+1)^3)\) at just one
choice of intermediate wall per cap and exit would bound this
high-meeting part by \(o(X^\xi)\).

The bound allows multiple reentries under \(Z\) before the
last crossing, and imposes no restraint on the common suffix
beyond the original exit test. It leaves open the two large
compatible weights. The same two label cohorts can supply
repeated large load at different intermediate walls.

For a fixed meeting and a fixed set of dipping seeds on one
incoming arm, the partition by their last crossings only
coarsens as \(Z\) rises from \(Y\) to \(m\). Indeed, two seeds
with the same last departure \(p\) at \(Z_1\) follow a common
tail from \(p\), and \(p<Z_1\le Z_2\). Each last crossing
of \(Z_2\) is on that common tail. In particular the largest
cohort weight on each arm is nondecreasing for this fixed
population. This explains why checks at several walls
cannot be combined by multiplying their individual support
bounds. [Finite cohort check](NUMERICS_EN.md#compatible-last-crossings-at-intermediate-walls)

## Sparse last crossings and high meeting locations

The active graph can be restricted to edges whose first meeting
is at least \(\eta X\). Its potential endpoints are sparse when
\(L\ll Z\le X^\kappa\) and \(\kappa<1/\log_2 3\) is fixed.
For such an endpoint \(p\), the first
\(n=\lfloor\log_2 Z\rfloor\) steps from \(p\) must occur
before its high meeting. Indeed the shifted forward size can
grow by at most \((3/2)^n\), so the first \(n\) steps reach
at most \(O(Z^{\log_2 3})=o(X)\). Since \(p\) is the last
crossing before this meeting, \(T^i(p)\ge Z\) for all
\(1\le i\le n\). Its first \(n\) departure parities, with
\(j\) odd bits, consequently satisfy
\[
Z\le T^n(p)=3^j 2^{-n}pP,\qquad
P\le \exp(O(n/Z)),\quad p<Z.
\]
Thus \(j\ge n/\log_2 3-O(1)\).
The value \(p\) lies in \([(2Z-1)/3,Z)\), an interval shorter
than \(2^n\) for large \(Z\). One word specifies at most one
integer in that interval since it fixes a residue modulo
\(2^n\). A binomial tail therefore bounds the possible
last-crossing departures over all exits by
\[
O(Z^\delta),\qquad
\delta=H_2(1/\log_2 3)=0.9499555271\ldots ,
\]
where \(H_2(t)=-t\log_2t-(1-t)\log_2(1-t)\).
For an exact rational upper exponent, the tilt \(q=12/7\)
and the bound \(1/\log_2 3>200/317\) give
\(\delta<19/20\). The integer comparison is
\(19^{6340}7^{4000}<2^{6023}7^{6340}12^{4000}\).
The [scalar replay](verification/check_clock_constants.py)
checks the comparison directly.
Each departure yields at most \(L+1\) meeting vertices.
There are at most \(O((L+1)Z^\delta)\) high meeting
locations in all exits combined. The graph has
\(O((L+1)^2 Z^\delta)\) compatible departure pairs.
The finite parity-moment estimate on a short interval and
the finite passage from crossings to meeting locations are
checked in [Lean](verification/R4PortSupport.lean).

This support estimate also applies to \(Z<Y\) after a
separate deletion ensures that each remaining arm visits
below \(Z\) strictly before the meeting. For example, the
[deep odd departure bound](DEEP_ODDS_EN.md) gives that condition
with \(Z=X^{0.1725}\) at the local level-20 exponent. The
remaining high meetings are confined to
\(O((L+1) X^{0.1725\delta})\) locations. At the external
comparison exponent \(1.8751\), the analogous
\(Z=X^{0.12495}\) gives \(O((L+1)X^{0.12495\delta})\).
Both conclusions concern support after a specified weighted
deletion. Even one compatible departure pair can carry
large weight in a single exit.

For a support bound alone one can use any fixed power
\(Z=X^\zeta\) with \(2-\xi<\zeta<1/\log_2 3\) in the
[previous high-arm deletion](../post_v7_research_2026-11-24_r4/PROOFS_EN.md#high-meetings-and-bounds-on-their-pair-weights).
This gives \(O((L+1)X^{\zeta\delta})\) high locations
after deleting \(o(X^\xi)\) pairs, with \(\zeta\delta\)
arbitrarily close to \((2-\xi)\delta\) from above.
The second height cut additionally enforces a growing
odd count below \(Z\) on both arms.

## Meeting heights below a fixed fraction of the cap

The same support proof applies to meetings \(m\ge M\) with
\(M\ge4Z\gg L\), by shortening the parity prefix if necessary.
Write \(\alpha=\log_2(3/2)\). Choose
\[
n=\left\lfloor\min\left(\log_2 Z,\,
         \frac{\log_2(M/(Z+1))}{\alpha}-1\right)\right\rfloor.
\]
By shifted growth the first \(n\) ticks occur before the
meeting. The last-crossing condition keeps their states
after \(p\) at least \(Z\). They still require
\(j\ge n/\log_2 3-O(1)\) odds. Since \(2^n\le Z\), each
word now represents \(O(Z/2^n)\) possible crossing
departures. The binomial tail bounds the crossing count by
\[
O\!\left(Z\min\{Z,(M/Z)^{1/\alpha}\}^{\,\delta-1}\right).
\]
Multiply by \(L+1\) for meeting support. For
\(Z=X^\zeta\) and \(M=X^\beta\), \(\beta>\zeta\), the
power of \(X\) in this bound is
\(\zeta-(1-\delta)\min\{\zeta,(\beta-\zeta)/\alpha\}\).
In particular the full last-crossing saving \(Z^\delta\)
already applies to the surviving meetings \(m\ge X^{0.274}\)
with the local second wall \(X^{0.1725}\), and to
\(m\ge X^{1/5}\) with the external comparison wall
\(X^{0.12495}\). This covers part of \(m<\eta X\) at
the level of support. It gives no weighted deletion
for all growing or fixed small meetings.
