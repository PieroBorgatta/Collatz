# Exact overshoot correction for the true band sinks

24 November 2026. The probability of leaving a finite logarithmic band forever has an exact integral deficit from the probability of leaving the whole high half-line. The deficit is strictly positive and is \(R^{-1}\) times a nonconstant dyadically periodic factor. This sharpens the upper bound in the band saturation theorem.
[True-sink model](TRUE_SINK_BAND_MODEL_EN.md) ·
[Exact band saturation](ASYMPTOTIC_BAND_SATURATION_EN.md) ·
[Earlier dyadic first-exit profile](../../post_v7_research_2026-11-22_continuation/adversarial/FIRST_EXIT_PHASE_PROFILE_EN.md)

Let the homogeneous odd-step walk have independent valuations \(A_i\) with \(\Pr(A_i=e)=2^{-e}\). Write
\[
 S_j=\sum_{i=1}^j(\ln3-A_i\ln2),\quad
 M=\max_{j\ge0}S_j,\quad d=\ln(4/3).
\]
Its multiplicative walk \(e^{S_j}\) is a positive mean-one martingale. For \(z\ge1\), \(q(z)\) is the probability of staying below 1 at every positive clock when started at \(z\). For \(1\le z<R\), \(q_R(z)\) is the probability of staying outside \([1,R)\) at every positive clock. All paths tend to zero at late clocks by the negative log drift.

For \(R\ge3/2\) one has the exact identity
\[
 \boxed{\quad
 D(R):=d-\int_1^R q_R(z)\,\frac{dz}{z}
   =\int_1^\infty q(Rv)\Pr(M\le\ln v)\,\frac{dv}{v}.
 \quad}                                                                  \tag{1}
\]
In particular,
\[
 \frac1{24R}\le D(R)\le\frac{2}{3R},
 \qquad
 K(\infty)-K(R)\ \ge\ \frac{D(R)}{2\alpha_*}.
                                                                         \tag{2}
\]

## Reverse the path segment above the band

An additional path counted by \(q_R(z)-q(z)\) jumps above the band on its first odd step. Indeed, if it first drops below one, its first subsequent crossing of one would land in the band because the largest upward multiplier is \(3/2\). For the same reason, an additional path remains at or above \(R\) through its final high state \(u\ge R\), at some clock \(j\ge1\), and all later states are below one. Its path before \(u\) at clocks \(1,\ldots,j\) stays at or above \(R\). At clock zero it is in \([1,R)\).

For a fixed \(j\) and fixed valuation word through time \(j\), change variables \(u=z e^{S_j}\), which preserves logarithmic measure. The independent suffix after \(u\) then contributes \(q(u)\). Reverse the finite word from \(u\). The starting \(z\) is its first state below \(R\), at reverse clock \(j\). Conversely any first reverse downcrossing of \(R\) from \(u\ge R\) lands at a height at least \((2/3)R\ge1\), because the least inverse multiplier is \(2/3\). Thus it gives an allowed starting height \(z\). The reversed finite valuations have the same joint probabilities as the original word. Summing the disjoint first-downcrossing events and using Tonelli gives
\[
 \int_1^R(q_R(z)-q(z))\,\frac{dz}{z}
 =\int_R^\infty q(u)\Pr\{\exists j\ge1:u e^{-S_j}<R\}\,\frac{du}{u}.
\]
For \(u/R\ge1\), the complementary event is \(M\le\ln(u/R)\). Subtract this identity from the missing tail \(\int_R^\infty q(u)du/u\) and use \(\int_1^\infty q(z)dz/z=d\) to obtain (1).

To check (2), choose a first valuation sending \(z\) below \(1/2\) and use Doob's inequality for the remaining maximum. The geometric tail gives \(q(z)\ge1/(12z)\). The first-step descent requirement gives \(q(z)\le2/(3z)\). A further use of Doob gives \(\Pr(M\le\ln v)\ge1-1/v\) for \(v\ge1\). Thus the lower integral bound in (1) is
\[
 \frac1{12R}\int_1^\infty(1-1/v)\,\frac{dv}{v^2}
       =\frac1{24R},
\]
and the upper bound follows directly. The stationary harmonic cut bound \(K(R)\le(2\alpha_*)^{-1}\int_1^Rq_R(z)dz/z\) yields the last inequality in (2). This sharpens the earlier bound which treated the two overshoot terms separately.

## An exact periodic factor

