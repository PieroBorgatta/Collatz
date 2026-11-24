# Arithmetic families of rich first meetings

## Two branches at every sufficiently large scale

Use the shortcut map \(T\) and the inverse odd map \(O(z)=(2z-1)/3\).
At an integer \(z\equiv2\bmod3\), \(O(z)\) is an odd integer and
\(T(O(z))=z\). The exact shift identity is
\[
O^j(z)+1=(2/3)^j(z+1).
\]
Fix \(X/5<m\le X/4\), \(m\equiv-1\bmod 256\) and
\(4m+1\equiv0\bmod{3^{r+2}}\), where
\(r=\lceil(\log_2 X)/4\rceil+3\). Put \(U=4m\) and \(V=(4m-2)/3\).
Both are even, with \(U+1=3(V+1)\). Each has at least \(r\)
consecutive inverse odd steps. For either \(z=U,V\), take the first
dyadic multiple \(2^{a_z}O^r(z)>X/2\), allowing \(a_z=0\).
It is at most \(X\), and its path to \(z\) lies under the cap.

The paths have terminal portions \(U\to2m\to m\) and
\(V\to(2m-1)/3\to m\). Their distinct incoming edges at \(m\)
certify the first meeting. If either path met the other earlier,
determinism and the later exit would give the same incoming edge
on both paths. A repeated vertex before the first exit would
prevent that exit.

An inverse odd step from target \(v\) represents a counted
departure exactly when \(2v\le X\). The targets \(U,O(U)\) exceed
\(X/2\) for sufficiently large \(X\), whereas \(O^2(U)<X/2\).
The \(V\) branch has \(V\le X/3\) and also counts its final odd
departure into \(m\). Thus the distances and low-odd counts are
\[
(d_1,d_2)=(a_U+r+2,a_V+r+2),\qquad (k_1,k_2)=(r-2,r+1).
\]
The clocks are \(O(\log X)\) since \(a_z\le \lceil\log_2 X\rceil\).
Both individual thresholds and the combined threshold hold
for this choice of \(r\).

The dyadic condition gives \(T^j(m)=(3/2)^j(m+1)-1\) for
\(0\le j\le8\). In particular \(T^3(m)\le X<T^4(m)\) and
\(T^8(m)>4X\) for all sufficiently large \(X\). The common first exit
is \(w=T^3(m)\). The two congruences specify one class modulo
\(256\cdot3^{r+2}\). For every fixed \(\eta<1/4\), the subinterval
with \(m\ge\eta X\) contains
\[
\Theta_\eta\!\left(X^{1-(\log_2 3)/4}\right)
\]
such integers. The exits are distinct because \(T^3(m)\) is
strictly increasing on this class. This lower bound on support
counts meetings across many exits.

## Polynomial mass at a single meeting

Write \(\sigma=\log_2 3\) and \(a=\log_2(3/2)=\sigma-1\).
The same high-band proof works with \(r\) maximal subject to
\(2^{17}3^r\le X\). The CRT period is then at most
\(2304X/2^{17}<X/20\), so the band contains a root at every
sufficiently large scale. Now \(r=h/\sigma+O(1)\).
Increasing the fixed factor \(2^{17}\) accommodates any fixed
\(\eta<1/4\) in the same band.

The two roots \(z_U=O^r(U)\), \(z_V=O^r(V)\) are both
\(2\bmod3\) and both of order \(X^{1/\sigma}\). Indeed
\(3^{r+2}\mid U+1\) and \(3^{r+1}\mid V+1\), and the shift
identity gives \(z_U+1,z_V+1\asymp X(2/3)^r\).

Apply the certified short-clock Krasikov cut below each \(z\),
with inverse cutoff \(X/2\). The construction uses a uniform
constant \(B\) in the capacity \(B\rho^{-n}(z/v)^\gamma\)
at an endpoint after \(n\) arms. Any stopped leaf has height
in \((X/2,X]\). Every such path continues through \(z\) and
\(m\), then exits \(X\), so the truncated inverse tree is acyclic
and actual vertices have unique positions. This supplies the
finiteness and uniqueness used in the flow proof even if a root
were periodic on an orbit leaving the cap. The mass remaining
after \(n\) full arms is bounded by
\[
\frac{B}{1-\gamma}\rho^{-n}z^\gamma(X/2)^{1-\gamma}
\le \frac{B}{1-\gamma}\rho^{-n}X .
\]
Taking \(n=O(\log X)\) uniformly leaves at least half the mass in
the short-clock cut. The cut has at least a constant times
\((X/z)^\gamma\) leaves. [Short-clock flow and its certificate](../post_v7_research_2026-11-22/KRASIKOV_EXIT_CUT_EN.md)

