# One exact ordinary arrival clock across a supplied finite segment

22 November 2026. This paper deduction uses the unit-scale
ordinary histogram in Leen's fate–phase theorem, his separate
stable-label residue transfer, and Shaik's quantitative path
height bounds. Take a fixed finite nonperiodic odd orbit segment
\(n_0=b,\ldots,n_J\) of distinct positive units. At target
\(y=n_j\) write \(p=n_{j-1}\) and
\(\Delta_j=d(P(y))-d(P(p))\), with ordinary predecessor
sets including time zero.

For every sufficiently large common peak cutoff \(X\), one
integer ordinary clock \(t\) works simultaneously for every
target with \(\Delta_j>0\). There are at least
\(c\Delta_j X/\sqrt{\ln X}\) distinct odd unit starts
in \([\eta X,X]\) whose first arrival at \(y\) is exactly
at \(t\), through a last odd parent different from \(p\).
Their entire ordinary paths through arrival stay below \(X\).
Both \(c,\eta>0\) are absolute. The onset depends on the
finite segment. The clock lies in a central window around
\((3/\ln(4/3))\ln X\) of width \(O(\sqrt{\ln X})\).
More strongly, all but \(o(\sqrt{\ln X})\) clocks of
a fixed smaller central window work after the same choices
of constants. Each target's set is automatically an antichain.
One may also prescribe any fixed additive clock shifts for
the different targets, including their original observed
ordinary times.

