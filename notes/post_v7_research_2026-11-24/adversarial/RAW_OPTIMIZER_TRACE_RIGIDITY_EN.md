# Raw optimal antichains have a unique trace law

24 November 2026. The powers of two and three prevent every local tie in the exact raw gain optimization. This determines the trace distribution and its first moment in all asymptotically optimal actual catalogues. The proof applies to one fixed comparable band and to its ordinary peak-capped counterpart.
[Trace payoff transfer](../TRACE_PAYOFF_ANTICHAINS_EN.md) ·
[Earlier inverse-cylinder rigidity](../OPTIMAL_TRACE_APPLICATIONS_EN.md)

## An exact arithmetic no-tie rule

At an eligible node, divide its raw weight and every descendant weight by its own raw weight. Its normalized weight is one. A proper descendant at odd depth \(j\ge1\) and shortcut time \(D\) then has weight \(3^j/2^D\). For any finite nonempty antichain of proper descendants, clear denominators with a sufficiently large power \(2^M\). Its numerator is divisible by 3. The numerator of one is \(2^M\), which is prime to 3. Therefore the two choices cannot tie. An empty proper family has weight zero, which also differs from one.

For completeness apply this argument at every vertex of the finite inverse prefix tree spanned by the allowed candidates. At a candidate node the optimization either takes that node or combines the optima in all child branches. The scores differ by the no-tie rule. At a node that is not a candidate, the child optima are simply combined. Induction gives a unique raw optimal antichain, including the empty set if there are no candidates. The argument is valid with arbitrary height and peak eligibility restrictions. In particular it applies at finite \(X\) to the actual tree and almost everywhere to each stationary model component, whose eligible candidate set is finite.

On a model truncated to shortcut depth \(J\) from its sink, distinct total scores whenever the root chooses between itself and its proper optimum differ by at least \(2^{-J}\) in sink units. A nonoptimal antichain has a gap of at least \(2^{-J}\) from the unique optimum, since all candidate raw scores are multiples of that amount.

## Perturbations and the selected trace distribution

Let \(C^*(z,r)\) be the unique raw optimal antichain in the local stationary model at sink height \(z\) and ternary root \(r\), with the cap if prescribed. Write \(r_w\) for the candidate's stationary residual, and \(\Omega_w\) for its raw gain relative to the root. Let
\[
 \mathcal L(\psi)=\tfrac12\int_1^R q_{R,b}(z)
     \int_{\mathbb Z_3^\times}
      \sum_{w\in C^*(z,r)}\Omega_w\psi(\varphi(r_w))\,
                        d\lambda_3(r)\,\frac{dz}{z}.
\]
Here \(\varphi\) is the stationary density in full Haar normalization. For no cap use \(q_R\). In particular \(\mathcal L(1)=K(R;b)\), the raw limiting optimum.

For a bounded Lipschitz function \(\psi\), use the payoff \(g_\theta(t)=1+\theta\psi(t)\) for sufficiently small signed \(\theta\), so it is nonnegative. At almost every stationary root there are finitely many admissible candidates, and the optimizer at \(\theta=0\) is unique. On that fixed finite set \(C^*\) remains the optimizer in some neighborhood of zero, since each other finite antichain has a positive raw deficit. The derivative of the local value at zero is its selected sum of \(\Omega_w\psi(\varphi(r_w))\). The difference quotients are dominated by \(\|\psi\|_\infty\varphi(r)/\alpha_*\) by the stationary cut bound, so differentiation of the integrated optimum follows by dominated convergence. Its derivative is \(\mathcal L(\psi)\).

The same holds for \(\psi(t)=t\). Take \(g_\theta(t)=(1+\theta t)_+\) to allow negative perturbations. For a fixed finite model shape this agrees with the untruncated payoff in a neighborhood of zero. The difference quotients are now bounded by the maximal harmonic gain, at most \(\varphi(r)\). Thus the derivative exists and is again \(\mathcal L(\psi)\).

Let \(A_X\) be any actual antichain sequence whose raw gain in units \(y\Lambda\) tends to the optimum. Evaluating the perturbed objective on \(A_X\) gives
\[
 K_\theta^{\rm actual}(X)\ \ge\
 \frac1{y\Lambda}\sum_{v\in A_X}
        \Omega_y(v)\bigl(1+\theta\psi(h(v))\bigr).
\]
For the clipped payoff this remains true because clipping increases each negative summand. Subtract the raw gain of \(A_X\), then divide by positive and negative \(\theta\) respectively. The trace-payoff transfer identifies the right and left limits as the corresponding secants of the limiting support function. Sending \(\theta\to0\) yields
\[
 \lim_{X\to\infty}\frac1{y\Lambda}\sum_{v\in A_X}
                            \Omega_y(v)\psi(h(v))=\mathcal L(\psi).
\]
For \(K(R;b)>0\) this identifies the same conditional trace law in every asymptotically raw optimal catalogue, with first moments as well as weak convergence. It requires no uniform first moment of the canonical trace across the entire source band.

