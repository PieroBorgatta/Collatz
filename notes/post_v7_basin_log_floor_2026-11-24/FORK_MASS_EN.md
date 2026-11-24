# Relative gain of side paths from exponent-one chains

24 November 2026. The upper bounds below are paper deductions from arithmetic progressions and the existing finite orbit bounds. The analytic routing input is only used in the separate existence and sharpness statements.

## Physical sources in one dyadic interval

Fix integers \(k,L\ge1\). Choose a positive odd unit \(y_0\equiv-1\pmod{3^{k+L}}\). Follow \(y_{i+1}=I_1(y_i)\) for \(0\le i<L\). A side source is \(z=I_f(y_i)\) for \(0\le i<L\) and \(f\ge1\), if it is a positive odd unit. The upper bound allows all possible \(y_0\), all side exponents, and all ways of connecting \(y_0\) to the marks. In the floor proof \(f\ne1\), which ensures two different edges at a fork.

With \(t=(y_0+1)/3^{k+L}\in\mathbb Z_{>0}\), iteration gives
\[
  y_i+1=2^i3^{k+L-i}t,\qquad
  z=2^{f+i}3^{k+L-i-1}t-\frac{2^f+1}{3}.\tag{1}
\]
Since \(y_i\equiv-1\pmod3\), a legal side exponent is odd, so the offset in (1) is integral. For fixed \((i,f)\), the sources belong to one progression of spacing \(A=2^{f+i}3^{k+L-i-1}\). They are at least \(5A/6\) because \((2^f+1)/3\le 2^f/2\) and \(A\ge3\cdot 2^f\).

For \(X\ge1\), at most \(1+X/A\) members of the progression lie in \([X,2X)\). If there is a member, \(2X>5A/6\). Its whole progression's reciprocal contribution in that interval is then at most \(1/X+1/A<4/A\). Sum over positions and odd exponents, allowing repetitions for the upper bound. The resulting set \(Z_{k,L}\) of physical sources satisfies
\[
  \sum_{z\in Z_{k,L}\cap[X,2X)}\frac1z
   \le 16\cdot3^{-k}2^{-L}.\tag{2}
\]
Indeed \(\sum_{f\ge1,\ f\text{ odd}}2^{-f}=2/3\) and
\[
 \sum_{i=0}^{L-1}2^{-i}3^{-(k+L-i-1)}
  =3^{1-k-L}\frac{(3/2)^L-1}{3/2-1}\le6\cdot3^{-k}2^{-L}.
\]
This count requires neither a specified target congruence nor a limit on the number or exponents of connector edges. It counts physical source values before testing any first arrival.

## From source counts to the observed relative gain

Let \(n_0=B,n_1,\dots,n_J\) be a finite injective Syracuse unit segment. Consider any finite selection of actual nonempty first arrivals \(w:z\to n_j\) for \(1\le j\le J\), with last odd parent different from \(n_{j-1}\). Count each \((z,j)\) once. Let \(\Omega(w)\) be the product of \(3/2^a\) on the path and \(\Omega_j\) the product on the observed prefix. On that prefix \(n_j=B\Omega_j P_j\) with \(P_j\le P_0=\exp(27)\). Positive affinity gives \(\Omega(w)z\le n_j\). Therefore the relative gain \(\Gamma(w,j)=\Omega(w)/\Omega_j\) satisfies \(\Gamma(w,j)\le BP_0/z\).

