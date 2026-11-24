# Every larger comparable band has a strictly larger optimum

24 November 2026. This paper deduction constructs a positive
ternary residue fraction with no backwards decrease below the
root's homogeneous height. A finite exact replay gives explicit
constants for one such class. Combined with the actual first-exit
law this gives a strictly positive gain when the source band is
widened.
[Comparable-band limiting optimum](../../post_v7_research_2026-11-22_continuation/COMPARABLE_BAND_OPTIMUM_EN.md) ·
[Actual first-exit spacing and profile](../../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md)

## Statement

Let \(K(R)\) be the limiting marked odd-unit antichain
coefficient on \([X,RX)\), normalized by \(y\Lambda\),
and set \(K(1)=0\). With no additional peak or residue
constraint, for all \(1\le R_1<R_2<\infty\),
\[
 \frac{R_1^{-1}-R_2^{-1}}{48\,3^{14}}
       \ \le\ K(R_2)-K(R_1)\
       \le \frac13\ln(R_2/R_1).
 \tag{1}
\]
The upper bound follows by separating a band antichain into
its two height portions. Its second portion is bounded by
the total marked unit gain of that band, which tends to
\(y\Lambda\ln(R_2/R_1)/3\).
For the lower bound the added sources will be actual first
odd height exits at \(X\), and the \(R_1\)-band optimum loses
only an asymptotically vanishing late-return fraction in the
argument below.

## A ternary class with no backwards decrease

An outward odd inverse word of depth \(k\) and total
valuation \(D\) has homogeneous inverse multiplier
\(a_w=2^D/3^k\). On a Haar ternary root, its integrality
condition fixes exactly one class modulo \(3^k\).
Indeed the recovered source is \((2^D u-C_w)/3^k\),
where \(2^D\) is a unit. Full integrality forces
integrality at every partial step, by recursively reducing
the numerator modulo powers of three. We allow all odd
sources in the next union bound, which can only enlarge it.

Put \(\theta=1/2\) and
\(\rho_{\rm odd}=\sqrt3/(2\sqrt2-1)<20/21\).
For any given multiplier \(a\ge1\), the probability that
a Haar root allows any further nonempty word with
\(a_w\le1/a\) is at most
\[
 \sum_{k\ge1}\sum_{w:\,|w|=k,\,a_w\le1/a}3^{-k}
 \le a^{-1-\theta}\sum_{k\ge1}\rho_{\rm odd}^{\,k}
 <20a^{-3/2}.
 \tag{2}
\]
Here \(3^{-k}=2^{-D}a_w\) and \(2^{-D}\) is the
word probability under independent geometric valuations.
The condition \(a_w\le1/a\) means that the reciprocal
gain is at least \(a\); the exponential Markov bound
gives the second factor \(a^{-\theta}\rho_{\rm odd}^k\).
The fraction \(\rho_{\rm odd}\) follows by summing the
geometric series for the gain's \(\theta\)-moment.

Restrict the initial Haar root to \(u\equiv1\bmod3^m\).
Every integral inverse word of depth at most \(m\)
is then also integral at the physical root one.
Every inverse state of the latter word is a positive
odd integer. Each step takes a positive odd state
\(x\) to \((2^e x-1)/3\) when integral, hence keeps it
positive and odd. The exact affine relation at root one
is \(v=a_w(1-\beta_w)\ge1\), with \(\beta_w>0\) for a
nonempty word. Thus every such word has \(a_w>1\).
For each integral prefix \(w\) of depth \(m\),
its recovered state for the conditional Haar root is
again Haar on all of \(\mathbb Z_3\), since division by
\(3^m\) removes the fixed residue and the remaining
coefficient \(2^D\) is a unit. Equation (2) therefore
bounds the conditional probability of a longer decreasing
word through this prefix by \(20a_w^{-3/2}\). The union
bound need not assert any independence between prefixes.

