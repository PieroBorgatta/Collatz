# Two obstructions to elementary fixed-mark upward-tail bounds

Let \(U(v)=(3v+1)/2^{a(v)}\), where \(a(v)=\nu_2(3v+1)\). Fix a positive odd unit nonperiodic target \(y\) and either its full predecessor mark or an off-parent mark with positive canonical budget \(C\). Use the canonical trace \(h\), the stationary Syracuse density \(\varphi\) in full ternary Haar normalization, and the gain \(\Omega_y\) along actual first arrivals. An upward crossing of height \(X\) is a source \(v\le X<U(v)\). For large \(X\) it necessarily has exponent one and \(v>(2X-1)/3\).

The questions below concern two possible bounds for the fixed-mark tail in [the signed flux note](../post_v7_research_2026-11-24/FIXED_MARK_TRACE_FLUX_EN.md). They leave that tail open.

## Arbitrarily many comparable upcrossings with gain greater than one

For each \(k\ge1\), there are arbitrarily high actual paths in the specified mark with crossing sources \(v_0,\ldots,v_k\) in forward order, no extra upward crossings between them, and exact gain \(\Omega_{v_k}(v_0)>1\). All odd heights through the first arrival at \(y\) are below \(2X\). In fact
\[
 \sum_{i=0}^{k-1}\Omega_{v_k}(v_i)>3k/4.
\]

Set \(a=\ln(3/2)\) and \(b=\ln(4/3)\). In homogeneous log height relative to \(X\), program valuation one below zero and valuation two above zero. On \([-b,a)\), this is the rotation by \(a\) modulo \(a+b=\ln 2\). Start at \(-b\). The rotation returns to \(-b\) at no positive time since \(a/\ln 2\) is irrational. It never reaches zero, which would immediately give a return to \(-b\). Each negative phase gives a crossing, because \(a>b\), and gaps between successive negative phases have at most three steps, because \(a<2b\). The \((k+1)\)st negative phase is strictly greater than \(-b\). Thus the gain to that phase lies in \((1,4/3)\). Any two negative phases have gain ratio greater than \(3/4\). Keep the word through the final crossing departure, so its endpoint is strictly above the threshold.

