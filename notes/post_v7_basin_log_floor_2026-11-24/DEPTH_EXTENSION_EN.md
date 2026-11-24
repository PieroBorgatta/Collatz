# Fork mass with no restriction on the shortcut clock

24 November 2026. Fix \(k,L\ge1\) and use the side sources of a length-\(L\) exponent-one chain starting at \(y_0\equiv-1\pmod{3^{k+L}}\), as in the [fork construction](FORK_MASS_EN.md). A selected source starts at a side vertex of the chain, reaches \(y_0\) along the chain, and then follows an actual connector from \(y_0\) to a specified mark. The connector includes the portal edge if the chosen construction uses one. The upper bound allows all side and portal exponents, and the connector may be empty.

Take a finite injective positive odd unit segment \(y_j=S^j(b)\). At each \(y_j\), \(j\ge1\), select distinct first-arrival words with first arrival tested also at time zero. The last odd parent of each selected arrival differs from \(y_{j-1}\). Write \(\Omega_j\) for the homogeneous gain of the observed orbit from \(b\) to \(y_j\), \(\Omega(w)=3^d2^{-A}\) for the gain of an alternative word with \(d\) odd-to-odd steps and total valuation \(A\), and \(\Gamma(w,j)=\Omega(w)/\Omega_j\).

**Proposition.** Fix an integer \(C\ge1\) and an integer \(H\ge k+L\). If each connector from \(y_0\) has odd depth at most \(CH\), the total relative gain from all selected length-\(L\) forks is \(O_C(H3^{-k}2^{-L})b e^{27}\). For fixed \(k\) and \(H=O(k+L)\), the gain is uniformly summable over all lengths and all finite selections on one observed segment.

