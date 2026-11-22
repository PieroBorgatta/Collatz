# Two obstructions to uniform scalar marked-clock onset

22 November 2026. Paper deductions concerning the scalar
\(F_T\) in the finite marked-catalogue test. The targets below are
actual positive odd units, each with a specified actual observed
parent. The first deduction uses positivity of predecessor density.
The second also uses an external uniform density floor and a
fixed-root abundance theorem. Neither requires testing a proposed
word at an unattained target.
[Finite marked-clock setting](../../post_v7_research_2026-11-22/QUANTITATIVE_MARKED_ONSET_EN.md)

Write \(A_{y,p}=P(y)\setminus P(p)\) for nonperiodic \(y\), with
\(p\) any actual odd unit parent of \(y\). Put
\(\Delta_{y,p}=d(P(y))-d(P(p))\). Use the same smooth nonzero
\(\phi\) supported in \([-1,1]\). The scalar \(F_T(y,p)\)
is the band average of its Gaussian clock weight restricted to
\(A_{y,p}\), with ordinary clock center \(c_0\ln v\).
Predecessor sets include time zero.

Distinct odd parents of a nonperiodic \(y\) have disjoint
predecessor sets. Indeed, a visit to one parent leads to \(y\)
as the next odd state. Visiting a second parent afterwards
would force a positive return of \(y\). Every unit target
has infinitely many odd unit parents, by the six-exponent
congruence pattern.

## Onset controlled by density alone

Assume existence and positivity of predecessor density at
every positive odd unit. Suppose there is a uniform onset
depending only on a positive lower bound \(\delta\) for
\(\Delta_{y,p}\), at which all such scalars satisfy
\(F_T(y,p)\ge c_\delta\Delta_{y,p}\) for some \(c_\delta>0\).
Then every positive forward orbit is bounded.

Indeed, a hypothetical unbounded orbit enters the odd units
and has distinct odd states \(y_j\to\infty\). Let
\(d_0>0\) be the density of predecessors of one fixed odd
unit on this orbit. Every subsequent \(y_j\) has
\(d(P(y_j))\ge d_0\). Its infinitely many unit parents have
disjoint basins, so some actual \(p_j\) has
\(d(P(p_j))\le d_0/2\). Thus the supplied one-step segment
\(p_j\to y_j\) has \(\Delta_{y_j,p_j}\ge d_0/2\).

For any fixed band endpoint \(T\), a nonzero scalar weight
must hit \(y_j\) before
\(c_0\ln T+\sigma_6\sqrt{\ln T}\) ordinary steps. Each
ordinary step increases the value by at most a factor four,
so such a hit is below
\(T4^{c_0\ln T+\sigma_6\sqrt{\ln T}}\). Choose \(j\) beyond
this bound. Then \(F_T(y_j,p_j)=0\) at arbitrarily large
chosen \(T\). This tests the uniform onset across supplied
one-step segments. The chosen parents are allowed to vary
independently of the initial unbounded orbit.

Under the additional predecessor-density interfaces from
Valbuena, the converse also holds. Use the finite-seed
filter for a fixed positive density threshold and the
countable odd-parent partition at a nonperiodic target.
If all forward orbits are bounded, the filter gives only
finitely many possible \(y\) with \(d(P(y))\ge\delta\).
For each such \(y\), choose finitely many odd parents
whose predecessor densities sum to within \(\epsilon\)
of \(d(P(y))\). For any parent outside that finite list,
its density and its finite band fraction are bounded by
the corresponding complement in \(P(y)\). Existence of
the finitely many densities gives a uniform \(O(\epsilon)\)
bound on both quantities after a common band onset.
The possible starts reaching \(y\) by pure halving have
zero density. Consequently the omitted-parent contribution
to the smooth scalar is uniformly small outside the list.
For the finitely many remaining parents the qualitative
marked clock limit applies separately. This proves uniform
convergence \(F_T(y,p)\to a_\phi\Delta_{y,p}\) on
\(\Delta_{y,p}\ge\delta\), where \(a_\phi\) is the Gaussian
mean of \(\phi\).
[Density filtering and exact partitions](../../post_v7_research_2026-11-22/DENSITY_THRESHOLDED_SIBLINGS_EN.md)
[Qualitative scalar marked-clock limit](../../post_v7_research_2026-11-22/literature/OFF_PARENT_DENSITY_CATALOGUES_EN.md)

