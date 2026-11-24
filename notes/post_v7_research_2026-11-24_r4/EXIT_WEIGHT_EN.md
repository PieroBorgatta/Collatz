# From meeting support to weight in one exit

Use the cutoff and time definitions in [the main note](README_EN.md).
This is a paper reduction for exceptional exit trees. Let
\(L\le Y<X/2\), and call a vertex low here if it is strictly below
\(Y\). This auxiliary height test differs from the low odd
departure test defining \(k_i\).

## First low labels

For a band start \(u\) in \(B_X(w)\), record its first visit to
\([1,Y)\) during its first \(L\) steps, when that visit is before
the first exit. Let \(W_w(a)\) count starts with label \(a\).
The first entry uses an even step because odd shortcut steps
increase height, so \(a\in[Y/2,Y)\cap B_X(w)\).

For a prescribed length \(d\le L\), let \(j\) be the total odd
count on the path from \(u\) to \(a\). Its product identity gives
\[
 uP=2^d a/3^j,\qquad 1\le P\le \exp(L/(3Y)).
\]
All departures through this first visit are at or above \(Y\).
For fixed \(d,a\), only \(O(1)\) values of \(j\) have homogeneous
value in \((X/2,\exp(1/3)X]\). At fixed \(d,j,a\) the possible
seeds lie in an interval of length \(O(LX/Y)\). Summing over times
gives the uniform bound
\[
 W_w(a)\ll L^2 X/Y. \tag{1}
\]

