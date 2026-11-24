# Quantitative inputs for the finite comparable-band optimum

24 November 2026. A bounded terminal certificate yields a quantitative
comparison between the actual weighted antichain optimum and the universal
local coefficient. Two parts need separate estimates. Short forest selection
can be written as a bounded test of a source residue and scaled height. For
late high returns, a coarse first-arrival deadline can be transferred with
frequencies of order \(1/\ln X\). This avoids a quantitative local limit
theorem or a concentration estimate in increasingly narrow Gaussian windows.
[Comparable-band limit and forest](../../post_v7_research_2026-11-22_continuation/COMPARABLE_BAND_OPTIMUM_EN.md) ·
[Leen, *A Gaussian law for Collatz total stopping times*, v1, Theorem 5.3](https://doi.org/10.5281/zenodo.23046896)

## Finite terminal input

Let \(y\) be a positive nonperiodic odd target, let \(p\) be its
excluded odd parent, and set \(A=P(y)\setminus P(p)\). Given
\(B\ge\max(y,p)\), choose a verified finite set \(E\subset[1,B]\)
of odd values in \(A\). For every \(u\in E\), record its first
arrival at \(y\), its odd clock \(J_y(u)\le H\), and the exact
correction product of that path. At a source \(v\), let \(P_B(v)\)
be its first odd landing at most \(B\), with a cemetery state if
it never lands. The restricted mark is \(A_E=\{v:P_B(v)\in E\}\).
Give the cemetery state weight zero. Extend the mark and weights to
even starts by removing their initial powers of two.

Write \(f(v)=\mathbf1_{A_E}(v)P_y(P_B(v))^{-1}\), where
\(P_y\) here denotes the correction product through the first hit
at \(y\), and \(w(v)=\mathbf1_{A_E}(v)P_y(v)^{-1}\). The weight
\(f\) is invariant above \(B\). For all \(v>B\),
\[
 0\le f(v)-w(v)\le C\operatorname{tail}(B)f(v),                 \tag{1}
\]
where \(\operatorname{tail}(B)\) bounds the sum of reciprocals
of the distinct odd orbit states above \(B\) and tends to zero
with an explicit power bound in the published packing theorem.
Every source on the mark follows a verified suffix after \(P_B\).
Write \(\lambda=\lim \mathbb E f(W_Y)\) for the odd-relative
natural mean, which is also the all-start natural mean by the
initial doubling decomposition. The actual weighted density is
\(\Lambda_E=\lim \mathbb E w(W_Y)\), with
\(0\le \lambda-\Lambda_E\le C\operatorname{tail}(B)\lambda\).
The latter limit follows from the weighted first-passage law or
from the uniform high-prefix truncation and all-cutoff terminal
label limits.
[Published packing bound, v7](https://doi.org/10.5281/zenodo.24284425) ·
[Leen, invariant-set and terminal data theorems](https://doi.org/10.5281/zenodo.23269488) ·
[Valbuena, weighted predecessor densities](https://doi.org/10.5281/zenodo.23025885)

## The coarse marked clock estimate

Set \(d=\ln(4/3)\), \(L=\ln Y\), and \(b=B^{1.001}\).
Let \(W_Y\) be uniformly sampled from odd integers in \([Y,2Y)\).
For each fixed terminal weight \(f\) above and for fixed \(A_0>0\),
relative timed transport gives
\[
 \begin{split}
 F_Y(\theta)&=\mathbb E\big[f(W_Y)
                     e^{i\theta(J_y(W_Y)-L/d)}\big],\\
 F_Y(\theta)&=e^{-\sigma_J^2\theta^2\ln(Y/b)/2}F_b(\theta)
                +O\big(p_b(\ln B)^{-c}+(\ln B)^{-A_0}\big),\qquad
 p_b=F_b(0),                                                       \tag{2}
 \end{split}
\]
for all \(|\theta|\le C/\sqrt{\ln Y}\) with fixed \(C\), provided
\(Y\ge b\) and \(B\) is sufficiently large in the analytic input.
This is the relative characteristic-function telescoping comparison
from the earlier marked-clock note, with the same suffix-dependent
landing test multiplied by \(f\). To summarize the argument, for
adjacent octaves in the source-power range of Theorem 5.3 use the
same landing functional at the shared passage threshold. The two
descents have the same phase factor there, and the remaining Gaussian
exponents differ by \(\sigma_J^2\theta^2\ln(Y'/Y)/2\). The positive
input at frequency zero bounds the mark size at every comparison
scale by \(O(p_b+(\ln B)^{-A_0})\). Summing absolute errors with the
geometric sequence of logarithms gives (2). Exactly the same zero
comparison and limiting operation give
\(p_b=\lambda+O(\lambda(\ln B)^{-c}+(\ln B)^{-A_0})\).
[Earlier marked-clock transport](../../post_v7_research_2026-11-22_continuation/MARKED_CLOCK_TRANSPORT_EN.md)

At the bottom octave the first odd landing at most \(B\) occurs
within \(C\ln B\) odd steps outside a fraction \(O(B^{-\xi})\).
This is the elementary short parity estimate in the earlier note,
independent of the label. A marked good bottom source therefore
has \(|J_y(W_b)-\ln b/d|\le H+C'\ln B\). For a fixed \(a>0\)
put \(U=2/(aL)\). A real number \(s\) with \(|s|>aL\) obeys
\[
 \frac1U\int_0^U(1-\cos(\theta s))\,d\theta
 =1-\frac{\sin(Us)}{Us}\ge\frac12.
\]
Apply this to \(s=J_y(W_Y)-L/d\) and the weight \(f\).
Subtract the real part of (2) from (2) at zero. The bottom
cosine cost is \(O(p_b U^2(H+\ln B)^2+B^{-\xi})\) by
\(1-\cos t\le t^2/2\). The transport Gaussian costs
\(O(p_b U^2L)\). Consequently
\[
 \mathbb E\!left[f(W_Y)\mathbf1_{|J_y(W_Y)-L/d|>aL}\right]
 \ll_a \lambda\left[(\ln B)^{-c}+L^{-1}
           +\frac{(H+\ln B)^2}{L^2}\right]
        +(\ln B)^{-A_0}+B^{-\xi}.                                  \tag{3}
\]
If the bracket is larger than one the trivial mark-mass bound
already suffices, so the replacement of \(p_b\) by \(\lambda\)
causes no extra large error.

The ordinary clock identity is
\(\tau_y(v)=\log_2(6)J_y(v)+\log_2(v/y)+\log_2 P_y(v)\).
Since \(v\in[Y,2Y)\), \(y\ge1\), and the correction is uniformly
bounded, by choosing a fixed sufficiently small \(a>0\) in (3)
one obtains the same error bound for the upper deadline
\(\tau_y(v)>(3/d)\ln v+0.01\log_2 v\).
The power-cutoff witness remains valid with this larger deadline.
Its early cutoff is at least \((3/d)\ln v-0.09\lfloor\log_2v\rfloor\),
its landing height is at most \(v^{1/100}\), and the remaining
ordinary clock is less than \(\lfloor\log_2v\rfloor/8\) at large
\(v\). Even multiplying by four at each remaining step stays
strictly below the original source scale. Thus the quantitative
high-return screen can use (3) instead of an endpoint Gaussian tail.
[Power-cutoff witness and explicit remaining growth](../../post_v7_research_2026-11-22_continuation/POWER_CUTOFF_PEAK_EN.md)

## Bounded spatial score for the local optimum

In the forest of the earlier comparable-band note, each true
component has shortcut span at most \(J\). First use the homogeneous
weights \(1/v\) and deterministic inclusion on ties in the subtree
recursion. More precisely, use exact rational homogeneous ratios
relative to the component root. Evaluate membership of each source
in the chosen local optimum, then charge its \(1/v\) only once.
Therefore the spatial score on each scaled source height and residue
has absolute size at most one after multiplying by the scaled height.
This avoids a bound by the largest possible number of vertices in a
component. A cap or a finite local residue test simply makes the
weight of a locally ineligible vertex zero.

A source finds its sink in at most \(J\) steps, then reads the
candidate inverse words from that sink and their forward tests.
Sufficient precision is \(Q=2^{4J+1}3^{J+1}\), multiplied by a
fixed extra residue modulus when needed. Each homogeneous comparison
has slope \(3^k2^{-l}\) with \(|k|+|l|\le C J\), so there are
\(O(J^2)\) distinct height boundaries for a fixed band and cap.
The affine terms move a boundary by at most \(C_R^J/X\) in the
scaled source coordinate. Discarding the union of their ambiguous
intervals costs at most \(O_R((J+1)^2C_R^J/X)\) in mass divided
by \(y\). Off them the geometric choice is exactly the finite
residue-and-height selection. For its approximation to the true
weighted optimum, note that every vertex on the segment connecting
any candidate source to the sink is at least \(X2^{-J}\), by the
halving bound. The correction product there is \(1+O(J2^J/X)\).
Thus \(w(v)=w(x)(1+O(J2^J/X))\) within the component with sink
\(x\). Using homogeneous ratios for the finite component changes
also \(1/v\) by a relative \(O_R(C_R^J/X)\). Comparing the
selected and true optima by these uniform errors costs
\(O_R(C_R^J/X)\) times the whole source mass.

For a stable bounded label \(f\), Leen's shift-averaging bound
controls the \(\ell^1\) discrepancy of the entire vector
\((\sum_{n<tX,\ n\equiv r\pmod Q} f(n))_r/X\) from its uniform
residue splitting by
\[
 E_Q=O_R\left(\sqrt{\frac{1+\ln Q}{\ln X}}+
                  \frac{B+2}{\sqrt X}+\frac QX\right),
 \qquad 1\le t\le R.                                             \tag{4}
\]
The statement for a bounded scalar label follows by integrating
its stable level-set indicators, or directly by the same coupling.
Thus on one height interval the error for the bounded score
costs \(O_R(E_Q)\) without a factor \(Q\). Partial summation
inserts \(1/(n/X)\) within that interval at the same order.
Summing over the \(O(J^2)\) common boundaries gives a total error
\(O_R((J+1)^2 E_Q)\). The zero-frequency relative passage
comparison gives a common mean error
\(O_R(\lambda(\ln X)^{-c}+(\ln X)^{-A_0}+X^{-1/3})\) for
cumulative counts at these heights, provided \(B^\alpha\le X^{1/3}/4\),
\(\alpha=1.001\). To see it, decompose positive starts into initial
powers of two and successive complete odd octaves below the cutoff.
Discard indices exceeding \((\log_2 X)/3\) in either decomposition,
which cost \(O_R(X^{-1/3})\) normalized, and apply the relative
comparison uniformly to the remaining scale \(\ge X^{1/3}/O(1)\).
The implied comparison is uniform in \(f\) even if the terminal
certificate changes with \(X\).
[Leen, stable-label progression estimate, Sections 4 and 7](https://doi.org/10.5281/zenodo.23268759) ·
[Relative scalar comparison, Weaver #12 v1, equation (16)](https://rstation.ai/problems/collatz/papers/12/v1)

The resulting coefficient is the same \(K_J\) as the sink sum,
because the selected optimum can be charged either once at its
sink or once per selected vertex. The comparison with the full
actual optimum costs the weight of starts with a high odd state
beyond \(J\), including a possible later violation of the physical
peak cap. The first dyadic block gives \(O_R(\rho^J)\) by the
exact fair-word count and a fractional moment, and the remaining
part is covered by (3) and the power cutoff's power-small exceptional
sets. If desired, splitting first at an additional precision
\(J'\ge J\), applying (4) to the events through \(J'\), and using
an absolute fair bound afterwards replaces the first bound by
\(O_R(\lambda\rho^J+E_{2^{J'+1}}+\rho^{J'})\).

For example, fix a tolerable terminal error using \(B,H\), and
let \(J\) grow as a fixed positive multiple of \(\ln\ln X\).
The geometric horizon error and the affine, progression and
spatial density errors all tend to zero at the displayed rates.
The terminal correction (1) and clock error (3) remain explicit
in the certificate. The rate constants in the two Leen
preprints are stated as uniform analytic constants, rather than
supplied numerical constants. A fully numerical certificate for
an onset has to bound these constants separately. Neither
relative transport nor pair absorption decides whether an
unverified bottom state reaches \(y\). For the full mark, an
upper bound on the weighted mass of all omitted terminal labels
pays their entire additional contribution. A finite list of
verified arrivals alone yields the stated restricted optimum
and a lower comparison for the full mark.