The sum over these prefixes tends to zero as \(m\to\infty\).
At physical root one each positive odd source \(v\) determines
at most one compatible word of odd depth \(m\), by determinism.
Its multiplier is at least \(v\). For a fixed \(v\) that reaches
one, extending the depth by cycling at one multiplies the
inverse multiplier by \(4/3\) at every further odd step.
Thus each such term tends to zero, and the terms are dominated
by \(\sum_{v\ge1} v^{-3/2}\). This argument gives a positive
measure of roots with no decreasing inverse word without
any orbit assumption about roots other than one.

For the explicit bound, take \(m=14\). The companion script
computes the actual first odd arrival at one for every odd
\(v\le2^{16}\). For those with first odd depth \(k\le14\)
and actual total \(D_v\), the exact inverse factor at depth
fourteen is \(2^{D_v+2(14-k)}/3^{14}\).
The program encloses its power \(-3/2\) using an integer
square root on a \(2^{-40}\) grid. For the remaining odd
sources, \(a_w\ge v\) and convexity on each interval of length
two give the tail
\[
 \sum_{\substack{v>2^{16}\\v\ {\rm odd}}}v^{-3/2}
 \ \le\ \tfrac12\int_{2^{16}}^\infty x^{-3/2}\,dx
 =1/256 .
\]
The resulting exact upper bound for conditional failure
is \(519418807931751375514565/1208925819614629174706176
<1/2\). Hence a global Haar fraction of at least
\(1/(2\cdot3^{14})\) has no legal nonempty word of
homogeneous inverse multiplier at most one. All these roots
are ternary units. This certificate applies to the entire
unbounded word family by (2); the finite replay checks only
its stated finite component.
[Finite certificate](verification/check_backward_safe_class.py)

## Adding actual incomparable high sources

Fix a finite shortcut horizon \(H\). From the optimal actual
antichain in \([X,R_1X)\), remove all vertices with an odd
state at least \(X\) after shortcut time \(H\) and before
arrival at \(y\). Its normalized limiting loss is
\(O_{R_1}(\rho^H)\) by the earlier relative late-height
estimate. Take new marked sources \(v\in[R_1X,R_2X)\)
that are true first odd exits at height \(X\). Require
their ternary residue to permit no nonempty inverse word
with homogeneous inverse multiplier at most one and
shortcut length at most \(H\).
This is a finite residue test with fraction at least
\(1/(2\cdot3^{14})\), by the preceding Haar statement.

For large enough \(X\), no actual old source reaches such a
new source in at most \(H\) shortcut steps. Every finite inverse
word from \(v\) with multiplier greater than one has a fixed
positive height margin above \(v\), except for its bounded
affine offset. There are finitely many words in the test,
and equality of the homogeneous multiplier to one is
impossible for a nonempty word by unique factorization.
Thus all actual finite inverse paths to \(v\) from a
smaller band height are excluded. Comparabilities with
the retained old sources at later times are excluded by their
late-height test. A new source cannot reach any other
band source before \(y\), since it is a true first exit.
The union is therefore an actual marked antichain.

The actual first-exit law jointly with any fixed ternary
residue filter gives the new portion normalized limiting
gain at least
\[
 \frac{1}{4\,3^{14}}\int_{R_1}^{R_2}q(z)\,\frac{dz}{z},
\]
where \(q(z)\) is the earlier no-high-return profile.
The factor \(1/2\) beyond the ternary fraction is the odd
source density. The weighted spatial law is uniform across
these fixed classes, so the factor remains valid on the given
off-parent mark. For the independent future walk maximum
\(M\), the geometric tail formula gives
\[
 q(z)=\mathbb E 2^{-\lfloor\log_2(3z)+M/\ln2\rfloor}
           \ge \frac{\Pr(M=0)}{3z}\ge\frac1{12z}.
\]
The last inequality follows by conditioning on the first
valuation \(a\ge2\): the mean-one multiplier martingale
bounds subsequent strict ascent by \(3/2^a\), so
\(\Pr(M=0)\ge\sum_{a\ge2}2^{-a}(1-3/2^a)=1/4\).
Let \(X\) grow at the fixed \(H\), then let \(H\)
grow to remove the old-antichain loss. This proves
the first bound in (1).
[Geometric first-exit law](../../post_v7_research_2026-11-22_continuation/adversarial/FIRST_EXIT_PHASE_PROFILE_EN.md)
