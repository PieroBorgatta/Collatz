# Near-neutral bridges quantify the loss from thin band antichains

24 November 2026. Fix the nonperiodic marked odd target and
positive weighted terminal mean in the comparable-band
optimum. The loss from the eligible mass has the exponential
rate of a near-neutral sum of independent valuations. A
confinement argument produces enough cap-safe bridges while
keeping their reverse multiplicities subexponential.
[Narrow-band deficit from one bridge](../../post_v7_research_2026-11-22_continuation/literature/NARROW_BAND_DEFICIT_EN.md) ·
[Capped band and exact transfer](../literature/CAPPED_BAND_STRICTNESS_EN.md)

## A weighted near-resonance sum

Use any physical cap \(3bX\) with \(b>1\), including the
uncapped convention \(b=\infty\). Let \(R_* =\min(R,b)\),
\(\delta=\ln R_*\), and suppose \(0<2\delta<\ln2\). Write
\(\mathcal D_b(R)=M_b(R)-K_b(R)\) for the difference between
the limiting total eligible unit mass and the optimum
antichain coefficient in units \(y\Lambda\). Define
\[
 a=\log_2 3,\qquad
 I=a\ln2-a\ln a+(a-1)\ln(a-1)>0.
\]
For each \(m\ge1\) there is at most one integer \(D_m\ge m\)
with \(|\Delta_m|<\delta\), where
\(\Delta_m=m\ln3-D_m\ln2\). Sum only over those clocks and set
\[
 W(\delta)=\sum_m (\delta-|\Delta_m|)m^{-1/2}e^{-I m}.
\]
Let \(N=m_{\delta/2}\) be the first odd count admitting such a
resonance with \(|\Delta_N|<\delta/2\).
There are absolute \(c,C>0\) such that
\[
 c e^{-C N^{1/3}}W(\delta)
 \le \mathcal D_b(R) \le C W(\delta).                       \tag{1}
\]
The constants are independent of \(R,b\) in the stated range.
In particular the relative loss has this rate even when the
first allowed resonance is arbitrarily close to the band
boundary. Limits first hold the height ratio and cap fixed
while \(X\to\infty\).

For the upper bound keep every eligible source whose later odd
states avoid the effective band. These are incomparable. An
omitted source has a later visit to the same band. In the
valuation model with \(\Pr(E=e)=2^{-e}\) for \(e\ge1\), the
return at depth \(m\) and initial log coordinate \(\ln z\)
requires \(0\le\ln z<\delta\) and
\(0\le\ln z+m\ln3-D_m\ln2<\delta\). The overlap length is
exactly \(\delta-|\Delta_m|\). Uniformly for
\(|D_m-am|<1/2\), the fixed-total probability is
\[
 \binom{D_m-1}{m-1}2^{-D_m}\asymp m^{-1/2}e^{-I m}.          \tag{2}
\]
This follows by Stirling, with the finitely many small
admissible pairs included in the constants. The finite
actual-word transfer gives the bound for finitely many
clocks. The relative late-high estimate applies because the
band begins at \(X\), so the entire omitted mass obeys the
sum bound. Ignoring the cap on future states only increases
this upper bound.

## Geometric bridges with bounded partial deviations

Fix any pair \((m,D)\) with \(|m\ln3-D\ln2|<\delta\).
Change measure to independent \(E_i\) with
\[
 \Pr_a(E_i=e)=a^{-1}(1-a^{-1})^{e-1},\qquad e\ge1.
\]
These variables have mean \(a\) and fixed finite variance.
On an entire composition with sum \(D\), the ordinary and
tilted probabilities have ratio
\[
 \frac{2^{-D}}{a^{-m}(1-a^{-1})^{D-m}}=e^{-I m+O(1)}.        \tag{3}
\]
Write \(H=m^{1/3}\). For absolute \(c,C>0\), the tilted
probability of the simultaneous events
\[
 \sum_{i=1}^m E_i=D,\qquad
 \max_{0\le j\le m}\left|\sum_{i=1}^j(E_i-a)\right|
                    \le C H
\]
is at least \(cH^{-1}e^{-Cm/H^2}\).

Here is an elementary block proof. For large \(m\), partition
into blocks of length \(\ell=\lfloor H^2\rfloor\), leaving
one final block of length in \([\ell,2\ell)\). Keep the
cumulative deviation at each early block end in
\([-H/4,H/4]\). If the previous end is in this interval,
the allowed incremental end interval contains one of
\([-H/4,0]\) and \([0,H/4]\). The tilted local probability
of each permitted lattice point within this distance of
its mean is comparable to \(1/H\) by the negative-binomial
mass formula and Stirling. Thus the desired end interval
has probability at least a fixed \(p_0>0\). The probability
that the largest absolute partial deviation within the block
exceeds \(C_0H\) is at most
\(\ell\operatorname{Var}_a(E_i)/(C_0H)^2\), by the maximal
inequality for sums of independent centered variables.
For a fixed large \(C_0\) the intersection has probability
at least \(p_0/2\), uniformly at each such block.