This strengthens the earlier common-height construction, whose
exact-clock selections could use distinct clocks at distinct
targets. Its larger windows give linear width. The synchronized
width here is of order \(X/\sqrt{\ln X}\). The required
unit-scale histogram has its own written dependencies.
[Leen, *Brownian structure of Collatz orbits*, v2, Theorem B(a)](https://doi.org/10.5281/zenodo.23652463)
· [Leen, *Joint laws and local synchronization*, v1, Section 7](https://doi.org/10.5281/zenodo.23268759)
· [Shaik, v4.0.2, Proposition 6.4](https://shaikidris.github.io/polylog/paper/)
· [Earlier fixed-segment construction](../../post_v7_research_2026-11-22/literature/OFF_PARENT_DENSITY_CATALOGUES_EN.md)

## The local law for the exact target clock

Fix \(y,p\), set \(B=\max(y,p)\), and let
\(A=P(y)\setminus P(p)\). The set is invariant above
\(B\), and every member above \(B\) first lands in
\([1,B]\) before or at its visit to \(y\). For each
possible ordinary first landing \(w\in A\cap[1,B]\),
write \(A_w\) for that entry cell. It is invariant above
\(B\). Its eventual minimum \(r_w=m(w)\) is common
to all its sources, since its prefix exceeds \(B\).
Moreover

\[
 \tau_y(v)-\tau_*(v)=\tau_y(w)-\tau_*(w)
 \qquad(v\in A_w),
\]

where \(\tau_*\) is the ordinary first attainment of
the eventual minimum. Each difference is a fixed integer.
Its sign is immaterial. The finite set of cell densities
sums to \(\Delta=d(A)\).
[Leen, *Brownian motion in Collatz orbits*, v2, Theorem 2](https://doi.org/10.5281/zenodo.23269488)

Leen's Theorem B(a) on the ordinary clock applies to every
positive-density \(A_w\) inside its fate cell. The
prefix histogram has \(\ell^1\) error \(o(1)\) against
the normalized Gaussian times a bounded phase profile.
Writing \(\mathsf L=\log_2 6\), the phase profile is a
probability mixture of translates of
\(\mathsf L q_{\mathsf L}\), where
\(q_{\mathsf L}(u)=(\ln2/5)2^{[u]_{\mathsf L}}\).
Thus its lower and upper bounds are absolute positive
constants. Shifting the clock by the cell's fixed difference
preserves these profile bounds. Zero-density cells have
total source count \(o(T)\) and can be put in the error.
Consequently

\[
 N_T(t)=\#\{v<T:v\in A,\ \tau_y(v)=t\}
           =M_T(t)+E_T(t),\qquad \sum_t |E_T(t)|=o(T),
\]

with absolute \(c_1,C_1>0\) such that
\(c_1\Delta T/\sqrt{\ln T}\le M_T(t)\le
C_1\Delta T/\sqrt{\ln T}\) for every clock in a fixed
central window, for sufficiently large \(T\). The norm
estimate follows by summing finitely many shifted profile
laws and replacing each cell's empirical count by its
density times \(T\).

Choose an absolute \(\eta_0=2^{-a}\) sufficiently small
relative to \(c_1/C_1\), and take \(T\) dyadic. The
same expansion at \(\eta_0T\) has centre shifted only
by a constant, so subtracting counts gives on
\([\eta_0T,T)\) a main term at least
\(c_2\Delta T/\sqrt{\ln T}\) in a fixed narrower
central window. A summed \(o(T)\) error can remove only
\(o(\sqrt{\ln T})\) clocks from an asserted lower bound
of this size, since \(\Delta>0\) is fixed. The subtraction
therefore preserves this lower bound, with a smaller
constant, for almost all clocks of the window.

## Residue and peak restrictions at most clocks

Use the discrete label \((1_A(v),\tau_y(v))\), with a
sentinel off \(A\). Any counted merger above \(B\)
preserves it, including the first hit clock. Leen's stable
label theorem therefore compares its joint distribution
with any modulus \(q\) to the empirical marked law times
uniform residues, with \(\ell^1\) discrepancy

\[
 O\left(\frac{B+2}{\sqrt T}
       +\sqrt{\frac{1+\ln q}{\ln T}}+\frac qT\right).
\]

Subtract the two prefix distributions, with their cardinality
factors, to obtain the same \(o(1)\) normalized estimate
on \([\eta_0T,T)\) for a polylogarithmic modulus. Take
\(K=\lceil\ln\ln T\rceil\) shortcut bits and
\(q=3\cdot2^K\). The parity code and CRT identify each
chosen prefix and unit condition with exact residues.

For fair bits let \(F_i=3^{s_i}/2^i\), where \(s_i\) is
the number of ones through \(i\) departures. This is a
mean-one nonnegative martingale and
\(\mathbb EF_i^\theta=r^i\) for any fixed
\(0<\theta<1\) and some \(r<1\). Choose absolute
\(R\) so the fair probability of \(\sup_iF_i>R/4\)
is below \(1/8\) by the martingale maximum bound.
Truncated at \(K\), the good-prefix odd-unit
residues have fraction at least \((2/3)(1/2-1/8)=1/4\).
The stable-label estimate therefore keeps a fixed fraction
of the preceding count except at another
\(o(\sqrt{\ln T})\) clocks. The aggregate bad-prefix
cost for \(i>K\) through the full source precision
is \(O(r^K T)=o(T)\), since the band is a finite
union of complete dyadic bands and has exact fair prefixes
on each. This too removes only \(o(\sqrt{\ln T})\)
clocks. The same summed-error argument permits deletion of
any prescribed common complete-band parity masks with fair
proportion tending to zero.

Use the first two errors of Shaik's Proposition 6.4 proof,
the timeout and high-prefix exceptions in (6.24). Their
total is \(o(T)\) here. The remaining path has the
ordinary height bounds from (6.28) and (6.31)–(6.34).
The first high block lasts at most the full source precision,
and its multiplicative correction is at most two. The
selected \(F_i\) bounds give an absolute peak factor
\(R\) in that block. Later high blocks have height
\(O(v^{r_\mathrm{hi}(1+\delta)})=o(T)\) with
\(r_\mathrm{hi}(1+\delta)<1\), and low blocks have
polylogarithmic heights. The witness clock is
\((3/\ln(4/3))\ln v+O(\sqrt{\ln T\ln\ln T})\).
If the target first hit occurs later, the selected exact
central clock differs by at most this order, since
\(v\in[\eta_0T,T)\). Even fourfold ordinary growth per
step from the polylogarithmic witness height keeps the
remaining path at \(T^{o(1)}\). Thus every retained
actual first arrival has peak at most \(RT\), after
increasing the absolute \(R\) if needed. Its last odd
parent differs from \(p\) by membership in \(A\).

Fixed-target shallow arrivals contribute only a
polylogarithmic total and can be deleted by the same
argument when the full source-prefix guard is needed. The
clock is logarithmic, so a bounded odd depth has only
polylogarithmically many total-valuations words. One can
also delete \(O(\ln T)\) individually prescribed words per
band using the finite arrival multiplicity. Dictionary-generated
families can be deleted under the earlier paper's stated
piece budget and source-prefix count.
[Exact prefix and shallow split](../../post_v7_research_2026-11-22/TERNARY_DEPTH_AND_FIXED_TOTAL_EN.md)
· [Dictionary piece and mask bounds](../../post_v7_research_2026-11-22/PARITY_PREFIX_MASS_EN.md)

## Simultaneous selection

Within any retained exact clock \(t\), two distinct starts
cannot stand on each other's pre-target path. Reaching
another start consumes positive ordinary time and would
give different first-hit clocks. If the relation occurred
only after \(y\), it would give a positive return of the
nonperiodic \(y\). Thus no rank-selection loss is needed.

Take the intersection of the finitely many good clock
sets, translating each by its prescribed fixed shift if
desired. Each excludes only \(o(\sqrt{\ln T})\) clocks
and the common central window has order
\(\sqrt{\ln T}\) possibilities. The partner catalogues
belong to successive disjoint differences of predecessor
sets, so they have no shared sources. Taking the largest
dyadic \(T\le X/R\) gives \(T>X/(2R)\) and the
claimed absolute source-comparability constant.

At a target \(y\) the raw gain has order
\(y\Delta/\sqrt{\ln X}\). The lower bound uses the
first-arrival correction and \(v\le X\). The same good
clock set controls the unsubselected count from above by
its local profile plus the pointwise error bound there.
Each raw gain is at most \(y/(\eta X)\), because the
forward affine offset is nonnegative. The simultaneous
relative gain has order
\(b[d(P(n_J))-d(P(b))]/\sqrt{\ln X}\) by the observed
affine correction bounds.
It gives a common clock and a common height scale. It
provides no uniform onset as the segment varies, and the
quoted local theorem gives no finite rate for its endpoint
clock profile.
[Published first-arrival correction](https://doi.org/10.5281/zenodo.24284425)

## Primary version and proof scope

The local law is already in Leen's 9 October v1 and remains
in the 25 October v2. The latter's documented changes
identify the logarithm base in entropy and credit Rozier
for the model's exact extremal constant. The relevant
Theorem B(a) uses the timed passage and fibre estimates
of Leen's Gaussian manuscript and the written orbit-set
sparsity input from the histogram companion. The present
deduction uses that local theorem, the written stable-label
translation bound, and Shaik's path estimates in their
stated scopes. No external Lean development or analytic
proof has been replayed in full.
[Structure v1](https://doi.org/10.5281/zenodo.23268765)
· [Structure v2](https://doi.org/10.5281/zenodo.23652463)
· [Histogram companion](https://doi.org/10.5281/zenodo.23252397)

A second session reader independently checked the pinned
local-law extension, terminal cell densities, absolute
profile bounds, aggregate exceptional-clock arguments,
stable raw label, and exact-clock antichain implication.
