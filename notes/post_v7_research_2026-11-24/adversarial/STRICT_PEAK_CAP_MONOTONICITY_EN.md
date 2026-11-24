# Every physical peak-cap increase admits new antichain mass

24 November 2026. Fix a height ratio \(R>1\) and two odd-height caps \(R\le b_1<b_2<\infty\). For a fixed nonperiodic odd unit target and forbidden last parent, use the normalized comparable-band optimum \(K(R;b)\) with the ordinary physical cap \(3bX\). If the weighted mark is positive, then
\[
 \boxed{\, K(R;b_2)>K(R;b_1)\, .}
\]
There is an explicit positive lower bound on the difference from one finite parity word and one interval of scaled source heights. The argument uses the existing weighted spatial and late-height transfer and holds for every fixed cap interval, however small.
[Capped charge model](../CAPPED_CHARGE_EN.md) ·
[Actual weighted spatial and late-height transfer](../../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md)

## Program a peak in the added cap interval

Choose an interior height \(z_0\in(1,R)\) and a desired peak \(b_0\in(b_1,b_2)\). The numbers \(3^k/2^D\) approximate \(b_0/z_0>1\) at arbitrarily large positive \(k\), because the fractional parts of \(k\log_2 3\) are dense and recur in every open subinterval. Choose such a gain \(G=3^k/2^D\) with \(k\ge2\) and \(a=D-k+1\ge2\). The latter follows for sufficiently large \(k\) from \(D=k\log_2 3+O(1)\). Take a closed interval \([z_1,z_2]\subset(1,R)\) containing \(z_0\) in its interior, such that
\[
 Gz\in(b_1,b_2)\quad(z_1\le z\le z_2).
\]
Choose \(k\) sufficiently large at the start to ensure \(3R/2^a<1/4\). Fix a positive valuation \(E\) with \(3b_2/2^E<1/8\).

Prescribe the first \(k+1\) odd valuations to be
\[
 (a,\underbrace{1,\ldots,1}_{k-1},E).
\]
For a source of scaled height \(z\), the first odd step falls below \(1/4\) at homogeneous scale. The following \(k-1\) odd steps reach \(Gz\) by strictly increasing odd heights, and the final step falls below \(1/8\). The source itself is below \(b_1\). Thus the ordinary physical peak along the prescribed fragment is strictly between \(3b_1X\) and \(3b_2X\) for all sufficiently large \(X\). This follows uniformly on the interval from the fixed positive margins and bounded affine offsets. Every prescribed odd state tends to infinity uniformly in its scaled source interval, so the fragment precedes the first visit to the fixed target.

Keep those marked odd unit starts which have no further odd state at or above \(X\) between the end of the fragment and the first target. Call the resulting set \(G_X\). It respects the cap \(3b_2X\). In fact after the fragment every ordinary rise starts below \(X\) and has image at most \(3X+1\), which is below \(3b_2X\) for large \(X\).

## Incomparability and mass

Two sources of \(G_X\) cannot be comparable before their common target. Any later band state before the programmed peak has next odd valuation one, whereas a source of \(G_X\) begins with valuation \(a\ge2\). The peak is above \(RX\). After the peak the trajectory goes below \(X\) with no further band visit. These exhaust the possible positions of a second \(G_X\) source.

Every positive band source comparable to a source of \(G_X\) before the common target fails the original cap \(3b_1X\). An incoming source shares the entire forbidden peak. A later band source is reached before the peak and still shares it. The source of \(G_X\) itself also fails that cap. Therefore any maximizing antichain for \(3b_1X\) can be enlarged by all of \(G_X\) at cap \(3b_2X\), with no losses.

Let \(y\Lambda>0\) be the fixed normalization from the weighted mark. The prescribed word has conditional odd probability \(2^{-(D+E)}\), and the unit factor is \(2/3\). After the programmed fall the independent homogeneous odd multiplier is a positive martingale with mean equal to its starting height, since \(\mathbb E[3/2^A]=1\). The probability it ever reaches one from below \(1/8\) is at most \(1/8\). Weighted spatial transfer gives the corresponding law over each finite horizon on \([z_1,z_2]\). The later actual high-event bound lets that horizon go to infinity. The limiting lower bound on the normalized mass of \(G_X\) is
\[
 \liminf_{X\to\infty}
 \frac{\sum_{v\in G_X}\Omega_y(v)}{y\Lambda}
 \;\ge\; \frac7{24}\,2^{-(D+E)}\ln\frac{z_2}{z_1}.
\]
Here the factor \(1/2\) converts the relative odd spatial mean to mass per interval length. The probability \(7/8\) is a lower bound uniform in \(z\) for the independent no-rebound test after completing the finite word. At any fixed finite lookahead the height boundary sets have measure zero and the actual affine and homogeneous tests agree away from shrinking neighborhoods. A large-valuation tail can be truncated first if the test is phrased in odd steps; equivalently check later high vertices in shortcut time, where the parity test is finite, then use the late-height bound. The positive expression above is the claimed strict difference lower bound. Each pair of caps has its own finite word and bound.


