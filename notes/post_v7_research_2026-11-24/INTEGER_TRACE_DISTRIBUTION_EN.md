# The integer canonical trace in high comparable bands

24 November 2026. The stationary Syracuse density and the
canonical trace on positive integers are distinct a priori.
Their laws agree in a high-source limit. For the complete
first-exit cut this includes first moments and the
harmonically size-biased law. For all positive odd units,
the conclusion here is weak convergence of the trace
distribution. The argument uses sharp band saturation,
finite inverse charges, harmonicity, and tight low
entrances. No uniform upper bound on the integer trace
is needed.

Tao identifies the stationary Syracuse law. El Jaouhari
establishes its Haar density and uniform positive unit
floor. Valbuena identifies the integer Cesàro trace.
Valbuena's stationary envelope theorem already gives
the pointwise equality for its greatest lower-semicontinuous
representative. The construction here uses finite inverse
antichains. Weaver's ordinary-depth result strengthens
the fixed-root row limit. The statement below concerns trace values
at sources tending to infinity in moving bands.
[Tao, Proposition 1.14 and stationary law](https://doi.org/10.1017/fmp.2022.8) ·
[El Jaouhari, Theorems A–B](https://doi.org/10.5281/zenodo.23377671) ·
[Valbuena, canonical trace](https://doi.org/10.5281/zenodo.23025885) ·
[Valbuena, pointwise stationary envelope](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex#L99-L122) ·
[Weaver, Paper 176, Theorem 2](https://rstation.ai/problems/collatz/papers/176/v1)

## Local lower models at every positive unit

Write \(\varphi\) for the stationary density with respect
to Haar probability on all \(\mathbb Z_3\), so
\(\int\varphi=1\) and \(\varphi=0\) on nonunits. Let
\(\alpha>0\) be its essential infimum on the units. Put
\(g_m(r)\) equal to the largest unweighted homogeneous gain
of a prefix-free set in the finite ternary inverse tree
with odd depth and each valuation bounded by \(m\).
Allow the empty word at a unit root and set \(g_m=0\)
off the units. Each \(g_m\) is a finite, locally constant
function of \(r\bmod 3^{m+1}\). The values increase to the
unrestricted inverse optimum \(g(r)\). The stationary
inverse saturation proof gives
\(\alpha g_m\uparrow\varphi\) Haar-almost everywhere.
Equivalently, the finite-cylinder stopping lower bounds
approach the integral upper bound from the stationary
harmonic equation.

At any positive odd unit \(v\), a finite legal inverse
word on its ternary class gives positive integral
preimages, all actual, because each integral inverse
edge is positive and odd. The integer trace \(h\)
is nonnegative harmonic and \(h\ge\alpha\) on the
units. The latter follows from the exact residue
law at every depth and the Cesàro definition.
Finite expansion in the inverse word tree therefore
gives
\[
 0\le \alpha g_m(v)\le h(v).
\]
The upper applies to the unfolded tree even at a
periodic root. At any nonperiodic positive odd
unit root, sharp actual all-height saturation gives
\(h(v)=\alpha\sup_m g_m(v)\), using the full mark
instead of excluding a parent. Thus the function
\(\alpha\sup_m g_m\) is a lower semicontinuous
representative of the stationary density that agrees
with the canonical trace at every nonperiodic positive
odd unit. This pointwise statement specifies the
representative explicitly.
[Stationary saturation](adversarial/ASYMPTOTIC_BAND_SATURATION_EN.md) ·
[Actual harmonic capacity](adversarial/EXACT_ACTUAL_TRACE_CAPACITY_EN.md)

## Trace distribution on the full high first-exit cut

Fix a nonperiodic odd target \(y\) and use either the
full predecessor mark or the off-parent mark for a
specified \(p\). Define
\(C=h(y)\) in the full case or
\(C=h(y)-\omega(p)h(p)\) in the off-parent case.
Let \(\mathcal U_X\) be the high first odd inverse exit
unit set from this mark, without an upper source cap,
and write \(\Omega_v=\Omega_y(v)\). Exact harmonicity
gives
\[
 \sum_{v\in\mathcal U_X}\Omega_v h(v)=C.
\]
Indeed, unfold the finite set of possible interior
unit vertices below \(X\), omitting the specified
last parent if present. No interior path can revisit
a vertex, by nonperiodicity. Every nonempty
infinite unit-only branch crosses the boundary, and
finite expansion preserves its total harmonic
mass, even though some children sets are countable.

For any bounded fixed ternary cylinder test \(a(r)\),
zero off the units, the full raw exit law yields
\[
 \lim_{X\to\infty}\sum_{v\in\mathcal U_X}\Omega_v a(v)
 =C \int_{\mathbb Z_3}a(r)\,dr.
\]
This is the weighted residue version of the first-exit
law, summed over its fixed classes. The far source
tail is uniform by the required high first valuation.
In particular the raw unit cut has limiting mass
\(2C/3\), while the test \(a=\alpha g_m\) tends in
Haar \(L^1\) to \(\varphi\). Positivity of the
previous pointwise gap gives
\[
 \lim_{m\to\infty}\limsup_{X\to\infty}
 \sum_{v\in\mathcal U_X}\Omega_v
                  |h(v)-\alpha g_m(v)|=0 .
\]
For \(C>0\), under normalized raw unit cut weights,
\(h(v)\) thus converges to \(\varphi(r)\) evaluated
at a Haar-uniform unit. The convergence is weak
and in first moments. In fact the preceding finite
approximants give convergence against all Lipschitz
tests of at most linear growth. Under normalized
harmonic cut weights \(\Omega_v h(v)/C\), the law
converges weakly to \(\varphi(r)\) evaluated under
\(\varphi(r)\,dr\). This follows by first truncating
\(h(v)\), then using the same \(L^1\) approximation
for the uniformly integrable tails. The Haar-unit
raw limit has mean \(3/2\), matching the exact
harmonic mass normalization.

The same finite approximation works jointly with
any fixed scaled-height cell or normalized Gaussian
clock interval in the first-exit profile. The
residue transfer factors the locally constant
test from the corresponding height and broad-clock
law. Since the nonnegative \(L^1\) error is bounded
by the full-cut error, the trace law is independent
of those height and Gaussian variables in the
limit.
[Full raw first-exit law](../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md) ·
[Joint height and clock marks](../post_v7_research_2026-11-22_continuation/literature/HEIGHT_EXIT_CYLINDER_LAW_EN.md)

## Transfer to a full marked comparable band

Consider all marked odd units \(v\in[X,RX)\), with
\(R>1\) fixed. Their last high odd state on the
way to \(y\) belongs to \(\mathcal U_X\).
For almost all such starts a fixed sufficiently
large shortcut clock \(J\) contains that last
high odd state. The remaining fraction has
limsup \(O_R(\rho^J)\) by the weighted or
unweighted late-height argument. The exceptional
set is charged only in natural mass in this
extension.

For a fixed odd depth \(j\) and valuation cap
\(E\ge J\), define \(L_{j,E}\) to sum the
homogeneous gains into a root over all unit
inverse words of depth \(j\) whose valuations
are at most \(E\). Its output on \(\alpha g_m\)
is again a bounded locally constant ternary
test. Its Haar mass is
\[
 \int L_{j,E}(\alpha g_m)(r)\,dr
  =(1-2^{-E})^j\int\alpha g_m(r)\,dr .
\]
For each word the inverse change of variable
contributes \(3^{-j}\) in Haar measure and
\(3^j2^{-D}\) in gain. Intermediate unit
conditions are automatic if the starting
inverse leaf is a unit. Summing geometric
weights over allowed words proves the formula.

At a cut root \(u\), harmonicity and positivity imply
\[
 \sum_{\substack{v\to u:\ \text{odd depth }j\\
                       \text{valuations }\le E}}
 \Omega_u(v)[h(v)-\alpha g_m(v)]
 \le h(u)-L_{j,E}(\alpha g_m)(u).
\]
Sum with the raw cut weights \(\Omega_y(u)\).
The right-hand side has limit
\(C[1-(1-2^{-E})^j\int\alpha g_m]\).
Each good marked source appears once for its
last high state and at a depth \(j\le J\);
all its valuations along that segment are
at most \(J\). Its correction-weighted gain
is at least \(y/(RXe^{27})\).
On a gap \(h(v)-\alpha g_m(v)>\epsilon\),
this bounds the source's positive contribution
below by \(y\epsilon/(RXe^{27})\).

With \(J\) fixed, take \(E,m\) arbitrarily
large to make the limsup of the good-source
exception from these \(J+1\) bounds as small
as desired. Then let \(J\) grow to pay the
late-source count. Thus \(h(v)-\alpha g_m(v)\)
tends to zero in measure in the iterated
limit \(X\to\infty\), then \(m\to\infty\),
on the marked band. Stable CRT transfer
for the locally constant \(g_m\) now gives
conditional natural-law convergence of \(h(v)\)
to the stationary density evaluated on a
Haar-uniform unit, whenever the mark has
positive density. The proof also supports
fixed additional ternary classes, in which
case use the corresponding conditional
Haar law. This extension proves weak
convergence. It does not bound trace-weighted
mass of the rare late-source set.
[Untimed weighted late heights](literature/UNTIMED_PEAK_TRANSFER_EN.md)

## Removing the fixed terminal mark

Given a tolerance, choose \(B_0\) so that
the natural proportion of odd starts whose
orbit never visits an odd \(u\le B_0\) is
smaller than the tolerance. Only finitely
many cycles meet this finite set. Let \(C_0\)
bound the heights of all their odd states.

For \(B>C_0\) and sources in the adjacent
octave at \(B^\alpha\), the probability that
the first odd entry at or below \(B\) lands
at most \(C_0\) tends to zero as \(B\to\infty\).
A normal short initial valuation sequence
makes the passage in \(O(\ln B)\) odd
departures. To land at most \(C_0\) from an
odd state exceeding \(B\) requires a
valuation \(a\) with \(2^a\ge3B/C_0\).
Exact Geometric-prefix coupling and a union
bound give \(O(C_0\ln B/B)\) for that event,
plus the power-small starting exception.
This label of the first odd landing is
stable above \(B\). Positive scalar passage
therefore gives small probability, uniformly
on all higher source octaves, by the relative
error telescope.

If such a source eventually visits
\([1,B_0]\) and its first odd entry at
\(B\) is bigger than \(C_0\), that entry
is nonperiodic. Otherwise its future
cycle would meet \([1,B_0]\) while having
an odd state bigger than \(C_0\).
Thus the finitely many nonperiodic
predecessor marks \(P(a)\), for \(a\le B\),
cover all but arbitrarily small limiting
natural mass in the entire band.
Apply the previous in-measure estimate
on their union, bounding errors by a
finite sum. The residue law of all odd
units is uniform on its ternary classes.
Consequently the trace \(h(v)\) for a
uniform odd unit in \([X,RX)\) converges
weakly to \(\varphi\) evaluated on a
Haar-uniform unit. Periodic starts have
vanishing density in this argument.
An analogous first-moment assertion on
the full population remains open here.
[Valbuena, elementary local passage estimates](https://doi.org/10.5281/zenodo.23025885) ·
[Leen, relative passage](https://doi.org/10.5281/zenodo.23046896)