## A polynomial source–target separation can still fail

Put \(g=\log_2 3\) and \(a_0=g/2\).
Fix \(1<C<1/a_0\). The following argument uses the external
uniform floor \(d(P(u))\ge c/u\) on positive units, and
fixed-target comparable-height antichains of size
\(\gg X/(\ln X)^b\) for a fixed \(b\). For example the latter
follows from the prior peak-bounded Shaik construction
with \(b=0\). Alternatively, fix a nonperiodic unit target
\(a\) and use Leen's qualitative ordinary Gaussian law
jointly with the odd-unit residue condition. It gives
\(\gg X\) unit sources in a band whose first-hit clock
to \(a\) lies in an interval of length \(O(\sqrt{\ln X})\).
Choose one exact clock, obtaining \(b=1/2\).
Both routes give actual sources in \([c_aX,C_aX]\) for
fixed positive constants.
[Comparable-height antichains](../../post_v7_research_2026-11-22/literature/PEAK_BOUNDED_ANTICHAINS_EN.md)
[Leen, Brownian law with terminal data and arithmetic progressions](https://doi.org/10.5281/zenodo.23252395)
[Uniform density floor, Weaver paper 10/v3](https://rstation.ai/problems/collatz/papers/10/v3)

Take such an antichain as the list of targets \(y\).
Its full predecessor sets \(P(y)\) are pairwise disjoint.
Two visits to selected targets before the common root
would contradict incomparability. If the second visit
were after that root, the root would be periodic.
Choose \(\nu\) with \(Ca_0<\nu<1\) and discard every
target reached from some source at most \(X^\nu\).
Each such source eliminates at most one target, so the
remaining count is still \(\gg X/(\ln X)^b\).
In particular every path to a remaining target stays
strictly above \(X^\nu\) through first arrival.

For each retained \(y\), choose two distinct actual
unit parents with exponents in \(3,\dots,8\). Use the first
as its specified observed parent \(p_y\) and the second
as \(q_y\). Their basins are disjoint, and
\(q_y\le 2^8y\), so the uniform floor gives
\[
 \Delta_{y,p_y}\ge d(P(q_y))\gg 1/X,\qquad
 \sum_y\Delta_{y,p_y}\gg(\ln X)^{-b}.
\]

Take a dyadic \(T\) comparable to \(X^C\), with source
band \([T/2,T)\) and \(M=\log_2 T-1\).
If a source contributes to \(F_T(y,p_y)\), its actual
first ordinary hit occurs after \(2M\) steps for large
\(X\), because the lower end of the clock window is
\(c_0\ln v-O(\sqrt{\ln v})\). Thus all its first \(M\)
shortcut states exceed \(X^\nu\). Let \(J\) be the number
of odd departures in those \(M\) steps. The exact positive
correction product there is at most
\(\exp(M/(3X^\nu))\). For a small fixed \(\eta>0\) with
\(C(a_0+g\eta)<\nu\), an input with \(J\le(1/2+\eta)M\)
therefore obeys
\[
 T_0^M(v)\le v\,3^J2^{-M}\exp(M/(3X^\nu))
          \ll X^{C(a_0+g\eta)}<X^\nu.
\]
This contradicts the absence of a small predecessor.
The common exceptional event \(J>(1/2+\eta)M\)
has fraction \(O(T^{-c})\) by exact fair parity coding
on the aligned band, for some \(c>0\).

A source can contribute to the scalar of at most one
target on our list, since the full predecessor sets
are disjoint. Consequently
\[
 \sum_y F_T(y,p_y)=O(T^{-c}),\qquad
 \min_y \frac{F_T(y,p_y)}{\Delta_{y,p_y}}
          =O(T^{-c}(\ln X)^b)\longrightarrow0 .
\]
This is an obstruction to a uniform relative scalar
bound on these polynomial source scales even though
each \(\Delta_{y,p_y}\) is positive. Here the target height
exponent in \(T\) is \(1/C>a_0\). It leaves the smaller
targets in the shift-averaged mixing window unresolved.
The argument controls the lower end of a central clock
window. It gives no contrary assertion about unmarked
predecessor density at this same source scale.
[Shift-averaged target window](SHIFT_AVERAGED_MARKED_MIXING_EN.md)