By the [high-arm bound](PROOFS_EN.md#high-meetings-and-bounds-on-their-pair-weights),
the ordered pairs with an arm avoiding low departures cost
\(O(XL^2+X^2L^3/Y)\). In each remaining pair, both branches have
first low labels strictly before the meeting. The labels are
distinct, because a vertex shared before \(m\) would give an
earlier meeting. Thus for a single admissible exit
\[
 \begin{split}
 R_4(X;w)&\ll XL^2+X^2L^3/Y+
             \sum_{a\ne b}W_w(a)W_w(b)\\
 &\ll XL^2+X^2L^3/Y+\frac{L^4 X^2}{Y^2}\,A_w(Y)^2,\qquad
 A_w(Y)=\#\big(B_X(w)\cap[Y/2,Y)\big).
 \end{split}
 \tag{2}
\]
This overcounts label pairs whose branches miss a clock or
departure test.

For any \(1<\xi<2\), take \(Y=X^\tau\) with
\(2-\xi<\tau<1\). An exit containing at least \(cX^\xi\)
rich ordered pairs then has at least
\[
 \gg_c X^{\tau-(1-\xi/2)}/L^2
\]
distinct low labels in that same exit, by (1) and (2).
Each label has a future strictly above \(4X\). For
\(\xi=42/25\) and \(\tau>8/25\) the lower exponent is just
above \(4/25\) when \(\tau\) is close to \(8/25\). The level-18
example permits \(\xi=1.806427410\ldots\) and \(\tau=0.194\).
The stronger level-19 certificate permits
\(\xi=1.818034624\ldots\) and \(\tau=0.183\).

## Last low labels before a high meeting

If \(m\ge Y\), a branch that dips below \(Y\) has a last low
departure \(z\) before \(m\). Its next vertex is at least \(Y\),
so \(z\) is odd and \((2Y-1)/3\le z<Y\). Fix the length
\(d\le L\) of the suffix to \(m\) and its total odd count \(j\).
The correction for the departure from \(z\) and the rest of
the suffix is \(1+O(L/Y)\). The homogeneous value \(2^d m/3^j\)
is \(O(Y)\), so the possible \(z\)'s lie within \(O(L)\) of it.
For fixed \(m,d\), the comparable height interval for \(z\)
again permits only \(O(1)\) choices of \(j\). Hence each high
\(m\) has \(O(L^2)\) possible last low labels.

The first and last low labels can differ, with intermediate
visits on both sides of \(Y\). The last-label bound leaves
the number of first labels that feed each last label open.
Even two fixed branch roots can have large incoming
populations, as the capped-to-5 construction shows.

If the entire future of every integer below \(Y\) stays at
most \(4X\), then \(A_w(Y)=0\) for every admissible exit. This
gives a finite way to audit (2). An asymptotic estimate of
\(A_w(Y)\) strong enough for the power bound remains open.
Typical-tree shape, congruences and counts of meeting support
do not establish it.

## The exact support and the power target

For sufficiently large \(X\), the support of \(W_w\) is
exactly \(B_X(w)\cap[Y/2,Y)\). For a vertex \(a\) in this
set, take its unique dyadic multiple \(u=2^j a\) in
\((X/2,X]\). Here \(j\le\lceil h\rceil\le L\), because
\(a\ge1\). The entire halving segment lies in the cap, and
its first vertex below \(Y\) is \(a\), since \(2a\ge Y\).
It joins the same exit. Thus the label clock alone cannot
remove any vertex of \(A_w(Y)\).

To prove \(R_4(X)=o(X^\xi)\) from (2), it would suffice to
take \(Y=X^\tau\) with \(2-\xi<\tau<1\) and show uniformly
over admissible exits that
\[
A_w(Y)=o\!\left(X^{\tau-1+\xi/2}/L^2\right).
\]
A fixed power saving in this label estimate would give a
power saving for \(R_4\). At \(\xi=2\gamma_*\) from level 19
and \(\tau=0.183\), the label exponent in this criterion
is \(0.092017312\ldots\) in \(X\).
The bound \(A_w(Y)\ll\sqrt Y\), uniformly in admissible
\(w\), would reduce (2) to
\(O(XL^2+X^{1.817}L^4)=o(X^{2\gamma_*})\).
With the older level-18 certificate and \(\tau=0.194\),
the label exponent in the same criterion is \(0.097213705\ldots\).

## A limit for the coarse label bound using external inputs

Use the tight minimum law and pre-minimum peak tightness from
the [external-input limit](EXTERNAL_LIMIT_EN.md). Let \(d_*\)
be the supremal natural density of an unbounded full
component, with empty supremum zero. Whenever
\(Y\to\infty\) and \(X/Y\to\infty\), one has
\[
\lim\frac{\max_{w\ {\rm admissible}} A_w(Y)}{Y}=\frac{d_*}{2}.
\]
In fact, pre-minimum exits at cap \(X\) cost \(o(Y)\) starts
over the whole label interval. A start with such an exit
has peak divided by its start greater than \(X/Y\) through
its first minimum, and these ratios are tight. For a fixed
\(R\), every label with minimum \(r\le R\) that stays capped
through its minimum can follow its fixed connector into
the full component of \(r\). For large \(X\), the finitely
many connectors fit inside the cap. The unbounded components
each lead to one admissible exit and the bounded components
have no after-minimum exits for these labels. For each \(r\)
the population in \([Y/2,Y)\) divided by \(Y\) tends to
\(p_r/2\) by difference of cumulative natural densities.
The missing population with \(r>R\) divided by \(Y\) is at
most \(\sum_{r>R}p_r+o(1)\). Send \(R\) to infinity after
taking the scale limit to obtain the formula.

With the positive predecessor-density input, even a uniform
\(o(Y)\) bound for this coarse label population would imply
boundedness of all positive orbits. This argument concerns
the unrestricted tail criterion in \(A_w(Y)\). It puts no
deadline on the route from a label to the exit.

## Joint label weights and branch clocks

Refine \(W_w(a)\) into counts \(W_w(a;r,\ell)\) of starts
taking \(r\) steps to their first low label \(a\), with
\(\ell\) counted low odd departures before \(a\). Numbers
equal to zero may be omitted. In each remaining pair after
the \(Y\)-high deletion, the two labels are incomparable.
Neither label lies on the other's forward path to the exit.
If one did, that label would already be a shared vertex
before the declared meeting. Conversely, starts with
incomparable labels first meet at the meeting of the two
labels themselves. An intersection before both labels
would force the same first label, and an intersection after
one label but before the other would make the labels comparable.

For each ordered incomparable label pair \((a,b)\), compute
its first meeting and the two suffix lengths and low counts
from \(a,b\) to that vertex. Add these deterministic suffix
statistics to the respective prefix histograms. Summing the
products \(W_w(a;r,\ell)W_w(b;r',\ell')\) with the actual
clock and richness tests counts the remaining pairs exactly.
This uses both directions of the ancestor test and locates
the low visit on each branch strictly before the meeting.

A sufficient weighted estimate would control the smaller
incoming population at every meeting in one admissible exit.
Let \(P_1(m),P_2(m)\) count starts in its two incoming
branches with a low label before \(m\), a branch clock at
most \(L\), and the individual low-count test. These
populations may ignore the sum test for an upper bound.
Then the remaining pairs are at most
\[
2\sum_m P_1(m)P_2(m)
\le 2XL\sup_m\min(P_1(m),P_2(m)).
\]
The last bound holds because one start can be charged to
at most \(L\) allowed meeting ancestors. It would suffice
to bound the smaller population by
\(o(X^{\xi-1}/L)\). At high \(m\), the last-low-label estimate
reduces this to a joint transfer of clocked first-label
weights into the \(O(L^2)\) possible last labels on one
branch. A bound on their count does not bound their incoming
weights, and the first-to-last route can revisit both sides
of \(Y\). At small \(m\), the analogous missing estimate
must use the eventual overshoot of the shared tail.

The capped-to-5 target with fixed meeting \(m=20\) provides
a control for this distinction. The external fixed-meeting
argument gives quadratic many rich cross pairs through 20
for that target. At any power cutoff \(Y=X^\tau\),
\(0<\tau<1\), all but \(o(X^2)\) of those pairs have both
low labels strictly before 20 by the \(Y\)-high bound.
Those labels are incomparable and the actual histograms
pass the tests. The shared path through 5 reaches 1 and
stays bounded, so it does not give an admissible exit at
large caps. [Fixed-meeting calculation](EXTERNAL_LIMIT_EN.md#quadratic-mass-with-one-fixed-early-meeting)

## A cross-cap mass identity for high meetings

Fix one admissible exit \(w\) at cap \(X\), and a second
cap \(Y\le Z\le X\). Each of its first labels \(a<Y\)
has a first exit through some root \(e\) at cap \(Z\).
This root is admissible at \(Z\) because the same future
passes \(4X\). Group labels by \(e\), and put
\(S_e=\sum_{a:\,e(a)=e}W_w(a)\), \(S=\sum_e S_e\).

For two labels in this upper exit, let \(H(a,b)\) be the
maximum over their two paths through their first meeting.
They have the same first exit root at cap \(Z\) if and only
if \(H(a,b)\le Z\). If both paths fit in \(Z\), they
can follow their shared tail to the lower-cap exit.
Conversely, reaching the same lower-cap exit gives a
common vertex on the two capped paths, and their first
meeting precedes it on both sides.

Thus the weighted ordered label count with \(H(a,b)>Z\)
is exactly \(S^2-\sum_e S_e^2\), before the remaining
pair filters. For incomparable labels the seed pair has
the same first meeting as its label pair. Setting
\(Z<\eta X\) therefore bounds the surviving high-meeting
pair mass by this difference plus the no-deep-dip error
in (2). The expression keeps all reentries and measures
how much lower-cap mass must come from distinct exits.
An estimate of this difference at a growing lower cap
would address high meetings. Mergers below \(Z\) after
an earlier exit also contribute to the difference.

## A weighted upper estimate using predecessor densities

Write \(h_T(y)\) for the natural density of the shortcut
predecessor set of \(y\). Weaver's Theorem 17 bounds the number
of odd sources in \((Z/4,Z]\) reaching any finite union of odd
unit targets by \(K_0 Z\) times the natural density of that
union, with an absolute \(K_0\). Its target sets may depend
on \(Z\). [Weaver, Paper 12 v1, Theorem 17](https://rstation.ai/problems/collatz/papers/12/v1)

This gives a bound of \(2K_0Xh_T(y)\) for the number of band
starts that reach \(y\) within the cap using at least two odd
departures. If \(3\mid y\), such paths are absent, since the
first odd departure enters a unit and every subsequent
shortcut step preserves being prime to 3. For odd unit \(y\)
use that one target in Theorem 17. Ordinary and shortcut
predecessor sets agree at odd targets.

For even unit \(y\), take the last odd departure \(x\) before
it. Then \(x=(2^e y-1)/3\) for an integer \(e\ge1\), and \(x\le X\).
There was an earlier odd departure, so \(x\) is a unit too.
The unit candidates form a finite target set. Every
predecessor of any candidate reaches \(y\), so the union
density is at most \(h_T(y)\). For an even band source,
strip its initial \(t\) halvings. Any counted arrival at
\(y\) occurs after this coast. The odd parts lie in
\((X/2^{t+1},X/2^t]\), so sum the upper estimates over
\(Z=X/2^t\), using \(\sum_t2^{-t}=2\).

For \(h\ge16\), a rich branch has at least two odd departures
even before the final edge into its meeting \(m\). The two
immediate inverse children of \(m\) are \(2m\) and
\(O(m)=(2m-1)/3\), when the latter exists. Thus its filtered
ordered pair weight is bounded by
\[
  8K_0^2 X^2 h_T(2m)h_T(O(m)).
\]
The series of these density products over two-child meetings
converges. For any finite set of nonperiodic \(m\), the
cross-branch sets of ordered start pairs are disjoint:
determinism gives first meeting \(m\) to every cross pair.
Counting with both starts at most \(Z\), dividing by \(Z^2\)
and letting \(Z\) tend to infinity bounds their doubled
density sum by one. At a periodic two-child vertex there
is one child on its cycle and one off it. The latter
predecessor sets are disjoint across periodic vertices,
including vertices on different cycles, since they prescribe
the first cycle entry. Each periodic density product is
at most the density of its off-cycle set. This bounds their
sum by one.

Consequently, even summing over all exits, the rich pairs
with \(m>A_X\) contribute \(o(X^2)\) for any \(A_X\to\infty\).
Here the estimate directly uses a summable upper weight.
A polynomial saving needs a rate on the actual density
product tail, or a stronger bound that uses the cap and
future test for individual meetings. The upper estimate
does not give such a rate.

### The leading mass at individual meetings

The same dominance identifies the limiting distribution of
the meeting vertex, using the fixed-target peak and clock
laws from the [external-input limit](EXTERNAL_LIMIT_EN.md).
Let \(P_m(X)\) count filtered pairs with first meeting \(m\)
across admissible exits. For a fixed \(m\) there is at most
one such exit, since the first exit on its shared forward
path is determined by \(m\) and \(X\).

For a fixed two-child \(m\) with unbounded future, the two
fixed-target laws and the deletions give
\[
X^{-2}P_m(X)\longrightarrow 2q_{\rm band}^2
                       h_T(2m)h_T(O(m)).
\]
This includes \(m\equiv5\bmod9\), where the odd child is a
multiple of three and has only dyadic predecessors. It has
density zero and eventually cannot supply a rich branch.
For a fixed \(m\) with bounded future, its contribution is
eventually zero. For a vertex with at most one inverse child
the first-meeting condition and the two positive low counts
give zero.

The convergence holds in the sum of absolute differences
over all \(m\). Indeed, the density products above give one
summable envelope for \(X^{-2}P_m(X)\). Fix a finite subset
of meetings, pass to the limit there, and use the envelope
to bound the rest uniformly in \(X\).

For one unbounded full component \(c\), take the first exit
from a fixed member of \(c\). Every fixed \(m\) in \(c\)
eventually has the same exit, because its fixed connector
to the representative fits below the cap. Meetings from other
components cannot contribute to that exit. Thus the same
absolute-sum convergence holds in that exit with the
limiting distribution restricted to \(c\). Summing and using
its band mass and the filter losses gives the identity
\[
d_c^2=2\sum_{\substack{m\in c\\m\equiv2\pmod3}}
                 h_T(2m)h_T(O(m)).
\]
This description puts the entire quadratic leading mass of
an unbounded component into an approximable finite set of
fixed meetings. A power upper bound at growing meetings
still requires a quantitative tail estimate.

## Relation to the maximum-excursion exponent

Let \(H(a)=\sup_{j\ge0}T^j(a)\), and write
\[
\rho=\limsup_{a\to\infty}\frac{\ln H(a)}{\ln a},
\qquad
\chi=\limsup_{X\to\infty}
          \frac{\ln\max(1,R_4(X))}{\ln X}.
\]
Lagarias and Weiss define \(\rho\) for the same shortcut map.
The explicit path from \(2^s-1\) to \(3^s-1\) gives
\(\rho\ge\log_2 3\). The value 2 in their stochastic model
motivates the open conjecture \(\rho=2\) for Collatz.
[Lagarias and Weiss, *The 3x+1 Problem: Two Stochastic Models*, §1 and Theorem 2.3](https://doi.org/10.1214/aoap/1177005779)

Our two bounds give
\[
 2\gamma_*(1-1/\rho)\ \le\ \chi\ \le\ 2-1/\rho,
\]
with \(1/\rho=0\) when \(\rho=\infty\). For the upper bound,
suppose \(\rho<\infty\). All individual peaks are then
finite, since an unbounded orbit and its dyadic lifts
would give \(\rho=\infty\). Given \(0<\tau<1/\rho\), choose
\(\rho<\rho_1<1/\tau\). For all large \(X\), every
\(a<X^\tau\) has \(H(a)<4X\), by the eventual bound
\(H(a)\le a^{\rho_1}\) and the finite peaks of the remaining
starts. None of these labels can occur before a meeting
in an admissible exit. The \(Y\)-high pair bound with
\(Y=X^\tau\) gives \(\chi\le2-\tau\). Send \(\tau\) up
to \(1/\rho\). At \(\rho=\infty\) the upper bound is
the elementary pair count \(O(X^2)\).

For the lower bound, choose \(1<\rho'<\rho\) sufficiently
close to \(\rho\). Infinitely many \(a\) have a witnessed
value \(P>a^{\rho'}\). Strip the initial halvings from
\(a\), then take the successor \(b\) of its first odd
departure. The earlier values are at most \(a\), so \(P\)
is in the future of \(b\). The vertex \(b\) is a unit.
Choose \(0\le j\le5\) with \(m=2^j b\equiv2\bmod9\),
and take \(X=\lfloor P/5\rfloor\). Then \(m=O(a)\),
so \(m=O(X^{1/\rho'})\). Its known future passes \(4X\).
The two branch anchors \(4m\) and \((4m-2)/3\) fit below
\(X/2\) for large \(X\), because \(\rho'>1\).

For either anchor \(z\), the short-clock cutoff supplies
\(\Omega((X/z)^{\gamma_*})\) leaves. The graft upper row
at \(p=9/20\) and \(K=157/100\) bounds leaves with at most
\(\lfloor h/4\rfloor\) odd departures by
\(O((X/z)^p K^{h/4})\). Their fraction tends to zero if
\[
(\gamma_*-p)(1-1/\rho')>\tfrac14\log_2 K.
\]
This strict inequality holds at \(\rho'=\log_2 3\),
so it also holds for \(\rho'<\rho\) chosen close enough.
The distinct incoming edges give the same first meeting
for all cross pairs, yielding
\(R_4(X)\gg X^{2\gamma_*(1-1/\rho')}\) along the selected
scales. Sending \(\rho'\) to \(\rho\) gives the lower
bound. The optional external near-linear cuts in the
arithmetic note strengthen the lower inequality to
\(\chi\ge2(1-1/\rho)\). [Moving-root graft and sparse-leaf certificate](ARITHMETIC_FAMILIES_EN.md)