## Smaller caps and continuity

The strict increase also holds when \(1\le b_1<R\). Add the genuine first high exits from \(X\) at scaled heights \(z\in(b_1,\min(b_2,R))\). They respect the larger cap because their later odd states are below \(X\). An incoming comparable source shares their forbidden initial odd image \(3v+1\), and a later comparable source cannot lie in the band. Their limiting raw mass is the positive quantity \((1/3)\int q(z)\,dz/z\) over the indicated interval. If \(b_1<1\) there are no initially eligible band sources, so the nontrivial cap range starts at \(b=1\).

The coefficient is \(1/3\)-Lipschitz in \(\ln b\). A larger cap optimizer loses at most the total raw mass of the sources eligible at the larger cap but ineligible at the smaller one. In the homogeneous model, set \(M_0=\sup_{j\ge0}F_j\), with \(F_0=1\). For each realization \(M_0\), the added \(z\)-interval is \([b_1/M_0,b_2/M_0)\cap[1,R)\), of logarithmic measure at most \(\ln(b_2/b_1)\). Integrating its measure with the odd-unit factor \(1/3\) gives the bound. The fixed parity and late-height transfer applies to this entire eligible mass.
[Small-cap and continuity observations, complementary cut comparisons](../literature/CAPPED_BAND_STRICTNESS_EN.md)

## Sharp order of the loss at large cap

Fix \(R>1\) and choose a nonempty compact interval
\[
 [z_1,z_2]\subset(\max(1,2R/3),R).
\]
For every \(b\ge R\),
\[
 \boxed{\quad
 \frac{1}{144 Rb}\int_{z_1}^{z_2}(3z/2-R)\,\frac{dz}{z}
 \ \le\ K(R)-K(R;b)\ \le\ \frac{R-1}{3b}.
 \quad}                                                                   \tag{1}
\]
The upper bound is the existing mass comparison: the uncapped optimizer loses at most all the sources violating the cap, with fair probability at most \(z/b\) by Doob's inequality. The lower bound uses true band sinks with a late rare excursion above the cap.

Start the fair odd multiplier process at \(z\) in the specified interval. Require first exponent one, of probability \(1/2\), so the next height is \(w=3z/2>R\). From \(w\), stop at the first height below \(R\) or at least \(2b\). The log walk has negative drift, so this is a finite stopping time almost surely. The positive mean-one multiplier process stopped there remains bounded by \(3b\), because its maximum upward multiplier is \(3/2\). Its mean at the stopping time is \(w\). On the lower exit the value is less than \(R\); on the upper exit it is at most \(3b\). Thus the probability of the upper exit is at least \((w-R)/(3b)\).

After the upper exit, negative drift still implies a future first downcrossing below \(R\). For any pre-crossing height \(u\ge R\), the geometric probabilities satisfy
\[
 \frac{\Pr(3u2^{-A}<1/2)}{\Pr(3u2^{-A}<R)}
 =
 2^{-\lfloor\log_2(6u)\rfloor+\lfloor\log_2(3u/R)\rfloor}
 \ge\frac1{4R}.
\]
The same lower bound applies to the probability the first downcrossing overshoots below \(1/2\), by summing over its time and preceding height. After landing below \(1/2\), the positive mean-one multiplier martingale has probability at least \(1/2\) of never reaching one again. These conditions ensure that the trajectory after the initial departure never has another band state. They also force an odd state of height at least \(2b\), strictly past the smaller cap.

For actual starts, the same event may first be tested through a finite shortcut horizon and truncated to completed upper and lower crossings. At fixed horizon there are finitely many parity tests and affine boundaries. Weighted spatial transfer gives the homogeneous law away from vanishing seam intervals. Sending the horizon to infinity and using the relative late-height bound yields the stated probability lower bound for marked actual true band sinks. This passes all finite fragments to the limit with the target fixed. Each such source is incomparable with all other added sinks. Its incoming comparables share the forbidden peak and therefore are ineligible at cap \(3bX\). Adding the whole family to a smaller-cap optimum is admissible in the uncapped problem. Multiplying the lower probabilities \(1/2\), \((3z/2-R)/(3b)\), \(1/(4R)\), and \(1/2\), with the source factor \(1/3\), proves (1).

If \(b_2\ge6b\), the same lower bound with an extra factor \(1/2\) holds for \(K(R;b_2)-K(R;b)\). At the upper exit the height is at most \(3b\). Doob's bound ensures probability at least \(1/2\) to downcross \(R\) before hitting \(b_2\). On such a downcrossing the geometric overshoot ratio is unchanged, since the upward cap constraint is on the past, and a downcrossing step cannot hit the cap. The continued non-rebound test ensures cap safety thereafter. The affine limit of the strict cap test again ignores only zero-measure boundaries. All these estimates concern fixed \(R,b,b_2\) at the top scale and give the asserted inverse-linear coefficient as \(b\) is increased afterward.