Every grafted leaf retains its original rich suffix into \(m\).
The two seed sets remain disjoint and every cross pair meets
first at \(m\). Both clocks stay \(O(\log X)\). Counting pairs
in both orders proves the unconditional all-scale lower bound
\[
R_4(X) \ge c_\gamma X^{2\gamma(1-1/\sigma)} .
\]
The exponent is approximately \(0.620038\) for \(\gamma=21/25\)
and \(0.643659\) for the exact finite row certificate at
\(\gamma=109/125\). The first level-18 replay gives a graft
exponent \(0.6665568385\ldots\) after absorbing its clock
slack into the leaf capacity. The sharper level-18 rows at
\(\gamma=1129/1250\) already give
\(2\gamma(1-\log_3 2)>2/3\), by \(3^{2137}>2^{3387}\).
Thus the moving-meeting constructions give
\(\Omega(X^{2/3})\) pairs. This is a polynomial obstruction to a
uniform subpolynomial bound on the multiplicity of one meeting.
The proof uses the cut construction and the finite row evidence.
It gives no upper bound on exceptional exits. [Earlier exact row evidence](../post_v7_research_2026-11-22/literature/EXACT_KL_CERTIFICATES_EN.md) · [Level-18 rows](KL_LEVEL18_EN.md)

## A gated merger above the all-odd power benchmark

Write \(\sigma=\log_2 3\) and \(a=\log_2(3/2)\). For every
large real \(Y\), there are two incomparable starts in
\([Y/2,Y)\) with a first meeting \(m\gg Y^\sigma\).
Fix \(q=7\) and use \(r\equiv80\pmod{256}\). Set
\(m=(9q\,3^{r+1}-1)/4\). Then \(m\equiv-1\pmod{256}\),
since \(63\cdot3^{80}\equiv-1\pmod{1024}\) and
\(3^{256}\equiv1\pmod{1024}\). The usual inverse
stems from \(U=4m\) and \(V=(4m-2)/3\) give endpoints
\(z_U=O^r(U)\), \(z_V=O^r(V)\), with
\(z_U+1=27q2^r\) and \(z_V+1=9q2^r\). Choose the largest
such \(r\) with \(27q2^r\le Y/2\), so \(m\asymp Y^\sigma\).
Pad both endpoints by the minimum number of doublings
into \([Y/2,Y)\). As \(4m\gg Y\), the highest vertex
on either prefix is \(H=4m\). The future satisfies
\(T^8(m)>16m=4H\), and both branch clocks are \(O(\log Y)\).

On a subsequence, a second inverse odd run gives a
logarithmic improvement. For each integer \(t\ge1\),
choose \(r\asymp3^t\) satisfying
\[
 r\equiv80\pmod{256},\qquad r+6\equiv0\pmod{3^{t-1}}.
\]
The moduli are coprime. Choose \(r\) in the second full
period of length \(256\cdot3^{t-1}\). On the two arms
take \(a_U=8O^3(z_U)\) and \(a_V=64z_V\). Their shifts are
\[
 a_U+1=7(2^{r+6}-1),\qquad a_V+1=9(a_U+1).
\]
The lifting-the-exponent identity gives \(v_3(2^{r+6}-1)=
1+v_3(r+6)\). Both shifts are therefore divisible by
\(3^t\), so the new starts
\(b_U=O^t(a_U)\), \(b_V=O^t(a_V)\) are integral.
With \(Y=b_V+1\), the two starts \(8b_U\) and \(b_V\)
lie in \([Y/2,Y)\) for large \(t\). The new portions
have height \(O(2^r)\), whereas \(4m\asymp3^r\).
Their first meeting stays at \(m\), via different
children. Its merger cap is \(H=4m\), its future strictly
passes \(4H\), and its two clocks are \(O(r+t)=O(\ln Y)\).
These labels can also be padded into \((H/2,H]\).
The original \(r\)-step stems supply more than the
required low-odd counts for the padded pair at cap \(H\).

