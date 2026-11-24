# A first-moment obstruction at ordinary upward crossings

24 November 2026. The weak canonical trace law in a high band does not give uniform integrability of the trace. There is a quantitative necessary condition. If actual divergent components have positive weighted survival mass, an upward-crossing residue class carries a definite excess of integer trace above the limiting Haar law. Uniform integrability on that class alone would imply eventual periodicity of every positive orbit under the cited predecessor-positivity theorem.
[Weak integer trace law](../INTEGER_TRACE_DISTRIBUTION_EN.md) ·
[Weaver, Paper 176 v1, Theorems 1–2 and the signed flux calculation in equation (6)](https://rstation.ai/problems/collatz/papers/176/v1)

## Exact signed flux of the integer trace

Use the odd map \(U(v)=(3v+1)/2^{a(v)}\), \(a(v)=\nu_2(3v+1)\), and its canonical trace \(h(v)\), extended by zero to positive odd nonunits. Put \(d=\ln(4/3)\). Set
\[
 \begin{split}
 J_+(X)&=\sum_{\substack{v>X\\U(v)\le X\\v\ {\rm odd}}}\frac{h(v)}v,\\
 J_-(X)&=\sum_{\substack{v\le X<U(v)\\v\ {\rm odd}}}\frac{h(v)}v.
 \end{split}
\]
Canonical harmonicity, after division by the target and summation over targets at most \(X\), gives
\[
 J_+(X)-J_-(X)=
 \sum_{\substack{v\ {\rm odd}\\U(v)\le X}}
             \frac{h(v)}{v(3v+1)}.                                      \tag{1}
\]
Indeed the incoming gain divided by the target is \(3/(3v+1)\), which equals \(1/v-1/[v(3v+1)]\). Both sums taken over incoming edges to the finite target set are finite, since the harmonic row is finite and \(1/v\le(4/3)\,3/(3v+1)\). Removing the common sources \(v\le X\) with \(U(v)\le X\) then gives (1).

Let \(b\in[0,1]\) be Weaver's odd-relative logarithmic mean of the survival product \(\prod_{j\ge0}3U^j(v)/(3U^j(v)+1)\). His Theorem 2 identifies the actual trace by the killed stopping-location law and gives
\[
 \sum_{v\ {\rm odd}}\frac{h(v)}{v(3v+1)}=\frac d2(1-b).
\]
The right side of (1) therefore tends to \(d(1-b)/2\). The same source bounds \(b\) above and below by positive constants times the logarithmic density of divergent starts. The identity (1) concerns the actual limiting trace \(h\) at finite physical cutoff, whereas his equation (6) first uses the finite-depth rows \(W_k\).

## The stationary baseline and excess above every clipping level

Let \(\varphi\) be the stationary density with respect to full ternary Haar probability, extended by zero on nonunits. For a fixed threshold \(M\), write
\[
 \mu_M=\int_{\mathbb Z_3}\min(\varphi(r),M)\,d\lambda_3(r).
\]
Then \(\mu_M\uparrow1\). The weak integer trace law applies jointly to fixed binary source residues. Its locally constant lower approximants depend only on ternary digits, and the actual-to-local approximation in measure holds on the entire band, so the same error tends to zero on each fixed binary residue. Therefore on parity classes with fixed valuation \(e\), clipping \(h\) at \(M\) gives the same spatial mean \(\mu_M\) per chosen odd residue. In an interval at height comparable to \(X\), the reciprocal weight follows by integration over the scaled height, or by summation by parts. The odd source class of valuation \(e\) has density \(2^{-(e+1)}\) among all integers.

If \(e\ge2\), the downcrossing sources of that valuation have \(X<v\le(2^e X-1)/3\). For any fixed \(E\), keep \(2\le e\le E\), clip their trace at \(M\), and apply the fixed parity law. The remaining downcross terms are nonnegative. Let \(M\to\infty\) and then \(E\to\infty\) to obtain
\[
 \liminf_{X\to\infty}J_+(X)
       \ge\frac12\sum_{e\ge2}2^{-e}\ln(2^e/3)
       =\frac d2+\frac14\ln(3/2).
\]
For an upcrossing, the only possibility is \(e=1\), and its source lies in \(((2X-1)/3,X]\). The clipped upcross flux tends to \(\mu_M\ln(3/2)/4\). Combining these facts with (1) yields, for every \(M>0\),
\[
 \boxed{\quad
 \liminf_{X\to\infty}
 \sum_{\substack{(2X-1)/3<v\le X\\a(v)=1}}
     \frac{(h(v)-M)_+}{v}
 \ \ge\ \frac{db}{2}+\frac{\ln(3/2)}4(1-\mu_M).
 \quad}                                                                   \tag{2}
\]
Thus if \(b>0\), a trace contribution of at least \(db/2\) persists above arbitrarily high clipping thresholds on this one upward-crossing class. All bounded trace tests can still converge to the stationary Haar law.

If instead the left side tended to zero with \(M\) in the stronger limsup sense of uniform integrability, then \(b=0\). Natural first-moment convergence of the trace to its Haar-unit mean on every comparable band would imply that uniform integrability, because the full natural law is already weakly convergent and the upcrossing sources are a subset of one fixed comparable band with comparable denominators. The same conclusion follows from uniform integrability on only the upcrossing class.

A divergent positive orbit has a positive odd unit vertex. The predecessor-positivity theorem supplies positive logarithmic density for its predecessor set, and every predecessor there also diverges. The distinct-state correction packing yields a common positive survival lower bound on such divergent starts. Hence \(b=0\) excludes divergent components under that input. This argument leaves possible additional cycles open. It also gives no converse implication from eventual periodicity to uniform integrability of the high trace law.
[Valbuena, positive unit support via Mazur and eventual periodicity criterion](https://doi.org/10.5281/zenodo.23025885) ·
[Published first-arrival correction packing](https://doi.org/10.5281/zenodo.24284425)


## What the reverse implication would require

Put \(J_-^0=\tfrac14\ln(3/2)\) and \(J_+^0=d/2+J_-^0\). Equation (1) also gives the exact asymptotic relation
\[
 J_-(X)-J_-^0
   =J_+(X)-J_+^0+\frac{db}{2}+o(1).                                    \tag{3}
\]
Since the downcrossing contribution is nonnegative term by term, its baseline \(J_+^0\) can be approached from below by keeping bounded exponents and bounded trace. If \(J_+(X)\to J_+^0\), all mass outside such bounded truncations consequently vanishes in the iterated limits. Conversely, that vanishing tail and the clipped fixed-exponent law imply \(J_+(X)\to J_+^0\). For the upcrossing class, \(J_-(X)\to J_-^0\) is equivalently the uniform-integrability property in (2).

When \(b=0\), either absence of excess is equivalent to the other by (3). The equation allows a common positive excess in both directions. It supplies no argument excluding such an excess on trajectories that ultimately enter a cycle. In particular an independent upper bound on the downcrossing tail, covering simultaneously unbounded exponents and high trace, would make \(b=0\) sufficient for uniform integrability on the upward class. The proof here only bounds the downcrossing flux from below. All eventually periodic paths, including hypothetical additional positive cycles, have zero infinite survival product because each cycle lap multiplies it by a fixed factor below one. They therefore do not contribute to \(b\).


## Localization to a tail component and a concrete crossing

A fixed tail component \(\mathcal C\) is invariant under both taking one odd forward step and taking any positive odd predecessor. Let \(d_{\mathcal C}\) be its odd-relative density and \(b_{\mathcal C}\) its contribution to the survival mean \(b\). Restrict (1) to this component. Weaver's killed law has mass \(d_{\mathcal C}-b_{\mathcal C}\) in the component, because a finite killed location lies there precisely when its original source does, and the finite stopping probability is one minus the survival product. The limiting right side is \(d(d_{\mathcal C}-b_{\mathcal C})/2\).

The clipped high trace law also retains this fixed stable component label. To see this, use the finite ternary lower models for \(h\), the whole-population approximation in measure, and stable label residue transfer on the finitely many retained ternary classes. The same statement holds after imposing the binary valuation class. Its conditional baseline in the component is therefore \(d_{\mathcal C}\) times the global baseline for each clipping threshold. Applying the same signed flux subtraction proves
\[
 \liminf_{X\to\infty}
 \sum_{\substack{v\in\mathcal C,\ (2X-1)/3<v\le X\\a(v)=1}}
       \frac{(h(v)-M)_+}{v}
 \ \ge\ \frac{d b_{\mathcal C}}2+
        \frac{d_{\mathcal C}\ln(3/2)}4(1-\mu_M).                          \tag{4}
\]
No unknown component classification is used to establish this implication for a fixed actual component.
[Stable labels and component densities, Valbuena](https://doi.org/10.5281/zenodo.23025885) ·
[Relative fixed residue transfer](../literature/RELATIVE_RESIDUE_TRANSFER_EN.md)

For a divergent component the weight \(d b_{\mathcal C}/2\) is visible on any actual representative trajectory \(n_0,n_1,\ldots\) in it. The predecessor sets \(P(n_j)\) increase to \(\mathcal C\), and their densities exhaust its density. Indeed every odd \(u\le B\) in \(\mathcal C\) reaches some \(n_j\), and a common \(j(B)\) works for the finitely many such \(u\). Thus \(\mathcal C\setminus P(n_{j(B)})\) is contained in the starts whose odd minimum exceeds \(B\), whose density tends to zero. This avoids any exchange requiring general countable additivity of ordinary natural density.

Let \(\beta_j\) be the odd-relative mean of the first-arrival survival weight \(1_{P(n_j)}(v)/P_{n_j}(v)\). For \(v\in P(n_j)\), the infinite survival product is the first-arrival weight times \(f_\infty(n_j)\). Since the representative trajectory is distinct, its total reciprocal sum is finite by the established packing bound. Hence \(f_\infty(n_j)\to1\). The weighted survival outside \(P(n_j)\) is bounded by the vanishing density difference. It follows that \(\beta_j\to b_{\mathcal C}\) and the nonperiodic canonical formula gives
\[
 \frac{h(n_j)}{n_j}=\frac d2\beta_j\ \longrightarrow\ \frac{d b_{\mathcal C}}2 .
\]
For every sufficiently large \(X\), take the last \(n_i\le X\) on the representative trajectory. It exists and has \(n_{i+1}>X\), because a divergent distinct sequence eventually exceeds every fixed bound. This is an actual upward crossing of exponent one, with \(n_i\in((2X-1)/3,X]\), and \(i\to\infty\) as \(X\to\infty\). At each fixed clipping threshold its single contribution \((h(n_i)-M)_+/n_i\) tends to \(d b_{\mathcal C}/2\). This realizes the surviving term in (4) on a specified divergent trajectory, conditionally on that trajectory being divergent.
