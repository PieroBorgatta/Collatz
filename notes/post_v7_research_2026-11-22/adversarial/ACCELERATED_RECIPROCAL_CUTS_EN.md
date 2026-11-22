# Reciprocal cuts and flow capacity in the accelerated unit tree

22 November 2026. This paper deduction transfers the shortcut cut of
Freelan Lab's *Reciprocal cuts of the Collatz inverse graph and a
uniform hitting deadline*, paper 195/v1, to the odd unit inverse
tree. The manuscript was published at 02:26:31 UTC on 22 November
2026. Its Section 2 explicitly leaves the relation with accelerated
flow capacities unaddressed.
[Paper 195/v1, Theorem A and Corollary B](https://rstation.ai/problems/collatz/papers/195/v1)

## Shortcut input and transfer

Let \(T(v)=v/2\) for even \(v\), \(T(v)=(3v+1)/2\) for odd \(v\),
and let \(S\) denote the map from one odd state to the next. Fix a
nonperiodic positive odd unit \(w\). The shortcut inverse tree at
\(w\) contains all positive integers reaching \(w\). The accelerated
tree contains all positive odd units reaching \(w\) by \(S\).

Paper 195/v1 gives absolute \(K_0,Y_0\) and a common finite set
\(C_Y\subset[Y^{0.9},2Y)\) of reciprocal cost at most
\(K_0/\log Y\), for \(Y\ge Y_0\), which meets every shortcut inverse
ray rooted below \(Y^{0.9}\). Its Theorem A proof gives a stronger
finite statement. Every finite inverse segment from such a root
that reaches height \(Y\) meets \(C_Y\) at or before its first crossing.
Indeed, if the first crossing is \(v_K\), then
\(Y\le v_K<2Y\), and the preceding
\(t=\lfloor\log_2 Y/10\rfloor\) states all exist and lie in
\([Y2^{-t},2Y)\). The author's last-success marking puts at least
one of those states, including \(v_K\), in \(C_Y\).
For the fixed root \(w<Y^{0.9}\), let \(B_Y\) consist of the first
vertices of \(C_Y\) on the paths that meet it. It is an antichain.
The shortcut tree has finite branching, so the part avoiding \(B_Y\)
is finite. The explicit first-crossing property also shows directly
that this part contains only vertices below \(Y\).

Retain each odd unit \(v\in B_Y\). For each even \(v\in B_Y\) include
all positive odd units of the form
\[
 u_a=(2^a v-1)/3,\qquad a\ge1,
\]
where the quotient is integral. Drop odd nonunits from \(B_Y\).
Denote the resulting accelerated cut by \(A_Y\). If \(v\) is even
and divisible by three, there are no such units. For the other
even \(v\), the admissible \(a\) lie in one parity class by reduction
modulo three. An integral \(u_a\) has shortcut path
\(u_a,2^{a-1}v,\ldots,v\). In particular \(u_a\) is exactly the first
odd vertex on this segment when following the inverse tree outward
from \(v\). If \(v\) has odd part \(v/2^k\), then the full accelerated
exponent from \(u_a\) to that odd part is \(a+k\). Positivity, oddness,
and the exact endpoint bit follow from \(3u_a+1=2^a v\) and oddness of
\(v/2^k\).

An accelerated inverse ray expands to a shortcut inverse ray by
inserting the intervening even states. These states are distinct
because the odd parts of even vertices in different odd-to-odd
gaps are different. They are all units modulo three. The first
shortcut cut vertex on the expanded ray either is odd and retained
or is even with the next odd vertex equal to one of the included
\(u_a\). Hence \(A_Y\) cuts every accelerated ray. It is an antichain.
Two comparable replacements of distinct shortcut cut vertices would
put both shortcut vertices on one path. Two replacements of the
same even shortcut vertex are incomparable because neither path
from that vertex encounters an odd state before its own endpoint.

This cut is countable. In the unrestricted odd unit tree there is
no finite cut omitting \(w\). Each unit has infinitely many unit
children by the exact modular inverse formula, and every such child
extends to an infinite ray by repeatedly choosing a growing unit
child. A finite cut omitting \(w\) meets only finitely many child
branches. If one instead retains only the accelerated edges of
valuation at most \(M\), intersect \(A_Y\) with the reachable
vertices of that capped tree. This leaves a finite cut, since an
even replacement requires \(a+k\le M\). Its heights are at most
\(2^{M+1}Y\). Every finite capped accelerated segment ending at its
first crossing of an odd height \(R\ge2^{M+1}Y\) crosses this cut
before its terminal vertex. To see this, expand the segment and
use the first-shortcut-crossing property of \(C_Y\). Any even
shortcut cut on the expanded segment has its next odd vertex
already in the segment, and the cap keeps this vertex at or below
\(R\). The first-crossing property matters because inverse heights
can decrease.

## Reciprocal and power costs

For every admissible even-to-odd replacement,
\[
 u_a\ge 2^a v/4\ge v/2
\]
because \(v\ge2\) and \(2^a v\ge4\).
For \(1/2\le \sigma\le1\), its entire replacement group has cost at
most
\[
 \sum_a u_a^{-\sigma}
 \le \frac{2^\sigma}{1-2^{-2\sigma}}\ v^{-\sigma}
 \le 4v^{-\sigma}.
\]
The first bound sums the worst exponent parity class, namely odd
\(a\). At \(\sigma=1\) the displayed coefficient is \(8/3\).
Hence
\[
 \sum_{u\in A_Y}u^{-\sigma}
 \le \frac{4K_0(2Y)^{1-\sigma}}{\log Y}, \qquad
 \sum_{u\in A_Y}\frac1u\le \frac{8K_0}{3\log Y}.
\]
Every \(u\in A_Y\) is at least \(Y^{0.9}/2\). The power bound also
holds for the capped cut. Here and below logarithms without a base
are natural.

For the logarithmic capacity, the looser \(u_a\ge2^a v/6\) and
\(u_a<2^a v\) give
\[
 \sum_a \frac{\log u_a}{u_a}
 \le \frac6v(\log v+2\log 2).
\]
This also dominates the contribution of a retained odd vertex.
Consequently the entire logarithmic cost of \(A_Y\) is bounded by
\(6K_0(\log(2Y)+2\log2)/\log Y\).

## Conservation and near-critical prefactors

If \(f\) is a finite-valued nonnegative conserved flow on the
accelerated unit tree, extend it to the shortcut tree as follows.
At an odd unit use \(f\), and at an odd nonunit use zero.
At an even \(v\) use \(\sum_a f(u_a)\) over the same first-odd-unit
replacements. This even sum is bounded by the flow of its odd part
when that odd part is a unit, because those \(u_a\) are among its
accelerated children. For nonunit \(v\) the sum is empty. The shortcut
double child \(2v\) represents the terms with \(a\ge2\), and the
immediate odd child \((2v-1)/3\) represents \(a=1\).
The shortcut conservation law now follows by splitting the same
sum. At an odd unit \(v\), this splitting is precisely its
accelerated conservation equation. The finite shortcut cut
telescoping therefore gives \(f(w)=\sum_{u\in A_Y}f(u)\)
without exchanging limits in an infinite signed sum.
For finite capped flows stopped at a first crossing of
\(R\ge2^{M+1}Y\), the finite cut identity follows directly by
summing masses of the terminal paths through the capped cut.

It follows that no positive conserved flow at the root can satisfy
\(f(u)=o(\log u/u)\) as \(u\to\infty\) among its unit ancestors.
Indeed the cut is supported beyond \(Y^{0.9}/2\) and its logarithmic
cost is bounded. This includes the case of a nonnegative harmonic
inverse weight \(g\) on the unit tree with \(g(w)>0\).
Write \(\Omega_w(u)\) for the product of the forward homogeneous
gains on the unique path from \(u\) to \(w\). The normalized flow
\(f(u)=\Omega_w(u)g(u)/g(w)\) is conserved by harmonicity and
satisfies \(f(u)\le (w/g(w))g(u)/u\), by positivity of the
affine correction. Thus \(g(u)=o(\log u)\) on that ancestor
basin is impossible under harmonicity.

If instead \(f(w)=1\) and \(f(u)\le C_\sigma u^{-\sigma}\), then
\[
 C_\sigma\ge \frac{\log Y}{4K_0(2Y)^{1-\sigma}}
\]
for each admissible \(Y\). This also applies to a finite capped flow
as above if its height \(R\) obeys the cap condition.
For \(\sigma<1\) tending to one, take
\(Y=\lceil\exp(1/(1-\sigma))\rceil\), which eventually exceeds the
fixed-root threshold. Since \(1-\sigma\le1/2\),
\((2Y)^{1-\sigma}\le 2e\), so
\[
 C_\sigma\ge \frac{1}{8eK_0(1-\sigma)}.
\]
In particular a fixed-root family of normalized capped flows at
exponent \(\sigma=1-L2^{-M}\) requires a prefactor at least of
order \(2^M\), for fixed \(L>0\) and stopping heights large enough.
The transition probabilities in Weaver's paper 37/v4, Section 5,
have an upper prefactor
\(w^\sigma h_{\max}/h_{\min}\) of order at most
\(\exp(O(2^M))\) for fixed \(w\). The lower prefactor constraint is
compatible with that bound. This argument controls a conserved
flow over the tree. It does not bound just the distribution of
terminal leaves when no capacity condition is imposed at
interior vertices.
[Paper 37/v4, equations (32)–(34)](https://rstation.ai/problems/collatz/papers/37/v4)

### A limitation of optimizing the capacity exponent

Fix the odd root and suppose a conserved unit flow satisfies
\(f(v)\le C_\sigma v^{-\sigma}\) with \(1/2\le\sigma<1\).
If a finite cut of mass one
lies in \((X,cX]\) for a fixed \(c>1\), summing this capacity
gives at least \(X^\sigma/C_\sigma\) leaves. The reciprocal
lower bound obtained from this leaf count is
\(X^{\sigma-1}/(cC_\sigma)\).

Even if the exponent is chosen for each \(X\), this numerical
guarantee is \(O(1/\ln X)\). Near one the cut obstruction gives
\(C_\sigma\gg(1-\sigma)^{-1}\). Writing \(a=1-\sigma\) leaves
the expression \(a\exp(-a\ln X)\), maximized at
\(a=1/\ln X\). Away from one the root mass gives \(C_\sigma\ge1\)
and the bound decays as a fixed negative power of \(X\).
This limitation concerns the gain estimate obtained solely by
counting leaves from a conserved power capacity. The actual
reciprocal mass on a selected cut remains a separate quantity.
[A concrete first-exit flow](../KRASIKOV_EXIT_CUT_EN.md)

## Verification scope

The exact affine transfer, branching, cut, and power cost
comparisons above are paper deductions from paper 195/v1.
Sections 3–5 of the source were read. The fair-bit successive
attempts, endpoint congruence, last-success shift, CRT product of
the future failure conditions and ternary cost, and reciprocal
rounding error were checked. The uniform hitting-deadline
corollary in Section 6 is not needed. No source-density
assumptions enter this cut transfer, and no external
formalization or independent numerical check of the astronomical
cutoff was run. The primary manuscript's public Markdown
download has SHA-256
6e4744bfb437e8b07797c48b87da4d7baa9ea7c7bfeb9601630977bb9cb7645a.
The particular accelerated application and quantitative prefactor
bound were absent from the inspected sources. They use an
existing shortcut cut theorem, and carry no claim of mathematical
priority.
