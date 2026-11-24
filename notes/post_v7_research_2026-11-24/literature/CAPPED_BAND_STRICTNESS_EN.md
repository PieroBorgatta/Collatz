# The capped optimum is strictly between two natural cuts

24 November 2026. In every nonempty comparable source band,
a physical ordinary peak cap still permits a strict improvement
over the complete first-exit layer. It also forces a strictly
positive loss from the total eligible band mass. Both statements
use one finite near-resonant valuation word. A cyclic reordering
makes its intermediate heights fit below the cap.
[Capped charge coefficient](../CAPPED_CHARGE_EN.md) ·
[First-exit trace law](../../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md) ·
[Earlier unfiltered narrow-band bounds](../../post_v7_research_2026-11-22_continuation/literature/NARROW_BAND_DEFICIT_EN.md)

Fix a marked nonperiodic odd target \(y\) with positive weighted
odd mean \(\Lambda\). Take integer \(X\to\infty\), band ratio
\(R>1\) and cap \(3bX\) on the physical ordinary orbit before
first arrival at \(y\), where \(b>1\). Write \(R'=\min(R,b)\).
An eligible source must have scaled height below \(R'\),
up to vanishing boundary errors, since its first ordinary
image is \(3v+1\). Let \(K_b(R)\) be the limiting optimum
in units \(y\Lambda\). Put
\[
 F_j=3^j2^{-(A_1+\cdots+A_j)},\qquad
 q_b(z)=\Pr\{zF_j<b\ \text{for every }j\ge1\},\qquad
 q(z)=q_1(z),
\]
where the \(A_i\) are independent with
\(\Pr(A_i=e)=2^{-e}\). The total eligible mass and the complete
first-exit layer in the band have coefficients
\[
 M_b(R)=\frac13\int_1^{R'}q_b(z)\,\frac{dz}{z},\qquad
 K_{\rm exit}(R')=\frac13\int_1^{R'}q(z)\,\frac{dz}{z}.
\]
The formula for the total mass follows from the same finite
parity and residue transfer with the actual late-height bound.
All odd exits after the first high odd vertex lie below \(X\)
in the forward direction toward the target, so the exit layer
is eligible precisely on this truncated interval. As elsewhere,
the factor \(1/3\) comes from odd parity and ternary units.

## A finite word that stays below its higher endpoint

Let \(G=3^n/2^D\), with \(n\ge1\) and \(D\ge n\).
Take any composition of \(D\) into \(n\) positive valuations.
Write \(S_i\) for the partial sums of its forward
log increments \(\ln3-e\ln2\), starting at \(S_0=0\).
Rotate the word immediately after an index maximizing
\(S_i\) among \(0\le i<n\). Every rotated partial
sum before wraparound is at most zero, including a possible
bound by \(\ln G\) at the wrap itself. After wraparound
it is at most \(\ln G\), since the remaining prefix sum
is no larger than the maximizer. Thus every rotated
partial multiplier is at most \(\max(1,G)\).

On the single exact valuation cylinder the true odd iterates
have these homogeneous multipliers and fixed affine constants.
On the interior of any scaled height interval where both
endpoints are below \(b\), their positive cap margins
eventually dominate the fixed affine constants. The whole
finite connecting path then fits under \(3bX\), including the
ordinary odd images and all intermediate halvings.

## Improving the exit layer under the cap

Choose \(G\in(1,R')\) from such a word. Irrationality of
\(\ln3/\ln2\) gives positive near-resonances of arbitrary
small size, with \(D\ge n\). Write the outward inverse
source at endpoint \(u\) as
\[
 v=(2^D u-C)/3^n .
\]
Its integrality specifies one class for \(u\) modulo
\(3^n\). The additional condition \(3\nmid v\) keeps two
of its three lifts modulo \(3^{n+1}\), since \(2^D\)
is a unit. The corresponding \(u\) is a unit as well,
since it is the image of an odd departure. These congruences
give the actual inverse word, with all states positive
for sufficiently large endpoint height.

For a true first-exit endpoint \(u\), take \(u/X\) in
the interior of \((G,R')\). The new source \(v\) is in
the same band, and the rotated connecting word is cap-safe.
The suffix after \(u\) already remains below \(X\) at
odd states. Therefore \(v\) also meets the cap, has the
same marked arrival, and its raw gain is exactly \(G\)
times the gain of \(u\). Replacement at different \(u\)'s
preserves incomparability because the complete first-exit
layer is an antichain and each replacement is in its
own inverse subtree. The exact weighted first-exit law
in the two classes modulo \(3^{n+1}\) gives
\[
 K_b(R)\ \ge\ K_{\rm exit}(R')
       +\frac{G-1}{3^{n+1}}\int_G^{R'}q(z)\,\frac{dz}{z}
 \ >\ K_{\rm exit}(R').                                    \tag{1}
\]
Here \(q(z)>0\) throughout the interval. For instance a
large enough first valuation reduces the height below
\(1/2\), and the mean-one product martingale has probability
at least \(1/2\) of keeping every later value below one.
This extends the particular one-edge replacement in the
dyadic example to every nonempty band under its ordinary cap.

## A positive deficit from the eligible mass

Write \(L'=\ln R'\) and use the same near-resonance depths
as for an uncapped band,
\[
 m_s=\min\{n\ge1:\ \exists D\ge n,\quad
                     0<|n\ln3-D\ln2|<s\}.
\]
Put \(\rho_{\rm g}=\sqrt3/(2\sqrt2-1)<1\). Choose any
\(D\) witnessing \(n=m_{L'/2}\). Then
\[
 \frac{L'}{48R'2^D}\ \le\ M_b(R)-K_b(R)\ \le\
 \frac{L'\sqrt{R'}}{3(1-\rho_{\rm g})}\rho_{\rm g}^{m_{L'}}.
                                                               \tag{2}
\]

For the upper estimate retain all cap-eligible sources
whose later odd path avoids the effective band. They form
an antichain. A lost source has a later comparability in
\([X,R'X)\). In the model a return forces
\(|\ln F_j|<L'\), hence \(j\ge m_{L'}\). Since
\(\mathbb E\sqrt{F_j}=\rho_{\rm g}^j\), the union bound
over the return clocks costs at most
\(\sqrt{R'}\rho_{\rm g}^{m_{L'}}/(1-\rho_{\rm g})\).
The actual fixed-word transfer and late-high bound justify
that model calculation on the whole limit.

For the lower estimate take the rotated word of this
total \(D\) and look at a source \(v\) and its later
endpoint \(u\) in \([X,R'X)\). The log length of the
overlap in \(v/X\) is \(L'-|\ln G|>L'/2\). The word has
probability \(2^{-D}\) conditional on the initial odd
bit, including its exact final odd state. Restrict to
unit starting values and to a cap-safe suffix from \(u\).
For all \(z\le b\), the latter fair probability satisfies
\[
 q_b(z)\ge\sum_{e\ge2}2^{-e}(1-3\,2^{-e})=\frac14 .
\]
Indeed the first valuation \(e\ge2\) reduces the height
by at least that fractional amount, and Doob's bound on
the mean-one product gives the asserted lower probability
for the remaining future. Weighted finite transfer yields
the initial endpoint mass of these pairs by integrating
\((y\Lambda)/(3\,2^D)\) times \(q_b(Gz)\) over the
overlap in \(dz/z\). The earlier rotation gives eligibility
of the entire connecting fragment, so the later cap test
ensures both actual endpoints are eligible.

On the prescribed word each vertex has at most one
outgoing and one incoming pair, by the affine slope.
There is no directed cycle on an actual first-arrival
path to the nonperiodic target. Every component is
a path, and its alternating edges give two matchings.
Their heavier choice has at least half the edge weight
when each edge is charged the lesser of its two raw gains.
This charge is at least the initial raw gain divided by
\(R'\), since the ratio of the two gains is exactly \(G\).
Each antichain omits an endpoint on every matching edge.
Combining the matching factor \(1/2\), \(q_b\ge1/4\),
and the overlap lower bound \(L'/2\) proves the lower
coefficient in (2).

In particular the capped optimum retains almost all eligible
mass as \(L'\to0\), since \(m_{L'}\to\infty\) and
\(M_b(R)\ge L'/12\). The published two-logarithm estimates
from the earlier unfiltered note apply unchanged to the
upper deficit. This is a paper deduction using the height
transfer. The cap and all arrival constraints concern
actual paths to the fixed target.
