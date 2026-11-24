# A Gaussian window multiplies the comparable-band optimum

24 November 2026. Restricting actual first-arrival times
to a fixed central Gaussian window multiplies the optimal
antichain gain by its Gaussian probability. It also
determines the clock law of every asymptotically optimal
catalogue. The result applies with an ordinary peak cap
and with a canonical trace payoff of at most linear growth.
[Comparable-band optimum](../CAPPED_CHARGE_EN.md) ·
[Trace payoffs and uniform antichain tails](../TRACE_PAYOFF_ANTICHAINS_EN.md) ·
[Earlier marked Gaussian first-exit law](../../post_v7_research_2026-11-22_continuation/literature/HEIGHT_EXIT_CYLINDER_LAW_EN.md)

Fix the actual nonperiodic odd target \(y\), a full or
off-parent mark of positive weighted mean \(\Lambda\),
a band \([X,RX)\), and an optional cap \(3bX\) with
\(b\ge R\). Let \(h(v)\) be the canonical trace and let
\(g:[0,\infty)\to[0,\infty)\) be a Lipschitz payoff.
Write \(K_g(R;b)\) for the universal limiting optimum
with objective weights \(\Omega_y(v)g(h(v))\), in
units \(y\Lambda\).

Using \(d=\ln(4/3)\), put
\[
 \mu=3/d,\qquad \sigma_{\rm ord}^2=2(\ln6)^2/d^3,\qquad
 Z_X(v)=\frac{\tau_y(v)-\mu\ln X}
                       {\sigma_{\rm ord}\sqrt{\ln X}} .
\]
Here \(\tau_y(v)\) is the actual ordinary clock through
first arrival at \(y\). For every bounded nonnegative
function \(a\) continuous outside a Gaussian-null set,
\[
 \lim_{X\to\infty}\frac1{y\Lambda}
 \max_{A}\sum_{v\in A}\Omega_y(v)g(h(v))a(Z_X(v))
       =K_g(R;b)\int_{\mathbb R}a(t)\,d\Phi(t).                \tag{1}
\]
In particular, requiring \(Z_X(v)\in I\) for every
selected source multiplies the optimum by
\(\Phi(I)\) for an interval or a finite union of
intervals. The same statement holds with
\(\mu\ln v\) as the center.

## A finite inverse horizon inside the true sink components

First replace \(h\) by a fixed bounded lower
approximation \(h_m\) depending on finitely
many ternary digits. The uniform antichain
tail theorem bounds the effect on either
optimum by a quantity tending to zero as
\(m\to\infty\) after \(X\to\infty\), also when
multiplied by the bounded reward \(a\).

Every eligible band vertex has a unique last
band vertex \(u\) along its actual path before
the target. This last vertex is also eligible
under the cap. Vertices with different last
ones are incomparable, so their optima add.
Within each such component retain source
vertices that reach \(u\) within \(J\) shortcut
steps. A deleted source has a band visit
beyond \(J\). The relative late-high estimate
therefore pays the total raw gain of deletions
uniformly as \(J\to\infty\), and the fixed
payoff \(g(h_m)\) and the reward \(a\) are
bounded. This applies both with and without
the clock reward.

All remaining candidate clocks in the component
satisfy
\[
 0\le \tau_y(v)-\tau_y(u)\le 2J.
\]
This is exact since the clock after reaching \(u\)
is shared, and a shortcut step accounts for at
most two ordinary steps. Consequently the
clock reward on every candidate can be
replaced by \(a(Z_X(u))\) at arbitrarily
small cost for fixed \(J,m\) in the limit.
For a continuous bounded reward, use uniform
continuity on compact Gaussian ranges and
the tail outside. For a reward with a
Gaussian-null set of discontinuities, choose
a compact set of its continuity points
with arbitrarily large Gaussian measure.
A finite cover by small neighborhoods
makes the oscillation of \(a\) uniformly
small there. Weak convergence of the sink
clock controls the complement. The local
inverse score is bounded for fixed \(J,m\),
so the estimate persists after optimizing.
For an interval indicator this step just
discards an arbitrarily small neighborhood
of its endpoints.