For the last block prescribe the one integer total that
gives sum \(D\). Its deviation from the mean is at most
\(H/4+1/2\), and its local tilted probability is \(\gg H^{-1}\).
On either half of that block the conditional law given the
prescribed full sum is bounded by a fixed multiple of the
unconditional law. Indeed the ratio for any half-block path
is the probability of the required total of the other half
divided by the complete-block prescribed-total probability.
The denominator is \(\gg H^{-1}\); the numerator is at
most \(O(H^{-1})\) at every lattice point. The latter bound
also follows by the negative-binomial formula and Stirling
at its mode. Apply the maximal inequality to the first
half and to the reversed second half. With conditional
probability at least one half, both centered partial maxima
are at most \(C_1H\), for fixed sufficiently large \(C_1\).
The full centered endpoint is \(O(H)\), so both halves keep
the cumulative deviation \(O(H)\). Multiplying the block
probabilities proves the claim. Smaller \(m\) are absorbed
in the absolute constants.

## Cap-safe rotation and inverse multiplicity

Put \(S_j=j\ln3-(E_1+\dots+E_j)\ln2\). Rotate each
concentrated word immediately after a maximizer of
\(S_i\) among \(0\le i<m\). Each resulting partial log
multiplier is at most \(\max(0,\Delta_m)\) by the elementary
rotation argument. Its absolute value is at most \(O(H)\),
since it is a difference of two original partial sums,
with a possible addition of \(\Delta_m\). The rotation is
at most \(m\)-to-one and preserves the probability \(2^{-D}\)
of each word. By (3) the resulting set has ordinary
probability at least
\[
 c(mH)^{-1}\exp(-I m-Cm/H^2).
\]

Write the actual odd endpoint as
\[
 u=\frac{3^m v+B}{2^D},\qquad
 \frac{B}{3^m}=\frac13\sum_{j=0}^{m-1}e^{-S_j}.
\]
Thus the distinct affine constants obey
\(0<B/3^m\le (m/3)e^{C H}\). At fixed \((m,D)\) the
constant \(B\) identifies the valuation word. In fact an
odd exact endpoint gives
\(3^m v+B\equiv2^D\pmod{2^{D+1}}\), with a unique
solution modulo \(2^{D+1}\); this residue determines all
shortcut departure bits including the final odd bit. The
usual valuation-cylinder bijection supplies an actual
residue for each composition. For a fixed endpoint \(u\),
integrality requires \(B\equiv 2^D u\pmod{3^m}\).
Consequently the number of chosen word-predecessors of
\(u\) is at most \(1+(m/3)e^{CH}\). Each source has at most
one successor in this graph since all words have the same
odd depth.

Restrict sources to the interior overlap where \(v/X\)
and \(u/X\) are both in the effective band. Rotation makes
the whole connecting path cap-safe on every compact
subset of this overlap, since its finite positive-affine
errors are fixed and all homogeneous odd heights stay below
the larger endpoint. The first physical odd image is
\(3v+1\), and each intervening halving reduces height, so
the same interior margin guarantees the ordinary cap.
Every odd height in the fixed connecting fragment tends
to infinity with \(X\); hence the original fixed marks
are preserved between the endpoints. Terminal eligibility
of \(u\) gives eligibility of \(v\) as well. In the weighted
fixed-word transfer, the remaining cap-safe probability
at \(u/X=z\le b\) is at least \(1/4\). This follows by
choosing first future exponent \(e\ge2\) and applying the
maximal bound to the mean-one homogeneous multiplier
martingale, giving
\(\sum_{e\ge2}2^{-e}(1-3\,2^{-e})=1/4\).
The uncapped future probability is one.

Each edge joins two comparable eligible starts and forces
at least one of them to be omitted by any antichain. Charge
an edge the lesser exact gain of its two endpoints. This is
at least \(e^{-\delta}\) times the initial endpoint gain,
because the exact gain ratio is \(3^m/2^D\).
Summing over edges and dividing by maximum total incident
multiplicity bounds the omitted gain from below. Fixed-word
transfer, including the unit restriction at the source,
now gives for each admissible \(m\)
\[
 \mathcal D_b(R)\ge
 c(\delta-|\Delta_m|)\exp(-I m-Cm^{1/3}).                  \tag{4}
\]
Here \(H=m^{1/3}\) balances the confinement term \(m/H^2\)
against the inverse multiplicity term \(H\), and polynomial
losses fit into the absolute exponential constant. All
edges in this argument are actual first-arrival
comparisons, using the cap and mark from the original
optimum.

