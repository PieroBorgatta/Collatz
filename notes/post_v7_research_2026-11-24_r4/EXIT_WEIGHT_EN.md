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
Level 20 permits \(\xi=1.828033181\ldots\)
and \(\tau=0.173\).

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
power saving for \(R_4\). At \(\xi=2\gamma_*\) from level 20
and \(\tau=0.173\), the label exponent in this criterion
is \(0.087016590\ldots\) in \(X\).
The bound \(A_w(Y)\ll\sqrt Y\), uniformly in admissible
\(w\), would reduce (2) to
\(O(XL^2+X^{1.827}L^4)=o(X^{2\gamma_*})\).
With the older level-18 certificate and \(\tau=0.194\),
the label exponent in the same criterion is \(0.097213705\ldots\).

## A flat bound on the weight of one label fails

The factor \(X/Y\) in (1) cannot have an absolute constant
in place of all logarithmic factors, even for the first
low label of one strict admissible exit. The following
construction adapts the balanced inverse words from
Weaver's first-landing peaks. It uses finite arithmetic.
[Weaver, Paper 12 v1, Theorem 15](https://rstation.ai/problems/collatz/papers/12/v1)

For an integer \(p\to\infty\), put
\(D_i=\lceil i\log_2 3\rceil\), \(D_0=0\),
\(e_i=D_i-D_{i-1}\in\{1,2\}\), \(A_i=3^i/2^{D_i}\)
and \(B_i=\sum_{j=1}^i A_j/3\).
Let \(q=\lceil\sqrt p\rceil\) and choose the least integer
\(s\) with \((3/2)^s\ge128q\). Put \(M=2^s3^p\) and
choose the representative \(m\in[pM,(p+1)M)\) satisfying
\[
 m\equiv B_p\pmod{3^p},\qquad m\equiv-1\pmod{2^s}.
\]
Powers of two in \(B_p\) are inverted modulo \(3^p\).
Set \(Y=m+1\) and \(X=16qm\).
The first \(s\) shortcut departures from \(m\) are odd,
and \(T^s(m)>4X\). The label \(m\) is therefore in one
admissible exit tree.

The odd inverse states \(x_i=(m-B_i)/A_i\) exist through
\(i=p\), with \(x_0=m\) and
\(x_i=(2^{e_i}x_{i-1}-1)/3\).
The congruence implies integrality at each prefix since
\(B_p-B_i\equiv0\bmod3^i\). For \(i>0\) we have
\(1/2<A_i<1\), \(B_i\le p/3\) and \(1-A_i\ge2^{-D_i}\).
These give \(B_i/(1-A_i)<(2p/3)3^p<m\), so
\(m<x_i<2m\). For \(i<p\), \(x_i\) is a unit since it has
an odd inverse under the map between odd states.

At each \(x_i\), \(0\le i<p\), choose a legal odd inverse
\(y_i=(2^{f_i}x_i-1)/3\) with \(3\le f_i\le6\).
Its height is in \((m,128m/3)\), and the expanded shortcut
path from \(y_i\) to \(m\) stays below \(64m\le X/2\) for
\(p\ge64\).
The inverse words ending in \(f_i\) are prefix-free from
\(m\), since a longer word uses a letter in \(\{1,2\}\)
where a shorter word first uses \(f_i\).
Thus the odd \(y_i\) are distinct. Pad each by doublings
to the shell \((X/2,X]\). The seeds are distinct because
their odd parts differ. Their first label below \(Y\)
is \(m\), at a clock \(O(p+\ln q)=O(\ln X)\).
After that label all seeds follow the same tail and use
the same admissible exit.

This gives \(W_w(m)\ge p\) while \(X/Y=\Theta(\sqrt p)\)
and \(p=\Theta(\ln Y)\). The ratio of the actual weight to
\(X/Y\) grows at least as \(\sqrt{\ln Y}\), even as
\(X/Y\to\infty\). For this family \(Y\) is close to \(X\)
on a logarithmic scale. The example leaves open the
small-power cutoff \(Y=X^{0.173}\) and the joint weight
of incomparable label pairs. The
[arithmetic replay](../../scripts/check_r4_families.py)
checks representative depths through \(512\). At depth
\(512\) there are \(512\) displayed seeds and \(X/Y<368\).

With the external first-landing estimate, the same
counterexample can have \(Y=X^\tau\) for any fixed
\(\log_3 2<\tau<1\). Choose \(s=cp+O(1)\) in the
same CRT progression, with \(c\) large enough that
\[
\log_2(3/2)\frac{c}{\log_2 3+c}>1/\tau-1.
\]
Then \(T^s(m)>4X\) at \(X=(m+1)^{1/\tau}\), since
\(\log_2 m=(\log_2 3+c)p+O(\ln p)\).
Choose the satellites \(y_i\) to be units. Among the
two eligible \(f_i\)'s spaced by two, at most one
gives a child divisible by three. Apply the
[capped first-label lower estimate](LABEL_AMPLIFICATION_EN.md)
at each satellite with auxiliary wall \(y_i+1\).
The short routes into different satellites are disjoint
as source sets, by the prefix-free paths into \(m\).
Each contributes \(\gg (X/Y)/\sqrt{\ln(X/Y)}\) seeds
with first label \(m\) below the original wall.
Summing \(p=\Theta(\ln Y)\) contributions shows
\(W_w(m)\gg (X/Y)\sqrt{\ln Y}\) along these caps,
using that external estimate.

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
[Checked preservation of the split under capped extensions](verification/R4Pairs.lean)

Above a moving cutoff the suffixes already supply the richness
test. Take \(Y=X^{0.173}\) and two incomparable shell labels with
meeting \(m\ge X^{0.32}\) in a capped tree. The even child of \(m\)
is \(2m\equiv1\pmod3\), whose only inverse child is \(4m\). A label
below \(m\) on that side reaches \(m\) through \(4m\), so \(m\le X/4\).
On each path from its label \(a\) through the first vertex at least
\(m\), every odd step has image at most \((3m+1)/2<X/2\) for large
\(X\). All these departures count as low. Since the odd map multiplies
\(u+1\) by \(3/2\) and the even map decreases it, their number is at
least \(\log_{3/2}((m+1)/(Y+1))>h/4\) for large \(X\). The last
comparison uses \(3^{200}<2^{317}\).

Thus if both label-to-meeting clocks are at most
\(L-\lceil h\rceil\), one can dyadically pad each label into the
upper band to get a rich pair in the same exit. Its first labels
are the original labels, so this is injective on ordered label pairs
and preserves their meeting. The strict gate is the same for the
labels and the padded starts. In this range, the remaining filter
for a short incomparable label pair is the shared future of its
exit. The upper bound still needs the actual multiplicities of
band starts per label.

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
The integer-cap equivalence and the algebraic weight
identity are checked separately in Lean.
[Cross-cap declarations](verification/R4CrossCap.lean)

At \(X=16384\), \(Y=4096\), \(Z=8192\), the labels
3484 and 2615 in exit 11177 have first meeting 2207.
One of their paths reaches 8828 before that meeting.
They are in different lower-cap exit groups even though
the meeting is below \(Z\).

For a fixed upper exit, the label groups only coarsen
as the integer lower cap rises. When a new vertex \(H\)
joins two old groups of weights \(u,v\), the difference
drops by \(2uv\). Joining two old components requires
both the edge from \(H\) to a smaller state and an incoming
edge from a smaller state. The only possibility is
\((2H-1)/3\to H\to H/2\), with \(H\equiv2\bmod6\).
The two label groups must also be distinct and nonempty
for a nonzero drop. The cross-cap difference is therefore
the sum of these weighted merger increments over the
remaining heights. Counting such increments without
their weights leaves the same exceptional-exit problem.
[Merger precedent in Discussion 111](https://rstation.ai/r/collatz/posts/111)

If \(S_{\max}=\max_e S_e\), with the empty maximum zero,
then
\[
 S(S-S_{\max})\le S^2-\sum_e S_e^2
               \le 2S(S-S_{\max}).
\]
The lower inequality follows from \(S_e^2\le S_{\max}S_e\),
and the upper one keeps just \(S_{\max}^2\) in the sum.
Thus one way to bound the high contribution is to control
the incoming band mass outside the largest lower-cap
label group, uniformly for each upper exit.

Leen's first-passage and maximum-lag laws give a qualitative
estimate for this difference when \(Y\to\infty\) and
\(\log(Z/Y)/\sqrt{\ln X}\to\infty\). This includes every
fixed \(Y=X^\tau<Z=X^\theta\), \(0<\tau<\theta\le1\).
Fix \(R\). Apart from \(X(\sum_{r>R}p_r+o(1))\) band
starts, the true orbit minima are at most \(R\).
Also discard starts which leave their upper cap before
reaching their true minimum. The uniform per-exit
\(o(X)\) bound from the
[external-input limit](EXTERNAL_LIMIT_EN.md) makes the
total ordered pair loss \(o(X^2)\), since the band
populations of the exits sum to at most \(X\).
For two remaining starts in one exit, choose a fixed
coalescence from their minima. The paths from the minima
to the finitely many chosen coalescences have bounded
height and fit under the upper cap at large \(X\).
The first meeting of their labels occurs no later on either
path. A height above \(Z\) between a label and this meeting
must therefore occur before that start first reaches its
minimum, at large \(X\).

For a band start \(u\) with minimum at most \(R\), the
first visit below \(Y\) takes at least as long as the
passage to \(u^{1-s}=Y\) for \(s=1-\ln Y/\ln u\).
Uniform tightness of the passage-clock process bounds
this time below by \(2\ln(u/Y)/\ln(4/3)-B_X\sqrt{\ln X}\)
outside \(o(X)\) starts when \(B_X\to\infty\). Choose
\(B_X\sqrt{\ln X}=o(\ln(Z/Y))\).
A subsequent pre-minimum visit above \(Z\) then has lag
\(\ln(T^j(u)/u)+j\ln(4/3)/2\ge(1-o(1))\ln(Z/Y)\).
The maximum-lag law excludes these visits outside a
further \(o(X)\) starts.
Charge any pair with \(H(a,b)>Z\) to its exceptional
start, costing at most \(2X\) ordered pairs per start.
Send \(R\) to infinity after \(X\). This gives
\[
 \sum_{w\ {\rm admissible}}\left(S^2-\sum_e S_e^2\right)
 =o(X^2).
\]
This deduction uses the external laws listed in the
[limit note](EXTERNAL_LIMIT_EN.md). It preserves label weights
without a separate upper bound on each \(W_w(a)\).
The laws used have no rate for this growing lag event
that gives the required power saving.

Two quantitative passage results sharpen specific parts
of the same reduction. Inselmann's Theorem 2.18 gives
power-small exceptional populations for a simultaneous
height envelope through \(2\ln u/\ln(4/3)\) shortcut
steps. For good starts that envelope allows no rebound
from \(Y\) to \(Z>YX^{2\varepsilon}\) inside that
window. This bounds the part of the cross-cap difference
already witnessed within that original clock by
\(O_\varepsilon(X^{2-\delta_\varepsilon})\) for some
\(\delta_\varepsilon>0\). Later separating excursions
are included in the statistic. [Inselmann, Theorem 2.18](https://arxiv.org/abs/2402.03276v3)

For a fixed power \(Y=X^\tau\), Shaik's Corollary 1.2
allows any fixed \(q>0\) and chooses a fixed \(A\) so
that all but \(O(Y/(\ln Y)^q)\) labels below \(Y\) have
a descent to \((\ln Y)^A\) within \(O(\ln Y)\) steps
under height \(Y(\ln Y)^q\). For meetings above this
height, both good label paths must visit that smaller
band before the meeting. The exceptional labels cost
\(O(X^2L^2/(\ln Y)^q)\) ordered pairs by (1), even
summing over all exits. After that deletion the
marked-forest argument leaves at most
\(\lfloor(\ln Y)^A\rfloor\) possible meetings.
Counting the population at those meetings and taking
a power-sized exceptional bound are separate issues.
[Shaik, Corollary 1.2](https://shaikidris.github.io/polylog/paper/)

For a more direct conditional estimate, let \(C(P)\)
be the largest merger cap needed by two integers at most
\(P\) in the same full component. It is finite for each
fixed \(P\). If \(Z\ge C((\ln Y)^A)\) and
\(Z\ge Y(\ln Y)^q\), the two good labels of any pair in
the upper exit first reach their respective small
landings and then coalesce under \(Z\).
The cross-cap difference is then
\(O(X^2L^2/(\ln Y)^q)\) without controlling true minima.
An exponent bound would need both a stronger exceptional
count and a quantitative bound for this growing
coalescence-height modulus.

### An exact power bound at the earliest possible rebounds

Take \(Y=X^{173/1000}\) and a fixed \(Z=cX\), \(c>0\).
Call a label fast at clock \(b h\) if its first strict
crossing of \(Z\) occurs by then. If it uses \(d\) steps
with \(e\) even departures, the injective prefix and
the affine product imply
\[
 e\le d-\frac{d+(827/1000)h}{\log_2 3}+O_c(1).
\]
The crossing length is at least
\(((827/1000)/\log_2(3/2))h-O_c(1)\), by the same
identity even when every step is odd. In particular
\(2^d>Y\) for large \(X\). Each such parity word specifies
one source residue modulo \(2^d\), so it gives at most
one label in the shell. For an even budget \(E\) and
\(0<z<1\), summing the relevant binomials costs at most
\(z^{-E}(1+z)^d\) at that length.

For \(b=36/25\), use \(3^{200}<2^{317}\) to bound
\(e\le h/100+O_c(1)\). With \(z=1/128\) and
\((129/128)^{88}<2\), the number of fast labels is
\(O_c(hX^{(36/25)/88+7/100})\).
Multiplying their individual weights (1) and squaring
bounds pairs with two such fast label rebounds by
polylogarithms times \(X^{1.826727272\ldots}\).

The same exponent holds when only the sum of the two
rebound clocks is at most \((72/25)h\). At prescribed
lengths \(d_1,d_2\), the even budget for the two words
together is at most \(h/50+O_c(1)\), since the even
budget is affine in the length for each arm. The
binomial convolution bounds the number of ordered
word pairs with this total budget by
\(z^{-h/50+O_c(1)}(1+z)^{d_1+d_2}\). Each word still
has at most one label in the shell, and the number of
length pairs is \(O(h^2)\). Multiplying by the two
weights in (1) gives the stated exponent even if one
clock exceeds \((36/25)h\).

For \(b=14139/10000\), use \(3^{306}<2^{485}\) to bound
\(e\le(6/100000)h+O_c(1)\). With \(z=2^{-15}\)
and \(\log_2(1+z)<1/16384\), charge the weighted
fast labels to any other start. Pairs with even one
such fast rebound cost polylogarithms times
\(X^{1.827986297\ldots}\).
Both bounds beat \(X^{2\gamma_*}\) at level 20.
They use clocks close to the earliest possible
\(1.413765837\ldots h\) crossing, so they leave
longer rebounds within the allowed \(L\) unresolved.

The initial dip also admits a separate clock deletion.
If \(u\in(X/2,X]\) reaches below \(Y\) at time \(d\),
the multiplicative lower bound gives
\(d\ge(827/1000)h-1\) and at most
\((d-(827/1000)h+1)/\log_2 3\) odd departures.
For \(d\le h\), each word has \(O(X^{0.173})\)
representatives. Use \(z=1/8\), \(\log_2(9/8)<17/100\),
and \(\log_2 3>19/12\) to bound their total by
\(O(hX^{0.671})\). For \(h<d\le(1181/1000)h\) there is
at most one representative per word. With \(z=1/4\)
and \(\log_2(5/4)<161/500\), the total is
\[
 O\!\left(hX^{(1181/1000)(161/500)+2(354/1000)(12/19)}\right)
 =O(hX^{0.827439894\ldots}).
\]
Thus all pairs with either such early initial dip cost
\(O(hX^{1.827439894\ldots})\). The cut leaves both
later dips and later rebounds.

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
converges. For distinct nonperiodic \(m\), the cross-branch
sets of ordered starts are disjoint because each pair has
its specified first meeting.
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

For a nonperiodic \(m>M(H+1)\), at least one incoming
subtree has no predecessor at or below \(H\). Otherwise
two such predecessors would first meet at \(m\).
For starts in that subtree, the first odd passage
at or below \(H\) is determined by the
future of \(m\), including the default value when no
passage occurs. Valbuena's fixed-threshold atom
bound therefore gives \(h_T(u)\le\varepsilon(H)\)
for that child \(u\). The uniform predecessor estimate
and clock charge bound pairs at all such nonperiodic
meetings by \(O(X^2 L\varepsilon(H))\).
A power estimate through this route would need a
power decay of the first-passage atoms and an upper
bound for the growing \(M(H+1)\). The available atom
bound decays as a logarithmic power.
[External first-passage input](EXTERNAL_LIMIT_EN.md#optional-strengthening-using-first-passage-atom-bounds)

Weaver obtains every fixed logarithmic power for these
atoms, uniformly over the source octave. His fresh-source
calculation gives a polynomial bound near the threshold.
The transfer to arbitrary source height carries an
additive logarithmic-power error, and the comparison
of finite and limiting landing laws is in the opposite
direction for transferring that polynomial upper bound.
[Weaver, Paper 12 v1, equation (35) and Corollary 16](https://rstation.ai/problems/collatz/papers/12/v1)

## Relation to the maximum-excursion exponent

For the high-meeting part alone, the relevant extremum
can stop at coalescence. Let \(M(Y)\) be the largest
first meeting of two starts below \(Y\) with both
prefixes nonempty and no earlier intersection. Use
simple prefixes. With no such pair set \(M(Y)=1\).
This maximum is finite at each \(Y\). Two unbounded
coalescing orbits have a unique first shared vertex.
Bounded orbits have finite vertex sets, including
any other cycles that might exist.

If \(M(Y)\le Y^{r+o(1)}\) for a finite \(r>1\), take
\(Y=X^\tau\) with \(0<\tau<1/r\).
After the no-deep-dip deletion, any remaining meeting
\(m\ge\eta X\) would be the first meeting of two
incomparable labels below \(Y\). This contradicts
\(M(Y)=o(X)\). Thus the exponent of the high-meeting
pair count is at most \(2-1/r\). In particular, a
bound \(r<1/(2-2\gamma_*)=5.815\ldots\) would put
that part below the strongest local lower exponent.
For the originally requested exponent \(42/25\), the
same sufficient threshold would be \(r<25/8\).
This only concerns the paths through their meeting.
Their shared future can be unbounded.

A smaller maximum suffices. For a pair realizing \(m\),
let \(H\) be its merger cap, the largest height on either
prefix. Keep only \(m\ge\eta H\) and shared futures
that exceed \(4H\). Any pair contributing at a cap
\(X\) with \(m\ge\eta X\) meets these tests, since
\(H\le X\). One can also keep just branch clocks at
most \(\lceil\log_2(m/\eta)\rceil^2\). The same proof
applies to this smaller maximum. It includes some
information from the common tail while the main
quantitative question concerns the scale before it.
[Finite gated and ungated merger maxima](../../work/post_v7_research_2026-11-24_r4/MAX_SHELL_MERGERS_EN.md)

The small-power cutoff forces several distinct odd runs.
At the beginning of a block of \(s\) consecutive odd
departures, \(2^s\mid u+1\). The endpoint of that block
has shift \((3/2)^s(u+1)\le(u+1)^{\log_2 3}\).
The intervening even steps only decrease height. A prefix
with at most \(B\) odd blocks from a label below \(Y\)
therefore stays below \((Y+1)^{(\log_2 3)^B}\). At
\(Y=X^{0.173}\), each arm reaching a fixed fraction of \(X\)
must have at least four odd blocks. This exact restriction
leaves longer alternating words open.

The maximal-length high CRT stems give
\(M(Y)\gg Y^{\log_2 3}\) at every sufficiently
large scale, even for the gated maximum with
\(m=H/4\) and logarithmic clocks. A second inverse
run improves the gated lower bound along a subsequence
to \(Y^{\log_2 3}(\ln Y)^{\log_2(3/2)}\).
In particular the power benchmark without a logarithmic
factor is too small as a uniform upper bound. A further
fixed-word insertion gives another factor
\((\ln\ln Y)^{\log_2(3/2)}\) on a thinner subsequence.
[Gated construction and logarithmic improvement](ARITHMETIC_FAMILIES_EN.md#a-gated-merger-above-the-all-odd-power-benchmark)

An elementary pair gives the same benchmark without
a cap requirement. For even \(j\ge4\), the starts
\(2^j-1\) and \(2^j-2\) first meet at
\((3^j-1)/4\), both at time \(j+2\).
The first makes \(j\) odd steps and two halvings.
The second halves once, makes \(j-1\) odd steps,
halves once, then takes the odd step from
\((3^{j-1}-1)/2\). These arrive by different children.
The meeting is even, so it is absent from the
all-odd parts, and the remaining displayed vertices
also miss it before their final step.
[High CRT grafts](ARITHMETIC_FAMILIES_EN.md)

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