Condition on the first exponent. With an independent copy of \(M\) for the future maximum, the geometric tail gives
\[
 q(z)=\mathbb E\,2^{-\lfloor\log_2(3z)+M/\ln2\rfloor}.
\]
Thus \(q(2z)=q(z)/2\) for \(z\ge1\), and (1) yields \(D(2R)=D(R)/2\) for \(R\ge3/2\). Define \(\phi(x)=e^xq(e^x)\) for \(x\ge0\), extending it periodically with period \(\ln2\). The factor \(G(x)=e^xD(e^x)\) for \(x\ge\ln(3/2)\) has the same period and satisfies
\[
 G(x)=\int_0^\infty \phi(x+t)e^{-t}\Pr(M\le t)\,dt .
\]
For \(m\in\mathbb Z\), put \(\omega_m=2\pi m/\ln2\), using the Fourier convention with kernel \(e^{-i\omega_m x}\). The conditional formula for \(q\) writes
\[
 \phi(x)=\tfrac13\mathbb E\bigl[e^{-M}f(x+\ln3+M)\bigr],
 \qquad f(x)=e^{[x]_{\ln2}},
\]
where the remainder is in \([0,\ln2)\). Its Fourier coefficient is
\[
 \widehat\phi(m)=\frac{e^{i\omega_m\ln3}}{3\ln2\,(1-i\omega_m)}
                 \mathbb E e^{-(1-i\omega_m)M}.
\]
For the correction kernel, integration conditional on \(M\) gives
\[
 \int_0^\infty e^{-(1-i\omega_m)t}\Pr(M\le t)\,dt
   =\frac{\mathbb E e^{-(1-i\omega_m)M}}{1-i\omega_m}.
\]
The resulting coefficients are
\[
 \boxed{\displaystyle
 \widehat G(m)=
   \frac{e^{i\omega_m\ln3}}{3\ln2\,(1-i\omega_m)^2}
        \left(\mathbb E e^{-(1-i\omega_m)M}\right)^2 .}                    \tag{3}
\]

The transform in this formula is nonzero. Let \(L\) be the first strict ascending ladder time of \(S_j\) and \(p=\Pr(L<\infty)\). One large initial negative jump followed by Doob's inequality gives \(p<1\). The supremum is zero when \(L=\infty\), while on a finite first ladder step it equals \(S_L\) plus an independent copy of \(M\). Thus for \(\operatorname{Re}s>0\),
\[
 \mathbb E e^{-sM}
   =\frac{1-p}{1-\mathbb E[e^{-sS_L};L<\infty]} ,
\]
with denominator of magnitude at least \(1-p>0\). Every coefficient in (3) is nonzero. The periodic factor is consequently nonconstant, with average \((\mathbb E e^{-M})^2/(3\ln2)\). Absolute convergence of the Fourier coefficients also gives a continuous representative of this factor by the convolution formula. The raw normalized sink layer in \([1,R)\) has coefficient \(\frac13\int_1^Rq_R(z)dz/z\), so its missing mass from \(d/3\) is exactly \(G(\ln R)/(3R)\). The optimum may have additional loss from the finite inverse choices.


## Explicit corners of the periodic factor

There is also a direct real-space formula. Write \(\ell=\ln2\), let \(M_1,M_2\) be independent copies of \(M\), and define the continuous \(\ell\)-periodic function
\[
 g(s)=e^{[s]_\ell}(2\ell-[s]_\ell).
\]
For \(s\in[0,\ell)\), partition the integral at successive periods to verify
\(\int_0^\infty e^{-u}f(s+u)du=e^s(2\ell-s)\).
Conditioning the correction kernel on \(M_2\) and then inserting the formula for \(\phi\) therefore gives
\[
 G(x)=\tfrac13\mathbb E\!\left[
          e^{-M_1-M_2}g(x+\ln3+M_1+M_2)\right].                         \tag{4}
\]
The function \(g\) is Lipschitz with one-sided derivatives everywhere. At a period endpoint its right derivative minus its left derivative is one. The log drift ensures that \(M\) is attained at finite time almost surely and thus has a countable atomic law. The bounded derivatives in (4) justify taking both one-sided derivatives term by term. At \(x\equiv-\ln3\bmod\ell\), only the event \(M_1=M_2=0\) contributes a jump. Indeed any positive value of \(M_1+M_2\) is of the form \(n\ln3-D\ln2\) with \(n\ge1\), and cannot be a multiple of \(\ell\). The derivative jump there is exactly
\[
 G'_+(x)-G'_-(x)=\tfrac13\Pr(M=0)^2>0 .
\]
This identifies a corner of the true band-sink correction independently of its Fourier expansion.


