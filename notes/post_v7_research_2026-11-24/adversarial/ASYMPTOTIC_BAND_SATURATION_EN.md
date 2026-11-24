# Exact saturation of the comparable-band optimum

24 November 2026. Let \(K(R)\) be the universal normalized optimum for actual odd unit antichains with source heights in \([X,RX)\), taking \(X\) to infinity at each fixed \(R>1\). Keep the marked target fixed and use the normalization \(y\Lambda\) from the comparable-band theorem, with \(\Lambda>0\). Let \(\lambda_3\) be Haar probability on all of \(\mathbb Z_3\). For independent \(A_i\) with \(\Pr(A_i=e)=2^{-e}\), let
\[
 \nu=\mathop{\rm Law}\!\left(\sum_{i\ge1}3^{i-1}
                       2^{-(A_1+\cdots+A_i)}\right),\qquad
 \alpha_*=\inf_{\substack{b\ge1\\3\nmid r}}
       3^b\nu(r+3^b\mathbb Z_3).
\]
Then
\[
 \boxed{\lim_{R\to\infty}K(R)=\frac{\ln(4/3)}{2\alpha_*}.}                   \tag{1}
\]
The formula holds in the extended sense if the infimum is zero. For the Syracuse law the uniform atom theorem gives \(\alpha_*>0\), so the right side is finite. In that theorem \(\alpha_*\) is the constant \(\ell\), and the stated density floor \(2\ell/3\) uses Haar probability restricted and renormalized to the units. Formula (1) uses full-ring Haar probability. The limits here take \(X\to\infty\) first and \(R\to\infty\) second.
[True-sink model](TRUE_SINK_BAND_MODEL_EN.md) ·
[El Jaouhari, Uniform atoms and least-atom asymptotics and Haar density and its optimal lower bound](https://doi.org/10.5281/zenodo.23377671)

## The upper bound from stationarity

Write \(F_e(u)=2^{-e}(1+3u)\) on \(\mathbb Z_3\). The law \(\nu\) is stationary under choosing \(F_e\) with mass \(2^{-e}\). For any starting law its image after \(n\) such steps has the same residues as \(\nu\) modulo \(3^n\). This also gives uniqueness. The Haar density theorem gives \(\nu=h\lambda_3\), with \(h\ge\alpha_*\) almost everywhere on units, and \(h=0\) on nonunits. One can also derive absolute continuity directly from \(\alpha_*>0\). The cylinder inequalities give a positive absolutely continuous component. Each \(F_e\) preserves absolutely continuous and singular measures of the respective kinds, and stationarity gives stationarity of the two components separately. Uniqueness then rules out a singular component. The cylinder inequalities and differentiation by cylinder averages give the sharp density floor \(\alpha_*\).

The change of variables in stationarity is
\[
 h(r)=\sum_{e\ge1}\frac3{2^e}
       \mathbf1_{\{2^er-1\in3\mathbb Z_3\}}\,
       h((2^er-1)/3).
\]
After removing a null set, this identity and the density floor hold at every integral inverse word of the root. There are countably many words, and their affine maps preserve null sets on their domains. Thus for every finite prefix-free family of integral inverse words with unit residuals,
\[
 \sum_w \frac{3^{|w|}}{2^{D(w)}}\le \frac{h(r)}{\alpha_*},                 \tag{2}
\]
where \(D(w)\) is the total exponent. Expand the stationary equation along the finite trie of the family and retain the indicated contributions. At each retained leaf apply the density floor.

The true-sink model integrated over \(r\) uses the factor \(1/2\), a factor \(q_R(z)\) for the probability conditional on odd start of never returning to \([1,R)\) at later odd states, and the measure \(dz/z\) for the scaled source height \(z\). Its inverse optimum is bounded by (2) at every horizon. Since \(\int h\,d\lambda_3=1\), monotone convergence gives
\[
 K(R)\le \frac1{2\alpha_*}\int_1^R q_R(z)\,\frac{dz}{z}.                 \tag{3}
\]

Let \(q(z)\) be the probability all later odd heights are below one. For \(R\ge3/2\) and \(1\le z<R\),
\[
 q(z)\le q_R(z)\le q(z)+\frac1R\mathbf1_{\{z\ge2R/3\}}.                \tag{4}
\]
Indeed the odd multiplier \(3/2^A\) is at most \(3/2\). After a jump below one, the first return to at least one therefore lands inside \([1,R)\). The additional event in \(q_R\) must begin with exponent one and jump to at least \(R\), which has probability at most \(1/2\) and requires \(z\ge2R/3\). The odd log walk has drift \(-\ln(4/3)\), so it eventually drops below \(R\). From any height \(w\ge R\), the probability of jumping below one divided by the probability of jumping below \(R\) is at most \(2/R\). This follows from \(\Pr(A>t)=2^{-\lfloor t\rfloor}\) at the two thresholds \(\log_2(3w)\) and \(\log_2(3w/R)\). Sum the conditional bounds over the first downcrossing. The probability of an extra admissible path is therefore at most \(1/R\), yielding (4).

For completeness let \(\xi_i=\ln3-A_i\ln2\), \(M=\sup_{n\ge0}\sum_{i=1}^n\xi_i\), and \(M^+=\sup_{n\ge1}\sum_{i=1}^n\xi_i\). Then \(M=\max(0,M^+)\) and \(M^+=\xi_1+M'\) with \(M'\) independent and of law \(M\). A positive exponential moment with expectation below one gives integrability of \(M\). Integrating \(q(z)=\Pr(M^+<-\ln z)\) yields
\[
 d:=\ln(4/3)=\mathbb E(-M^+)_+=\int_1^\infty q(z)\,\frac{dz}{z}.
\]
Also \(q(z)\le2/(3z)\) since \(M'\ge0\) and the first exponent must send the next height below one. Combining (3) and (4) gives
\[
 K(R)\le\frac1{2\alpha_*}
       \left(\int_1^Rq(z)\,\frac{dz}{z}+\frac{\ln(3/2)}{R}\right).
                                                                         \tag{5}
\]
[First-exit trace limit, geometric height law](../../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md)

## Finite-cylinder antichains give a quantitative lower bound

Choose a unit cylinder \(C\) modulo \(3^b\) and put \(p=\nu(C)>0\), \(a_C=3^bp\). Positivity can be seen by fixing a realized tail residue modulo \(3^{b-1}\) and choosing the first exponent by the primitive-root property of \(2\bmod 3^b\). Fix \(R_0>1\), \(n_0,L\ge1\), and define
\[
 n_i=n_0+ib\quad(0\le i<L),\qquad N=n_{L-1},
 \qquad \rho=\frac{\sqrt3}{2\sqrt2-1}<1.
\]
If \(R>R_0\,2^{4N}\), then
\[
 K(R)\ge \frac{(1-\epsilon)_+}{2a_C}
               \int_1^{R_0}q(z)\,\frac{dz}{z},\qquad
 \epsilon=(1-p)^L+\frac{\rho^{n_0}}{1-\rho}+(16/27)^N.                   \tag{6}
\]
The factor \(a_C\) is the exact normalized atom at the chosen finite precision. No density lower theorem is needed for (6).

Write \(D_n=\sum_{i=1}^n A_i\), \(\Omega_n=3^n/2^{D_n}\). In each inverse tree stop a ray at the first listed depth \(n_i\) at which its residual belongs to \(C\) and its gain lies in \([R_0/R,1]\). The stopped words form a finite prefix-free family, as the gain lower bound bounds duration \(D_n\). The model source height is \(z/\Omega_n\), so for \(z\in[1,R_0)\) every stopped source lies in \([1,R)\). This is an admissible antichain within the true-sink model once its finite clock horizon covers all stopped words.

Under the independent geometric law the residual after \(n\) inverse steps is the 3-adic series of the tail after the first \(n\) exponents. Its membership in \(C\) depends only on the next \(b\) exponents. The listed depth tests use disjoint blocks. At a specified first-stop prefix of length \(n\), all earlier residue tests are fully determined by that prefix, because each earlier block ends by \(n\). All gains through \(n\) are also determined. Thus, whenever the first-stop prefix can be realized, the roots realizing it are exactly \(F_w(C)\), where \(F_w\) composes the prefix affine maps with the first exponent on the outside. Its Haar measure is \(3^{-n}\lambda_3(C)\). Its integrated gain is \(2^{-D_n}\lambda_3(C)\). The corresponding probability in the independent geometric experiment is \(2^{-D_n}p\). Summing these identities over stopped words gives an integrated inverse antichain gain equal to \(\Pr(\mathrm{stop})/a_C\). If several stopped words occur at one root, their contributions add, because first stopping makes those words prefix-free in its tree. All intermediate integral residuals are units, since each \(F_e\) sends \(\mathbb Z_3\) into the units and the terminal residual is in \(C\).

The chance of no residue success is \((1-p)^L\). Since \(\mathbb E\sqrt{\Omega_n}=\rho^n\), the probability some \(n\ge n_0\) has \(\Omega_n>1\) is at most \(\rho^{n_0}/(1-\rho)\). Finally
\[
 \Pr(D_N>4N)\le(16/27)^N
\]
by \(\mathbb E(3/2)^{A_i}=3\) and Markov's inequality. On the complement of these failures, one residue test succeeds and meets both gain conditions, since \(\Omega_n\ge 2^{-4N}>R_0/R\) for every tested \(n\). This bounds the stopping probability below by \(1-\epsilon\). In the true-sink integral retain \(z\in[1,R_0)\) and use \(q_R(z)\ge q(z)\) to obtain (6).

Taking \(n_0,L\) large and then \(R\) large for each fixed cylinder and \(R_0\) gives \(\liminf K(R)\ge d/(2a_C)\) after sending \(R_0\) to infinity. Taking the infimum over cylinders and comparing with (5) proves (1). The bound \(d-\int_1^{R_0}q(z)dz/z\le2/(3R_0)\) gives an elementary tail for the integral in (6). The finite-cylinder certificates can approach (1) as precision is increased. For a specified error relative to the exact limit, one also needs a lower bound on how close the chosen normalized atom is to \(\alpha_*\).

This establishes a coefficient for the stated iterated asymptotic problem. It supplies no uniform top-scale rate for bands with \(R\) depending on \(X\). The stationarity calculation also uses no lower floor for the distinct integer canonical trace.


## The limit already holds with ordinary cap \(3RX\)

The finite-cylinder argument can cap every intermediate node, not only the chosen source. At a trial of depth \(n\), replace the lower gain test by
\[
 \max_{0\le j\le n}\Omega_j^{-1}\le R/R_0,
 \qquad \Omega_j=3^j/2^{D_j}.
\]
Retain the upper test \(\Omega_n\le1\) at the selected source. The new prefix test is still determined by the exponents already exposed at each trial. For \(z<R_0\), every node in the selected inverse fragment has height less than \(R\); the same strict bound on ordinary peaks after multiplying by three holds on positive-margin intervals in the finite affine transfer. Use \(q(z)\) as the forward sink event, so that every odd state after the sink is below one. This gives admissible sources at the cap \(3RX\), with arbitrary margin for the homogeneous comparison except at interval endpoints of measure zero. The proof of (6) still works since \(D_N\le4N\) implies the required condition on every prefix.

A sharper last term in \(\epsilon\) is available. For \(0<\theta<1\) define the geometrically tilted moment
\[
 m_\theta=\mathbb E(2^A/3)^\theta
          =3^{-\theta}\frac{2^\theta}{2-2^\theta}>1 .
\]
The sequence \(\Omega_j^{-\theta}\) is a positive submartingale, because its successive independent factors have mean \(m_\theta>1\). Its maximal inequality gives
\[
 \Pr\!\left(\max_{j\le N}\Omega_j^{-1}>R/R_0\right)
       \le (R_0/R)^\theta m_\theta^N.
\]
Thus (6) applies with that term in place of \((16/27)^N\) for every \(R>R_0\), and its left side may be replaced by \(K(R;R)\). Since \(\ln m_\theta=\theta d+O(\theta^2)\) as \(\theta\downarrow0\), any fixed \(\delta>0\) permits \(R/R_0\ge e^{(d+\delta)N}\) with an exponentially small threshold error in \(N\). In particular
\[
 \lim_{R\to\infty}K(R;R)=\lim_{R\to\infty}K(R)=\frac{d}{2\alpha_*}.
\]
The capped and uncapped limits here both retain the iterated order in (1).
[Capped optimum](../CAPPED_CHARGE_EN.md)

## Excess over the floor constrains the saturation rate

Let \(p_\delta=\nu\{r:h(r)\le\alpha_*+\delta\}\) for \(\delta>0\), where \(h\) is the stationary density using full Haar measure and \(\nu\) is supported on units. With the notation above, set
\[
 B=(M+1)p_\delta+\frac{\sqrt R\,\rho^{M+1}}{1-\rho},
 \qquad M\ge0.
\]
For \(R\ge3/2\),
\[
 K(\infty)-K(R)
 \ \ge\
 \frac d2\left(\frac1{\alpha_*}-\frac1{\alpha_*+\delta}\right)
                       (1-\min(1,B))
 -\frac{\ln(3/2)}{2\alpha_*R}.                                              \tag{7}
\]
This bound gives a necessary supply of near-floor values if saturation is fast.

To see this, reverse the stationary construction. Conditional on a unit root \(r\) sampled from \(\nu\), the joint mass of an integral inverse prefix \(w\) ending at \(r_w\) is \(\Omega_w h(r_w)/h(r)\). It follows by the affine Haar change of variable and holds almost everywhere simultaneously for every finite word. The raw gain of a finite antichain divided by \(h(r)\) is the expected stopped reward \(1/h(r_w)\) on its canonical prefix cylinders, taking zero off their union. If no eligible point on the ray has density at most \(\alpha_*+\delta\), the reward is at most \(1/(\alpha_*+\delta)\). Otherwise use the absolute upper \(1/\alpha_*\).

Each of the first \(M+1\) residual points, including the root, has marginal law \(\nu\) after averaging over \(r\sim\nu\). The chance one has density at most \(\alpha_*+\delta\) is at most \((M+1)p_\delta\). An eligible point at larger depth \(n\) needs \(\Omega_n\ge1/R\), since the root scaled height is at least one. Its chance, summed over \(n>M\), is at most \(\sqrt R\,\rho^{M+1}/(1-\rho)\) by Markov's inequality and the exact half moment. These estimates are uniform over the root height \(z\in[1,R)\). Thus the integral in Haar \(r\) of the attainable inverse value is at most
\[
 \frac1{\alpha_*}
   -\left(\frac1{\alpha_*}-\frac1{\alpha_*+\delta}\right)(1-\min(1,B)).
\]
Insert this into the true-sink integration and use (4). This gives (7). Taking \(M\) of order \(\ln R\) makes the late term small, so a stationary near-floor mass \(p_\delta\) much smaller than \(1/\ln R\) forces a saturation deficit of order \(\delta\), up to the displayed \(O(R^{-1})\) term. No lower-tail regularity of \(h\) is assumed.
[Pointwise reversed stationary law](../literature/SATURATED_SINK_LAW_EN.md)

The floor in these formulas is over the support, measured with full-ring Haar normalization. On all of \(\mathbb Z_3\) the density vanishes on nonunits. If an independent finite CRT coordinate of modulus coprime to six is appended to the affine stationary chain, its uniform law is preserved by every \(F_e\) and does not change the product density floor. At that finite extra modulus the maps generate translations: \(F_2F_1^{-1}\) is multiplication by \(1/2\), and the group generated by multiplication by two and \(x\mapsto3x+1\) contains translation by one. The extra chain is transitive and \(F_1\) fixes \(-1\), hence it is irreducible and aperiodic. The joint stationary law is the product as well. At any fixed ternary observation depth the final few affine steps determine the ternary coordinate, while the earlier independent steps mix the extra coordinate to uniform, which every final step preserves. This conclusion extends to fixed prime-power marginals at primes other than two and three. Restrictions on allowed source masks need a separate antichain argument.
