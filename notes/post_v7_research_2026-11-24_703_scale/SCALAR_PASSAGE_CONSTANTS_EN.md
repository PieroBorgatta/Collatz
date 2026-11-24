# Numerical audit of zero-frequency stable passage

24 November 2026. The marked scalar passage comparison in the finite-band calibration has two separate errors. Its phase and coarse-clock errors multiply the positive landing functional. Its prefix, clock-tail and fine ternary mixing errors are additive. The primary written arguments do not give numerical values for the stopped Fourier constants that control the additive error. Below are explicit finite bounds for the other main contributors and an exact reading of the 703 bottom certificate. They do not certify a numerical scale for the full scalar comparison.
[Project calibration](../post_v7_research_2026-11-24/EFFECTIVE_BAND_OPTIMUM_EN.md) ·
[Mixed-residue passage](../post_v7_research_2026-11-24/literature/RELATIVE_RESIDUE_TRANSFER_EN.md)

## Written inputs and the missing numerical term

David Leen's *A Gaussian law for Collatz total stopping times*, exact Zenodo version 1, §5, Theorem 5.3, gives for \(L=\ln x\), \(x^\alpha\le u\le x^{\alpha^2}\), \(\alpha=1.001\), and a positive landing test \(0\le f\le1\),
\[
 |\mathbb E f(P_x(W_u))-H_x(f)|
 \le C\{L^{-c}H_x(f)+L^{-A}\},\qquad c<\min(1/10,\gamma/2).
\]
The zero-frequency specialization changes neither the finite shell nor the residue-conditioned step. The proof needs neither the positive basin-density proposition nor an endpoint local law. The four cases in the theorem's proof distinguish absolute loss from discarding the good-prefix flag, absolute noncentral-total mass, absolute fine \(\ell^1\) mixing, and relative main-term error. The latter includes the coarse conditional ratio, the scalar archimedean phase kernel and its three adjacent-total exceptional arcs. With the cited Rhin exponent \(\gamma=10/143\) the available \(c\) is any \(c<5/143\). The numerical constants for Proposition 3.2 and Appendix A's fixed-total fine mixing, the phase lemma's implied constant, and the final threshold are unspecified in the manuscript.
[Leen v1, primary PDF and source record](https://doi.org/10.5281/zenodo.23046896)

The mixed modulus calculation changes the joint law of the offset on precision \(q=k+b\) by an \(s\)-dependent translation divisible by \(3^k\), and retains \(\ell\) low trits. Weaver and Wren, Paper 48 v2, Lemma 5, equations (59)–(60) supplies stopped Fourier control with \(M_{A,R}=\lceil\max(e^{D(A+1)},20(R+1))\rceil\) and majorant \((CM_{A,R}/q)^A+Ce^{-cq}\). The constants \(D,C,c\) are existential. In §§3–6, Lemma 2 gives unevaluated whole-window constants \(u_0,C_0,m_0\); Lemmas 3–4 choose a sufficiently small discount neighborhood and an exit probability lower bound; inequalities (36), (48), (50)–(54) use unspecified positive drifts and thresholds. Lemma 5 inherits these choices. The fractional deficit in (63) and in Theorem 6 depends explicitly on the unspecified constants. Equation (69) does give the numerical amplification \(\sqrt{48}\,q^{3/2}\) and two elementary geometric clock tails. The faster \(\exp[-c(\ln L)^2]\) estimate uses the same unknown \(D,C,c\) when choosing the variable induction exponent and its onset. This is a missing quantitative reconstruction of a written proof, rather than evidence that its constants cannot be made explicit. No external Lean replay was used.
[Weaver and Wren, Paper 48 v2](https://rstation.ai/problems/collatz/papers/48/v2) ·
[Wren, Paper 7 v3, Proposition 5′](https://rstation.ai/problems/collatz/papers/7/v3)

At fixed \(k\), this calculation can use the joint mass vectors directly. Write \(\mu_{k,s}\) for the joint fine offset and total mass vector after the source-class shift, of mass \(p_k(s)\), and \(\rho_{k,s}=\mu_{k,s}-\mathrm{lift}_{\ell,q}(\mu_{k,s}\bmod3^\ell)\). Then \(\sum_s\|\rho_{k,s}\|_1=\mathcal J_{\ell,q}^{(k)}\). The exact mixed-class source count is at least \(u/(4\cdot3^b)\) if \(u\ge4\cdot3^b\). Every relevant clock \(s=\lfloor U\rfloor+j\), \(|j|\le1\), satisfies \(2^s/u\le4\cdot3^k/M\). Hence an individual clock and endpoint has coefficient at most \(16\cdot3^q/M\) multiplying the joint vector. For fixed \(k,s\) the candidate endpoint sets for the three branches are disjoint. Lemma 5.2's harmonic fiber bound with numerical upper constant \(C_{\rm fib}\) consequently bounds the fine mixing contribution by
\[
 16 C_{\rm fib}\sum_k\mathcal J_{\ell,k+b}^{(k)}.
\]
The exceptional circular arc can itself be bounded numerically. When \(3^k\le \sqrt x/4\), \(M\ge x\), and \(0<F_k<3^k\), the physical endpoint shift \(-\log_2(1-F_k/M)\) is at most \(x^{-1/2}\). A two-sided arc of length \(2x^{-1/2}\) safely accounts for all endpoint ambiguities. The preceding coefficient bound avoids dividing the mixing error by the central atom \(p_k(s)\). The coarse suffix tails may also be summed in joint form. On the retained total set the discarded suffix tails for the true joint law and the product comparison have combined absolute mass at most \(2\Pr(|\Sigma_\ell-2\ell|>T_\ell)\) for each \(k\). Thus a rare value of the mark mass does not multiply these error terms. It determines the tolerance at which they have to be bounded.

## Elementary explicit coefficients

For independent geometric valuations,
\[
 \log\mathbb E e^{t(a-2)}=-t-\log(2-e^t).
\]
On \(|t|\le1/4\) its second derivative is at most \(6\), since \(e^{1/4}<4/3\). Both tails of \(\Sigma_n-2n\) are bounded by
\[
 2\exp[-\min(T^2/(12n),T/8)]
\]
at threshold \(T\ge0\), by the exponential Markov inequality with \(|t|=\min(1/4,T/(6n))\). For a prefix maximum, take a union over \(1\le j\le n_0\) with \(n_0\) in the denominator. The source's residue cycle through the exact \(3n_0\) odd bits has length \(2^{3n_0}\) in an odd progression, so modulo that period the finite law differs from uniform by at most \(2^{3n_0}/N_{\rm src}\), where \(N_{\rm src}\) is the finite odd progression count. Paying the event \(\Sigma_{n_0}>3n_0\) adds at most \(e^{-n_0/12}\). These bounds give an explicit additive estimate for the prefix part before multiplying by the number of retained passage clocks.

For the harmonic fibers, let \(s_0=\lfloor(\log_2 x)/2\rfloor\), assume \(3^\ell\le x/2\), and keep \(\ell\ge1\) as in the original shell. For a suffix valuation word with total \(s\) and last letter \(e_\ell\), the two final affine crossing inequalities bound the endpoint ratio of the allowed interval by \(2^{e_\ell}\). Summing one progression integral and one boundary term gives
\[
 C_{\rm fib}\le \ln 2+
 3^q\bigl(2^{s_0}/x+4^\ell\,2^{-s_0/2}(1+\sqrt2)^\ell\bigr).
\]
Indeed the stride is \(2^{s+1}3^q\), \(\sum e_\ell 2^{-s}=2\), and each occupied progression starts at \(M>x\) and \(M\ge2^s/4^\ell\). The latter bound follows by iterating \(S(v)\le4v/2^{a(v)}\). At \(L\ge10^{16}\), \(q\le0.02L\) and \(\ell\le L^{4/5}\) make the displayed upper bound less than one. This coefficient is uniform in the source class.

For the endpoint-ratio bound, write the penultimate
state as \(F M+D\) with \(0\le D\le3^\ell\). It
lies in \((x,2^{e_\ell}x/3]\), so \(D\le x/2\)
gives the asserted ratio after mapping back to \(M\).
Numerically \(\ell/L<10^{-3}\) at \(L\ge10^{16}\).
The two contributions after \(\ln2\) are bounded
by \(e^{-0.478L}\) and \(\sqrt{2}e^{-0.225L}\),
using \(\ln3<1.1\) and \(\ln(4(1+\sqrt{2}))<3\).

For the coarse ratio, the following Stirling bound is explicit for integer \(n\ge1\), \(|j|\le n/2\):
\[
 \left|\ln\!\big(p_n(2n+j)\sqrt{4\pi n}\big)+\frac{j^2}{4n}\right|
 \le E(n,j):=\frac{1+2|j|}{n}+\frac{2|j|^3}{3n^2}.
\]
Apply Robbins's explicit factorial error to \(p_n(s)=\frac n s\binom{s}{n}2^{-s}\). The entropy term about \(s=2n\) has third derivative at most \(4\) in the variable \((s-2n)/n\). The logarithmic prefactor has derivative bounded in absolute value by two and the factorial errors sum to less than \(1/n\). Thus for \(s=2k+j\), \(s'=2\ell+j'\), the logarithm of the coarse density ratio \(p_{k-\ell}(s-s')/p_k(s)\) is bounded in absolute value by
\[
 \frac{\ell}{2(k-\ell)}
 +\frac{j^2\ell}{4k(k-\ell)}
 +\frac{2|j j'|+j'^2}{4(k-\ell)}
 +E(k,j)+E(k-\ell,j-j').
\]
Exponentiating gives a numerical relative error whenever the stated central range conditions hold.
[Robbins, explicit Stirling bounds](https://www.jstor.org/stable/2308012)

## An explicit fixed-error scalar phase estimate

Put \(\beta=2-\log_2 3\). The rational approximation
\[
 \left|\beta-\frac{6475}{15601}\right|<\frac1{15601^2}
\]
is certified by the rational positive series for \(\ln 2,\ln 3\), 64 terms with their geometric upper tails. In any block of \(q_*=15601\) consecutive phases \(\{\varphi-j\beta\}\), compare with the translated \(q_*\)-grid given by that rational slope. Each phase moves less than \(1/q_*\). Enlarging or shrinking a circle arc by \(1/q_*\) at both ends bounds the discrepancy of its count by three, uniformly in its translate and interval length. The same bound holds for the sum of \(2^{-\{\varphi-j\beta\}}\) against its average because that function on \([0,1)\) is an integral of arc indicators with total variation at most one.

Let \(w(j)=(4\pi N)^{-1/2}\exp(-(u-\beta j)^2/(4N))\). In each block subtract its minimum weight and bound the remainder by \(q_*\) times the oscillation of \(w\) in that block. The sum of the oscillations is at most \(\operatorname{TV}(w)\le 1/\sqrt N\). The total mass differs from the Gaussian integral \(1/\beta\) by at most \(\operatorname{TV}(w)\), by unit-interval comparison. For \(N\ge4\) that mass is at most three. Thus for either \(f=2^{-\{\cdot\}}\) or any circle arc indicator,
\[
 \left|\sum_j w(j) f(\varphi-j\beta)
        -\Bigl(\int_0^1 f\Bigr)\sum_jw(j)\right|
 \le 9/q_*+q_*/\sqrt N .
\]

For completeness this gives an explicit negative-binomial kernel estimate too. Let \(N=\lfloor u/\beta\rfloor\ge10^{18}\), \(W=\lceil32\sqrt{N\ln N}\rceil\), and suppose the set of retained clocks \(\mathcal K\) contains \([N-W,N+W]\cap\mathbb Z\) and lies in \([N/2,2N]\cap\mathbb Z\). For \(|k-N|\le W\) and \(j\in\{-1,0,1\}\), the preceding Stirling bound, freezing \(k\) at \(N\), and the rounding error of less than two for \(\lfloor u-\beta k\rfloor+j\) give
\[
 \left|\ln\frac{p_k(2k+\lfloor u-\beta k\rfloor+j)}{w(k)}\right|
 \le\frac{1+2D+W/2+Z+1}{K}
     +\frac{2D^3}{3K^2}+\frac{Z^2 W}{4KN}<\frac1{640},
\]
where \(K=N-W,\ Z=\beta(W+1),\ D=Z+2\). For the last comparison use \(K\ge0.999N,\ W\le33\sqrt{N\ln N},\ D,Z\le17\sqrt{N\ln N}\) and monotonicity of \((\ln N)^3/N\) on this range. The discarded clock masses are at most \(2N^{-5}\): outside \(W\) the centered total differs by at least \(3W/8\), and the previous Chernoff exponent is at least \(6\ln N\). The two Gaussian tails total less than \(N^{-5}\) by the elementary Gaussian tail integral. Consequently the absolute error between the untwisted sum and its main value \(1/(2d)\) is less than \(1/180\), where \(d=\ln(4/3)\). With an arc mask the same bound holds around \(|I|/\beta\), for each of the three adjacent totals. In particular this is an explicit estimate of the archimedean phase contribution, uniform in the physical phase \(u\), at a deliberately large clock scale. This is a fixed-error bound for one rung. It is not a decaying bound to sum over an unbounded scale ladder. Leen's actual shell-window geometry implies the displayed window conditions when \(\ln x\ge10^{21}\). In his notation take \(u=\log_2(2y/M)\) inside the kernel and \(\mathcal K=\mathcal T_y-\ell\). From the shell bounds and \(0.28<d<0.29\), one gets \(0.0033L<N<0.008L\) and \([N-0.9L^{4/5},N+0.9L^{4/5}]\cap\mathbb Z\subseteq\mathcal K\subseteq[N/2,2N]\cap\mathbb Z\). Indeed the shell offset from the center is at most \(L^{7/10}/d+4\), less than \(0.1L^{4/5}\). Also \(W\le3\sqrt{L\ln L}<0.9L^{4/5}\) on this range. The rational arithmetic assertions are replayed by the attached checker.

## What this means for the 703 comparison

The exact common mark \(703\to157\) bottom census uses \(B=131072\), \(b=133120\), all 66560 odd starts classified, 3659 allowed low entrances, and 3743 marked starts in the census. The full suffix-weighted mean is \(\lambda=0.05599572289789235\ldots\), the centered weighted odd-clock second moment is \(24.35386923105853\ldots\), and the largest observed odd peak of a marked bottom start is \(5734125917\). The largest verified suffix odd peak is \(40337621\). The condition \(\sqrt X\ge b\) alone requires \(X\ge17720934400\), with first dyadic choice \(2^{35}\). The exact observed bottom bad-peak mass divided by \(\lambda\) is at least \(0.32320\) at \(2^{19}\) and \(0.18129\) at \(2^{20}\), by comparison with measured tails at \(4b\) and \(8b\). Those direct finite replay scales are therefore below even the explicit geometric guards of the analytical transport.

The literal shell of Leen §5 is itself asymptotic. At \(u=x^\alpha\) its smallest passage time is \(n_{\min}=\lceil(\alpha-1)L/d-L^{4/5}\rceil\). The proof uses \(k=n-\ell\) with \(\ell=\lfloor L^{4/5}\rfloor\) and needs \(k\ge\ell\) for every clock to apply its coarse conditional comparison. For \(16\le L\le10^{14}\), one has \((\alpha-1)L/d+3<3L^{4/5}\), using \(d>0.28\), \(L^{1/5}<631\), and \(L^{4/5}>8\). Thus the earliest clock there has \(k<\ell\). This is a lower bound on the applicability of this specific proof setup, rather than on the mathematical stable-passage convergence.

For any common functional \(H\) with \(|p_i-H|\le rH+a\) and \(r<1\), positivity implies
\[
 \frac{1-r}{1+r}(p_1-a)-a
 \ \le p_2\le\
 \frac{1+r}{1-r}(p_1+a)+a.
\]
Along the logarithmic ladder the relative factors multiply and the absolute errors add. For example \(\sum_i (\alpha^i\ln B)^{-c}=(\ln B)^{-c}/(1-\alpha^{-c})\). A five percent comparison of this bottom mark gives an absolute error budget of about \(0.0028\) before allocating error among the other terms. The phase estimate above does not allocate the fine ternary error within that budget. The weighted peak comparison also needs the absolute guard and its own bottom census. No numerical conservative top scale for the whole calibration follows from these available input values. This conclusion concerns numerical values exposed by the written proofs, not the correctness of their asymptotic estimates.
[Exact bottom calibration receipt](../../work/post_v7_research_2026-11-24/excursion_703_direct_references.json) ·
[Reproducible rational checks](verification/check_scalar_pieces.py)


The older counted-pair alternative gives a numerical constant for **same-octave spatial averaging**. The independent explicit replay gives error at most \(24{,}000{,}000\sqrt{(1+\ln q)/h}+(q-1)/X\) at modulus \(q\), for aligned odd sampling with \(h\le\log_2 X\) and the sufficient height guard \(X>2^{2h}(B+1)\). For this 703 mass, \(h\ge3\cdot10^{20}(1+\ln q)\) and \(X\ge720q\) make those two terms together smaller than \(0.05\lambda\). This intentionally conservative scale concerns only the within-octave spatial term. It does not compare two different scalar octave means.
[Explicit counted-pair replay](../post_v7_research_2026-11-22_continuation/literature/EFFECTIVE_PAIR_CONSTANT_EN.md) ·
[Leen, *Quantitative synchronization of Collatz trajectories*, v1](https://doi.org/10.5281/zenodo.23268755) ·
[Leen, *Joint laws and local synchronization*, v1](https://doi.org/10.5281/zenodo.23268759)
