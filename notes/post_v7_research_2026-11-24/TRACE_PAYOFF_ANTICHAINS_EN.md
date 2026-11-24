# Canonical trace payoffs on all comparable-band antichains

24 November 2026. The canonical trace need not have a
controlled first moment across the full band. Its first
moment is uniformly controlled over all antichains in
one fixed-ratio band. The complete high first-exit law
therefore transfers any nonnegative Lipschitz payoff of
the trace to the actual integer optimum. In particular
the large-trace-reward limit has an explicit slope and
intercept.
[Integer trace on the complete high cut](INTEGER_TRACE_DISTRIBUTION_EN.md) ·
[Full-band first-moment obstruction](adversarial/TRACE_FLUX_AND_INTEGRABILITY_EN.md)

Fix a marked nonperiodic target \(y\) and a band
\([X,RX)\), with a full or off-parent mark as before.
Assume its weighted mean \(\Lambda>0\). Let \(h(v)\)
be the canonical trace and keep the weight \(\Omega_y(v)\).
Every source here is an odd unit. An optional actual
ordinary cap \(3bX\), \(b\ge R\), can be retained.

## A uniform tail bound for every antichain

For each selected source \(v\) let \(u\) be the last
odd state at or above \(X\) on its marked path to \(y\).
This is a vertex of the full high first-exit cut
\(\mathcal U_X\), even when \(u\) is above the band.
The first-arrival correction bound gives
\[
 \Omega_u(v)=\frac{u}{vP_u(v)}\ge (Re^{27})^{-1}.
\]
Harmonicity implies \(h(u)\ge \Omega_u(v)h(v)\).
Within a fixed \(u\), the original antichain remains
prefix-free and its harmonic mass is at most \(h(u)\).
Thus for every antichain \(A\) in the band and \(M>0\),
\[
 \sum_{v\in A}\Omega_y(v)h(v)\mathbf1_{\{h(v)>M\}}
 \le \sum_{u\in\mathcal U_X}\Omega_y(u)h(u)
                    \mathbf1_{\{h(u)>M/(Re^{27})\}}.                     \tag{1}
\]
The right side is independent of the chosen antichain.
Its full-cut harmonic tail vanishes in the iterated
limits \(X\to\infty\), then \(M\to\infty\), by the
first-moment theorem on that cut. This proves the stated
uniform integrability. It also applies to antichains
whose rule depends on the observed trace itself.

Let \(g_m\) be the finite lower models of the canonical
trace, with \(0\le\alpha_*g_m(v)\le h(v)\). On the full
marked band the gap \(h(v)-\alpha_*g_m(v)\) tends to zero
in measure when \(X\to\infty\) and then \(m\to\infty\).
On \(h\le M\), split at gap \(\epsilon\). The small-gap
term is bounded by \(\epsilon\) times the total raw band
weight. The large-gap term is at most \(My/X\) times the
number of large-gap vertices in the whole band. The
uncapped raw weight bounds the capped one. On \(h>M\)
use (1). Sending the three truncations away yields
\[
 \lim_{m\to\infty}\limsup_{X\to\infty}
  \sup_A\sum_{v\in A}\Omega_y(v)|h(v)-\alpha_*g_m(v)|=0.                 \tag{2}
\]

## The limiting optimum with a Lipschitz trace payoff

Let \(g:[0,\infty)\to[0,\infty)\) be Lipschitz, so it has at
most linear growth. Give \(v\) objective weight
\(\Omega_y(v)g(h(v))\). Replacing \(h(v)\) by
\(\alpha_*g_m(v)\) changes the optimum by at most the
Lipschitz norm times the expression in (2). For each
fixed \(m\) the payoff is bounded and locally constant
in the ternary coordinate. The finite true-sink
calculation therefore gives its limiting normalized
optimum. At fixed inverse depth the extra ternary
test needs only finitely many source digits. The same
late-vertex estimate pays the omitted weighted payoff
with a fixed factor depending on \(m\).

