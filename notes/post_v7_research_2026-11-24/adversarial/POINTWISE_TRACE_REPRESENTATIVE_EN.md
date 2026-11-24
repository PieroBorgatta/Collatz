# A pointwise variational representative of the canonical trace

24 November 2026. The unrestricted finite inverse antichain values define a canonical lower-semicontinuous representative of the stationary Syracuse density on the unit 3-adic integers. It agrees with the actual canonical trace at every positive odd unit, including cyclic roots when inverse words are unfolded. In particular, the exact-depth actual inverse rows converge to the canonical trace in density of the depth parameter.
[Exact high actual trace capacity](EXACT_ACTUAL_TRACE_CAPACITY_EN.md) ·
[Exact stationary saturation](ASYMPTOTIC_BAND_SATURATION_EN.md) ·
[Valbuena, Identification of the cylinder and Green limits](https://doi.org/10.5281/zenodo.23025885)

Valbuena's theorem on the positive stationary envelope
already identifies the greatest lower-semicontinuous Haar
representative with the actual trace at every positive
integer. Its full-Haar normalization agrees here at odd
roots by summing their dyadic lifts. The construction
below gives an explicit finite antichain representative
and the equality at its actual integer roots.
[Valbuena, stationary envelope theorem, pinned text](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex#L99-L122)

## An everywhere-defined inverse value

At \(r\in\mathbb Z_3^\times\) let \(g_m(r)\) be the maximum raw homogeneous gain over inverse-prefix-free families of integral words with unit endpoints, at most \(m\) odd steps and shortcut total at most \(m\). The empty word is available and has gain one. Set \(g_m=0\) on nonunits. Each finite value is locally constant in \(r\), determined by precision at most \(3^{m+1}\). Define \(g=\sup_m g_m\in[0,\infty]\). It is lower semicontinuous, vanishes on nonunits, and takes values at least one on units.

The stationary cut bound gives \(\alpha_*g\le h_{\rm stat}\) almost everywhere for the full-Haar stationary density. Applying the finite-cylinder stopping argument to the unrestricted family gives
\[
 \int g\,d\lambda_3\ge 1/\alpha_* .
\]
Indeed, for each unit cylinder \(C\) the finite average of first-stop words is \(\Pr(\mathrm{stop})/[3^b\nu(C)]\), and the finite trials can make that probability arbitrarily close to one. The upper bound has the same integral because \(\int h_{\rm stat}=1\). Therefore \(\alpha_*g=h_{\rm stat}\) almost everywhere. In this normalization the essential infimum of \(g\) on units is one. Its ordinary minimum is also one and is attained, since the domain of units is compact and \(g\) is lower semicontinuous.

Define on nonnegative functions the inverse operator
\[
 (Lf)(r)=\sum_{e\ge1}\frac3{2^e}
     \mathbf1_{\{2^er-1\in3\mathbb Z_3\}}\,
     f((2^er-1)/3).
\]
On units one has \(g=\max(1,Lg)\) pointwise. Any proper inverse antichain splits into separate first branches and is bounded by their values. Conversely pick arbitrarily many first branches and a finite approximating family in each; their union is prefix-free. Taking increasing finite sets and the suprema gives the equality, with extended values allowed. Haar-almost everywhere the value also obeys \(g=Lg\) by stationary harmonicity.

## Values at positive odd integers

Write \(h_{\rm int}\) for the actual canonical trace. At any positive odd unit \(y\), the actual harmonic equation bounds \(g(y)\le h_{\rm int}(y)/\alpha_*\) by expanding finite inverse trees. Every legal integral word has positive odd states. If \(y\) is nonperiodic, an integral word hitting it is the first arrival, and the high-band realization for the full predecessor mark \(P(y)\) gives \(g(y)\ge h_{\rm int}(y)/\alpha_*\). Thus equality holds there.

For a periodic \(y\), \(g(y)\) is the value on the unfolded inverse trie. Distinct words may involve repeated physical cycle vertices, so the value here refers to the prefix order of that trie. Fix a positive cycle and let \(p\) precede \(y\) in it. Every different inverse odd parent lies off this cycle and is nonperiodic. The deficit \(d_y=h_{\rm int}(y)-\alpha_*g(y)\ge0\) satisfies
\[
 d_y\le\omega(p)d_p ,
\]
because \(g(y)\ge Lg(y)\), the canonical trace is harmonic, and all off-cycle deficits vanish. Multiplying around the cycle gives \(d_y\le\lambda_{\rm cyc} d_y\) with \(0<\lambda_{\rm cyc}<1\). The cycle gain is less than one by the positive affine correction along a return. Hence \(d_y=0\) at each cyclic root as well. This establishes an actual pointwise extension of the density formula on all positive odd units without assigning arbitrary values to Haar-null points.

## Exact-depth rows converge in density

Let \(\rho_k(y)\) be the full raw gain at depth \(k\), including nonunit odd sources. Take any finite prefix-free family of words into \(y\) with unit leaves \(v_w\), odd depths \(j_w\), and gains \(\omega_w\). For \(k>\max_w j_w\) the depth-\(k\) words extending the selected words are disjoint, and
\[
 \rho_k(y)\ge\sum_w\omega_w\,\rho_{k-j_w}(v_w)
            \ge\alpha_*\sum_w\omega_w.
\]
Taking the supremum gives \(\liminf_k\rho_k(y)\ge\alpha_*g(y)=h_{\rm int}(y)\). Valbuena's Cesàro identity gives the reverse inequality on the liminf. For any \(\varepsilon>0\), the indices with value below \(h_{\rm int}(y)-\varepsilon\) are eventually absent. To bound the indices with value at least \(h_{\rm int}(y)+\varepsilon\), take any \(\eta>0\) with all sufficiently late terms at least \(h_{\rm int}(y)-\eta\). The Cesàro mean bounds their upper density by \(\eta/(\varepsilon+\eta)\). Sending \(\eta\) to zero proves
\[
 \liminf_{k\to\infty}\rho_k(y)=h_{\rm int}(y),\qquad
 \lim_{K\to\infty}\frac1K\#\{k<K:|\rho_k(y)-h_{\rm int}(y)|>\varepsilon\}=0.
\]
The proof distinguishes density of the depth indices from ordinary convergence of every depth. Valbuena explicitly leaves convergence of the individual depth sequence unasserted. The present argument allows a sparse set of upper deviations. Weaver’s later Theorem 2 proves ordinary convergence on every fixed odd target by a separate killed-location law in total variation. The statistical conclusion here is an independent consequence of the saturation proof.

[Weaver, Paper 176 v1, Theorem 2 and Section 4](https://rstation.ai/problems/collatz/papers/176/v1)
