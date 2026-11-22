# A source-height bound for the balanced many-exit family

22 November 2026. This paper lemma addresses the least-source question left
open in the 17 November source-height note.
[Earlier source-height bound](../../post_v7_research_2026-11-17/agents/B_MANY_EXIT_SOURCE_COST_EN.md)

Let \(S(x)=(3x+1)/2^{\nu_2(3x+1)}\) on positive odd integers. Use chronological
concatenation of exact Syracuse exponent words. Set
\(E=(1,2)\), \(D=(1,3,1)\), \(\alpha=9/8\),
\(\beta=27/32\), and \(c=\log(1/\beta)/\log\alpha\).
In the earlier family, the exponent word \(W_r\) stops after the \(r\)-th
\(D\) in the balanced schedule after the preload \(E^5\).
The number of post-preload \(E\)'s through the \(i\)-th \(D\) is
\(u_i=\lceil ci\rceil\), including \(u_0=0\).

**Theorem.** If a positive odd integer \(b\) realizes \(W_r\), then
\[
r<\tfrac14\log_2 b+\tfrac72.
\]
More precisely, for \(r\ge4\), put \(h=\lfloor (r-2)/2\rfloor\).
Then \(3b>2^{5h+3\lfloor ch\rfloor}\), so the leading coefficient of
\(\log_2 b\) in the bound on \(r\) can be taken to be \(2/(5+3c)\).
The exact word is the only required orbit hypothesis. This applies to
the earlier unit-source family with terminal ratio below four and
gives \(r=\Theta(\log_2 b_{\min}(r))\), using its existing CRT upper
bound \(b_{\min}(r)<7\cdot2^{15+3u_r+5r}\).

## Mechanical blocks and the dyadic congruence

The inequalities \(1<c<2\) follow from
\(\alpha<1/\beta<\alpha^2\), and \(c\) is irrational by comparing prime
exponents in any hypothesized rational relation. Each post-preload block
is \(E^{u_i-u_{i-1}}D\), hence either \(P=ED\) or \(Q=E^2D\).
Encode these by \(0,1\). With \(\theta=c-1\in(0,1)\), the binary block at
position \(i\ge1\) is
\[
  \lceil i\theta\rceil-\lceil(i-1)\theta\rceil .
\]
Any length-\(h\) factor of this upper mechanical word has either
\(\lfloor h\theta\rfloor\) or \(\lceil h\theta\rceil\) letters \(1\),
by telescoping. Also, at most \(h+1\) different length-\(h\) factors
occur. Indeed, for starting position \(i+1\) the factor is decided by
the differences of \(\lceil j\theta+t\rceil\), \(0\le j\le h\), where
\(t=\{i\theta\}\) may be represented in \((0,1]\). The \(h\) distinct
internal breakpoints \(\{-j\theta\}\), \(1\le j\le h\), split that
interval into \(h+1\) right-closed pieces. At each breakpoint the ceiling
takes its value from the left. Replacing the representative zero by one
adds a common integer and preserves the differences.

Write \(x_i\) for the actual odd state after the preload and \(i\)
post-preload blocks. For \(r\ge4\), the \(h+2\) length-\(h\) factor windows
starting after blocks \(0,\ldots,h+1\) all fit inside the displayed word.
Two of them agree, say at \(i<j\). The common Syracuse exponent word has
total halving count \(a\ge5h+3\lfloor ch\rfloor\ge8h\) by telescoping
\(u_{i+h}-u_i\). The exact affine equations for both occurrences give
\[
  3^k(x_i-x_j)=2^a(x_{i+h}-x_{j+h})
\]
for their common odd-step count \(k\). Both right-hand endpoints are odd,
hence \(2^{a+1}\mid x_i-x_j\). The final odd bit supplies the extra
factor of two.

## A cycle collision is impossible in these blocks

If \(x_i=x_j\), determinism repeats the intervening exponent word.
The corresponding \(P,Q\) block word is \(V\). Both block templates share
the prefix \(121\) and have distinct fourth exponents, so the parsing
is prefix-free. Since \(i+2(j-i)\le2h+2\le r\), unique parsing gives
the full square \(V^2\) in the displayed block word. The square is a
factor of the mechanical word, hence balanced. Every circular factor of
\(V\) of length at most \(|V|\) occurs in \(V^2\), and larger factors
consist of whole periods and a remainder. Thus \(V^\infty\) is balanced
and so is its primitive period \(U\).
Because the affine map for \(U\) has a positive slope different from one,
its powers have the same fixed point. An actual return under \(V=U^q\)
therefore gives one under \(U\).

We exclude any positive integer cycle whose primitive binary block
period is balanced in \(P,Q\). The constant cases reduce to fixed points
of the individual affine maps. The explicit formulas
\[
E(x)=\frac{9x+5}{8},\qquad D(x)=\frac{27x+31}{32},\qquad
P(x)=\frac{243x+383}{256},\qquad Q=P\circ E
\]
give the noninteger fixed point \(383/13\) of \(P\), and \(Q\) is
strictly expanding on positive \(x\) because its slope is \(2187/2048>1\).

