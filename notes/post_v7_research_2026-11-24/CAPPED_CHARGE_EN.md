# Closed capped inverse trees give two-sided charge certificates

24 November 2026. A physical peak cap makes backwards
enumeration of the limiting antichain charge finite almost
surely. Its incomplete trees give both a nonincreasing
upper coefficient and a nondecreasing lower coefficient.
The lower certificate uses only those trees whose branches
have all ended. This enables an adaptive exact residue
calculation without running the whole ternary quotient.

Weaver's capped sink-tree law already supplies the same
kind of legal-word depth tail, coupling of ternary
residues with scaled position, and independent
attachment-peak transfer. Applied here to marked band
vertices, the target functional is the positive
increment in a weighted optimum, with an explicit
primal/dual interpretation.
[Weaver, Paper 215 v1, Theorems 1 and 9](https://rstation.ai/problems/collatz/papers/215/v1) ·
[Backward charges](BACKWARD_CHARGE_EN.md)

## Exact capped coefficient

Fix \(R>1\) and \(b\ge R\), and impose the ordinary
physical peak cap \(3bX\) on the sources in \([X,RX)\).
Through a first odd target visit this cap is equivalent,
up to the final target height, to
\(3u+1\le3bX\) at every odd departure \(u\).
On a fixed finite near path its homogeneous limit is
\(u/X<b\). The end-boundary convention affects zero
real measure.

At a root of scaled height \(z\in[1,R)\), consider the
odd inverse tree on the independent Haar ternary root
\(r\in\mathbb Z_3\), with \(3\nmid r\).
A backwards step of positive valuation \(e\) is legal
when \(2^e r-1\) is divisible by three. Its ternary
state becomes \((2^e r-1)/3\), and its real height is
multiplied by \(2^e/3\). Keep unit states and stop a branch
as soon as its real height reaches \(b\). A nonunit
state has no further odd preimages. Discarding it is
consistent with the unit source restriction.

For this capped tree let \(C_j(z,r)\in[0,1]\) be the
root charge from the finite proper-subtree optimum at
odd depths at most \(j\). Use unit root weight and
the exact homogeneous weight \(3^n2^{-D}\) for a
candidate at odd depth \(n\) and exponent total \(D\).
Only ancestors with scaled height in \([1,R)\)
are eligible. Their ordering is the inverse prefix
order in the retained tree. Define
\[
 C_j^{\mathrm{closed}}(z,r)
 =C_j(z,r)\,\mathbf1_{\{\text{no capped unit node at depth }j\}} .
\]
The first profile decreases and the closed profile
increases. When the frontier is empty they equal the
full capped charge. This is the elementary optimality
certificate before averaging.

For independent geometric valuations \(A_i\) of
parameter \(1/2\) let
\[
 F_n=3^n2^{-\sum_{i=1}^n A_i},\qquad
 q_b(z)=\Pr\{zF_n<b\text{ for all }n\ge1\}.
\]
This is the forward cap probability conditional on
the initial state being odd and in the band. For a
fixed backward depth and fixed forward cap test, all
choices are finite and measurable on scaled-height
cells and independent ternary and binary residues.
The weighted spatial transfer on the mark therefore
gives the factor \(q_b(z)\) in the corresponding
limit after sending the forward horizon to infinity.
The discarded forward excursions after the horizon
have negligible limiting mass by the actual late-height
estimate. Before reaching the root, any candidate
inherits its mark and cap suffix. The initial fragment
has its own odd height tests governed by the backwards
tree. Thus the capped analogue of the backward
charge upper/lower is
\[
 \begin{split}
 L_j(R;b)&=\frac12\int_1^R q_b(z)\,
     \mathbb E_r[\mathbf1_{3\nmid r} C_j^{\mathrm{closed}}(z,r)]
       \frac{dz}{z},\\
 U_j(R;b)&=\frac12\int_1^R q_b(z)\,
     \mathbb E_r[\mathbf1_{3\nmid r} C_j(z,r)]
       \frac{dz}{z}.
 \end{split}
\]
They bound the limiting coefficient of the actual
optimum with cap \(3bX\). The factor \(1/2\) selects odd
starts, while the ternary unit constraint is explicit
in each expectation.
[Weighted parity transfer and actual late heights](../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md)

At any fixed odd depth \(n\), a possible capped word
has \(F_n>z/b\ge1/b\). Its ternary legality costs at most
\(3^{-n}\), which equals \(2^{-D}/F_n\).
Let \(\rho_{\mathrm g}=\sqrt3/(2\sqrt2-1)<19/20\).
The expected number of capped nodes in that generation
is at most
\[
 \mathbb E[F_n^{-1}\mathbf1_{F_n>1/b}]
 \le b^{3/2}\mathbb E F_n^{1/2}
 =b^{3/2}\rho_{\mathrm g}^{n}.
\]
This bound ignores cap restrictions along the prefix,
so it is valid for the killed tree. Its probability
of having any active frontier at depth \(n\) is at
most the same value. It tends to zero, and
\[
 0\le U_j-L_j\le
    \tfrac12\ln(R)\,b^{3/2}\rho_{\mathrm g}^{j}.
\]
Hence the two bounds identify the common capped
coefficient \(K(R;b)\), without imposing a bound on
the original uncapped orbit.

## Comparing the ordinary physical cap to the full optimum

A lost source has an actual forward odd state at
scaled height at least \(b\), at some point before
its first \(y\). Weighted finite parity and the same
late-height control give the limiting mass of such
sources using \(1-q_b(z)\). Since \(\mathbb E[3/2^{A_i}]=1\),
Doob's maximum bound gives \(1-q_b(z)\le z/b\) for
\(z<b\). Deleting violating sources from an optimal
uncapped antichain preserves an antichain. Therefore
\[
 0\le K(R)-K(R;b)
 \le \tfrac13\int_1^R (1-q_b(z))\frac{dz}{z}
 \le \frac{R-1}{3b}.
\]
This gives another computable route to the unrestricted
coefficient. Its practical precision depends on the
size of the capped reverse calculation. The cap
can also be kept fixed to estimate its effect directly.

## Exact adaptive integration

For \(q_b\) in a finite certificate, let \(q_{b,h}(z)\)
be the probability through the first \(h\) odd
departures. The finite workload law computes it exactly
from the distribution of \(\max(0,\ln F_1,\ldots,\ln
F_h)\). Conditional on the current \(F_h\), Doob bounds
a subsequent excursion by \(\min(1,zF_h/b)\).
Its expectation is at most \(\rho_{\mathrm g}^h\)
when \(z<b\). Thus one can use
\(\max(0,q_{b,h}-(19/20)^h)\) and \(q_{b,h}\) in the
lower and upper integrals, respectively.

For the backwards profile at fixed depth \(j\), real
height comparisons change only at \(a3^n/2^D\),
\(a\in\{1,R,b\}\), \(0\le n\le j\), in the integration
interval. At any exact rational representative of a
cell, inspect a ternary ball. If all needed children
are determined by the digits in the ball, compute the
finite subtree recursion there. If some are unknown,
split the ball into its three refinements. A known
proper-subtree antichain of weight at least one already
proves the charge is zero throughout the ball, so no
refinement is needed. A tree that has exhausted its
capped branches gives the exact charge for the lower
bound too. At the depth cutoff a nonempty frontier
contributes only to the upper bound.

With rational \(R,b\), backward and finite forward
profiles are rational and piecewise constant. The
resulting integrals are rational linear combinations
of logarithms of positive rational ratios. Enclose
each logarithm with rational bounds from the atanh
series. Such integrals give certified numerical
brackets for \(K(R;b)\) under the named transfer
inputs, together with direct finite checks on the
integer inverse arithmetic.