## Concavity of the raw sink profile at every width

The mass-transport identity has a version for all \(R>1\). Reverse from the last high state \(u\ge R\) of a path in \(q_R-q\), and require the first reverse visit to the band \([1,R)\). Intermediate states can lie on either side of the band when \(R<3/2\). The same log change of variables gives
\[
 D(R)=\int_R^\infty q(u)\,
    \Pr\{u e^{-S_j}\notin[1,R)\ \text{for all }j\ge1\}\,\frac{du}{u}.
\]
For \(R\ge3/2\) the first reverse drop below \(R\) must hit the band, recovering (1). The event of never dropping below \(R\) is always allowed, so the bounds (2) on \(D(R)\) hold for every \(R>1\).

Put \(J(t)=\int_0^tq_{e^t}(e^x)\,dx\) for \(t\ge0\). This unweighted logarithmic sink profile is concave, nondecreasing, and 1-Lipschitz. To prove it, let \(L_N(t)\) be the Lebesgue measure of the union of the intervals \([S_j,S_j+t)\), \(0\le j\le N\), in a single walk realization. Sort their starting points. The union length is \(t\) plus the sum over consecutive sorted gaps of the lesser of \(t\) and the gap. This is pointwise concave and nondecreasing, with Lipschitz constant \(N+1\).

The new measure contributed by the chronological interval at \(S_j\), averaged over the walk, is \(\int_0^t q_j(x)\,dx\), where \(q_j(x)\) is the probability of avoiding \([0,t)\) for the first \(j\) positive clocks from \(x\). Indeed after translation by \(S_j\), the previous intervals have starting points given by negatives of the partial sums of the reversed first \(j\) increments. Membership in any previous interval is exactly a visit to \([0,t)\) by the corresponding reverse list of increments from \(x\in[0,t)\). Their joint law is unchanged by reversal. Therefore \(\mathbb E L_N(t)/(N+1)\) is the Cesàro average of \(\int_0^tq_j(x)dx\). The latter integrals decrease to \(J(t)\). Taking the limit gives the stated concavity and Lipschitz bound. The limit is \(d\) as \(t\to\infty\), and the exact tail is positive at every finite width. Concavity and monotonicity therefore also give strict increase. The optimal log-width profile has a different shape.
[Nonconcavity of the optimized profile](LOG_BAND_OPTIMUM_NONCONCAVITY_EN.md)

For another description, set \(A=\inf\{-S_j:S_j<0,\ j\ge1\}\) and \(B=\inf\{S_j:S_j>0,\ j\ge1\}\), with \(B=\infty\) when there is no positive visit. These nearest distances are positive when finite, because the log drift makes the set of visits in any bounded interval finite, and no positive clock has \(S_j=0\). For each walk, the surviving starts in \([0,t)\) have \(x<A\) and \(x\ge t-B\), up to endpoints. Their length is
\[
 t-(t-A)_+-(t-B)_++(t-A-B)_+.
\]
Consequently the distributional second derivative of \(J\) on \((0,\infty)\) is the signed measure \(-\mathcal L(A)-\mathcal L(B)+\mathcal L(A+B)\), with masses at infinity omitted. The union argument shows that this signed measure is nonpositive. It is purely atomic, since the finite distances come from finite valuation words.

## Relationship to the microscopic void benchmark

Weaver's microscopic occupation theorem gives the same normalized deficit as the model void probability \(\pi_0(\log_2R)\). His equation (C.4), stated there for the unit log-base-two band, is the last-visit formula. The same finite last-visit sum works for any fixed width. For \(R\ge3/2\), his equation (D.1) gives the same explicit expression as (4) after changing log units. Indeed with \(W=A\ln2-\ln3\), independent of \(M_1,M_2\), geometric summation gives
\[
 \mathbb E(W-M_1-M_2-\ln R)_+=D(R).
\]
The function \(g\) and its Fourier coefficients in (3)–(4) also appear, after unit conversion, in his equations (D.7)–(D.8). The finite-word reversal above obtains the correction directly from the model sink density. The application to the optimal saturation bound, the exact derivative jump, and the concavity argument concern that sink profile.
[Weaver, Paper 18 v1, Parts C–D](https://rstation.ai/problems/collatz/papers/18)
