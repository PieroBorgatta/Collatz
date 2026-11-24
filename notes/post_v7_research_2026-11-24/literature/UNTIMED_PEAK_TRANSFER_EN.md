# Finite marked peak control from untimed passage

24 November 2026. A verified bottom entrance set provides a finite
guard on late high states in its actual basin. The estimate uses the
zero-frequency relative first-passage law and short fair prefixes at
successive lower scales. Its finite data consist of the bottom entrance
labels and their verified suffix peaks. The error for a new high state
after the first passage is absolute and can be prescribed as any inverse
power of the bottom logarithm.
[Relative passage, Leen v1, Theorem 5.3](https://doi.org/10.5281/zenodo.23046896) ·
[Finite band optimum](../EFFECTIVE_BAND_OPTIMUM_EN.md)

## A uniform short passage on one scale

Write \(T\) for the shortcut map and \(P_x(v)\) for the first odd
state at most \(x\), if it exists. Take \(\alpha=1001/1000\),
\(a=\log_2 3\), \(g=1-a/2\), and suppose
\(x^\alpha\le u\le x^{\alpha^2}\). Let the source be uniform on
the odd integers in \([u,2u)\). Set
\[
 M=\left\lfloor\frac{\log_2 x}{32}\right\rfloor,
 \qquad F_j=\frac{3^{k_j}}{2^j},
 \qquad \rho=\frac{\sqrt{1/2}+\sqrt{3/2}}2<1,
\]
where \(k_j\) counts odd departures among the first \(j\) shortcut
bits. Exact parity cylinders and counting incomplete residue periods
give an error \(O(2^M/u)\) for any event on the first \(M\)
bits relative to fair bits conditional on an odd source. For
unconditioned fair bits, \(\mathbb E\sqrt{F_j}=\rho^j\).
Conditioning on the first bit being odd costs at most two in a
probability upper bound.

Hoeffding's inequality gives \(F_M\le2^{-gM/2}\) except on
\(O(x^{-\xi_1})\) of those starts for some absolute
\(\xi_1>0\). The affine correction in \(T^j(v)=vF_j+R_j\)
satisfies \(0\le R_j\le(3/2)^j-1\). Since
\(g/64>0.0032>\alpha^2-1\), for large \(x\) this gives
\(T^M(v)<x\). If that state is even, the following even coast
cannot increase its height and reaches an odd state at most \(x\).
In particular every odd state before \(P_x(v)\) occurs by shortcut
clock \(M\) on this good event.

For \(\kappa=10^{-4}\), the probability that some \(F_j>x^\kappa\)
for \(j\le M\) is \(O(x^{-\kappa/2})\) after adding the residue
error, by the union bound and the geometric moments. Outside a total
\(O(x^{-\xi})\) exception with absolute \(\xi>0\), the entire
prefix through \(P_x(v)\) therefore has shortcut height at most
\[
 2u x^\kappa+(3/2)^M.
\]
The argument works with any fixed larger multiple of \(u\) in the
source support, provided its probability of each individual integer
is \(O(1/u)\). This covers the fixed smooth weights below.

## Transport the high-event test

Fix \(B\ge\max(p,y)\) and a finite verified entrance set
\(E\subset[1,B]\) of odd states reaching \(y\) off parent \(p\).
Let \(A_E\) mark odd starts whose first odd entrance at most
\(B\) is in \(E\). Let \(f\) be any function taking values in
\([0,1]\) which vanishes off this mark and depends only on that
entrance there. In particular one may use
\(f(v)=\mathbf1_{A_E}(v)/P_y(P_B(v))\), with \(P_y\) the
multiplicative correction through first arrival at \(y\). Set
\[
 g_X(v)=f(v)\,\mathbf 1\{\text{an odd state at least }X
                   \text{ occurs before first }y\}.
\]
The indicator is understood as zero off the mark. Require that
\(X\) exceed every odd state on the finitely many verified suffixes
\(e\to y\), and take \(B^\alpha\le b\le B^{\alpha^2}\).
If the source scale lies in \([b,(RX)^{1/\alpha}]\), then for
every admissible cutoff \(x\ge B\) the estimate in the previous
section gives a prefix below \(X\) except on
\(O(x^{-\xi})\) of starts. Indeed \(x\le X\) for large \(X\)
and \(1/\alpha+\kappa<1\). The bound holds uniformly over the
source scales for fixed \(R>1\). Extend \(g_X(P_x(v))\) to
zero on failure of the passage. Then
\[
 \mathbb E_u g_X(v)
     =\mathbb E_u g_X(P_x(v))+O_R(x^{-\xi}).                 \tag{1}
\]
Here \(f(v)=f(P_x(v))\) at a successful landing since
\(x\ge B\). On a low prefix the high event can only occur after
the landing. At the bottom take \(x=B\), \(u=b\). The suffix
peak guard makes \(g_X(P_B(v))=0\), so
\(\mathbb E_b g_X(v)=O_R(B^{-\xi})\).

For adjacent scales \(x^\alpha\le u\le v\le x^{\alpha^2}\),
the zero-frequency case of Leen's Theorem 5.3 applies to the same
bounded nonnegative landing test \(g_X\). Its common main term
is \(H_x(g_X)\). For large \(x\) the relative error can be
absorbed using the smaller-octave mean and (1). For each fixed
\(D>0\) this yields the one-sided estimate
\[
 \mathbb E_v g_X\le
       (1+C_D(\ln x)^{-c})\mathbb E_u g_X+C_{D,R}(\ln x)^{-D}.
                                                                    \tag{2}
\]
One may enlarge the constant to absorb \(x^{-\xi}\). Iterate
on scales related by the power \(1/\alpha\) back to the bottom
octave \(b\). The last remaining scale belongs to
\([b,b^\alpha)\) and compares directly to \(b\) at cutoff
\(b^{1/\alpha}\). The products of the multiplicative factors
are bounded and the additive errors sum to
\(O_{D,R}((\ln B)^{-D})\), since the logs of the cutoffs form
a geometric sequence apart from the last comparison.

Now take any top octave of scale \(u\in[X/2,RX]\) and assume
\(X\ge2 b^\alpha\). Set \(x=u^{1/\alpha^2}\). The comparison
between \(u\) and its lower neighbor \(u^{1/\alpha}\) uses
this very cutoff. Apply it directly to the two landing means. A
high state in a landing's suffix is also seen by the original
start. The lower landing mean is therefore at most the lower
source mean, which is bounded by iterating (2). At the top this gives
\[
 \mathbb E_u[g_X(P_x(v))]
             \ll_{D,R}(\ln B)^{-D}.                         \tag{3}
\]
The estimate is for actual odd states through first arrival and is
uniform over the finite verified entrance labels. Its constants do
not require a bottom clock moment. The only use of full suffix
verification is the finite peak guard.

Alternatively, give a bottom census of the weight of starts whose
verified full paths have an odd state at least \(X\) before \(y\).
Write \(\beta_b(X)=\mathbb E_b[g_X;\ \mathrm{known}]\) for this
weight and \(\epsilon_b\) for the unclassified fraction. The same
proof with \(\mathbb E_b g_X\le\beta_b(X)+\epsilon_b\) replaces
the bound in (3) by
\[
 C_{D,R}\bigl(\beta_b(X)+\epsilon_b+(\ln B)^{-D}\bigr).
\]
Here no maximum suffix peak is required. Stability of \(f\) and
the short good prefixes on the scales above \(b\) still give (1).

## Effect on the finite optimum

In \([X,RX)\) split a late high odd event into the part before the
top passage \(P_x\) and the part after it, using the finitely
many complete dyadic octaves meeting the band. Formula (3) pays the
second part. For the first part failure of the finite prefix
estimate costs \(O_R(X^{-\xi'})\) for an absolute
\(\xi'>0\). On its good set the offending shortcut clock satisfies
\(J<j\le M\) and \(F_j\ge1/(4R)\), by the uniform affine
bound. Split that event at \(H\ge J\) and take \(H\le M\)
on the covering octaves. The initial event \(J<j\le H\) is
periodic modulo \(2^H\) and has fair probability
\(O_R(\rho^J)\). Leen's exact-counted-coalescence shift
average against \(f\) costs
\[
 O_R\left(\sqrt{(1+H)/\ln X}+(2^H+\sqrt X)/X\right).
\]
The remaining event \(H<j\le M\) has absolute mass
\(O_R(\rho^H)\) by the fair estimate on each complete octave.
For the true weight \(w(v)=\mathbf1_{A_E}(v)/P_y(v)\), one
can bound the late loss directly using \(w\le f\).

If \(p_X=\mathbb E_X f\) and \(L=\ln X\), the top mean
comparison for the finitely many covering scales shows that the
late loss in total gain divided by \(y\) is at most a constant
times
\[
 p_X\rho^J+\rho^H+X^{-\xi'}+(\ln B)^{-D}
   +p_X L^{-c}+L^{-D}
   +\sqrt{(1+H)/L}+(2^H+\sqrt X)/X.                         \tag{4}
\]
The forest and spatial estimates in the finite-calibration note
then apply with (4) in place of its timed late-loss estimate.
Bottom mass calibration is unchanged. The upper analysis uses
the same finite cap guard and local selector, with no tail beyond
the first arrival at \(y\).
[Exact-counted pair transfer, Leen, Sections 4 and 7](https://doi.org/10.5281/zenodo.23268759) ·
[Explicit spatial constant replay](../../post_v7_research_2026-11-22_continuation/literature/EFFECTIVE_PAIR_CONSTANT_EN.md)

## A smooth alternative for the post-passage error

Fourier Wren's Paper 7 v3, Proposition 6′, compares smooth positive
octave starts in the same range with an error at most
\(C\exp(-c_0(\ln\ln x)^2)\). The displayed supremum over all
landing sets extends to a bounded nonnegative landing test by
integrating its superlevel sets. Choose its fixed Gevrey-2 bump,
equal to one on \([0,1]\) in logarithmic coordinates. Its start
law dominates a fixed multiple of the uniform odd octave law.
All the elementary one-scale good-prefix estimates apply on its
support with a fixed larger source multiple. Run the same
comparisons with the smooth means at every rung, using additive
errors only, then dominate the uniform top landing test by the
smooth one. Summation along the geometric log scales changes the
constant and may reduce \(c_0\). This replaces the term
\((\ln B)^{-D}\) in (3) and (4) by
\(C\exp(-c_0'(\ln\ln B)^2)\). The other errors in (4) retain
their stated sharp-octave form.

The smooth variant with a measured bottom high tail uses a census
on the whole support of the smooth bottom law.

## Fixed-target height limits from the same input

For the full mark of a fixed nonperiodic target, at every \(B\)
take all qualifying odd entrances at most \(B\). This set is
finite and its verified-in-principle suffix peaks are finite,
so the peak guard holds once \(X\) is large at fixed \(B\).
Untimed scalar transport on the stable label gives a limiting
odd mean for \(f\) at fixed \(B\). The uniform high-state
reciprocal bound of v7 approximates the true correction uniformly
by \(f\) as \(B\) increases, giving the limiting mean \(\Lambda\).
For fixed \(J,H\), let \(X\) tend to infinity in (4), then let
\(B\) and \(H\) tend to infinity. The remaining upper bound for
the late weighted high-odd event is \(O_R(\Lambda\rho^J)\).
The finite parity and residue calculations for the height-only
first-exit law and the comparable-band optimum thus use scalar
relative passage, counted pair absorption, and v7 reciprocal
packing as their analytic inputs. Exact-clock histograms retain
their additional clock-law input.
[First-exit height and clock laws](../../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md) ·
[Band optimum and fixed-height filters](../../post_v7_research_2026-11-22_continuation/COMPARABLE_BAND_OPTIMUM_EN.md) ·
[Frozen v7 reciprocal packing](https://doi.org/10.5281/zenodo.24284425)

Version 3 of that paper explicitly credits stronger prior density
bounds for eventual descent and overlapping first-passage clock
results. The input here is its separate smooth two-source passage
law. Leen's maximal height law and Weaver's capped-tree attachment
law already give qualitative peak tightness on related conditioned
populations. The finite argument here transports the particular
positive high-event test with an arbitrary verified off-parent
label and a measured finite suffix peak. It is a paper deduction
using the stated external passage estimates.
[Fourier Wren, Paper 7 v3, Proposition 6′ and §4](https://rstation.ai/problems/collatz/papers/7/v3) ·
[Leen, maximal height process v2](https://doi.org/10.5281/zenodo.23269488) ·
[Weaver, Paper 215 v1, Theorem 9](https://rstation.ai/problems/collatz/papers/215/v1)