## Actual agreement with the unique full optimizer

Let \(A_X^*\) be the exact raw optimizer at finite \(X\). If an actual antichain \(A_X\) has raw deficit tending to zero, then
\[
 \lim_{X\to\infty}\frac1{y\Lambda}
          \sum_{v\in A_X\triangle A_X^*}\Omega_y(v)=0.                    \tag{1}
\]
The same assertion holds with the extra factor \(h(v)\) in the symmetric-difference weights. The optional cap can be used in both catalogues.

Fix a shortcut horizon \(J\) and use the actual true band sink groups. Call a group bad if there is an eligible source in it farther than \(J\) from its sink \(u\). Choose one such source \(v\) per bad group. These are distinct and each has a later band visit after \(J\). Also \(u,v\) both lie in the band, so \(\Omega_u(v)\ge e^{-27}/R\) by the first-arrival correction bound. The sum of raw weights of bad roots is thus bounded by \(Re^{27}\) times the raw mass of late sources. Its limiting upper bound tends to zero as \(J\to\infty\). The roots themselves form an antichain. Applying the uniform trace tail bound to those roots and clipping at a fixed trace threshold shows that their harmonic mass tends to zero in the same iterated limits. Each catalogue has raw mass at most \(\Omega_y(u)h(u)/\alpha_*\) in such a group, by the harmonic cut inequality. This pays both parts of the symmetric difference there.

At every good group all eligible words have shortcut duration at most \(J\). In sink units the raw difference between any suboptimal choice and the unique local optimizer is at least \(2^{-J}\). The total possible raw weight of the differing vertices is bounded by a finite constant depending only on \(J\), again in sink units, because only finitely many shortcut words of duration at most \(J\) exist. Therefore the total raw symmetric difference over all good groups is bounded by a constant depending on \(J\) times the global raw deficit. This tends to zero at fixed \(J\). Letting \(J\to\infty\) proves (1). For the trace-weighted version split the symmetric difference at \(h(v)=M\). The part below \(M\) is at most \(M\) times the raw difference, and the two antichains individually have uniformly vanishing tails by the trace-payoff theorem.
[Actual late-height control](../../post_v7_research_2026-11-22_continuation/COMPARABLE_BAND_OPTIMUM_EN.md) ·
[Published correction bound](https://doi.org/10.5281/zenodo.24284425)

## A quantitative modulus in the asymptotic deficit

Let \(0<\epsilon<1\), and consider sequences of catalogues whose normalized raw deficit has limsup at most \(\epsilon\). For every \(1<p<2\), the normalized \((1+h)\)-weighted symmetric difference from the exact optimizers has limiting upper bound
\[
 O_{R,p}\!\left(
    \epsilon^{(1-1/p)|\ln\rho|/\ln(2/\rho)}\right),
\]
where \(0<\rho<1\) is the shortcut late-height rate. This is a modulus after \(X\to\infty\) for fixed \(\epsilon\), rather than a finite-\(X\) onset.

Indeed the raw bad-root bound is \(O_R(\rho^J)\), and good groups on which the two choices differ have total root raw weight at most \(2^J\) times the normalized raw deficit. Combine these sets of affected roots. They lie in the true band-sink antichain. The uniform harmonic tail estimate on that antichain has limiting bound \(O_{R,p}(M^{1-p})\) at cutoff \(M\). It follows from the full cut law with first moments and \(\varphi\in L^p\), using the Lipschitz majorant \(h\mathbf1_{h>M}\le2(h-M/2)_+\) on the full-cut trace. Thus an affected subset of limiting upper raw mass \(s\) has limiting upper harmonic mass \(O(s^{1-1/p})\), by clipping at \(M=s^{-1/p}\). Both selected antichains have combined \((1+h)\)-weighted gain at most \(2(1+\alpha_*^{-1})\) times the harmonic mass of those roots. Balance \(\rho^J\) and \(2^J\epsilon\) to get the stated power.
[Stationary \(L^p\) threshold](https://doi.org/10.5281/zenodo.23377671)
