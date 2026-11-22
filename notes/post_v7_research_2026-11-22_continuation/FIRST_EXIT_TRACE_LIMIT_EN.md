# Exact weighted mass of the high first-exit layer

22 November 2026. The actual first odd inverse exit
layer realizes an exact fraction of the canonical trace
increment in the limit. The fraction is \(2/3\) for unit
sources and one for all odd sources. Finite height bands
have a universal profile. This paper deduction uses
external weighted-density and height-process laws, exact
parity, and a fair prefix tail.

Lagarias and Weiss use a geometric valuation walk for
excursions. Valbuena gives the weighted predecessor mean
and the trace, and Weaver records its odd normalization.
Weaver's signed one-step harmonic flux has limit \(d/2\)
for all odds. Here the event is the last actual high odd state on a
marked first arrival.
[Lagarias and Weiss, *The 3x+1 Problem: Two Stochastic Models*](https://doi.org/10.1214/aoap/1177005779) ·
[Valbuena, Theorems 14 and 16](https://doi.org/10.5281/zenodo.23025885) ·
[Weaver, equations (23)–(24) and (27)](https://rstation.ai/problems/collatz/papers/12/v1) ·
[Weaver, weighted entry, Section 2 and equation (6)](https://rstation.ai/problems/collatz/papers/176/v1)

## Actual cut and limit

Fix a nonperiodic positive odd \(y\) and an odd parent
\(p\) with \(U(p)=y\). The mark \(A=P(y)\setminus P(p)\)
uses actual odd predecessors, including time zero.
On a source hitting \(y\), let \(P_y(v)\) be the product
of \(1+1/(3u)\) over odd states \(u\) before the first
hit. Set \(w(v)=\mathbf1_A(v)/P_y(v)\), extended by
zero off \(A\). Its relative odd natural mean is
\[
 \Lambda=\beta_y-\frac{3p}{3p+1}\beta_p,\qquad
 \beta_r=\lim_{V\to\infty}\frac2V
     \sum_{\substack{v<V,\ v\ {\rm odd}\\v\in P(r)}}P_r(v)^{-1}.
\]
On \(P(p)\), the first hit of \(y\) follows the first
hit of \(p\) by that odd edge, so its extra correction
is \(1+1/(3p)\). Both roots are nonperiodic. In this
normalization Valbuena establishes each \(\beta_r\).
For the odd relative natural density \(\Delta\) of
\(A\), the uniform correction bound gives
\(e^{-27}\Delta\le\Lambda\le\Delta\).
[Published correction bound](https://doi.org/10.5281/zenodo.24284425)

For \(X>\max(y,p)\) and \(R>1\), let \(\mathcal C_X(R)\)
be all odd \(v\in[X,RX)\) in \(A\) whose later odd
states through first hit at \(y\) are below \(X\).
Let \(\mathcal C_X(R)^\times\) be its unit part.
Take \(R=\infty\) for the full cut. These are actual
first exits of the odd inverse tree, and are
incomparable by the last-high condition.

Let \(A_i\) be independent geometric valuations with
\(\Pr(A_i=k)=2^{-k}\), \(k\ge1\). Define
\[
 d=\ln(4/3),\quad S_n=\sum_{i=1}^n(\ln3-A_i\ln2),\quad
 M^+=\sup_{n\ge1}S_n,\quad
 q(z)=\Pr(M^+<-\ln z),\quad Q(R)=\int_1^R q(z)\,\frac{dz}{z}.
\]
For each fixed \(R\in(1,\infty]\),
\[
 \begin{split}
 \lim_{X\to\infty}\sum_{v\in\mathcal C_X(R)}
              \frac{y}{vP_y(v)} &=\frac{y\Lambda}{2}Q(R),\\
 \lim_{X\to\infty}\sum_{v\in\mathcal C_X(R)^\times}
              \frac{y}{vP_y(v)} &=\frac{y\Lambda}{3}Q(R).
 \end{split}
\]
For finite \(R\) the ordinary peak is at most \(3RX+1\).
The positive sum is optimal among subcatalogues of
this cut with the specified height and unit restriction.
A complete-band mask of vanishing fraction leaves
the limits unchanged.

The integral satisfies \(Q(\infty)=d\), and
\(q(2z)=q(z)/2\). The dyadic bands
\([2^jX,2^{j+1}X)\) therefore carry fractions
\(2^{-j-1}\) of the full limiting raw mass.
In particular the first octave alone has half of it.
The same argument gives unweighted width in each fixed
octave, with
\[
 \lim_{X\to\infty}\frac{\#\mathcal C_X(2)^\times}{X}
        =\frac{\Delta}{3}\int_1^2 q(z)\,dz .
\]
For each fixed \(j\) this width coefficient is the
same in \([2^jX,2^{j+1}X)\), normalized by \(X\).
Writing \(M=\max(0,M^+)\), the width moment is
\(\int_1^2 q(z)\,dz=\tfrac13\mathbb E e^{-M}\).
A finite exact calculation brackets the unit-width
coefficient divided by \(\Delta\) between
\(0.06588679\) and \(0.06588696\).
[Finite Lindley replay](verification/check_lindley_profile.py)

Valbuena's \(h(r)=dr\beta_r/2\) and
\(\omega(p)p/y=3p/(3p+1)\) now give
\[
 \lim_{X\to\infty}\sum_{v\in\mathcal C_X(\infty)}
       \Omega_y(v)=h(y)-\omega(p)h(p),\qquad
 \lim_{X\to\infty}\sum_{v\in\mathcal C_X(\infty)^\times}
       \Omega_y(v)=\tfrac23[h(y)-\omega(p)h(p)]
\]
where \(\omega(p)=3/2^{a(p)}\) and
\(\Omega_y(v)=y/(vP_y(v))\).
For a supplied finite nonperiodic segment
\(n_0=b,\ldots,n_J\), form every unit cut at the
same \(X\). Their limiting summed relative gain
telescopes exactly to
\[
 \tfrac23\left[\frac{h(n_J)}{\Omega_J}-h(b)\right],
 \qquad \Omega_j=\Omega_{n_j}(b).
\]
The marks \(P(n_j)\setminus P(n_{j-1})\) are
disjoint. The limit uses fixed targets.

## Weighted density with finite residue and height marks

For fixed even \(e\), compare odd \(v,v+e\) in a
scaled interval \(u_1\le v/X<u_2\) with \(u_1>0\).
Through \(k=\lfloor\frac12\log_2 X\rfloor\) shortcut
departures, both paths stay \(\gg_{u_1}\sqrt X\)
by \(T(n)\ge n/2\). They have met neither mark.
Their prefix correction products are
\(1+O_{u_1}((\ln X)/\sqrt X)\). On same-clock pair
absorption, they share the remaining path, the
mark and the remaining correction. Hence
\[
 X^{-1}\sum_{\substack{u_1X\le v<u_2X\\v\ {\rm odd}}}
      |w(v+e)-w(v)|=o_{u_1,u_2,e}(1).
\]
The exact finite absorption test is periodic modulo
\(2^k\), and incomplete periods cost \(O(2^k/X)\).
The Haar absorption exception goes to zero.
[Leen, uniform pair absorption](https://doi.org/10.5281/zenodo.23268755) ·
[Leen, shift averaging for stable labels](https://doi.org/10.5281/zenodo.23268759)

Average finitely many even shifts of an odd residue
selector. This gives uniform weighted counts among
odd classes of every fixed even modulus. For a
fixed \((J+1)\)-bit parity prefix beginning with one
and a fixed class modulo three, the limiting
weighted measure in \(u_1\le v/X<u_2\), counting
with \(w(v)/X\), is
\[
 \frac{\Lambda}{2}\cdot 2^{-J}\cdot\frac13\,(u_2-u_1).
\]
Exact parity gives the binary factor and the Chinese
remainder theorem gives the ternary factor. Keep
two ternary classes for units. The same argument
with \(\mathbf1_A\) gives the unweighted measure
with \(\Delta\) instead of \(\Lambda\). Step-function
approximation can insert \(1/(v/X)\) on the compact
interval.

## From a finite parity test to the true last-high event

Take \(X\le v<RX\), \(z=v/X\). For the first \(J+1\)
shortcut parity bits, let \(F_j=3^{O_j}/2^j\), where
\(O_j\) counts ones in the first \(j\) departures.
For fixed \(j\le J\),
\[
 T^j(v)/X=zF_j+O_J(X^{-1}).
\]
The bit at time \(j\) says whether that state is odd.
On each fixed word the high odd test changes only at
the finitely many boundaries \(z=1/F_j\), \(1\le j\le J\).
Apply the weighted progression count off small intervals
about the boundaries. The omitted weighted mass is
bounded by their lengths times \(O_R(y)\). The whole
fixed test occurs before the first hit for large \(X\),
since \(T^j(v)\ge v2^{-j}\).

Let \(q_J(z)\) be the fair probability, conditional on
the first bit one, of no later odd state of homogeneous
height at least one through shortcut clock \(J\), when
started at \(z\). The finite test gives the raw limits
\(y\Lambda/2\) and \(y\Lambda/3\) times
\(\int_1^R q_J(z)\,dz/z\). In the infinite fair word the
successive gaps between odd states have the independent
geometric law for \(A_i\). At those times the log of the
multiplier is \(S_n\). The strong law gives \(S_n\to-\infty\),
so the future supremum is attained and \(q_J(z)\downarrow q(z)\).

Set \(k=\lfloor\log_2 X/2\rfloor\). Through this clock
the actual correction is \(1+O((\ln X)/\sqrt X)\) because
\(T^i(v)\ge v2^{-i}\). To have a high odd state at
\(J<j\le k\) thus requires \(F_j\ge1/(2R)\).
The exact parity census on the finitely many covering
dyadic bands and the fair fractional-moment bound
give an exception count \(O_R(X\rho^J)\) for some
absolute \(\rho<1\).

For later times use Leen's height-process proposition.
Outside \(o_R(X)\) starts in the compact scaled band,
all shortcut times \(j\ge k\) through the first
eventual minimum have height \(o_R(X)\): uniformly
through that minimum the log height is
\(\ln v-jd/2+O_{\Pr}(\sqrt{\ln v})\).
On the mark, first \(y\) and the eventual minimum
are both in the suffix after first ordinary entrance
at or below \(\max(y,p)\). The portion from the
minimum to a later first \(y\), if any, has bounded
height because there are finitely many qualifying
entrances. Earlier first hits already lie in the
controlled prefix. Ordinary intermediate images
are at most twice the next shortcut state.
This qualitative height input suffices for fixed
targets. The separate power-cutoff proof can
replace it given just a marked ordinary clock
tail, and gives the stronger power-small exception
used for the finite construction.

Take \(X\to\infty\), then \(J\to\infty\).
Count errors bound raw errors by \(y/X\) per omitted
start. Vanishing-fraction masks on the covering
dyadic bands cost \(o_R(X)\) starts.
[Leen, Brownian descent, v2, Section 7.4, height-process proposition](https://doi.org/10.5281/zenodo.23269488) ·
[Quantitative power cutoff](POWER_CUTOFF_PEAK_EN.md)

## Full-cut tail and evaluation of the profile

Every cut source has \(U(v)<X\). In a doubling band
\([H,2H)\) with \(H\ge X\), this implies
\(2^{a(v)}>3H/X\), so \(v\) lies in one residue
\(3v+1\equiv0\) modulo a power of two at least \(3H/X\).
There are \(O(X+1)\) such starts in the band. Hence
\[
 \sum_{\substack{v\in\mathcal C_X(\infty)\\v\ge RX}}
         \Omega_y(v)
   \ll \sum_{j\ge0}\frac{y(X+1)}{2^j RX}
   \ll y/R .
\]
This proves absolute convergence of the full cut at
each \(X\), and the tail is uniform as \(X\to\infty\).
The countable gain is the supremum of the gains of
its finite subsets. The same argument applies to the
weight \(1/v\), and thus also gives uncorrected
reciprocal mass \(d\Delta/3\) on the full unit cut.

Write \(M=\max(0,M^+)\) and \(\xi_1=\ln3-A_1\ln2\).
Then \(M^+=\xi_1+M'\) with \(M'\) independent of
\(\xi_1\) and of law \(M\). Since \(\mathbb E\xi_1=-d<0\),
a small positive fractional exponential moment of
\(\xi_1\) is strictly less than one. A geometric union
bound over \(n\) yields an integrable exponential tail
for \(M\); the representation also gives integrability
of \(M^+\). By the tail integral and Lindley's identity,
\[
 Q(\infty)=\mathbb E(-M^+)_+
    =\mathbb E M-\mathbb E M^+
    =-\mathbb E\xi_1=d.
\]
More precisely, for \(z\ge1\), conditioning on \(M'\) gives
\[
 q(z)=\mathbb E[2^{-\lfloor\log_2(3z)+M'/\ln2\rfloor}] .
\]
Here the strict survival condition is
\(A_1>\log_2(3z)+M'/\ln2\), so the floor includes
the exact equality case. Consequently \(q(2z)=q(z)/2\),
which gives the dyadic profile and the first-octave share.


For the width moment, condition on \(a=3e^{M'}\)
and put \(P=2^{\lfloor\log_2 a\rfloor}\). On
\([1,2]\), the reciprocal of \(2^{\lfloor\log_2(az)\rfloor}\)
changes from \(1/P\) to \(1/(2P)\) at \(z=2P/a\).
Its integral is \(1/a\), including the case when \(a\)
is an exact power of two and the change is at the upper
endpoint. Average
over \(M'\) to obtain the formula.
