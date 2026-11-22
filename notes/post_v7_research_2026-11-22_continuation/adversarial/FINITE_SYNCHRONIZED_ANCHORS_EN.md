# Exact synchronized ordinary clocks from finite first-entry anchors

22 November 2026. This paper deduction gives a finite construction
at actual supplied off-parent targets. Its only analytic input
for the clock and count is the bounded-real, fixed-total atom
floor. A later physical path filter can be imposed at its
explicit exceptional-count cost. No histogram limit at the
given target is used.
[Atom floor and one-octave construction](DIRECT_CENTRAL_MARKED_ANTICHAINS_EN.md)

## Finite data and statement

Fix a nonperiodic positive odd unit \(y\), one actual odd parent
\(p\), and an integer \(B\ge\max(y,p,2)\). Let \(\mathcal A\) be
a nonempty finite set of odd units \(a\le B\). For each \(a\),
give an actual finite path first hitting \(y\), off the specified
parent. Here \(a=y\) may be included with zero clock. Write
\(h_a=\tau_y(a)\) for these ordinary clocks, and put
\[
 s=\frac{|\mathcal A|}{B},\qquad
 H=\max_{a\in\mathcal A}|h_a-c_0\ln B|,
 \qquad c_0=\frac3{\ln(4/3)} .
\]
For a dyadic \(X=2^M\) write \(L=\ln X\).
There are absolute constants \(c,C,w>0\) such that if
\[
 L\ge C(1+\ln B+H)^2,\qquad
 |t-c_0 L|\le w\sqrt L,\qquad t\in\mathbb Z ,
\]
then at least
\[
 c\,\frac{sX}{\sqrt L}
\]
distinct odd unit starts in \([X,16X)\) first hit \(y\)
through a parent different from \(p\), all at the exact same
ordinary clock \(t\). They are an inverse antichain. At each
\(a\) their first odd state at most \(B\) is \(a\), so
the \(a\)-subfamilies are disjoint regardless of comparability
of the anchors. Every start is deep and the first
\(\lfloor\log_2v\rfloor\) shortcut departures belong to its
actual arrival.