## At most three governing terms

Every admissible \(m<N\) has
\(\delta/2\le|\Delta_m|<\delta\). Two such residuals of the
same sign would differ by less than \(\delta/2\). Their positive
odd-count difference would give a valid resonance earlier
than \(N\). Indeed the difference of their valuation totals
is at least the odd-count difference, since
\(a>1\), the error is less than \(1/4\) in valuation units
and the total is integral. There are therefore at most
two admissible clocks below \(N\).

Similarly every admissible \(m>N\) has
\(m-N\ge m_{3\delta/2}\), by subtracting \(\Delta_N\) from
its residual. The valuation error of this difference
is less than \(3/4\) and the difference is again no less
than the odd-count difference. The term \(W_N\) at \(N\)
is at least \((\delta/2)N^{-1/2}e^{-IN}\). The tail past
\(N\) obeys
\[
 \sum_{m>N} W_m\le
 \frac{2e^{-I m_{3\delta/2}}}{1-e^{-I}}\,W_N .
\]
The sum of \(W_N\) and the at most two earlier terms
thus approximates \(W\) to relative error
\(O(e^{-I m_{3\delta/2}})\). Choose a largest one of
these terms and write \(m_*\) for its clock. It is a
fixed positive fraction of \(W\), and \(m_*\le N\).
Using (4) at \(m_*\) proves (1) and gives the sharper
exponent \(m_*^{1/3}\).

## The expected offset after minimum rotation

The tilted bridge law with total \(D\) is uniform over
its compositions and invariant under cyclic rotation.
In that law let \(d_i=S_i-\min_{0\le j<m} S_j\) for
\(0\le i<m\). Rotating at location \(i\) with
\(d_i\le x\) makes every new partial log gain at least
\(-x-\delta\), including wraparound. We claim
\[
 \Pr_a(\min_j S_j\ge-x-\delta\mid S_m=\Delta_m)
        \le C(1+x)^2/m.                                    \tag{5}
\]
To see this, divide the bridge into a first third,
an independent middle third and a reversed last third.
The constraint on the last third is a lower barrier
for the centered increments with their signs reversed,
up to an extra \(\delta\) from the fixed endpoint.
Each outer third survives its barrier with probability
at most \(C(1+x)/\sqrt m\). Conditional on those two
thirds, the middle third has at most \(C/\sqrt m\)
probability of the required total, by its maximum
negative-binomial atom. The full conditioning event
has mass at least \(c/\sqrt m\). Multiplying and
dividing gives (5).

For completeness the barrier bound for one third
follows directly from stopping and the atom bound.
For either sign of the centered geometric increment
let \(p_n(x)\) be the probability of staying at or above
\(-x\) through \(n\). Stop on crossing the barrier.
The expected overshoot at this crossing, given the
past and that a crossing occurs, is bounded uniformly.
For bounded negative jumps this is immediate. For the
other sign it follows from the geometric excess above
the first permitted integer beyond the crossing
threshold. Applying the centered martingale identity
at the crossing time or \(n\), whichever comes first,
therefore gives
\[
 \mathbb E[(x+S_n)\mathbf1_{\rm survives}]\le x+C .
\]
Survivors ending above \(\theta\sqrt n\) in the translated
coordinate cost at most \((x+C)/(\theta\sqrt n)\).
To end below that threshold one must first survive
through \(\lfloor n/2\rfloor\). Given this first
half, the remaining sum is required to land in
an interval of length \(\theta\sqrt n\), costing
\(C(\theta+n^{-1/2})\) by the same atom bound.
Choose \(\theta\) small and then \(n\) sufficiently large
so this coefficient is below \(1/(2\sqrt3)\).
Induction in the resulting two-term inequality gives
\(p_n(x)\le C(1+x)/\sqrt n\), enlarging the constant
for the finite remaining \(n\). This proves the
barrier estimate used in (5) for both signs.