Since \(Y\asymp2^r(2/3)^t\) and \(3^t\asymp\ln Y\), these
meetings have height
\[
 m\asymp Y^\sigma(\ln Y)^a.
\]
Consequently the largest merger with this gate and
\(m=H/4\) cannot have a uniform \(O(Y^\sigma)\) bound.
The leading power stays \(\sigma\). Within this
construction, \(t\le1+\log_3(r+6)\) by the same valuation
identity, which limits the gain to the stated logarithmic order.
It gives a programmed strict overshoot, with no claim
about eventual convergence for this subsequence.
[Gated coalescence-height target](EXIT_WEIGHT_EN.md#relation-to-the-maximum-excursion-exponent)

One extra ternary digit in the congruence for \(r+6\)
makes both \(b_U,b_V\) class two modulo 3, without
changing \(r\asymp3^t\). Apply the short-clock cuts to
these unpadded labels at cap \(X=H=4m\). Each label has
size \(\Theta(X^{1/\sigma}/(\ln X)^{1-1/\sigma})\).
The old portions of the two branches already supply
the required low counts. With the level-20 capacity,
the leaves give at least a constant times
\[
 X^{2\gamma_*(1-1/\sigma)}(\ln X)^{2\gamma_*(1-1/\sigma)}
\]
ordered pairs at this one high meeting along the subsequence.
The finite script replays the ungrafted second-run construction
for the first four depths.

A thinner subsequence admits a second logarithmic factor. Put
\(J_s=(4^{43\,3^{s-1}}-1)/3^s\), so \(J_s\equiv1\pmod3\) and
\(J_{s+1}\equiv J_s\pmod{3^s}\) by cubing. For integer \(u\ge1\),
choose \(t\asymp3^u\), \(t\ge u+8\), with \(t\equiv1\pmod{32}\)
and
\[
 7\,2^t J_{u+8}\equiv Q\pmod{3^{u+8}},\qquad Q=2443/2^{11}.
\]
The dyadic denominator is a unit in this congruence.
Since \(Q\equiv2\pmod3\) and 2 generates the ternary units,
the second condition prescribes an odd class modulo
\(2\cdot3^{u+7}\), compatible with the first. Set
\(r=86\cdot3^{t-1}-6\), which is 80 modulo 256. In the
preceding construction \(b_U+1=7\,2^tJ_t\equiv Q\pmod{3^{u+8}}\)
and \(b_V+1=9(b_U+1)\).

In shifted coordinates \(q=x+1\), an even shortcut maps
\(q\mapsto(q+1)/2\) and an odd one maps \(q\mapsto3q/2\).
The forward parity words `EEOEOOEOEEE` and `EEOOOOOOEOO`
have length 11, odd counts 4 and 8, and offsets \(Q\) and
\(9Q\), respectively. Invert the words at \(b_U,b_V\).
The congruence makes both shifted preimages integral and
divisible by \(3^u\). Integrality of each affine preimage
gives the corresponding parity class modulo \(2^{11}\), so
these are actual shortcut words. Their shifts have ratio
9 with the opposite orientation. Add \(u\) consecutive inverse
odd steps to both, then pad the smaller endpoint into the
shell of the larger one. All added heights are \(O(2^r)\),
and the original gate and separate incoming edges persist.
Now \(Y\asymp2^r(2/3)^{t+u}\), \(r\asymp3^t\) and
\(t\asymp3^u\), so
\[
 m\asymp Y^\sigma (\ln Y\,\ln\ln Y)^a.
\]
This uses the two rational word identities and congruences.
The finite trajectory replay above concerns the first
logarithmic extension.

Weaver's fixed-budget excursion estimate, which uses Evertse's
\(S\)-unit theorem, bounds an odd segment with at most a fixed
number of non-one valuations by \(O_{B,\epsilon}(Y^{\sigma+\epsilon})\)
when its source is at most \(Y\). The same conclusion for a
shortcut segment with at most \(B\) even departures follows by
removing the initial halving coast and bounding any terminal even
height by twice the preceding odd height. Thus a power above
\(\sigma\) along a family of two-arm mergers requires an unbounded
even budget on each arm. The logarithmic construction uses only
a bounded number of even departures before merging.
[Weaver, Discussion 23, equation (1)](https://rstation.ai/r/collatz/posts/23) · [Evertse, Theorem 2](https://www.numdam.org/item/CM_1984__53_2_225_0/)

## Meetings with \(m/X\) tending to zero

Take \(X^{4/5}<m\le2X^{4/5}\) at large \(X\). Replace the dyadic
condition with \(m\equiv-1\bmod 2^s\), where
\[
s=\left\lceil\log_{3/2}(5X^{1/5})\right\rceil.
\]
It gives \(s\) consecutive odd departures and \(T^s(m)>4X\).
Choose \(r\) maximal with \(2^s3^{r+2}\le X^{4/5}/2\).
CRT gives a meeting in the band at every sufficiently large
scale, with
\[
r=\left(\frac{4/5-(1/5)/a}{\sigma}\right)h+O(1)
  =0.289027\ldots h+O(1).
\]
Both \(U\) and \(V\) lie below \(X/2\) for large \(X\), so the
two branches have \(r\) and \(r+1\) counted low departures.
The clocks and first-meeting arguments are unchanged, using
the first exit along the \(s\) odd departures from \(m\).
The graft roots again have size \(\Theta(X^{1/\sigma})\)
because \(4/5-a(4/5-(1/5)/a)/\sigma=1/\sigma\).
The same polynomial lower bound can therefore come from
one meeting below every fixed positive fraction of \(X\).

## A meeting of order \(X^{\log_3 2}\)

The local short-clock cut at level 18 or higher can supply the odd counts even
when both forced inverse odd runs are deleted. Let \(s\) be
the least even nonnegative integer with \(3^s\ge2X\), and put
\(m=3\cdot2^s-1\). This gives
\[
m\equiv2\pmod9,\qquad m=\Theta(X^{\log_3 2}),\qquad
T^s(m)=3^{s+1}-1>4X .
\]
The first \(s\) departures are odd because \(2^s\mid m+1\).
The two branches enter the meeting from \(U=4m\) and
\(V=(4m-2)/3\), both of order \(X^{\log_3 2}\) and both in
class 2 modulo 3. Use the short-clock stopped cut at \(X/2\)
from each of these roots.

The low-count upper bound applies to any physical first
inverse crossing of \(X/2\), with a simple capped path
from the root. All its odd inverses are low relative
to \(X\), since their targets are at most \(X/2\).
Normalize a class-one root by its required initial even
inverse if the word contains an odd inverse. From a
normalized class-two state, a low odd inverse is preceded
by an even number of doublings. An odd inverse child in class 0 has only dyadic predecessors.
Thus the children before the last odd inverse are all units. A child in class 1
must first double to class 2 before another odd inverse is
possible. A class-2 child is already normalized. Thus all
but the last odd inverse follow the retained Krasikov arms.
A principal arm is two even inverses, with backward
homogeneous gain 4. A side arm has one odd inverse,
with backward homogeneous gain \(4/3\) for its class-2
rule modulo 9 and \(2/3\) for class 8.

Compress a sequence of principal arms immediately before each
side arm. For \(p=9/20\) and \(K=157/100\), the exact verifier
checks 81 positive weights \(c(y)\) on \(y\bmod3^5\). The sum
of \(G^{-p}c(v)\) over compressed children \(v\) of any such
\(y\) is at most \(Kc(y)\), where \(G\) is the backward
homogeneous gain of its compressed arm. To majorize the row,
take the largest weight at the three possible lifts of each
side image modulo \(3^4\). The first 32 principal-arm counts
are computed individually, and the remaining sum uses a
geometric upper bound. Allowing all principal counts in the
row can only increase it.

At the last odd inverse allow any child class and omit the
normalizing even step. Its row uses the unmarked geometric
factor \((3/2)^p/(1-4^{-p})\), a fixed multiple of the
weighted parent factor. The final leaf is the unique first
crossing by doubling this child. This also counts a path
that ends on the even step of a final side arm, or halfway
through a principal arm. An odd inverse decreases height
and cannot itself make the first crossing. With no odd
inverse there is at most one leaf.

For a path from a cut root \(z\) to its last odd child \(v\)
with \(k\) counted odd inverses, the product of the row gains
with any initial normalization satisfies \(v/z=G/P(v,z)\),
where \(1\le P(v,z)\le e^{27}\) by the finite reciprocal bound.
The row inequality telescopes, and \(v\le X\). With the bounded
initial and terminal factors included, the number of leaves
at this count is \(O((X/z)^p K^k)\). After summing over
\(k\le\lfloor h/4\rfloor\), the sparse-leaf count is
\(O((X/z)^p K^{h/4})\).

Put \(\alpha=1-\log_3 2\). The inequalities
\(3^{65}>2^{103}\) and \(K^{50}<2^{33}\) give
\[
(\gamma_*-p)\alpha > 0.453\cdot0.368 >
\tfrac14\log_2 K .
\]
Thus deleting those leaves costs \(o(X^{\gamma_*\alpha})\)
from either cut. The remaining leaves still produce
\(\Omega(X^{2\gamma_*\alpha})\) ordered rich pairs at the
single admissible meeting \(m\) at every large scale.
The extra upper-row evidence is a finite exact rational
check. [Graft count checker](verification/check_kl_graft_counts.py)

At fixed cut roots the same calculation permits
\(k_i>0.69h\) on both arms, since
\((157/100)^{345}<2^{226}\) gives
\(0.69\log_2 K<0.452<\gamma_*-p\). This also applies
to the fixed convergent meeting at 20 with its branches
towards 5.

## A tighter sparse-odd certificate

An independent check at level 11 gives an upper row at
\(p=1/2\), \(K=1411/1000\), using 59,049 positive weights.
The coast inequality is
\[
 c(z)\ \ge\ \tfrac12 c(4z)+\frac{w(z)}K
                   \max_{\text{three lifts}} c(\operatorname{side}(z)).
\]
Here \(w(z)=\sqrt{3/4}\) for \(z\equiv2\bmod9\)
and \(\sqrt{3/2}\) for \(z\equiv8\bmod9\).
The side term is zero for residue 5. The verifier rounds both
coefficients upward and checks every row over the integers.
Iterating along the principal coast and telescoping
\(c(z)-(1/2)^n c(4^n z)\) gives the compressed upper row
\(Kc(z)\) for all side arms with any preceding coast length.

Since \(K^{500}<2^{249}\), the sparse cut with threshold
\(\lfloor(82/100)\log_2(X/z)\rfloor\) loses at most
\(O((X/z)^{0.90836})\) leaves from a graft root \(z\).
This is a smaller power than the level-19 lower cut.
For any fixed root the remaining branches have more than
\(0.82h-O(1)\) low odd departures. The moving meeting
\(m=\Theta(X^{\log_3 2})\) still gives the same pair count
with both low counts exceeding \(\lfloor0.30h\rfloor\),
since \(0.82(1-\log_3 2)>0.30\).
The earlier 81-row certificate suffices for the original
filter. [Exact level-11 upper-row check](verification/check_tight_graft.py)

## A height and exit-count tradeoff

Write \(a=\log_2(3/2)\), \(\sigma=\log_2 3\), and
\(\lambda=1/\sigma\). Fix \(\lambda<\beta\le1\) and
\(0\le c\le(\beta-\lambda)/a\). Put meetings in an interval
\((C_1X^\beta,C_2X^\beta]\) with \(C_2/C_1<3/2\).
At \(\beta=1\), choose \(1/5\le C_1<C_2\le1/4\),
with \(C_1>\eta\) for a high-meeting cut. Prescribe
\[
 m\equiv-1\bmod 2^s,\qquad4m+1\equiv0\bmod3^{r+2},
 \qquad
 s=\frac{1-\beta}{a}h+O(1),\quad r=ch+O(1).
\]
Choose the additive constant in \(s\) so that
\(T^s(m)=(3/2)^s(m+1)-1>4X\). The spacing
\(2^s3^{r+2}\) has exponent \((1-\beta)/a+\sigma c\le\beta\).
For strict inequality there are
\(\Theta(X^{\beta-(1-\beta)/a-\sigma c})\) meetings.
For equality, \(c>0\), so reducing \(r\) by a sufficiently
large fixed integer makes the spacing less than half the
interval width and ensures a meeting at every large cap.
Equality of two first-exit roots would give a ratio
\((m+1)/(m'+1)\) equal to an integer power of \(3/2\).
The interval ratio forces that power to be zero and \(m=m'\).

The two old \(r\)-odd inverse stems from \(4m\) and
\((4m-2)/3\) lie in the cap. Their endpoints are class-two
units of order \(X^{\beta-ac}\), and each stem supplies at
least \(r-2\) low odd departures. Put \(g=1-\beta+ac\).
The short-clock cuts from those endpoints \(z\) give
\(\Omega(X^{\gamma_*g})\) leaves on either side. The 81
sparse rows discard \(o(X^{\gamma_*g})\) leaves with at
most \(\lfloor(69/100)\log_2(X/z)\rfloor\) odd departures,
because \(9/20+(69/100)\log_2(157/100)<\gamma_*\).
Thus each exit has \(\Omega(X^{2\gamma_*g})\) qualifying
ordered pairs with logarithmic clocks whenever
\(c+(69/100)g>1/4\).

For \(\beta=1\), take \(c=5/28\).
The inequalities \(\log_2(3/2)>29/50\) and
\((5/28)(1+(69/100)(29/50))>1/4\) give
\(\Theta_\eta(X^{1-(5/28)\log_2 3})\) distinct high
meetings and exits, each with polynomially many qualifying
pairs. The support exponent is about 0.717.
With the tighter upper row, replace \(69/100\) in the
richness condition by \(82/100\). The choice \(c=17/100\)
gives the support exponent \(1-(17/100)\log_2 3
=0.730556\ldots\). For any
\(\lambda<\beta\le1\), the endpoint \(c=(\beta-\lambda)/a\)
gives \(g=1-\lambda\) and meets the richness requirement.
The all-scale pair exponent \(2\gamma_*(1-\lambda)\)
can therefore occur at every fixed height scale \(X^\beta\)
in this range. The \(m=3\cdot2^s-1\) example covers
\(\beta=\lambda\).

## Optional increase from external near-linear cut weights

Paper 37 v4, §5, constructs strict positive weights for
odd unit inverse arms with a fixed valuation bound \(M\)
and capacity exponent \(\gamma\to1\) as \(M\to\infty\).
Expand the arms into shortcut doublings followed by an
odd inverse, adding masses along shared even prefixes.
At an intermediate vertex \(v\ge2\), each endpoint of an
arm passing through that vertex is at least \(v/2\).
Thus the subdivision adds at most a fixed factor to the
capacity. Stopping at the first shortcut crossing of
\(X/2\) gives leaves at most \(X\). The strict row slack
bounds the residual mass after \(O(\log X)\) arms, as
in the moving cut above. If an anchor is even, first
use a bounded dyadic coast and a unit odd inverse to
replace it by an odd unit ancestor of comparable height.

The same sparse-leaf deletion applies to these expanded
cuts. At \(m=\Theta(X^{\log_3 2})\) it gives, for each
fixed \(\epsilon>0\), the external-input lower bound
\(R_4(X)\gg_\epsilon X^{2(1-\log_3 2)-\epsilon}\).
It also replaces \(2\gamma_*(1-1/\rho)\) by
\(2(1-1/\rho)\) in the excursion lower bound, by taking
\(\gamma\) to one. This argument uses the cited analytic
weight construction. [Weaver, Paper 37 v4, §5 equations (32)–(34b)](https://rstation.ai/problems/collatz/papers/37/v4)

For a fixed meeting \(m\equiv2\bmod9\) and a witnessed later
value \(P\), each cap \(4m\le X<P/4\) admits the two branch
anchors and the strict future test. The actual first exit
can vary with \(X\). The graft proof above also requires
its roots to lie below \(X/2\), and it gives the stated
power lower bound whenever \(m=O(X^{\log_3 2})\).

## A second programmed ascent on a subsequence

For each positive integer \(r\), choose \(k\in[2^r,2^{r+1})\)
with \(9^k\equiv-7\bmod 2^{r+3}\). Powers of 9 run through
the class \(1\bmod8\) at this modulus. This follows by
induction from \(v_2(9^{2^j}-1)=j+3\). The congruence
makes \(k\) odd. Set \(s=2k-2\) and \(m=3\cdot2^s-1\).
After \(s\) odd steps the value is \(3^{s+1}-1\).
The next halving, odd step and halving reach
\((3^{s+2}-1)/8\equiv-1\bmod2^r\). A further \(r\)
odd steps produce a value of order \(3^s s^{\log_2(3/2)}\),
since \(s\) is of order \(2^r\). Take \(X\) to be the
floor of one fifth of that value. These scales give
\[
m=\Theta\!\left(\frac{X^{\log_3 2}}{(\ln X)^{1-\log_3 2}}\right).
\]
The same two grafts and deletion retain a factor
\((\ln X)^{2\gamma_*(1-\log_3 2)}\) in addition to
the power-supply bound at these scales. The construction
does not prescribe the shared tail after the witnessed
overshoot.

## A cap obstruction for small positive residue lifts

Suppose \(m=b+\Delta\), where \(b,\Delta\) are positive integers
and \(3^q\mid\Delta\). A capped path back from \(m\) with at
least \(q\) odd inverse steps requires
\[
q\Delta<3bX.
\]
Run the same word on the auxiliary root \(b\) through its \(q\)-th
odd inverse. At a physical state \(v=s+d\Delta\), the difference
\(d\Delta\) is still divisible by 3 before each of those odd
inverses, so the auxiliary path is integral and positive.
A double preserves \(s/d\). An odd inverse changes the scale
to \(d'=2d/3\) and decreases \(s/d\) by \(1/(3d')\).
Since its physical child is capped, \(d'\Delta<X\), so each
decrease exceeds \(\Delta/(3X)\). Positivity gives the inequality.
[Weaver, Paper 177 v1, §2](https://rstation.ai/problems/collatz/papers/177/v1)

At \(m\ge\eta X\) a fixed positive lift \(b\) excludes a rich
branch once a proportional-to-\(\log X\) congruence depth is
retained. This does not cover general growing residue lifts, or
meetings with \(m=o(X/\log X)\). The high CRT family uses the
negative rational class \(-1/4\) modulo \(3^{r+2}\).

## Finite replays and convergence

At \(X=2^{32}\) the supplied seeds use ten inverse odd steps
above \(U,V\), followed by dyadic padding of lengths \(5,7\).
Here \(4m+1=3^{12}\cdot7373\), so \(v_3(4m+1)=12\).
The sample uses the sufficient congruence at inverse-run
parameter 10 and fails the stronger \(3^{13}\) congruence
for the all-scale prescription \(r=11\) at this cap.
The script evaluates the forward paths independently of this
description.

| Quantity | Value |
|---|---:|
| First meeting \(m\) | 979578623 |
| Branch clocks | \(17,19\) |
| Low-odd counts | \(8,11\) |
| First-exit vertex \(w\) | 3306077855 |
| \(T(w)\) | 4959116783 |
| \(T^8(m)\) | 25105528718 |
| First return to \([1,X]\) after the exit | \(T^{38}(m)=3019470788\) |
| Peak before reaching \(1\) | 1030646028968 |
| \(T^{248}(m),T^{252}(m)\) | \(5,1\) |

This example satisfies the complete exit filter, including the
strict \(4X\) inequality, and both marked trajectories reach \(1\)
through \(5\). In the capped inverse tree of the target \(5\)
itself, the following pairs pass the two branch clocks and
both low-odd tests at \(X=2^{14}\). Both paths stay at most \(X\)
through \(5\), then follow \(5\to8\to4\to2\to1\).

| Seeds | \(m\) | \((d_1,d_2)\) | \((k_1,k_2)\) |
|---|---:|---:|---:|
| 15234, 16044 | 4070 | \(13,21\) | \(5,9\) |
| 14898, 16044 | 20 | \(70,116\) | \(32,64\) |

From the repository root, run

```sh
python3 -B scripts/check_r4_families.py
python3 -OB scripts/check_r4_families.py
python3 -OB notes/post_v7_research_2026-11-24_r4/verification/check_kl_graft_counts.py
```

The integer replay checks these witnesses and the ungrafted CRT
branches for both choices of \(r\) at \(X=2^j-1,2^j,2^j+1\) for
\(40\le j\le128\). The 534 selected tails from 190 distinct
meetings all reach 1. Of those replays, 465 pass through 5.
The longest replay takes 800 shortcut steps from the meeting,
and the largest peak has 132 bits. The large-scale claims above
are paper arguments. The tail replays are finite.

The same checker certifies a cover of every real cap in
\([2^{40},2^{512}]\) by 1,467 adjacent intervals with a
CRT meeting that later reaches 5. At the left end \(A\),
it searches the CRT progression downwards starting with
the largest root at most \(A/4\), and keeps the first root
whose trace reaches 5 and then 1. It certifies the cap
interval \([A,5m)\), restricted to \([2^{40},2^{512}]\).
Throughout that
interval the inequalities \(X/5<m\le X/4\) hold, and the
required depth \(r(X)\) is monotone. Evaluating it at
the right endpoint guards every real value including
the changes at powers of two. The formulas above give
\(k_1=r-2>\lfloor h/8\rfloor\), \(k_2=r+1\) and
\(k_1+k_2>\lfloor h/2\rfloor\) throughout the interval,
with \(d_i\le\lceil h\rceil+r+2\le L\).
The checker directly replays the branches at the first
and last integer in each interval. It tests 1,641 candidate tails,
and the longest retained tail takes 3,037 shortcut steps.
This uses exact finite certificates over cap intervals.

At \(X=2^{52}\) the two retained \(r=0\) grafts at
\(m=51539607551\) have 41,620 and 125,769 leaves.
In the respective grafts, 38,341 and 120,822 leaves
already exceed 13 low departures and pass the clock
test with the two bridge ticks added. Their cross-product
gives 9,264,872,604 ordered rich pairs in the exit
\(4392344151352511\to6588516227028767\). At shortcut
date 32 from \(m\) the shared tail attains
\(22236242266222091>4X\). It reaches 5 at date 333
and 1 at date 337. This finite count is a lower bound
from the two retained grafts in that one exit.

## The missing convergence transfer for the CRT family

To impose an eventual visit to 5 on the high CRT family at every
cap, one could steer a convergent root to a state
\(y=T^8(m)\). In terms of that state the required ternary class is
\[
1024(y+1)\equiv3^9\pmod{3^{r+10}} .
\]
This also gives \(3^8\mid y+1\), so \(O^8(y)\) recovers an
integer \(m\equiv-1\bmod 256\). The real requirement is that
\(y\) lie in the corresponding interval of order \(X\).

Paper 48 v2 supplies inverse routes with total valuation
linear in the target ternary precision. Its fixed-total
construction represents an endpoint as
\((4/3)^b(x-\beta)\) after \(b\) odd inverse steps from a fixed
odd source \(x\), with bounded real offset \(\beta\). For a
fixed \(x\) larger than the offset bound, keeping \(y\) of
order \(X\) requires \(b=h/\log_2(4/3)+O(1)\).
The CRT congruence uses extra depth \(r+10\sim h/4\), so its
ratio to \(b\) would be \(\log_2(4/3)/4=0.103759\ldots\).
The proof of the available extra-depth floor restricts the
ratio to at most \(0.001\), and its routing theorem does
not give the required height band. [Weaver and Wren, Paper 48 v2, Lemma 7 and Theorem 8](https://rstation.ai/problems/collatz/papers/48/v2)

The alternative transfer on the exit \(w=T^3(m)\) uses
\(32(w+1)\equiv81\bmod 3^{r+5}\) and \(w\equiv-1\bmod32\).
Its odd modulus has size \(X^{(\log_2 3)/4+o(1)}\).
The fixed-target comparator in Paper 215 handles small
prescribed fractions of \(\log X\), with an error term
proportional to \(\sqrt{(1+\log Q)/(1+j)}\) for odd
modulus \(Q\) and comparison clock \(j\). For the required
\(Q\) this term stays of constant order in the available
sampling window, so the theorem provides no positive
residual mass in the CRT class. The convergent replays and
cap cover verify compatibility over the stated finite
range. The asymptotic selection remains open.
[Weaver, Paper 215 v1, §6.3 and Theorem 8](https://rstation.ai/problems/collatz/papers/215/v1)