The argument uses the arithmetic progression bound of the [fork mass note](FORK_MASS_EN.md), the published v7 packing, and the [guarded first-arrival multiplicity theorem](../post_v7_research_2026-11-17/agents/B_SOURCE_MULTIPLICITY_EN.md). The routing theorem is unnecessary for the upper bound. The bound applies to the elementary one-parent route as well as to the linear total-valuation routes of [Weaver and Wren, Theorem 8](https://rstation.ai/problems/collatz/papers/48/v2).

## The reciprocal tail from the published packing

The shortcut expansion through \(y_J\) is injective. A repeated odd state would repeat a displayed \(y_j\). A repeated even state would have the same next odd state at two distinct positions, both within the expansion because its terminal state is odd. In dyadic band \(N\) apply v7's finite-orbit estimate with \(M=\lfloor3N/5\rfloor\). The number in the band divided by \(2^N\) is at most
\[
 N2^{-N}+(5/4)^N(2/3)^{\lfloor3N/5\rfloor}
             +3^{\lfloor3N/5\rfloor}2^{-N}.
\]
For the second and third terms the ratios across five bands are \(3125/3456\) and \(27/32\). The comparisons \(2\cdot3125^8<3456^8\) and \(2\cdot27^8<32^8\) show that both geometric tails are \(O(2^{-N/40})\). The first term gives a smaller tail by its geometric sum. Summing the ranges \([2^N,2^{N+1})\) for \(N\ge\lfloor\log_2 Y\rfloor\) therefore gives
\[
 \sum_{j:y_j>Y}\frac1{y_j}\ll Y^{-1/40}\qquad(Y\ge1).
\]
The sum over the entire segment is less than \(81\) by the published reciprocal budget. The uniform tail above is a paper consequence of the checked dyadic packing. [Lean dyadic packing](../../lean/CollatzShadowing/OrbitReciprocal.lean#L245) · [Lean five-band ratios](../../lean/CollatzShadowing/OrbitReciprocal.lean#L276) · [Lean reciprocal budget](../../lean/CollatzShadowing/OrbitReciprocal.lean#L475) · [Published v7](https://doi.org/10.5281/zenodo.24284425)

The observed affine identity gives \(y_j=b\Omega_jP_j\), \(1\le P_j\le e^{27}\). The upper bound follows by applying the reciprocal budget to the actual odd correction factors \(1+1/(3v)\). The alternative correction is at least one. Thus each selected word from \(z\) has
\[
 \Gamma(w,j)\le b e^{27}/z,\qquad
 1/\Omega_j\le b e^{27}/y_j .
\]

## Large total valuation

Put \(B=C+1\). The complete word from \(z_i\) to the mark has \(d\le BH\) odd steps since its part to \(y_0\) has \(i+1\le L\) steps. Choose an integer \(A_0\ge1\) with \(6^B(3/4)^{A_0}\le1/4\). At each given depth \(d\) the sum of gains of all exponent words with total \(A\ge A_0H\) is at most
\[
 3^d\Pr(D_d\ge A_0H)
 \le 6^d(3/4)^{A_0H}.
\]
Here \(D_d\) sums \(d\) independent letters with \(\Pr(a=t)=2^{-t}\) for \(t\ge1\). The comparison is Markov's inequality using \(\mathbb E[(4/3)^a]=2\). Every actual word is among these words and a fixed word at a fixed target has at most one start. Summing over \(d\le BH\) costs a geometric factor and gives \(O(4^{-H})\). Dividing by \(\Omega_j\) and summing the reciprocal budget over the marks bounds this part by \(O(4^{-H})b e^{27}\).

## Shorter total valuation at high and low marks

For a fixed total \(A\ge1\), the exact gain sum over all compositions into positive exponents is
\[
 \sum_{d=1}^A\binom{A-1}{d-1}3^d2^{-A}
 =\tfrac34\,2^A .
\]
Consequently the sum of all gains for \(A<A_0H\) is at most \(2^{A_0H}\) at any mark. Set \(Y=2^{\lambda H}\) with fixed integer \(\lambda\ge40(A_0+2)\). Over marks \(y_j>Y\), the tail estimate gives relative gain at most
\[
 C_1 b e^{27} 2^{A_0H}Y^{-1/40}
 \le C_1 b e^{27}4^{-H}
\]
with an absolute tail constant \(C_1\).

At the remaining marks \(y_j\le Y\), every such start satisfies \(z\le 2^A y_j\le2^{(A_0+\lambda)H}\) by the positive affine formula. Use the arithmetic progression bound for the union of all physical side sources up to this height. Each aligned source octave contributes at most \(16\cdot3^{-k}2^{-L}\) to the reciprocal sum. There are \(O_{A_0,\lambda}(H)\) octaves, and the first-arrival guard allows each physical start to appear at most twice across the marks. The bound \(\Gamma\le b e^{27}/z\) therefore gives \(O_C(H3^{-k}2^{-L})b e^{27}\). The two \(O(4^{-H})\) terms are smaller since \(H\ge k+L\). This proves the proposition. If a selected path admits several fork descriptions, it can be assigned one of them for the bound. A sum over all lengths can alternatively use the upper bound for each distinct eligible path in that length.

## A fixed-length counterexample with unrestricted odd depth

The last paragraph of the [fork mass note](FORK_MASS_EN.md) gives a counterexample using the fixed-total routing floor. There is also a proof from the weaker finite atom floor of [El Jaouhari, Theorem A(1)](https://doi.org/10.5281/zenodo.23377671), which gives \(3^d\mu_d(u\bmod3^d)\ge\alpha>0\) for every unit residue and all \(d\ge1\).

Use the observed segment \(13\to5\) and the alternate entrance \(53\to5\). Both are actual odd steps, of valuations three and five. For \(d\ge0\), let \(U_d\) be the raw gain of all unit depth-\(d\) arrivals at \(53\). The full odd depth-\((d+1)\) row equals \(3^{d+1}\mu_{d+1}(53\bmod3^{d+1})\) by its inverse congruence. Each congruent word is integral at every step by successively cancelling the outer factors of three, and every integral step from a positive odd state is positive and odd. The last extension in that row is from a unit depth-\(d\) endpoint, and its gain sum over all odd parents is at most two. In fact the legal exponents comprise one parity class and have gain sum either one or two. Therefore \(U_d\ge\alpha/2\) at every depth.

Fix one pair of balls, fixed \(L\), and fixed portal and side exponents \(e,f\) with \(f\ne1\) as in the [floor proof](BASIN_LOG_FLOOR_EN.md). Let \(r\bmod3^R\) be the required portal residue, where \(R=\max(\ell,k+L+1)\). At every endpoint \(x\) of the depth-\(d\) unit row, choose \(1\le p(x)\le2\cdot3^R\) with \(2^{p(x)}x\equiv3r+1\pmod{3^{R+1}}\). Such an exponent exists since two generates the units at that precision. Set \(n=I_{p(x)}(x)\) and use its first side source \(z_0\). The added forward path is \(z_0\to y_0\to n\to x\), followed after the depth-\(d\) row by \(53\to5\). Its extra gain is bounded below by a positive constant depending only on the fixed parameters. The sources are distinct within a row since \(S^3(z_0)=x\). They are distinct across rows because their first-arrival depths to the nonperiodic mark \(5\) equal \(d+4\). Every full path enters \(5\) through \(53\), separate from the observed parent.

At each depth finite truncation therefore supplies a positive gain bounded away from zero independently of \(d\). The union of arbitrarily many depths makes the selected relative gain arbitrarily large while \(L\) stays fixed. The counterexample uses the external atom floor and the elementary one-parent router. The unions across depths have no prefix-free guarantee, so the example leaves intact the [existing unrestricted bound for inverse-prefix-free selections](../post_v7_research_2026-11-22/adversarial/GUARDED_BASIN_MASS_EN.md).
