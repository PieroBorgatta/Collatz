# Pointwise saturation and the terminal law of optimal catalogues

24 November 2026. The growing-band saturation can be proved
at almost every ternary root in the local inverse model. This
identifies how the raw gain of every asymptotically optimal
capped catalogue is distributed across its last high vertices.
The limit takes the source scale to infinity at each fixed
band ratio, then increases the ratio.
[Integrated saturation and finite approximations](../adversarial/ASYMPTOTIC_BAND_SATURATION_EN.md) ·
[Capped charge coefficient](../CAPPED_CHARGE_EN.md) ·
[True-sink model](../adversarial/TRUE_SINK_BAND_MODEL_EN.md)

Let \(\lambda_3\) denote Haar probability on \(\mathbb Z_3\)
and \(\nu\) the stationary Syracuse law. Write \(s=d\nu/d\lambda_3\)
and let \(\alpha_*>0\) be its sharp density floor on the units
in this normalization. The least normalized unit-cylinder
atom is \(\alpha_*\), by cylinder differentiation. This is
the ternary stationary density, distinct from the canonical
integer trace.
[El Jaouhari, uniform atoms and optimal density floor](https://doi.org/10.5281/zenodo.23377671)

## The optimum at an individual model sink

At root height \(z\ge1\) and ternary residue \(r\), let
\(B_R(z,r)\) be the optimum raw gain in units of the root
weight over finite prefix-free families of inverse words.
Require every intermediate scaled odd height to be below
\(R\) and every chosen source to lie in \([1,R)\) and be a
unit. Use \(B_R=0\) for nonunit roots or \(z\ge R\).
Then for \(\lambda_3\)-almost every unit \(r\), simultaneously
for every \(z\ge1\),
\[
 B_R(z,r)\ \uparrow\ \frac{s(r)}{\alpha_*}
                 \qquad (R\to\infty).                       \tag{1}
\]

For the proof, take independent geometric positive valuations
\(A_i\) with \(\Pr(A_i=e)=2^{-e}\). Write \(r_0\) for their
infinite Syracuse series and \(r_n\) for the same series
formed by the tail beginning at \(A_{n+1}\). For a finite word
\(w=(e_1,\ldots,e_n)\), the map from residual \(r_n\) to
\(r_0\) has ternary Jacobian \(3^{-n}\).
Its gain is \(\Omega_w=3^n2^{-\sum_i e_i}\).
The joint law of the word and root therefore has density
\[
 \Omega_w\,s(r_w)\,\mathbf1_{\{w\ {\rm integral\ at}\ r\}}
\]
against \(\lambda_3(dr)\), where \(r_w\) is the unique
residual prescribed by \(w\) and \(r\). Consequently a
conditional law of the valuation ray given \(r_0=r\)
assigns mass
\[
 \frac{\Omega_w s(r_w)}{s(r)}
\]
to each integral cylinder \(w\), for almost every unit \(r\).
The formula follows by changing variables on each fixed
cylinder, and holds simultaneously for the countably many
words. Positivity and the stationary harmonic identity
also give it by constructing the successive conditional
probabilities directly.

For any fixed \(\delta>0\), the set
\(\{r:s(r)\le\alpha_*+\delta,\ 3\nmid r\}\)
has positive \(\nu\)-measure. The Bernoulli shift on
the valuations is ergodic, so its residual sequence
visits this set infinitely often almost surely. The strong
law gives \(\Omega_{(A_1,\ldots,A_n)}\to0\), as the
mean log increment is \(-\ln(4/3)<0\). The same two
events have conditional probability one for almost every
unit root. For each such \(r\), stop at the first
\(n\ge1\) with \(s(r_n)\le\alpha_*+\delta\)
and \(\Omega_{(A_1,\ldots,A_n)}\le1\).
At a fixed \(r\) the stopping rule is a property of the
current word, because its residual \(r_n\) is determined
by \(r\) and that word. The stopped words are prefix-free,
end at units, and have total conditional probability one.

Each finite subfamily of stopped words has chosen heights
at least \(z\ge1\) and fits below some finite \(R\)
throughout its intermediate nodes. Since their conditional
mass is at most \((\alpha_*+\delta)/s(r)\) times their
raw gain, finite subfamilies approach a gain of at least
\(s(r)/(\alpha_*+\delta)\). For the opposite inequality,
stationary harmonicity bounds the total conditional mass of
every finite prefix-free family by one, and the density
floor gives a raw gain at most \(s(r)/\alpha_*\).
Use a countable sequence \(\delta\downarrow0\). The stopping
rule and its full-probability root set do not depend on \(z\).
This proves (1). In particular the pointwise statement
does not assume the same finite stopping rule for all roots.

## The terminal distribution on actual optimal catalogues

Fix a nonperiodic marked target \(y\) with \(\Lambda>0\).
For each fixed \(R>1\), use the physical ordinary cap
\(3RX\) and let \(\mathcal C_{X,R}\) be any actual
marked antichain of weight within \(o(1)\) of the capped
optimum, with the error taken as \(X\to\infty\) at fixed
\(R\). Push each source's weight to its last odd state
\(u\) at height at least \(X\) before first arrival at
\(y\), recording \((u/X,u)\) in
\([1,\infty)\times\mathbb Z_3\). That state is in
\([X,RX)\). Indeed, every odd departure of a capped
path has \(3u+1\le3RX\). Thus \(u\) is also the
last band vertex of the path. Divide the pushed mass by
\(y\Lambda\), and write \(\mu_{X,R}\) for this finite
positive measure.

The true exit vertices give disjoint rooted groups that
can be optimized independently. The sum of deficits
from their separate optima is precisely the global
deficit of \(\mathcal C_{X,R}\). A bounded function of
the exit coordinate therefore sees an error tending to
zero if the chosen optimum is replaced by the exact
sum of the component optima.

Now restrict all inverse words of each group to odd depth
at most \(J\). All its candidates satisfy
\(2^D\ll_R 3^J\) up to a fixed finite additive correction,
so their finite graph is given by exact ternary congruences
and finitely many scaled-height cells. An omitted source
must see its high exit after more than \(J\) shortcut
departures. The total deletion cost divided by \(y\Lambda\)
tends uniformly to zero as \(J\to\infty\), by the
actual weighted late-high estimate. This bound also
applies when testing any bounded function of the exit
coordinate. For a fixed \(J\) the weighted first-exit
law on each rational-height cell and ternary congruence
gives the product of the local model optimum and the
forward no-return probability \(q(z)\).
[Actual first-exit law](../../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md) ·
[Clock-free weighted late-high transfer](UNTIMED_PEAK_TRANSFER_EN.md)

Let \(X\to\infty\) and then \(J\to\infty\) at this
fixed \(R\). It follows that \(\mu_{X,R}\) converges
weakly to the measure
\[
 d\mu_R(z,r)=\frac12 q(z) B_R(z,r)\,\frac{dz}z\,d\lambda_3(r).
                                                               \tag{2}
\]
Equivalently one can test fixed height intervals and fixed
ternary cylinders, since the height marginal has no atoms.
The odd parity factor is \(1/2\); the unit restriction
is already in \(B_R\). The argument treats any choice
among the actual optimizers.

By (1), the model measures \(\mu_R\) increase to
\[
 d\mu_\infty(z,r)=
       \frac{q(z)}{2\alpha_*}\,\frac{dz}z\,d\nu(r),
 \qquad z\ge1 .
\]
Their total mass tends to \(\ln(4/3)/(2\alpha_*)\)
because the first-exit height integral is
\(\int_1^\infty q(z)\,dz/z=\ln(4/3)\).
Monotone convergence of the densities gives
total-variation convergence in this second limit.
After normalization to probability, the root ternary
coordinate has law \(\nu\) and is independent of the
scaled height, whose law is \(q(z)\,dz/(z\ln(4/3))\).
For comparison the unit first-exit layer alone has a
uniform ternary unit coordinate. The stationary law
appears here from the optimum gain assigned to each exit.
[Unit first-exit height and residue laws](../../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md)

## The exact lower oscillation limit on actual canonical rays

Let \(h\) be the canonical integer trace and \(V_i\) the
canonical inverse Markov ray from any positive odd unit
root. Its parent transition is
\[
  \Pr(V_{i+1}=v\mid V_i=u)
                 =\omega(v)h(v)/h(u),\qquad U(v)=u.
\]
The canonical harmonic equation and the cylinder floor
give \(h(v)\ge\alpha_*\) on every unit. The sharp actual
trace budget yields
\[
                  \liminf_{i\to\infty}h(V_i)=\alpha_*
                  \quad\text{almost surely}.                \tag{3}
\]

First let the root \(u\) be nonperiodic. Fix any height
threshold \(X_0\) and \(\delta>0\). The sharp full-basin
budget supplies finite antichains of unit sources above
\(X_0\) whose raw gain approaches \(h(u)/\alpha_*\).
In such antichains the weighted excess
\(\sum_v\Omega_u(v)(h(v)-\alpha_*)\) tends to zero by
the upper trace budget. Deleting the vertices with
\(h(v)>\alpha_*+\delta\) therefore pays vanishing raw
gain. The remaining antichains still have total
canonical mass arbitrarily close to \(h(u)\), since
each of their raw terms carries trace at least
\(\alpha_*\). A canonical ray hits one of their vertices
with probability equal to their canonical mass divided
by \(h(u)\): these are disjoint prefix cylinders and
the transition probabilities telescope. Thus the ray
almost surely hits some low-trace vertex above each
integer \(X_0\). Use the countable intersection over
height thresholds and a sequence \(\delta\downarrow0\)
to get (3).

If the unit root is periodic, the ray follows the
cycle for one entire backwards lap with probability
equal to the product of its homogeneous edge gains.
The forward identity around a positive cycle makes
this product strictly less than one, since the
correction product is strictly greater than one and
the start and endpoint agree. The ray therefore
leaves the cycle almost surely. Its first off-cycle
vertex is nonperiodic, and the same argument applies
from there. The proof also holds conditionally on an
allowed first-parent choice for a marked subtree with
positive trace, using its sharp off-parent budget.

Weaver's Theorem 9 previously proves that the liminf
is at most two and the limsup is infinite on the same
canonical inverse rays. Equation (3) identifies the
exact liminf. It gives no frequency or uniform waiting
time for visits to a neighborhood of the floor.
[Sharp actual trace budget](../adversarial/EXACT_ACTUAL_TRACE_CAPACITY_EN.md) ·
[Weaver, Paper 12 v1, Theorem 9](https://rstation.ai/problems/collatz/papers/12/v1)

## Saturation and optimizer rigidity for general trace payoffs

Let \(g:[0,\infty)\to[0,\infty)\) be continuous with at most linear growth, and let \(\Xi_g(R;b)\) be the marked limit coefficient for the weight \(\Omega_y(v)g(h(v))\). On the units put
\[
 \eta_g=\operatorname*{ess\,sup}_{r}
                 \frac{g(s(r))}{s(r)} .
\]
The full-Haar floor makes this finite. Haar restricted to the units and \(\nu=s\lambda_3\) have the same null sets, so either measure gives the same essential supremum. Then the sharp saturation is
\[
 \lim_{R\to\infty}\Xi_g(R;R)
   =\lim_{R\to\infty}\Xi_g(R;\infty)
   =\frac{d\,\eta_g}{2},\qquad d=\ln(4/3).                               \tag{4}
\]

For the local capped tree replace the reward of a stopped word \(w\) by
\(\Omega_w g(s(r_w))\). Stationary harmonicity at almost every root bounds any prefix-free family by \(\eta_g s(r)\), since the essential bound holds also at all its legal residuals by the countable affine changes of variable. If \(\eta_g>0\), the set where \(g(s)/s>\eta_g-\delta\) has positive \(\nu\)-measure for each \(\delta>0\). The same Bernoulli ergodicity and gain decay used in (1) allow the stopping rule at the first such residual with \(\Omega_w\le1\). It has full conditional mass, and every finite subfamily of its leaves eventually fits in the growing capped band. Therefore the local optimum increases to \(\eta_g s(r)\) for almost every unit root, at every fixed root height \(z\ge1\). The case \(\eta_g=0\) follows directly from the upper bound.

For the physical cap \(3RX\), the limiting model is integrated against \(\frac12 q(z)\,dz/z\,d\lambda_3(r)\), where \(q(z)\) is the high half-line exit factor independent of \(R\). Indeed a capped path with a true band sink cannot visit above the band's upper bound and cannot revisit the band. Monotone convergence yields the first limit in (4). The uncapped coefficient is bounded above by \(\frac12\eta_g J(\ln R)\le d\eta_g/2\) using the true-sink integral and harmonicity. This squeezes the second limit and also gives a finite-width deficit of at least \(\eta_g[d-J(\ln R)]/2\) from the common saturation value. For \(g(h)=1+\theta h\), the essential ratio supremum is \(1/\alpha_*+\theta\). For \(g(h)=h\) it is one.
[Actual trace-payoff transfer](../TRACE_PAYOFF_ANTICHAINS_EN.md) ·
[Exact sink deficit](../adversarial/BAND_SINK_OVERSHOOT_EN.md)

The saturation also forces a property of actual selected vertices. Let \(C=dy\Lambda/2\) be the marked harmonic budget and suppose \(\eta_g>0\). In each fixed band choose actual antichains with payoff within \(o(1)\) of the capped or uncapped optimum as \(X\to\infty\). Write \(H_A=\sum_{v\in A}\Omega_y(v)h(v)\) and \(W_A=\sum_{v\in A}\Omega_y(v)g(h(v))\). The auxiliary payoff \(g_+(s)=(g(s)-\eta_g s)_+\) is nonnegative, continuous and of at most linear growth. Its stationary value is zero almost everywhere. Therefore its actual optimum tends to zero at every fixed \(R\), by the same transfer. Its contribution \(E_A\) on every chosen antichain is bounded by that vanishing optimum. Now the exact identity
\[
 \eta_g(C-H_A)
  +\sum_{v\in A}\Omega_y(v)(\eta_g h(v)-g(h(v)))_+
       =\eta_g C-W_A+E_A
\]
has nonnegative terms on the left. Taking first \(X\to\infty\) in the sense of upper and lower limits, then \(R\to\infty\), shows \(H_A\to C\). For every \(\epsilon>0\), the selected vertices whose ratio \(g(h(v))/h(v)\le\eta_g-\epsilon\) carry a vanishing fraction of that harmonic mass. This uses tail control over antichains and does not require a first moment of the trace over all actual sources in the band.

If \(g\) is nonnegative continuous and its stationary ratio \(g(s)/s\) has infinite essential supremum, use \(g_A(t)=\min(g(t),At)\). These payoffs have saturation constants \(dA/2\), and are pointwise bounded above by \(g\). Thus the iterated lower limit of the high-band optimum for \(g\) is infinite as \(R\to\infty\). If \(g(s)\) itself is nonintegrable, the high-source optimum already diverges after the same normalization at any fixed \(R>1\), even with ordinary cap \(3RX\). Indeed the stationary model can always choose its true sink alone, so its objective with truncated payoff \(\min(g,A)\) is at least
\[
 \frac12\left(\int_1^R q(z)\frac{dz}{z}\right)
          \int_{\mathbb Z_3^\times}\min(g(s(r)),A)\,d\lambda_3(r).
\]
The first factor is strictly positive and the second increases to infinity. This applies in particular to \(g(t)=t^p\) for \(p\ge2\), by the exact stationary integrability range. Both deductions are lower limits for the actual unbounded payoff, established using bounded or linear-growth test functions.
[Stationary integrability threshold](https://doi.org/10.5281/zenodo.23377671)

## The trace values visited along the actual inverse ray

Let \(\mathcal H\) be the closed essential support of the finite random variable \(s(r)\) on Haar units. At every fixed positive odd unit root, the canonical inverse ray has almost surely exactly \(\mathcal H\) as the set of finite subsequential limits of \(h(V_i)\). The same statement holds from an off-parent mark with positive budget.

First fix an open interval \(O\) with positive stationary trace mass. Choose a continuous \(0\le\psi\le1\) supported in \(O\), with \(\psi=1\) on a compact subinterval of positive stationary trace mass. For \(g(t)=t\psi(t)\), one has \(\eta_g=1\). Equation (4) gives, above any prescribed height and with the cap whose upper endpoint equals the upper end of the band, an actual finite antichain with \(g\)-payoff arbitrarily close to \(C\). Its vertices in \(O\) have total harmonic mass at least that payoff. The corresponding prefix-cylinder events under the fixed marked canonical law have probability arbitrarily close to one. Thus the ray visits \(O\) above every finite height almost surely. Nonperiodicity gives distinct vertices. A periodic starting root first leaves its cycle almost surely by the cycle product argument above, and then applies the statement at its nonperiodic state. Using a countable basis of intervals proves that each member of \(\mathcal H\) is a subsequential limit, on one event of probability one.

For the reverse inclusion, use Valbuena's greatest lower semicontinuous representative \(E\) of the full-Haar density, which satisfies \(E(n)=h(n)\) at every positive odd integer. It can also be written
\[
 E(r)=\sup_{k\ge0}
            \operatorname*{ess\,inf}_{x\in r+3^k\mathbb Z_3}s(x).
\]
Indeed the right side is lower semicontinuous and at least \(E\) by lower semicontinuity of \(E\). It is at most \(s\) almost everywhere, since the cylinders at all depths form a countable family. Thus it represents the same probability density, and maximality of \(E\) gives equality. For a positive odd unit \(n\) every sufficiently small cylinder lies on the units. For every \(\epsilon>0\) some such cylinder has essential infimum between \(h(n)-\epsilon\) and \(h(n)\). The definition of essential infimum then makes the mass of values within \(\epsilon\) of \(h(n)\) positive. This shows \(h(n)\in\mathcal H\) pointwise. Since \(\mathcal H\) is closed, no finite subsequential limit can lie outside it. In particular its infimum is \(\alpha_*\). The known unboundedness of the stationary density and the recurrence argument also recover infinite limsup.
[Valbuena, greatest representative and arithmetic trace](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex#L99-L122) ·
[Actual inverse trace oscillation prior, Weaver Paper 12 v1, Theorem 9](https://rstation.ai/problems/collatz/papers/12/v1)