To realize this fixed word in the mark, write its forward affine map as \(u=(3^m v+C_w)/2^D\), where \(m\) is the odd depth and \(D\) the valuation total. Choose any allowed positive odd unit parent \(z\) of \(y\). Append one valuation \(E\) taking \(u\) to \(z\), then the fixed last step to \(y\). Choose \(E\) by
\[
 2^E z\equiv 1+2^{-D}(3C_w+3^{m+1})\pmod{3^{m+2}}.
\]
The right side is a unit, so the primitive root 2 gives one progression of exponents with arbitrarily large positive members. This makes \(u=(2^E z-1)/3\) a positive odd integer and makes \(v\) an integer congruent to one modulo three. Successive backwards odd inversions are integral by peeling off the last exponent in the numerator congruence modulo \(3^m\). Each inverse is positive and odd, and hence gives the exact forward valuation. All prefix states tend to infinity, so they cannot visit \(y\) or the excluded parent prematurely. The final allowed parent \(z\) is distinct from the excluded one. This completion is the usual primitive-root back-tracing mechanism from [Monks, Lemma 3.4](https://doi.org/10.1090/S0002-9939-06-08567-4), with one additional ternary digit for the source class.

Take \(X=4v/3\). All prescribed signs relative to \(X\) are strict in the homogeneous model, and the affine corrections are \(O_w(1/X)\) in scaled height. They therefore hold along these actual paths for large \(E\). The endpoint of the final crossing is the first inverse exit from \(y\) above \(X\) on the path, since its next forward odd state is the fixed \(z\). This proves the assertions. In particular the raw kernel that takes a crossing source to its preceding crossing sources in the inverse tree has no fixed power that is uniformly contracting over heights in the maximum row-sum norm. Every such power has a row with a term greater than one. The corresponding raw Green row sums are unbounded. The harmonic kernel includes the extra factor \(h(v_i)/h(v_k)\).

## Infinite trace mean after specifying an entire finite return pattern

Let \(u_X\) be the first inverse exit above \(X\) on the canonical harmonic ray. Fix a finite reversed word \(W\) of depth \(m\) and gain \(G\), and a positive-length compact interval \(I\subset(1,\infty)\) of scaled exit heights. Let \(B_X\) be the event that \(u_X/X\in I\) and the next inverse word is \(W\) with a unit leaf. If there are strict homogeneous height guards on all the word's vertices throughout \(I\), impose those guards as well. Then
\[
 \liminf_{X\to\infty}\mathbb E\bigl[h(u_X)\mathbf 1_{B_X}\bigr]=+\infty.
\]
This applies, for every fixed \(k\), to an event with at least \(k\) upward crossings before the inverse ray reaches an odd height \(2X\). Use the reversal of the rotation program above and choose a short interval about its final scaled height. Strict guards persist on a smaller interval, since the word is finite. The height cap concerns only this finite continuation and the preceding path to the first exit. For every finite \(X\), the compact height guard leaves finitely many exit roots in the expectation.

To prove the claim, let \(v_W(u)\) be the inverse leaf at a compatible exit root. The harmonic continuation cylinder has mass \(C^{-1}\Omega_y(u)G h(v_W(u))\). Positive harmonicity gives \(h(u)\ge G h(v_W(u))\). For any bounded finite ternary lower model \(g_j\uparrow\varphi\) Haar-almost everywhere, with \(0\le g_j(v)\le h(v)\) at positive odd integers, we obtain
\[
 \mathbb E[h(u_X)\mathbf 1_{B_X}]
 \ \ge\ \frac{G^2}{C}\sum_{u\in\mathcal U_X:\ u/X\in I,\ W\text{ legal}}
                      \Omega_y(u)g_j(v_W(u))^2.
\]
The scaled-height guards hold for large \(X\). For fixed \(j\) this is a bounded finite residue test on the exit cut. Its limiting lower bound is
\[
 \frac{G^2}{d\,3^m}
     \left(\int_I q(z)\frac{dz}{z}\right)
     \left(\int_{\mathbb Z_3} g_j(r)^2\,d\lambda_3(r)\right),
 \qquad d=\ln(4/3).
\]
The forward affine map from leaf residue to root residue has Haar factor \(3^{-m}\). All intermediate residues of a unit leaf are units, and the lower model vanishes outside units. The height factor is positive, because the geometric first valuation and the almost sure finite future maximum give \(q(z)>0\) for every finite \(z\). Let \(j\to\infty\). The stationary square integral is infinite by [El Jaouhari's density regularity theorem](https://doi.org/10.5281/zenodo.23377671). The fixed-mark residue law and finite lower models used here are in [Integer canonical trace in high comparable bands](../post_v7_research_2026-11-24/INTEGER_TRACE_DISTRIBUTION_EN.md), with the finite continuation law in [Canonical band occupation](../post_v7_research_2026-11-24/literature/CANONICAL_BAND_OCCUPATION_EN.md).

This excludes an integration of the deterministic linear bound on band occupation by exit-root trace even after conditioning on a feasible finite capped return pattern. The count on the stationary ray still has an exponential tail. Neither obstruction gives a lower bound on the actual unclipped occupation excess, which is the open part of the signed flux calculation.

## Exact finite replay

The rational checker covers rotations with one through 128 returns. It also constructs and follows the actual odd trajectories with one, two and three returns to the fixed target \(y=5\), excluding parent 13 and using final parent 53. The largest completed source has 59,051 bits. Normal and optimized Python outputs match byte for byte, with SHA-256 `c7a80a71bb108d4192a3a2d82192d829110cb83508dd8e28cd60f2409a8d336a`. The check verifies these finite witnesses. The divergence of the restricted trace moment is the paper deduction above.
[Exact finite checker](verification/check_fixed_mark_upcrossings.py)