In the stationary limit let \(V_g(z,r;b)\) be the
inverse optimum at a unit root, weighting a candidate
of gain \(\Omega_w\) and residue \(r_w\) by
\(\Omega_w g(\varphi(r_w))\), with the incoming cap
if present. Set it to zero on nonunit roots. The
entire fixed band contains only finitely many
legal inverse candidates almost surely. Its expected
candidate count is bounded by a constant times
\(\sum_j \Pr(F_j\ge1/R)\), since each legal word of
gain in \([1/R,R]\) costs Haar measure \(3^{-j}
=2^{-D}/F_j\), up to the unit guard. The half
moment makes the latter series finite. Thus
\(\alpha_*g_m\uparrow\varphi\) at all the finitely
many candidate residues for almost every root. The
relevant maps are affine and preserve null sets
on their domains. The stationary harmonic equation
and unit floor bound the optimized payoff by
\((\operatorname{Lip}(g)+g(0)/\alpha_*)\varphi(r)\),
an integrable majorant also for the finite payoffs.
Dominated convergence and (2) now prove
\[
 \lim_{X\to\infty}\frac{1}{y\Lambda}
  \max_A\sum_{v\in A}\Omega_y(v)g(h(v))
  =\frac12\int_1^R q_{R,b}(z)\,\mathbb E_r V_g(z,r;b)\,\frac{dz}{z}.    \tag{3}
\]
Use \(q_R\) and no incoming cap when \(b=\infty\).
All limits keep the actual marked target and parent
fixed.
[True-sink transfer](adversarial/TRUE_SINK_BAND_MODEL_EN.md) ·
[Stationary trace floor and law](https://doi.org/10.5281/zenodo.23377671)

The same limit holds for every nonnegative continuous
payoff of at most linear growth. On bounded trace
intervals use uniform continuity together with the
in-measure approximation. The tails for both original
and approximating payoffs are uniformly small by (1),
since \(\alpha_*g_m\le h\). In the stationary model
the linear bound still gives an integrable majorant.
It also holds for \(g(t)=\mathbf1_{\{t>T\}}\) and
\(g(t)=t\mathbf1_{\{t>T\}}\) whenever the unit Haar law
of \(\varphi\) has no atom at \(T\). A threshold error
requires either an approximation gap above \(\epsilon\)
or a trace within \(\epsilon\) of \(T\). The latter
window has arbitrarily small limiting mass in the
full marked band as \(\epsilon\downarrow0\). Thus the
optimum for trace-threshold catalogues has the exact
profile (3) at all but countably many thresholds.

## Harmonic reward and its large-weight limit

For \(g(t)=t\), the optimum is exactly the set of
eligible true band sinks at finite \(X\). Every
candidate under a sink has a harmonic gain at most
that sink's gain when summed over an antichain.
If an earlier vertex is cap-eligible, its band sink
is also eligible. An antichain omitting the sink
can cover only finitely many of its infinitely many
immediate unit inverse branches. A branch it misses
has strictly positive trace and homogeneous weight.
Hence the harmonic optimum is unique after removing
empty groups. The same reasoning applies to the
stationary model, because its eligible set is
almost surely finite. Then \(V_g=\varphi(r)\), so
the limiting harmonic coefficient is
\(J_b(R)/2\), where
\(J_b(R)=\int_1^R q_{R,b}(z)dz/z\).

For \(g_\theta(t)=1+\theta t\), \(\theta\ge0\), let
\(K_\theta(R;b)\) denote (3). It is convex in
\(\theta\). On almost every stationary root the
candidate graph is finite and the purely harmonic
optimum is unique. Thus for sufficiently large
\(\theta\) depending on the root its optimum is
the sink itself. On unit roots the excess
\(V_{g_\theta}-\theta\varphi(r)-1\) is nonnegative,
at most the raw inverse optimum and tends to zero.
The limiting asymptote is therefore
\[
 K_\theta(R;b)=\frac\theta2 J_b(R)+\frac13 J_b(R)+o(1)
 \qquad (\theta\to\infty).                                               \tag{4}
\]
The intercept uses the unit Haar mass \(2/3\).

For finite \(b\) and any \(1<p<2\), the remainder
in (4) is \(O_{R,b,p}(\theta^{1-p})\). Choose the
first exponent above \(\log_2(3b)\) and search
no more than five more exponents for an integral
unit immediate child. An exponent exists in that
range by the unit rule modulo nine. The child has
height above \(b\) for every root \(z\ge1\) and
homogeneous gain at least \(1/(64b)\). Every
alternative to the sink loses at least
\(\alpha_* /(64b)\) of its harmonic gain. Its raw
gain is at most \(\varphi(r)/\alpha_*\), so it can
only improve on the sink for
\(\varphi(r)>\theta\alpha_*^2/(64b)\). The excess
is bounded by \(\varphi(r)/\alpha_*\) on that tail.
The stationary \(L^p\) theorem yields the rate.
This argument requires the finite cap for the
uniform blocked-child estimate.
[El Jaouhari, exact stationary integrability threshold](https://doi.org/10.5281/zenodo.23377671)

Without a cap, a large-exponent immediate branch
is disjoint from the band with high Haar probability.
This also gives a power remainder in (4), at any
exponent strictly below \(1/2\), and the small-reward
curves retain the strict upward corner at log width
\(\ln2\).
[Uncapped rate and small-reward nonconcavity](adversarial/TRACE_PAYOFF_BAND_STRUCTURE_EN.md)
