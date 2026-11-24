# Exact signed trace flux in a fixed first-arrival mark

24 November 2026. The signed reciprocal flux of the
integer canonical trace has a fixed value in the high
limit of each nonperiodic off-parent mark. Thus its
full-band first-moment question reduces to control of
one upward-crossing residue class, including when the
terminal target is on an otherwise unknown orbit.
[Global flux and divergent components](adversarial/TRACE_FLUX_AND_INTEGRABILITY_EN.md) ·
[Canonical inverse occupation](adversarial/CANONICAL_BAND_OCCUPATION_EN.md)

Let \(A=P(y)\setminus P(p)\) for a specified parent
\(p\) of a nonperiodic target \(y\), or use the full
predecessor mark. Write \(d_A\) for its odd-relative
natural density and \(\Lambda\) for the weighted mean
with weight \(1/P_y(v)\). Put \(d=\ln(4/3)\). Define
\(h_A(y)=C=dy\Lambda/2\), \(h_A(v)=h(v)\) on
\(A\setminus\{y\}\), and zero off \(A\). This definition
uses the actual harmonic root value after excluding
the parent. All predecessor branches into any other
vertex of \(A\) remain in \(A\).

For \(X\ge\max(y,U(y))\), let \(J_+^A(X)\) sum \(h_A(v)/v\) over
odd downcrossings \(v>X\ge U(v)\), and let \(J_-^A(X)\)
sum it over odd upcrossings \(v\le X<U(v)\). Harmonic
incoming rows for targets in \(A\) use every source
in \(A\setminus\{y\}\) whose next state is one of those
targets. No edge out of \(y\) belongs to these rows,
by nonperiodicity. Dividing each row by its target
gives the coefficient \(3/(3v+1)\) on the incoming
trace. Since this equals \(1/v-1/[v(3v+1)]\),
subtracting the common below-cut terms gives the exact
identity
\[
 J_+^A(X)-J_-^A(X)=\frac Cy+
     \sum_{\substack{v\in A\setminus\{y\}\\U(v)\le X}}
                          \frac{h(v)}{v(3v+1)}.                            \tag{1}
\]
Each fixed incoming row has finite harmonic mass,
and the reciprocal coefficient is comparable to
the incoming one. The sum over targets at most
\(X\) therefore converges.

On any actual path in the mark, the survival weight
from its source starts at one and is multiplied at
odd state \(v\) by \(3v/(3v+1)\). Its loss before
\(y\) is therefore the sum, over the distinct states
\(v\in A\setminus\{y\}\) on that path, of the previous
survival weight divided by \(3v+1\). For a fixed
state \(v\), its contribution in the odd natural
mean is \(\beta_v/(3v+1)\), where \(\beta_v\) is the
full first-arrival survival mean for that state.
The ancestors of such \(v\) all share the mark, so
the term uses the full \(\beta_v\). The reciprocal
packing estimate bounds the sum of terms with
\(v>B\) by \(O(B^{-\eta})\) uniformly on actual
distinct paths. One can therefore take natural
means first over the finitely many states up to
\(B\), then send \(B\) to infinity. Since
\(h(v)=d v\beta_v/2\), this proves
\[
 \sum_{v\in A\setminus\{y\}}\frac{h(v)}{v(3v+1)}
                         =\frac d2(d_A-\Lambda).
\]
Every summand omitted from (1) has
\(v>(2X-1)/3\). The same high-state bound gives
\[
     J_+^A(X)-J_-^A(X)=\frac d2d_A+O(X^{-\eta}).                           \tag{2}
\]
[Uniform high reciprocal bound](../post_v7_research_2026-11-22_continuation/adversarial/SHARP_COMMON_CLOCK_HEIGHT_RATIO_EN.md) ·
[Integer canonical trace](https://doi.org/10.5281/zenodo.23025885)

## Reduction of uniform integrability to upward crossings

On any fixed binary valuation class and bounded trace
cutoff, the high-band law is the clipped Haar mean
times the stable mark density. By summation by parts
the corresponding clipped reciprocal crossing fluxes
converge. Their unclipped stationary baselines in
the two directions are
\[
 J_-^0=\tfrac14 d_A\ln(3/2),\qquad
 J_+^0=J_-^0+\tfrac d2 d_A.
\]
Only valuation one goes up. Its sources lie in
\(((2X-1)/3,X]\). Assume its high trace tail is
uniformly integrable there. Then \(J_-^A\to J_-^0\)
and (2) gives \(J_+^A\to J_+^0\). The latter convergence
controls the trace tails for downcrossings, including
the tail over large valuation exponents. For each
fixed bound on the exponent and each fixed trace
clip, the retained nonnegative flux has a limit.
As both clips are relaxed those retained limits
increase to \(J_+^0\), leaving a vanishing remainder.

For fixed \(e\ge2\), its downcrossing source interval
has asymptotic ratio \(2^e/3\ge4/3\). Finitely many
translated choices of the threshold cover any fixed
comparable source band, using slightly shrunken
crossing intervals to avoid endpoint rounding. The
valuation-one class is covered by finitely many
upcrossing intervals in the same way. For large
enough \(e\) depending only on the band ratio, every
source in the band crosses down at a threshold just
below the band's lower endpoint. The full-band trace tail is therefore
uniformly integrable. Conversely, the valuation-one
crossing set is contained in one fixed comparable
band, so the full-band property implies the
upward-crossing property.

This equivalence concerns the tail control, which
remains open. Equation (2) fixes the signed
difference while allowing a common excess in the
two directions. The finite target mark is what
makes its signed limit independent of the future
survival of the observed orbit.
[High-band weak law](INTEGER_TRACE_DISTRIBUTION_EN.md) ·
[Whole-component signed flux](adversarial/TRACE_FLUX_AND_INTEGRABILITY_EN.md)