The starts have raw homogeneous gain at least \(c y/X\)
each. The integer central window contains order \(\sqrt L\)
clocks. Every one works after any prescribed complete-band
mask with total forbidden count at most \(c'sX/\sqrt L\).
For a supplied finite nonperiodic orbit segment, use one \(X\)
meeting all entrance certificates. With any fixed target-wise
masks whose fair fractions tend to zero, all but \(o(\sqrt L)\)
of the common central clocks still work at every target, by
the pooled estimate below. Source sets across targets are
disjoint by the different-last-parent guard. If the original
orbit starts at \(b_0\), the summed relative gain has lower
scale \(b_0(\sum_j s_j)/\sqrt L\).

## First entry and exact unit-scale clock

For each \(a\) choose its odd unit parent
\(r=(2^E a-1)/3\) with
\[
 r\ge\max(8F,3FB+F+1,2B),\qquad r\asymp B .
\]
Indeed, take the least exponent giving the first displayed
lower bound, and then allow the next six consecutive
exponents for the unit congruence modulo nine. Thus
\(E=\log_2(B/a)+O(1)\), with an absolute implied constant
depending on \(F\). Put \(q_a=E+1+h_a\).
In particular \(q_a=h_a+O(1+\ln B)\).

Use \(g=\log_2 3\), \(d=\ln(4/3)\), and
\(n_0=\ln(X/r)/d\), which may depend on \(a\). Fix a common
\[
 K=\left\lfloor\kappa\frac{\ln(X/B)}d\right\rfloor
\]
with small absolute \(\kappa>0\). For the specified \(t\),
choose the unique integer \(n\) for which
\[
 R=\frac{r2^{t-q_a}}{6^n}\in[2X,12X).
\]
Uniqueness and existence use the exact factor six between
consecutive possibilities. Take \(D=t-q_a-K-n\). These
choices give
\[
 \begin{split}
 R&=\frac{r2^{D+K}}{3^n},\\
 D+K&=\log_2(X/r)+g n+\epsilon,\qquad
       \epsilon=\log_2(R/X)\in[1,\log_2 12),\\
 n-n_0&=\frac{t-q_a-c_0\ln(X/r)-\epsilon}{1+g}.
 \end{split}
\]
Thus \(n-n_0=O(w\sqrt L+1+\ln B+H)\), with absolute
constants, and it is a sufficiently small fixed multiple
of \(\sqrt L\) by the chosen hypotheses. The interval
\([2X,12X)\) leaves height slack while allowing every
integer clock. A nominal interval of ratio two need
only contain a subset of the clocks.

Keep any prescribed length-\(K\) prefix beginning with
one and having \(m\) ones with \(|2m-K|\le a_0\sqrt{n_0}\),
for a small absolute \(a_0>0\). Set \(k=n-m\) and
\(h=m+1\). The exact relation
\[
 D-2k=(2-g)(n_0-n)+(2m-K)+\epsilon
\]
gives \(|D-2k|\le\sqrt k\) and \(h\le\delta k\) once
\(w,\kappa\) are sufficiently small and \(C\) large.
The first bit is one for half of the prefixes. The
odd-count condition loses at most
\(K/(a_0^2 n_0)\) by fair variance, so the two conditions
have an absolute positive fair fraction.

Apply the residue construction of the one-octave lemma.
For completeness, if \(C_w\) is the affine numerator of
the programmed prefix, define its required base-source
residue \(z\) by
\[
 2^Kz\equiv C_w+3^m\pmod{3^{m+1}}.
\]
Use the atom floor at beta residue
\(r-3^k2^{-D}z\bmod3^{k+m+1}\), which is a unit.
It gives positive odd base sources \(x\equiv z\)
and the integral odd unit starts
\[
 v=\frac{2^Kx-C_w}{3^m}
   =R(1-\beta/r)-C_w/3^m .
\]
The stipulated odd state after \(K\) shortcut departures
makes the last gap exact. All these starts are in \([X,16X)\),
because \(\beta/r\le1/8\), the relative intercept loss
is at most \(3^K/X=o(1)\), and \(2X\le R<12X\).

To verify first entry at \(a\), let \(\beta_i\) be the
partial outward offset at a base stage \(i\ge1\), and put
\(A_i=3^i/2^{D_i}\). The identity
\(A_i=3(\beta_i-\beta_{i-1})\) gives \(0<A_i\le3F\).
Every recovered base odd state before the edge to \(a\)
has height
\[
 \frac{r-\beta_i}{A_i}>\, B,
\]
as does \(r\) itself. Full inverse congruence implies
integrality at each stage, and subsequent oddness and exact
valuation follow from the affine inverse equation.
Every shortcut state in the programmed prefix is at least
\(v2^{-K}> B\), for small \(\kappa\) and the assumed
cutoff. The initial odd landing at \(a\) therefore occurs
only after the last entrance edge. Any even state in that
edge has no effect on first \emph{odd} entry. The supplied
suffix from \(a\) then gives the required actual first
arrival and mark. If \(a=y\), the last odd parent is the
bridge \(r>B\ge p\), and the certified suffix is empty.

The count for each prefix is at least
\[
 c_1\frac{2^D}{3^{k+m+1}\sqrt k}
       =\frac{c_1R}{3r2^K\sqrt k}
       \ \ge\ c\frac{X}{B2^K\sqrt L}.
\]
The ordinary clock is precisely \(D+K+n+q_a=t\).
Distinct prefixes or base words give different starts
by determinism of the trajectory and the clocks at
that anchor. Different anchors have different first
odd landing values. Summing the positive-fraction
prefixes and all anchors proves the count.

The common ordinary clock forbids comparison between
any two distinct sources before their actual first
hit at \(y\). Comparison after \(y\) would force a return
of the nonperiodic \(y\). The odd depth is at least \(n\),
which is of order \(L/d\) and exceeds \(\log_3y\).
Similarly \(D+K\) is of order \(2L/d\), hence exceeds
\(M+3\) with a fixed margin. The full departure bits
of these four dyadic source bands all belong to the
actual path. The published first-arrival correction
bound supplies the gain lower bound. For observed
segments the correction is positive, so their
homogeneous gain is at most \(y/b_0\).
[Published first-arrival correction](https://doi.org/10.5281/zenodo.24284425)

## Prefix and path restrictions

One may include the two fixed tests \(F_i\le R_*/4\)
for \(i\le K\) and \(F_i\le1/16\) for \(J\le i\le K\),
where \(F_i=3^{J_i}/2^i\) is the homogeneous parity
factor and \(J_i\) counts its odd departures.
For suitable absolute \(R_*,J\), these tests remove
only a fixed small fair fraction. The first uses the
mean-one martingale inequality and the second uses the
summed fractional-moment estimate. This is compatible
with the count constraint for small \(\kappa\).
On the four complete dyadic bands, the remaining
unconditioned failures of the late test through the
full departure precision have combined count
\(O(X\rho^K)\) for some absolute \(\rho<1\).

A physical filter with additional failure count at most
\(C X^{1-\xi}\), \(\xi>0\) fixed, can be enforced by
deleting its failures. Both deletions are small relative
to \(sX/\sqrt L\) for sufficiently large \(C\) in the size
hypothesis, since \(s\ge1/B\). To apply a quantitative
descent witness, require its first-block correction
and the above parity tests to bound the ordinary peak
by an absolute multiple of \(X\), and the remaining
blocks to have sublinear height. It suffices that the
ordinary witness reaches a sublinear power of \(X\)
early enough that the time still needed for the selected
\(t\) gives a sublinear height even under fourfold
growth per ordinary step. If arrival precedes the
witness, the same path cap applies through arrival.
These are separate written path estimates beyond the
atom hypothesis.

## Pool masks over the entire common clock window

Let \(I\) be the common central integer clock window for a
supplied finite segment, using an absolute smaller \(w\) if
needed. It has \(|I|\asymp\sqrt L\). Let \(N_j(t)\) count the
selected sources at target \(j\) and time \(t\) after any
power-exception path filter and before the prescribed masks.
For large enough \(L\), the power-exception-count bound costs
less than \(c s_jX/(2\sqrt L)\) at each time, since
\(s_j\ge1/B_j\) and \(\ln X\ge C(1+\ln B_j)^2\).
Thus \(N_j(t)\ge c_2 s_jX/\sqrt L\) uniformly on \(I\).

For each target use a mask fixed across \(t\), with fair
fraction at most \(m_j(X)\) in each intersecting complete
dyadic source band. Count its discarded sources at time
\(t\) by \(b_j(t)\). The same integer start can have only
one first-arrival time at that target, so
\[
 \sum_{t\in I}b_j(t)\le C_*X\,m_j(X).
\]
The constant accounts for the four source bands. Consequently
\[
 \sum_{t\in I}\sum_j\frac{b_j(t)}{s_jX/\sqrt L}
 \le C_*\sqrt L\sum_j\frac{m_j(X)}{s_j}.
\]
Every clock at which some target loses more than half of its
guaranteed count contributes at least \(c_2/2\) to the
left-hand sum. The number of such clocks is at most
\(C'\sqrt L\sum_j m_j(X)/s_j\). For fixed finite entrance
certificates, \(m_j(X)\to0\) at every target leaves
all but \(o(\sqrt L)\) central clocks. More generally a
sufficiently small total \(\sum_j m_j(X)/s_j\) guarantees
one common clock. No extra factor \(1/\sqrt L\) is needed
in the individual target mask fractions in this pooled use.
[Finite clock-selection arithmetic](../verification/FiniteClockSelection.lean)

The first-height-exit application uses the same exact-clock
counts with a fixed initial \(10^{e-1}\) prescription and
a uniform late \(F_i\) bound. There is then no motion of the
chosen sources or their clock values after mask pooling.
[Actual first-exit version](ACTUAL_HEIGHT_EXIT_MASS_EN.md)

## Soft synchronization from unequal suffix clocks

For fixed \(t\), loosen the log-square condition to
\(X\ge B^A\) for sufficiently large fixed \(A\), and
retain anchors with
\[
 |\nu_a|\le\eta L,\qquad
 \nu_a=t-q_a-c_0\ln(X/r),
\]
where \(\eta>0\) is a sufficiently small absolute
constant. The \(n,D,R\) choices and source range stay
the same. Instead of the fair centered prefix window,
use
\[
 |2m-K-(2-g)(n-n_0)|\le a_0\sqrt{n_0}.
\]
As above this keeps the base atom central. Its fair
fraction, even after the two fixed prefix tests, is
at least \(c\exp(-C\nu_a^2/L)\). This follows by the
Bernoulli tilt calculation in the one-octave lemma
with mean \(1/2+(2-g)(n-n_0)/(2K)\); either sign of
the tilt works in a fixed small neighborhood of
one half. In that neighborhood the two fixed tests are
paid by the uniform fractional-moment geometry. The extra \(O(1)\) rounding discrepancy in
\(n-n_0\) is absorbed in the constant.

Consequently the finite exact-clock antichain count
has lower bound
\[
 \frac{cX}{B\sqrt L}
       \sum_{\substack{a\in\mathcal A\\|\nu_a|\le\eta L}}
                   \exp(-C\nu_a^2/L).
\]
This bound uses the witnessed suffix clocks individually.
It allows discarding a few anchors with much larger delays
without making their delays the size requirement for all
the others. Any mask or independent path-filter failures
must be charged against this reduced total. No absolute
density estimate for unverified anchors is used.

## Use with finite entrance certificates and prior results

From a verified set of \(m\) distinct odd starts in
\([b,2b)\) reaching \(y\) off parent, rescue a nonunit
start \(v\) by \(a=4v+1\), and take \(a=v\) for unit
starts. The ranges of the two choices are disjoint,
and each choice is injective. The rescued start is
a unit, has the same next odd state, and adds exactly
two ordinary steps to the path after its first odd
departure. If \(b>\max(y,p)\), the first-arrival mark
is unchanged. Taking \(B=\lceil8b+2\rceil\) gives
\(s=m/B\), an absolute multiple of the witnessed odd
octave fraction. The construction then derives the
finite synchronized catalogue directly from the
witnesses.

The earlier uniform landing atoms already give a
finite \(cX/B\) count of first odd entries at each
prescribed \(a\le B\), with clocks over many central
rows. Here count and height are arranged on one exact
ordinary clock, with extra prescribed source prefix
bits, a verified suffix, and an absolute loss of
order \(\sqrt{\ln X}\) in the width. The external
fate–phase law gives another synchronized catalogue
proportional to the limiting off-parent increment,
with an asymptotic pointwise profile. The present
estimate is finite in explicitly verified entrance
data and does not estimate that limiting increment.
[Weaver #12 v1, Theorem 14 and Corollary 16](https://rstation.ai/problems/collatz/papers/12/v1) ·
[Leen, ordinary clock lattice, Theorem E](https://doi.org/10.5281/zenodo.23252397) ·
[Earlier fate–phase route](../literature/SYNCHRONIZED_OFF_PARENT_CLOCKS_EN.md)

## Exact ratio six with a single bridge

There is a variant keeping one fixed bridge \(r\) per anchor
and locating all the selected sources in \([X,6X)\), still
for every central integer clock. It uses the same atom input
in two separated ranges of real offsets. The bridge height
constants below may increase by an absolute factor.

Let \(s_w\) be the requested unit residue of \(\beta_w\) at
depth \(k\) and extra precision \(h\). It satisfies
\(s_w\equiv r\bmod9\) for \(k\ge2\). Choose \(e\in[1,6]\)
for which \((2^e s_w-1)/3\) is integral and a unit modulo
three. The choice depends only on \(r\bmod9\). Take an
absolute integer \(l\) with
\((1+3F)2^{-6l}\le1/4\).

Apply the atom input at depth \(k-1\), total \(D-e\)
and residue \((2^e s_w-1)/3\bmod3^{k+h-1}\), then
prepend the outward letter \(e\). The resulting offsets are
\[
 \beta=2^{-e}(1+3\beta')\ge2^{-e},\qquad
 \beta'\le F .
\]
One can instead use \(e'=e+6l\), which has the same
modulo-nine validity. Prepending \(e'\) gives
\(\beta\le2^{-e}/4\). The resulting word counts in both
cases remain at least an absolute multiple of
\(2^D/(3^{k+h}\sqrt k)\), since both letters are bounded.
The known \(O(1)\) changes to the total and depth can be
absorbed by using the central atom condition with
\(|D-2k|\le\sqrt k/2\) before the changes and a margin
in \(h\le\delta k\). The enlarged universal bound
\(F_*=1+3F\) on these offsets also gives the same
physical first-entry guard when choosing \(r\).

Choose \(n\) so \(R_0=r2^{t-q_a}/6^n\in[X,6X)\), and set
\(\lambda=2^{-e}/(2r)\). The prefix intercept relative
to \(R_0\), and relative to \(6R_0\), is at most
\(3^K/X\le2^{-e}/(4r)\) for the stated onset.
If \(R_0\ge X/(1-\lambda)\), use the small offsets.
Then \(v\ge R_0(1-\lambda)\ge X\) and \(v<6X\).
If \(R_0<X/(1-\lambda)\), use the row \(n-1,D+1\),
whose nominal radius is \(6R_0\) and whose exact clock
is still \(t\). The large offsets give
\[
 v\le6R_0(1-2\lambda)<6X .
\]
The total relative loss is at most \(1/4\), by the
choice of bridge, so \(v\ge (3/4)6R_0>X\).
The adjacent row costs only a bounded change to the
centrality inequalities. For each anchor all prefixes
use the same row choice, as \(R_0,\lambda\) are independent
of the prefix. Distinct words and first-entry anchors
retain their earlier disjointness.

This supplies the exact-clock result on every wider fixed
ratio as well. The shorter source range changes only the
absolute constants in the mask and path counts. The ratio
cannot be decreased in a theorem covering all supplied
finite segments.
[Actual narrow-band obstruction](SHARP_COMMON_CLOCK_HEIGHT_RATIO_EN.md)