Cyclic invariance and (5) now imply
\[
 \mathbb E_a[\#\{i:d_i\le x\}\mid S_m=\Delta_m]
                   \le C(1+x)^2 .
\]
Integrating this estimate against \(e^{-x}\,dx\)
bounds the expected sum of \(e^{-d_i}\) by an
absolute constant. The rotated log gains from a
minimum are the \(d_i\) in cyclic order, with
possibly \(\Delta_m\) added beyond the wrap. Hence
the conditional expected offset \(B/3^m\) after
minimum rotation is \(O(1)\).

## The cap also reduces the upper deficit

For finite \(b\) put \(g=\ln(b/R_*)\). The same barrier
argument gives a cap-sensitive upper estimate
\[
 \mathcal D_b(R)\le
 C\sum_m W_m\min\{1,(1+g)^2/m\}.                            \tag{6}
\]
Indeed the eligible source discarded by the
no-later-band-visit antichain must make a comparison
with both endpoints in the effective band while
every intervening homogeneous odd state stays
below the cap. With start coordinate \(z\) and
gain \(G=e^{\Delta_m}\), these intervening log gains
must be at most \(\ln(b/z)\). The first third
therefore keeps a one-sided upper barrier with
slack \(\ln(b/z)\). Reversing the last third
gives an upper barrier with slack \(\ln(b/(zG))\).
Both slacks are nonnegative and at most \(g+\delta\)
on the overlap. Condition on the exact total and
use the same middle-atom bound as in (5).
This gives a conditional probability at most
\[
 C(1+\ln(b/z))(1+\ln(b/(zG)))/m
\]
and also the trivial bound one. Conditional on
the total, the tilted and fair word distributions
are the same. Summing the ordinary probabilities
over returns and integrating over the overlaps
proves (6). At any finite comparison horizon
this argument uses the exact actual-word transfer
off real boundaries. The same late-high bound
justifies all clocks.

The sum in (6) also has at most three governing
terms with the earlier exponentially small
relative tail. Its new multiplier is nonincreasing
in \(m\), so the tail past \(N\) costs no more
relative to its own \(N\) term. For fixed cap
margin, (6) includes an extra factor of order
\(1/m\) at every possible comparison clock.

## Increasing the margin below the cap

Suppose \(g=\ln(b/R_*)\) exceeds a sufficiently large
absolute constant. Use the same tilted block proof with
\(H\) comparable to \(\min(\sqrt m,g/C_*)\), where \(C_*\)
is a sufficiently large absolute constant. The centered
path has range \(O(H)\), with the same tilted lower
probability \(cH^{-1}e^{-Cm/H^2}\).
Rotate immediately after a minimum of the prefix log
gains instead. Now every rotated prefix is at least
\(\min(0,\Delta_m)\). Its largest possible log multiplier
is less than \(g\) by the range bound and the choice of
\(C_*\), so the fragment still fits below the cap.
Conditional on the exact total, the strip requirement
has probability \(p\ge c\exp(-Cm/H^2)\). This uses
the local upper mass \(O(m^{-1/2})\) and \(H\le\sqrt m\).
The expected-offset bound shows that a fraction at
least \(p/2\) can satisfy the strip requirement and
also have \(B/3^m\le C/p\). Indeed Markov
bounds the probability of larger rotated offset by
\(p/2\), with an absolute choice of \(C\).
The resulting indegree is \(O(1/p)\).
The same edge argument, including rotation loss
at most \(m\), yields a lower bound by
\[
 c\,W_m\,m^{-1}
       \exp\left[-C\max(1,m/g^2)\right].
\]
For no cap the same bound with \(g=\infty\) follows
from (2) and the expected-offset bound alone.
Taking the term at \(m_*\), the global
deficit is at least
\[
 c W(\delta)\max\left\{
       e^{-C m_*^{1/3}},
       m_*^{-1}\exp\left[-C\max(1,m_*/g^2)\right]\right\}
\]
when the positive margin satisfies the stated cutoff,
including \(g=\infty\). In particular an available
cap ratio \(b/R_*\) of order \(\exp(c_0\sqrt{m_*})\)
for a sufficiently large absolute \(c_0\) gives the
polynomial lower comparison with \(W\).

The paper deduction uses the previously established
weighted actual transfer. The confinement and graph
steps have no extra number-theoretic assumptions about
the log ratio.

An independent finite replay enumerated 47,180 exact
compositions in eleven near-resonant depth-total slices.
It checked rotation, affine injectivity and largest
inverse classes, and replayed 4,468 distinct cap-safe
words as actual positive odd paths. A further 33 exact
rational band ratios gave 8,068 checks of the resonance
spacing, with two earlier admissible clocks attained.
The same executable computes the mean minimum-rotated
offset in each enumerated slice. Normal and optimized
Python gave identical outputs. The concentration and
offset estimates for general depth are paper proofs.
[Exact finite replay](../../../work/post_v7_research_2026-11-24/exits/check_near_neutral_band_bridges.py)
