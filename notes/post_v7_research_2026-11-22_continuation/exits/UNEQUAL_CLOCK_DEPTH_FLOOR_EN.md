# A depth floor for unmatched clocks at nearby positive sources

22 November 2026. Paper deduction. Two nearby sources reaching
an observed non-descending state and a bounded shift of that
state must have matching shortcut and odd clocks, or one of
the two paths has logarithmically many odd steps. If both paths
stay above their sources, the lower bound grows as a power of
the source for bounded shifts. There is also an elementary
logarithmic floor.

## Slope separation

For two distinct slopes \(G=3^i/2^A\), \(H=3^j/2^B\), put
\(h=|i-j|\). There is an absolute \(c_0>0\) such that
\[
 |\ln(G/H)|\ge c_0(h+1)^{-\kappa},\qquad \kappa=4.116201.
\]
Indeed unique factorization makes
\(\Lambda=(i-j)\ln3+(B-A)\ln2\) nonzero. For
\(|\Lambda|\le1\), its coefficient height is \(O(h+1)\)
because \(|B-A|\le h\log_2 3+1/\ln2\). Theorem 1 of
Bondareva, Luchin and Salikhov bounds a nonzero form
\(p+q_1\ln2+q_2\ln3\), with sufficiently large coefficient
height \(\max(|q_1|,|q_2|)\), below by that height to the
power \(-4.116201\). Take \(p=0\). The finitely many smaller
coefficient pairs enter \(c_0\). The
case \(|\Lambda|>1\) meets the same bound directly.
In particular, no absolute clock bound precedes this
separation. The mean value theorem for the exponential
also gives \(|G/H-1|\gg(h+1)^{-\kappa}\).
[Bondareva, Luchin and Salikhov, Theorem 1](https://www.mathnet.ru/eng/cheb619), [Wu and Wang, Theorem 1](https://doi.org/10.1016%2Fj.jnt.2014.03.007)

All the consequences below also hold with any
\(\kappa>2\) using Jha's more recent preprint bound
\(\mu(\log_2 3)\le3\). Divide the nonzero form by
\(h\ln2\) for \(h>0\) to reduce to a rational approximation
with denominator \(h\). Multiplying its lower bound by
\(h\ln2\) gives the asserted exponent. For \(h=0\) the
nonzero form is an integer multiple of \(\ln2\).
The preprint includes a Lean artifact and an independent
artifact check reports a clean build after correcting the
package globs. The deductions here use the established 2018
bound and have no local Lean replay of either analytic input.
[Jha, *Rational approximation to log₂ 3*](https://doi.org/10.5281/zenodo.23256301), [independent artifact replay](https://github.com/rohitkrjha/log23-measure/issues/1)

## Uniform statement for actual paths

Write \(q=3/2\). Let \(b\) and \(b-d\) be positive odd integers
with \(|d|\le b/2\). The input shift may have either sign or
be zero. Suppose actual words from them reach \(y\) and
\(y+c\), respectively, with \(y\ge b\).
The odd counts are \(i,j\), and the shortcut clocks are \(A,B\).
Put \(N=\max(i,j)\), \(h=|i-j|\). If \((i,A)\ne(j,B)\),
there is an absolute \(C>0\) such that for \(b\ge4(1+|c|)\),
\[
 b\le C(h+1)^\kappa\bigl(|d|+q^N+|c|+1\bigr).
\]
For \(|d|\le b/(\ln b)^{\kappa+1}\) and
bounded \(c\), it follows that
\[
 N\ge \frac{\ln b-\kappa\ln\ln b}{\ln(3/2)}-O(1).
\]
In particular the conclusion holds on every fixed sublinear
power window \(|d|\le b^{1-\varepsilon}\) with \(\varepsilon>0\).
It applies without an upper bound on the competing raw clock.

**Proof.** Write the two actual affine expressions as
\[
 y=Gb+U,\qquad y+c=H(b-d)+V,
 \qquad G=3^i/2^A,\quad H=3^j/2^B.
\]
Because all exponents are at least one, the additive terms
satisfy \(0\le U\le q^i-1\) and \(0\le V\le q^j-1\).
Indeed the additions in the forward odd formula are maximized
by taking each exponent one.

If \(q^N\ge b/4\), the displayed inequality holds immediately.
Otherwise \(G\ge3/4\) and \(H\ge1/3\) because the observed endpoint is at
least \(b\), the shift has absolute value at most \(b/4\),
both additive terms are at most \(b/4\), and \(b-d\le3b/2\).
Subtracting the two affine identities and dividing by \(H\) gives
\[
 b\left|G/H-1\right|\le |d|+3(U+V+|c|).
\]
The slope separation proves the inequality.

For the asymptotic floor, one may assume \(N\le\ln b/\ln q\)
because larger values already suffice. Then \(N+1=O(\ln b)\),
so the \(|d|\) term is negligible compared with
\(b/(\ln b)^\kappa\). This forces
\(q^N\gg b/(\ln b)^\kappa\) and proves the floor.
All decisions use only the supplied endpoint, the two actual
path lengths and the initial gap. No boundedness or
nonperiodicity of either orbit is required.

## Paths that stay high

Suppose in addition that each odd departure on both paths
is at least \(M>0\). For a word from \(x\) to \(z\), its
exact relative correction is
\[
 \log\frac{z}{Gx}=
 \sum_{v\text{ odd departure}}\log\left(1+\frac{1}{3v}\right),
\]
where \(G\) is that word's slope. Each of the two sums is
between zero and \(N/(3M)\). Their difference, the input
ratio and the endpoint ratio yield
\[
 |\ln(G/H)|\le \frac{2(|d|+|c|)}{b}+\frac{N}{3M}.
\]
Here \(|\ln(1-d/b)|\le2|d|/b\) and
\(|\ln(1+c/y)|\le2|c|/b\) by the bounds on the signed
shifts and \(y\ge b\). Slope separation now forces
\[
 1\ll (h+1)^\kappa\left(\frac{|d|+|c|}{b}+\frac{N}{M}\right)
\]
for any unmatched arrival.

In particular suppose \(|d|+|c|=O(b^{1-\varepsilon})\)
for a fixed \(\varepsilon>0\), and \(N=O((\ln b)^p)\)
for some fixed \(p>0\). An unmatched arrival must have
an odd departure at most \(O((h+1)^\kappa N)\), and hence
at most \(O((\ln b)^{p(\kappa+1)})\). If the observed
path stays at least a fixed multiple of \(b\), this low
departure necessarily occurs on the companion's path
before the target. If both paths stay above a fixed
positive multiple of \(b\), an unmatched one must satisfy
\[
 N+1\gg\min\left\{
 \left(\frac{b}{1+|d|+|c|}\right)^{1/\kappa},
 b^{1/(\kappa+1)}\right\}.
\]
For bounded shifts the second term gives a lower bound of
order \(b^{1/5.116201}\). The same-clock affine test therefore
decides all before-descent companion arrivals whose depths
are bounded by a fixed power of \(\ln b\), for large enough
sources in the stated shift window.

## Fixed rational affine companions

More generally let the competing source be
\(a=\lambda b-d\), where \(\lambda>0\) is a fixed rational,
\(|d|\le\lambda b/2\), and \(a\) is a positive odd integer.
The high-path proof compares \(G/(\lambda H)\). Its log
magnitude is at most
\[
 \frac{2|d|}{\lambda b}+\frac{2|c|}{b}+\frac{N}{3M}.
\]
If \(\lambda=3^r/2^s\) for integers \(r,s\), the matching
clocks satisfy exactly \(i-j=r\) and \(A-B=s\). A different
pair of clocks gives the same separation with
\(h=|i-j-r|\) and the same exponent \(\kappa\).
For example the half-source comparison forces equal odd
counts and a one-tick observed lead when the two high words
have polylogarithmic depth and the shifts are bounded.

If \(\lambda\) contains a prime other than two and three,
exact slope matching is impossible. The logarithmic form
now includes the fixed third logarithm \(-\ln\lambda\).
When its absolute value is at most one,
\(|A-B|\le |i-j|\log_2 3+(|\ln\lambda|+1)/\ln 2\).
Matveev's bound for three fixed positive rationals therefore
gives a separation \(\gg_\lambda (|i-j|+1)^{-\kappa_\lambda}\)
for some effective \(\kappa_\lambda>0\). With
\(|d|+|c|=O(b^{1-\varepsilon})\), no arrival of such a
fixed-affine companion can occur with both paths staying
at least a fixed positive multiple of \(b\) and both odd
depths polylogarithmic, for all sufficiently large \(b\).
[Matveev, Corollary 2.3](https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf)

## Named endpoints and a physical clock floor

On a fixed observed odd-word cylinder, a named mark
\(Y(b)=3^i b/2^A+\beta\) is the endpoint of a fixed observed
prefix, possibly shifted by a fixed constant. The entire
exact observed prefix fixes the companion's first \(A\) bits.
If its actual value at clock \(A\) with \(i\) odds does not
have the same affine intercept as \(Y\), then no equal-clock
and equal-count arrival to that mark exists anywhere on the
cylinder. This failure persists under every further refinement.

For a fixed named state obeying \(y\ge b\) at all large
members of its cylinder, its observed depth \(i\) is fixed.
If the shifted mark lacks the slope-matched identity, every
actual arrival from the indicated nearby source then has
\[
 j\ge \frac{\ln b-\kappa\ln\ln b}{\ln(3/2)}-O(1).
\]
In this fixed-mark setting \(H\le(Y(b))/(b-d)=O(1)\), so
\(B\ge j\log_2 3-O(1)\). In particular its shortcut clock is
at least
\[
 \frac{\ln3}{\ln(3/2)}\log_2 b-O(\ln\ln b).
\]
The coefficient is about \(2.71\), and the constants in this
fixed-mark form may depend on the observed word and shift.
For varying observed words the uniform first statement says
that whenever the observed odd depth itself lies below the
quoted threshold, a different-clock arrival must be deep
on the competing side.

Only finitely many integer differences \(d\) can
have a matched identity for a fixed named mark. The alternate
clock and odd count must equal \(A,i\), so its possible
full words are among finitely many compositions of \(A\).
For each such word the affine intercept determines at most
one \(d\). The earlier signed analysis removes all those
identities in its specified nearby source window. Thus the
clock floor applies to every actual large member of that
critical cylinder, even without the convergent-tail refinement.
[Signed obstruction for critical nearby sources](FINITE_NEIGHBOR_CRITICAL_OBSTRUCTION_EN.md)

## A strict gain increase needs polynomial depth

For the same fixed named observed state, suppose the competing
word has strictly larger slope \(H>G=3^i/2^A\). Subtracting
the endpoint expressions gives
\[
 0<b(H-G)=Hd+U+c-V\le H|d|+U+|c|.
\]
The observed correction \(U\) is fixed and nonnegativity
of \(V\) gives \(H\le(y+c)/(b-d)=O(1)\). Slope separation
and \(H>G>0\) then imply
\[
 |i-j|+1\gg
 \left(\frac{b}{1+|d|+|c|}\right)^{1/\kappa}.
\]
This applies even if the companion has mixed later heights.
When \(H=G\), the clocks and counts coincide and the exact
intercept test decides the comparison.

## Elementary comparison

The log-form input can be removed at a smaller rate for
bounded \(d\). In the regime \(q^N<b/4\), the two slopes
\(G,H\) have dyadic denominators at most \(3^{N+1}\)
by the lower bounds on \(G,H\).
Since they differ, \(|G-H|\ge 3^{-(N+1)}\).
On the other hand,
\[
 b|G-H|\le |d|H+U+V+|c|\le(|d|+2)q^N+|c|.
\]
It follows that for fixed \(d,c\),
\[
 N\ge\log_{9/2} b-O(1).
\]
The other regime \(q^N\ge b/4\) easily meets this bound.
The proof uses no analytic orbit estimate or residue
distribution.

An independent finite forward replay checked 8,735 arrival
pairs, including 1,671 with unequal clocks and 594 with
strictly larger companion gain. Both input-shift signs and
zero occur. For example the roots \(1583,1567\) both reach
\(4465\) before descending, with respective odd counts and
shortcut clocks \((47,73)\) and \((6,8)\). The replay checked
the additive and product identities and the rational
consequence of the high-state inequality. It used exact
rationals and gave identical results with optimization.
[Exact executable replay](../../../work/post_v7_research_2026-11-22_continuation/exits/check_unequal_clock_floors.py)

## Scope

The comparison applies to arbitrary actual arrivals,
including first arrivals and returns. It bounds late
arrivals by their depths, heights or gains. In the
bounded-source-gap setting the selected all-clock
no-visit families also control the far continuation on
their particular refined sources.
[All-clock companion families](ALL_CLOCK_COMPANION_OBSTRUCTION_EN.md)
