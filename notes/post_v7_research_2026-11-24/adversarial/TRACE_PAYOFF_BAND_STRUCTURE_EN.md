# Large trace payoff and small-payoff curvature in the band model

24 November 2026. Consider maximizing raw gain plus \(\theta\) times canonical harmonic gain in an actual comparable band, \(\theta\ge0\). Once the trace-weighted band theorem transfers this objective to the stationary inverse model, two refinements follow. The large-\(\theta\) residual has a power rate even without an ordinary peak cap. The positive octave corner persists for sufficiently small \(\theta>0\).
[Trace-weighted band transfer](../TRACE_PAYOFF_ANTICHAINS_EN.md) ·
[Exact raw octave witness](LOG_BAND_OPTIMUM_NONCONCAVITY_EN.md)

## A quantitative residual without a cap

Let \(h_{\rm stat}\) be the stationary density relative to full ternary Haar probability, and \(\alpha_*\) its unit floor. Fix \(R>1\). In a true band sink component of root \(r\) and scaled root height \(z\), write \(V_\theta(z,r)\) for the best relative objective. The sink alone gives \(1+\theta h_{\rm stat}(r)\). Any proper antichain has harmonic gain at most \(h_{\rm stat}(r)\) and raw gain at most \(h_{\rm stat}(r)/\alpha_*\).

Choose an integer \(E\ge1\). At any unit root at least two of the exponents in \([E,E+5]\) give integral unit parents, by the period of \(2\bmod9\). If one of these entire branches contains no band candidate, a proper antichain loses its harmonic mass of at least \(3\alpha_*2^{-E-5}\). Thus on such a root the excess over the sink objective is at most
\[
 \bigl(h_{\rm stat}(r)/\alpha_* -3\theta\alpha_*2^{-E-5}\bigr)_+ .
\]

For a fixed first exponent \(e\) that is integral, the inverse parent coordinate is Haar-uniform after conditioning on the root residue modulo three. Its starting inverse multiplier is \(2^e/3\). The first-gain-crossing bound from the octave proof gives probability \(O_R(2^{-2e})\) that this arm has any band candidate at all. Indeed a candidate requires a continuation with forward gain at least \(2^e/(3R)\). That bound includes the parent as the zero-length continuation. Summing over the six exponents bounds the Haar probability of the exceptional roots by \(O_R(2^{-2E})\), uniformly in \(z\).
[First-gain-crossing inverse branch bound](LOG_BAND_OPTIMUM_NONCONCAVITY_EN.md)

For \(1<p<2\) the stationary density is in \(L^p\). Integrate the excess above the sink on the good roots using the threshold estimate, and on the exceptional roots using Hölder and the general raw bound \(h_{\rm stat}/\alpha_*\). After integrating the sink's height probability the aggregate excess is therefore
\[
 O_{R,p}\!\left(
        \theta^{1-p}2^{(p-1)E}
          +2^{-2(1-1/p)E}\right).
\]
Take \(E\) of size \(p\log_2\theta/(p+2)\). With \(J(t)\) the sink integral at log width \(t\), the limiting support function \(\Xi_R\) satisfies
\[
 \Xi_R(\theta)=\theta\,\frac{J(\ln R)}2+
                    \frac{J(\ln R)}3+
        O_{R,p}\!\left(\theta^{-2(p-1)/(p+2)}\right).
\]
The slope uses \(\int h_{\rm stat}=1\); the residual uses the Haar unit mass \(2/3\). The error is nonnegative. With a finite cap the forbidden first branch can instead be chosen to lie above that cap, which gives a fixed harmonic loss and the stronger exponent \(p-1\).
[El Jaouhari, stationary density regularity](https://doi.org/10.5281/zenodo.23377671) ·
[True sink logarithmic profile](BAND_SINK_OVERSHOOT_EN.md)

## Exact model cost of source-local restrictions

For any integrable nonnegative payoff \(g(h_{\rm stat})\) on the units, sum that payoff times the relative raw gain over all source vertices in the true sink model. One may restrict the scaled source to a subinterval and impose a property of its forward valuation list up to its last band vertex. The resulting coefficient is \(1/2\) times the Haar mean \(\int_{\rm units}g(h_{\rm stat})\) times the fair forward probability of the property integrated in logarithmic source height.

To prove this, let \(w\) be an inverse word from a sink to the source, \(D\) its total, and \(\Omega_w\) its gain. Make the affine change from root coordinate to residual ternary coordinate. Legality contributes \(3^{-|w|}\), so the gain-weighted factor becomes \(2^{-D}\). The root height is source height times \(\Omega_w\), preserving log measure. The future no-band-return probability \(q_R\) at the root then completes the event that this is the actual last band time in the homogeneous walk. For each forward path there is only one last band time. Summing over its finite possibilities proves the claim by Tonelli. The statement concerns the limiting local model and does not require a first moment for the actual trace over all high sources.

## The positive corner survives small trace weight

Write \(F_\theta(t)=\Xi_{e^t}(\theta)\). In the two endpoint slices for the octave corner proof, comparable bad endpoints have total added payoff bounded by their fair forward return estimate with source factor
\[
 \tfrac12\int_{\rm units}(1+\theta h_{\rm stat})\,d\lambda_3
      =\tfrac13+\tfrac12\theta .
\]
The model cost above applies because the relevant comparable visit is no later than the source's true union-band sink. Thus the thin-slice deletion still costs \(o(\epsilon)\) at \(t=\ln2\), and the difference-of-convex argument uses the same factor in its comparable-separation measure.

In the positive ternary witness set \(E_0\) for reference root 53, restrict also to \(h_{\rm stat}(r)\le M\). Choose \(M=16\cdot3^{43}\). Since the full Haar mean of the density is one and \(\lambda_3(E_0)>\frac18\,3^{-43}\), this leaves measure at least \(\frac1{16}\,3^{-43}\). The raw mixed increment in each witness group is greater than \(1/9\). Each of the two subtracted optima can gain at most \(\theta h_{\rm stat}(r)\) from the harmonic term. The two added terms are nondecreasing with \(\theta\). Therefore for \(0\le\theta\le3^{-43}/576\), the mixed increment is still at least \(1/18\). The same height interval and sink probability \(3/64\) give
\[
 (F_\theta)'_+(\ln2)-(F_\theta)'_-(\ln2)
       \ge 3^{-43}/12288 .
\]
The proof is independent of how an optimizer is chosen when there are ties.