## Weighted residue transfer at the sink

The remaining optimum in a component is
the product of \(a(Z_X(u))\) and its unwindowed
finite score. That score is determined by
the scaled height of \(u\) and finitely
many ternary digits. For a candidate at
inverse distance at most \(J\), all its
earlier states are at least \(X2^{-J}\);
the marked suffix from \(u\) is unchanged.
The relative gain is the exact word
multiplier. Candidate eligibility and
backward cap tests differ from their
homogeneous scaled-height tests only
near finitely many boundary heights.

The forward test for being an eligible true
sink is determined by a finite dyadic word
and scaled height after a forward truncation.
The same late-high estimate pays the omitted
future after sending the truncation to
infinity. For a fixed inverse horizon its
cost can be multiplied by the bounded
inverse score. Thus, in the relevant limits,
all local geometry and both cap tests are
fixed scaled-height and mixed residue tests
on the sink.

Leen's Theorems 3 and 4(a), with the ordinary-clock
conversion in Remark 7.6, give the Gaussian law
jointly with the fixed terminal label and
each fixed source residue class. The
weighted version replaces \(1/P_y(v)\)
at a fixed low entrance by its suffix
value, with uniform high reciprocal
error. Applying the joint law in each
fixed scaled-height cell and each
retained residue gives the factor
\(\int a\,d\Phi\). The same factor was
used for the earlier fixed first-exit
profile. Sending the forward truncation
and inverse horizon to infinity, then
removing the finite trace approximation,
proves (1).
[Joint ordinary clock law for fixed terminal labels](https://doi.org/10.5281/zenodo.23269488) ·
[True band sinks and finite inverse truncation](../adversarial/TRUE_SINK_BAND_MODEL_EN.md)

## Every near-optimal catalogue has the same clock law

Assume \(K_g(R;b)>0\), and select any sequence of
actual eligible antichains whose unwindowed
payoff tends to the limiting optimum. For
each \(t\), its gain on \(Z_X(v)\le t\)
is bounded above by the windowed optimum.
The complementary gain is bounded above
by the complementary optimum. Taking
limits and using the near equality of
their sum gives the lower bound as well.
Thus the payoff-weighted clock law of
every such family converges to standard
normal. Uniform convergence of the
distribution functions follows from
monotonicity and the continuity of \(\Phi\).
For the windowed optima themselves, a
finite grid on a compact normal range
and the two tail bounds give uniform
absolute convergence over all intervals.
For a shrinking window, this only bounds the
absolute gain. The exact ordinary-clock
counterexample in a fixed residue class prevents
using this weak-window law as a relative estimate
for all rare clock labels.
[Rare exact-clock residue obstruction](UNIFORM_STABLE_CLASS_TRANSFER_EN.md)

For \(g=1\), the same argument in each
fixed inverse word cylinder gives the
canonical inverse-prefix law jointly
with this Gaussian clock. The fixed
suffix inside each cylinder shifts
the ordinary clock by only a constant,
and multiplies its optimal gain by the
exact suffix gain. At any fixed odd
depth a finite subset of cylinders
captures arbitrarily nearly all the
total limiting mass by harmonicity.
Their total variation argument then
gives the canonical law on the
countable full set of cylinders,
independently of the normalized clock.
[Cylinder rigidity for actual optima](../OPTIMAL_TRACE_APPLICATIONS_EN.md)

The odd, shortcut and ordinary clocks
share this one standardized limit.
Indeed if \(J_y\) is the odd count,
the shortcut clock is
\[
 (\log_2 3)J_y+\log_2(v/y)+\log_2P_y(v),
\]
and the ordinary clock adds \(J_y\).
On the fixed scaled band the residual
term after subtracting \(\log_2 X\)
is bounded. The respective Gaussian
centers are \(\ln X/d\), \(2\ln X/d\)
and \(3\ln X/d\), with scales given by
the corresponding positive slope.
Any finite joint window constraint on
these standardized clocks therefore
reduces to a condition on the same
single Gaussian variable.