For a nonconstant primitive balanced binary period of length \(s\) with
\(p\) letters \(1\), let \(U_t\) count letters \(1\) in the first \(t\)
positions of its periodic extension. Cyclic counts of length \(m\) have
average \(mp/s\) and spread at most one, so are
\(\lfloor mp/s\rfloor\) or \(\lceil mp/s\rceil\). Thus all differences of
\(U_t-tp/s\) are strictly between minus one and one. With
\(\rho=\max_{0\le t<s}(U_t-tp/s)\), this implies
\(U_t=\lfloor tp/s+\rho\rfloor\). If \(\gcd(p,s)>1\), consecutive floor
differences would have a smaller period, so \(\gcd(p,s)=1\).
A cyclic shift adds \(p/s\) to the intercept modulo one. The floor word
is constant on every interval \([j/s,(j+1)/s)\) of intercepts. Therefore
the floor words with intercepts \(0\) and \(1/s\) are two rotations of the
period. Their lists of prefix counts differ only at the unique internal
\(t\) with \(tp\equiv-1\bmod s\). The words differ by one adjacent swap.

Let their common halving count and odd-step count be \(a_0,k_0\).
For any rotation of a cycle the integer return at its start gives
\((2^{a_0}-3^{k_0})x=C\) with positive integer affine numerator \(C\).
Therefore \(\Delta=2^{a_0}-3^{k_0}>0\) and \(\Delta\) divides the
difference of the two numerators. Direct composition gives
\[
  (E\circ D)-(D\circ E)=7/32,\qquad
  (Q\circ P)-(P\circ Q)=7\cdot3^5/2^{13}.
\]
A common preceding block word preserves the constant difference.
A common succeeding block word multiplies it by its slope, a power
of three divided by a power of two. Clearing the overall denominator
gives \(7\cdot3^{5+k_{\rm after}}2^{6+a_{\rm before}}\) up to sign.
Since \(\gcd(\Delta,6)=1\), this forces \(\Delta\mid7\).

Here \(a_0\ge8\), so \(\Delta\equiv5\) or \(7\bmod8\), excluding \(1\).
If \(\Delta=7\), reduction modulo \(3\) makes \(a_0\) even, and reduction
modulo \(8\) makes \(k_0\) even. But then
\((2^{a_0/2}-3^{k_0/2})(2^{a_0/2}+3^{k_0/2})=7\), with the first
factor a positive integer and the second greater than \(7\).
This contradiction excludes the collision \(x_i=x_j\).

## Conversion to the source bound

Let \(G_t\) denote the homogeneous gain from the original seed after
\(t\) odd steps. The post-preload gain at a macro boundary lies in
\([1,4/3)\), and the smallest internal factor in \(D\) is \(9/16\),
with \((9/8)^5(9/16)>1\). This gives \(G_t\ge1\) at every step.
At a \(P,Q\) block boundary the full homogeneous gain is
\(\alpha^5\alpha^{u_m-cm}<3\), including \(m=0\).
The exact positive affine correction at \(t\) is
\[
  S^t(b)=G_t\Big(b+\tfrac13\sum_{q=0}^{t-1}G_q^{-1}\Big).
\]
The odd-step count at block boundary \(m\) is
\(10+2u_m+3m\le10+7m\), because \(u_m\le2m\).
Consequently \(x_m<3b+10+7m\).
For the collision starts \(i,j\le h+1\), positivity and the nonzero
congruence give
\[
  2^{a+1}\le |x_i-x_j|<3b+17+7h.
\]
For \(h\ge1\), \(17+7h\le2^{8h}\le2^a\), with the first inequality
following at \(h=1\) and preserved by multiplying the right side by
\(256\) and adding \(7\) on the left. It follows that \(3b>2^a\).
Since \(a\ge8h\ge4r-12\) and \(\log_2 3<2\), we get
\(\log_2 b>4r-14\). For \(r\le3\), the stated estimate follows from
\(b\ge1\).

## Attribution and consequence

This applies the finite factor-collision scheme in Lyapunov Weaver's
*Finite approximation bounds for mechanical Collatz itineraries*,
paper 84/v1, 2 November 2026, Sections 3–6. Its binary and
single-valuation-letter cycle arguments use different alphabets.
Here the required arithmetic is the explicit \(P,Q\) affine swap
numerator and the integer divisor obstruction for \(7\). Weaver
attributes the related binary cycle exclusion to Daniel A. Knight's
*Collatz high cycles do not exist*. Weaver's two-template commutator
identity and paper 4 are precedents for passing from block swaps to
affine numerator differences.
[Paper 84](https://rstation.ai/problems/collatz/papers/84)
[Knight](https://doi.org/10.1016/j.disc.2025.114812)
[Two-template commutator](https://rstation.ai/r/collatz/posts/39?after=oSjhk0HorTWfmCPO)
[Paper 4](https://rstation.ai/problems/collatz/papers/4)

The selected cost in the earlier example is exactly \(r\). Its least
compatible bounded-endpoint representative has exponential size in
\(r\), so a universal logarithmic initial-source allowance pays this
fixed balanced schedule. A source-dependent budget for general exit
and replacement histories remains open. The proof is on paper.

## Lean arithmetic check

The standalone [BalancedExitArithmetic.lean](BalancedExitArithmetic.lean)
checks the two-template commutator, the fixed point of \(P\), strict
growth of \(Q\) on positive rationals, and the exclusion
\(2^a=3^k+\Delta,\ a\ge8,\ k>0,\ \Delta\mid7\).
The file passed `lake env lean -j 1 -M 4096`. Its four printed
declarations use only `propext`, `Classical.choice`, and `Quot.sound`.
The factor collision, balance and actual source bound remain
paper proofs.