Each physical source can contribute to at most two such marks on a finite injective segment. On an infinite injective observed orbit it contributes to at most one. This is the existing deterministic first-arrival theorem, including \(`PostV7.FirstArrivalMultiplicity.card_off_first_arrivals_le_two`\) for the finite case. Apply multiplicity after taking the union of physical sources, so no factor for the number of marks is incurred. The v7 first-arrival product and the multiplicity interface are documented in the [published finite core](https://doi.org/10.5281/zenodo.24284425) and the [previous parity-prefix note](../post_v7_research_2026-11-22/PARITY_PREFIX_MASS_EN.md), respectively.

It follows that incidences described by a fixed \((k,L)\) in any one source interval \([X,2X)\) have total relative gain at most \(32 BP_0\,3^{-k}2^{-L}\). The following two applications use different premises.

1. If sources described by length \(L\) satisfy \(\ln(z+1)\le F(L)\), their gain over all marks is bounded by a constant times
   \[
      BP_0\,3^{-k}\sum_{L\ge1}(1+F(L))2^{-L}.
   \]
   A linear bound on \(\ln(z+1)\), for example from routing with \(L\ge \ln(n_j+1)\), makes the sum finite. The [depth extension](DEPTH_EXTENSION_EN.md) removes this relation between \(L\) and \(n_j\) for all connectors with odd depth \(O(L+1)\), even with unbounded individual exponents.

2. In binade \([2^M,2^{M+1})\), allow every chain length at least \(\lambda_M\ge1\). The geometric sum of (2) gives total relative gain at most \(64BP_0\,3^{-k}2^{-\lambda_M}\) in that binade. Thus any \(\sum_M2^{-\lambda_M}<\infty\) gives a bound uniform in the entire observed segment, **with no connector clock restriction**. For example \(\lambda_M=\max(1,\lceil(1+\varepsilon)\log_2(M+1)\rceil)\) works for every \(\varepsilon>0\). The more precise threshold \(\lceil\log_2(M+1)+(1+\varepsilon)\log_2\log_2(M+2)\rceil\) also works with a maximum of one at the initial bands. This applies to all sufficiently long visible chains relative to the source's bit length, even when the tail is arbitrarily complicated.

These estimates need no inverse prefix-free assumption, so they also hold for prefix-free selections. They give a summable upper bound for a particular family of raw physical relative gains. In the critical inverse inequality the exponent-one transitions have normalized coefficient one and the (L\) side terms are accumulated at a single routed vertex. The normalization is different in v7, where the raw gain of a physical arrival is bounded by a constant times \(1/z\).

## What a one-band lower bound can pay

The [routing packet deduction](ROUTING_PACKETS_EN.md) makes the order in (2) attainable in a single band, even with an antichain. Choose fixed portal and side exponents \(e,f\) as in the [floor proof](BASIN_LOG_FLOOR_EN.md), with \(e\ge2\) so \(-2^{1-e}\) is a noninteger dyadic rational. Set \(R=\max(\ell,k+L+1)\) and route from a guarded off-parent predecessor \(x'\) of \(n_j\). The guard makes the first odd arrival at \(n_j\) exact and off-parent even if \(n_j\) is periodic. At fixed route depth \(m\) and total \(2m\), there are at least \(c(4/3)^m3^{-R}/\sqrt m\) routed vertices in one constant-factor band, all congruent to \(-2(2^e)^{-1}\pmod{3^R}\). For each route retain the deepest side source \(z_{L-1}\). Formula (1) makes these sources distinct, and their heights are comparable to \(x'(4/3)^m(2/3)^{L-1}\), with constants depending on \(e,f\). The common raw gain to \(x'\) is
\[
    9\,2^{-e-f}(3/4)^m(3/2)^{L-1}.
\]
To remove the \(1/\sqrt m\) factor, take the narrow-band antichain across central depths in the routing note, with mean route depth a large constant times \(R\). Its precision condition \(R\ge C_e\sqrt m+C_e\) holds for all sufficiently large \(L\). The combined gain from the routed vertices to \(x'\) is at least \(c3^{-R}\). The deepest-side map preserves the antichain. Indeed \(S^{L+1}(z_{L-1})=n\) for every such source, so a forward relation between two side sources would induce the same forward relation between their routed vertices. The raw gain through the common side and portal part multiplies by \(9\,2^{-e-f}(3/2)^{L-1}\), and the guard costs a bounded fixed factor. The side sources remain in a bounded number of dyadic bands, since their affine height is a fixed multiple of \((2/3)^{L-1}n\) up to a bounded offset. One of these bands therefore has raw gain \(\gg 3^{-k}2^{-L}\) at \(n_j\), uniformly in the supplied mark. Here the constant can depend on the fixed classes and exponents. This matches the order of the arithmetic upper bound in one band. Dividing by \(\Omega_j\asymp n_j/B\) still leaves the factor \(B/n_j\) in the relative gain. Along an injective observed orbit, \(\sum_j1/n_j<81\). Thus one such band at each mark gives no nonsummable lower allocation on its own.

For fixed \(k,L\) the linear-depth restriction still matters to an unrestricted catalogue. Choose arbitrarily large route depths \(m\) in an arithmetic progression with a large fixed gap. The deepest side source bands are disjoint, and each common-depth packet contributes at least a constant times \(m^{-1/2}\) at the same fixed mark. Finite unions can have arbitrarily large gain under just first arrival and the off-parent guard. Their union across depths has no proven prefix-free property. Equation (2) alone makes no assertion of uniform total mass over every band for bounded \(L\), or of such a union furnishing a v7 lower allocation.
