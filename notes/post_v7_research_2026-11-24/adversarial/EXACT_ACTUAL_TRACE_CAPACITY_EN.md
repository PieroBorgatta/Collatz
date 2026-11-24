# The sharp canonical trace budget is attained as a supremum

24 November 2026. Let \(y\) be a fixed actual positive nonperiodic odd unit, and let \(p\) be a specified positive odd parent. Write \(A=(P(y)\setminus P(p))\setminus\{y\}\), where \(P(u)\) consists of odd starts that reach \(u\), including \(u\) itself. Excluding \(y\) enforces the nonempty first-arrival requirement. Use the actual first-arrival homogeneous gain \(\Omega_y(v)\) and exact weight normalization from the comparable-band theorem. Let \(h\) be Valbuena's canonical trace and \(\alpha_*\) the least normalized stationary Syracuse atom over all unit cylinders. A parent divisible by three has \(h(p)=0\). Put
\[
 \Delta_h=h(y)-\omega(p)h(p),\qquad
 \omega(p)=3/2^{\nu_2(3p+1)} .
\]
For every fixed minimum height \(X_0\), the supremum over all finite actual odd unit antichains \(\mathcal C\subseteq A\cap[X_0,\infty)\) is
\[
 \boxed{\ \sup_{\mathcal C}\sum_{v\in\mathcal C}\Omega_y(v)
          =\frac{\Delta_h}{\alpha_*}.\ }                                   \tag{1}
\]
One may achieve any prescribed tolerance in a single band \([X,RX)\), with ordinary peak bounded by \(3RX\), for every sufficiently large \(X\) after choosing the fixed ratio \(R\). The same holds after excluding a common parity mask of vanishing fair fraction in that band, in the source residue sense of the earlier mask bounds.
[Exact universal band saturation](ASYMPTOTIC_BAND_SATURATION_EN.md) ·
[Canonical trace comparison](../../post_v7_research_2026-11-22/CANONICAL_TRACE_SATURATION_EN.md) ·
[Valbuena, canonical weighted density and trace](https://doi.org/10.5281/zenodo.23025885)

## The exact normalization and proof

For each positive odd unit \(u\), let \(\rho_k(u)\) be the raw gain of all actual odd depth-\(k\) preimages, also allowing sources divisible by three. For each word of inverse exponents with integral inverse steps at \(u\), its inverse states are positive odd integers. Indeed \((2^e u-1)/3\) is positive whenever it is integral for positive odd \(u\). Apply this inductively. The length-\(k\) integrality condition is exactly that the word's dyadic offset equals \(u\bmod3^k\). With the fixed-word geometric probability \(2^{-D}\) and gain \(3^k2^{-D}\), this gives
\[
 \rho_k(u)=3^k\nu(u+3^k\mathbb Z_3)\ \ge\ \alpha_*\qquad(k\ge1).
\]
Consequently the canonical Cesàro trace at every such \(u\) is at least \(\alpha_*\). This uses the exact normalization of the unit sphere as a subset of the full Haar ring.

Expand the positive canonical harmonic equation over the branches at \(y\), excluding the parent \(p\). Positivity allows each finite prefix-free family to retain only its terms. Thus
\[
 \alpha_*\sum_{v\in\mathcal C}\Omega_y(v)
 \ \le\ \sum_{v\in\mathcal C}\Omega_y(v)h(v)
 \ \le\ \Delta_h .                                                        \tag{2}
\]
Raising \(X_0\) does not change the upper bound or eventual lower construction.

The weighted off-parent mean is \(\Lambda\), with
\[
 y\Lambda=2\Delta_h/d,\qquad d=\ln(4/3).
\]
For each fixed \(R\) the capped band theorem gives actual finite antichains with gain approaching \(K(R;R)y\Lambda\) as \(X\to\infty\). Take \(R\) sufficiently large that \(K(R;R)\) is as close as needed to \(d/(2\alpha_*)\). This and (2) prove (1). At a fixed ratio the discarded parity masks have \(o(X)\) allowed positive integers in the band, so their gain is \(o(1)\) using \(\Omega_y(v)\le y/X\). The same proof applies to the full predecessor mark \(P(y)\) with upper budget \(h(y)\).
[Pointwise band-to-trace equality and cylinder limits](../OPTIMAL_TRACE_APPLICATIONS_EN.md) ·
[Exact source-band parity counts](../../post_v7_research_2026-11-22/PARITY_PREFIX_MASS_EN.md)

For a finite nonperiodic supplied segment \(n_0=b,n_1,\ldots,n_l\), put \(\Omega_j=\Omega_{n_j}(b)\) and use the appropriate excluded parent at each index. Summing all normalized catalogue gains gives exact supremum
\[
 \frac{1}{\alpha_*}
 \left[\frac{h(n_l)}{\Omega_l}-h(b)\right].
\]
For fixed tolerance, choose one \(R\) and then the same sufficiently large \(X\) for every pair. Different off-parent marks are disjoint and incomparable. For an infinite injective supplied segment, the supremum of finite choices equals the limit of these nondecreasing finite-segment values. The published first-arrival correction bounds \(h(n_l)/\Omega_l\) uniformly by \(db e^{27}/2\). Approximation again takes finite prefixes of the segment. This makes no simultaneous upper bound on the source heights needed to approximate the entire infinite supremum.
[Trace telescoping and infinite segment](../OPTIMAL_TRACE_APPLICATIONS_EN.md) ·
[Published first-arrival correction](https://doi.org/10.5281/zenodo.24284425)

## Actual near-floor trace vertices carry the full budget

From (2), any finite catalogue of gain at least \(\Delta_h/\alpha_*-\epsilon\) satisfies
\[
 \sum_{v\in\mathcal C}\Omega_y(v)\bigl(h(v)-\alpha_*\bigr)
 \le \alpha_*\epsilon .
\]
For any \(\delta>0\), deleting all sources with \(h(v)>\alpha_*+\delta\) loses at most \(\alpha_*\epsilon/\delta\) gain. Thus the same supremum (1) can be approached using only actual positive odd unit sources with trace in \([\alpha_*,\alpha_*+\delta]\), with arbitrarily large minimum heights. In particular, whenever \(\Delta_h>0\), the infimum of actual trace values on arbitrarily high members of the given off-parent predecessor set equals the stationary atom floor \(\alpha_*\).

More quantitatively, fix \(\delta>0\) and \(0<\eta<1\). Take \(\epsilon\) so that \((1+\alpha_*/\delta)\epsilon<\eta\Delta_h/\alpha_*\). The capped band construction then gives, for one fixed \(R\) and all sufficiently large \(X\), at least
\[
 \frac{(1-\eta)\Delta_h}{\alpha_*y}\,X
\]
distinct actual admissible sources of trace at most \(\alpha_*+\delta\) in that band, since each source contributes at most \(y/X\). They are pairwise incomparable before target and remain under the same cap. This consequence identifies the exact actual floor and exhibits its approach on genuine fixed-target catalogues. It supplies no numerical estimate for the least stationary atom itself.
