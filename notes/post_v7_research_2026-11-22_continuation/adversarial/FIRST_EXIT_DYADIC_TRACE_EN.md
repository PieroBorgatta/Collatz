# Dyadic first-exit mass and concentration of the natural trace

22 November 2026. This paper deduction starts from the
actual first-exit mass limit at one fixed, specified
off-parent target. It gives an exact dyadic decomposition
of that limit, and compares the first-exit mass with the
canonical harmonic trace. The density and trace identities
used below are external written results.
[Earlier canonical trace comparison](../../post_v7_research_2026-11-22/CANONICAL_TRACE_SATURATION_EN.md)

## Every dyadic height annulus has a fixed mass share

Fix a nonperiodic positive odd unit \(y\), with specified
observed odd unit parent \(p\). Write \(E_X\) for all odd
unit first exits at height \(X>\max(y,p)\) in the actual
inverse tree at \(y\) with the \(p\)-branch excluded.
Thus \(v\in E_X\) when \(v\ge X\), all subsequent odd
states through the first visit at \(y\) are below \(X\),
and its last odd parent differs from \(p\).

Let \(d=\ln(4/3)\). For the walk occurring in the
first-exit limit, write \(\lambda=\ln3-A\ln2\) for
a single increment, with \(\Pr(A=a)=2^{-a}\), \(a\ge1\).
Let \(M^+\) be the maximum over strictly positive
times and \(M=\max(0,M^+)\). Then \(M^+\) has the law
\(\lambda+M'\), where \(M'\) is an independent copy of
\(M\). Since the increment has negative mean and bounded
positive part, a small positive exponential tilt has
moment less than one. A union bound over times gives an
exponentially decreasing upper tail for \(M\), so its
mean is finite. It follows that
\[
 \int_1^\infty q(z)\frac{dz}{z}
    =\mathbf E[(-M^+)_+]=d,\qquad
 q(z)=\Pr(M^+<-\ln z).
\]
The expectation identity also follows directly from
\(M=M^++(-M^+)_+\) and
\(\mathbf E M^+=\mathbf E M-d\).

Condition on the future maximum \(M'\). For \(z\ge1\)
the geometric tail gives the exact relation
\[
 q(z)=\mathbf E\!\left[
       2^{-\lfloor\log_2(3z)+M'/\ln2\rfloor}\right],
 \qquad q(2z)=\tfrac12 q(z).
\]
The strict inequality in the definition of \(q\) yields
\(\Pr(A>x)=2^{-\lfloor x\rfloor}\), also for integer
\(x\). Hence for every integer \(k\ge0\),
\[
 \int_{2^k}^{2^{k+1}}q(z)\frac{dz}{z}
       =2^{-k-1}d,\qquad
 \int_{2^k}^{2^{k+1}}q(z)\,dz
       =\int_1^2q(z)\,dz .
\]
The first integral gives the exact fraction \(2^{-k-1}\)
of the reciprocal and raw homogeneous gain limit on
\([2^kX,2^{k+1}X)\), for each fixed \(k\). In particular
the first octave carries exactly half of each limit.
The second integral gives the same leading count
coefficient times \(X\) on every fixed height annulus.
In fact, conditional on \(a=3e^{M'}\), let \(q_a\)
be the corresponding conditional integrand. If
\(2^m\le a<2^{m+1}\), it equals \(2^{-m}\) on
\(1\le z<2^{m+1}/a\) and \(2^{-m-1}\) on the
remaining part of \([1,2)\). Its integral in \(z\)
is \(1/a\), including the limiting case \(a=2^m\).
Thus the unit first-exit count divided by \(X\) on
each fixed annulus has limit
\[
 \frac{\Delta_{y,p}}3\int_1^2q(z)\,dz
   =\frac{\Delta_{y,p}}9\mathbf E e^{-M}.
\]
These are asymptotic statements about actual heights, from
the first-exit limit, with the ratio identities derived
from the elementary geometric law.

If a predetermined parity mask has fair fraction tending
to zero in each complete source band, these limits are
unchanged. On any fixed finite number of comparable
bands its forbidden normalized gain tends to zero by
exact parity counting and the bound \(\Omega(v\to y)\le y/v\).
At greater heights the uniform \(O(1/R)\) reciprocal
tail for actual first exits beyond \(RX\) controls the
remaining mass. The per-annulus count limit is unaffected
by the same finite-band argument.

## The mean trace on the actual first-exit cut

Use the canonical trace \(h\), and let \(\beta_y\) denote
the weighted natural predecessor density, with each
actual source weighted by \(1/P(v;y)\). On positive
odd roots the external identity is
\(h(y)=\frac{d}{2}y\beta_y\).
A hit through \(p\) factors the correction by
\(P(p;y)=1+1/(3p)\). Thus the weighted density of the
off-parent mark is
\[
 \Lambda=\beta_y-\frac{3p}{3p+1}\beta_p .
\]
The raw first-exit limit from the weighted marked law is
\[
 \lim_{X\to\infty}\sum_{v\in E_X}\Omega(v\to y)
 =\frac{d}{3}y\Lambda
 =\frac23\,\mathcal H,\qquad
 \mathcal H=h(y)-\omega(p)h(p),
\]
where \(\omega(p)=3/2^{a(p)}\). The trace conversion
uses \(3p/(3p+1)=\omega(p)p/y\).

For every \(X>\max(y,p)\), harmonicity alone gives
\[
 \sum_{v\in E_X}\Omega(v\to y)h(v)=\mathcal H.
\]
Indeed, expand the harmonic row on the positive odd unit
inverse tree, excluding the branch through \(p\).
There are finitely many actual interior vertices below
\(X\), since they are distinct positive integers. Every
child is either still interior or is precisely a first
exit. Each countable child sum is nonnegative and has
its full harmonic value. Thus finite expansion of the
interior gives the identity without a limit at the tree
boundary.

When \(\mathcal H>0\), the normalized \(\Omega\)-weighted
mean of \(h(v)\) on this first-exit cut tends to \(3/2\).
Markov's inequality bounds the fraction of raw gain
carried by \(h(v)>4\) by \(3/8+o(1)\). In the first
octave the raw gain tends to \(\mathcal H/3\), while the
weighted numerator is at most \(\mathcal H\). Hence the
fraction of first-octave raw gain at \(h(v)>8\) is also at
most \(3/8+o(1)\). In particular a fixed positive
first-octave gain is carried by actual exits with
\(h(v)\le8\). For those exits the trace comparison
\[
 e^{-27}d(P(v))\le\beta_v\le d(P(v))
\]
and the external unit floor \(h(v)\ge\alpha>0\) give
\(d(P(v))\asymp1/v\) with absolute constants from the
inputs. These assumptions and the first-exit limit
are separate from the elementary weighted averaging.

There is an analogous unweighted density normalization.
The exact odd-parent density partition, followed by the
same finite interior expansion, gives
\(\sum_{v\in E_X}d(P(v))=\Delta_{y,p}\).
Because \(\sum_{v\in E_X}1/v\to(d/3)\Delta_{y,p}\),
the reciprocal-weighted mean of \(v\,d(P(v))\) tends to
\(3/d\) when \(\Delta_{y,p}>0\).
The normalized density on these first exits has bounded
mean. This differs from the earlier thin-cut representatives,
where a positive cohort fraction lies at normalized
density of order at least \(\ln X\).
[Canonical identities and odd-parent density partition, Weaver #12 v1, equations (23), (24), (27)](https://rstation.ai/problems/collatz/papers/12/v1) ·
[Actual thin-cut frequency](ACTUAL_HEIGHT_EXIT_MASS_EN.md)

## One common cutoff along a finite or infinite observed orbit

Let \(n_0=b,n_1,\ldots\) be a supplied nonperiodic actual
odd unit segment, finite or infinite. Let \(\Omega_j\)
be the observed homogeneous gain from \(b\) to \(n_j\).
For an infinite segment assume its actual states are
all distinct. Define
\[
 I_j=\frac{h(n_j)-\omega(n_{j-1})h(n_{j-1})}{\Omega_j}.
\]
Each term is nonnegative by harmonicity. The partial sums
telescope to \(h(n_J)/\Omega_J-h(b)\), and
\(h(n_J)/\Omega_J\le (d/2)b e^{27}\) by the positive
first-arrival correction bound and \(\beta_{n_J}\le1\).
Thus \(\sum_j I_j<\infty\) for an infinite segment.

At common threshold \(X\), use the first-exit family at
each \(j\) satisfying \(X>\max(n_j,n_{j-1})\), and the
empty family for the remaining indices. Its raw gain
divided by \(\Omega_j\) is at most \(I_j/\alpha\) by
the harmonic cut sum and the uniform unit floor. Each
fixed \(j\) eventually has the first-exit limit
\(2I_j/3\). The summable majorant now proves
\[
 \lim_{X\to\infty}\sum_j\frac1{\Omega_j}
       \sum_{v\in E_{X,j}}\Omega(v\to n_j)
 =\frac23\sum_j I_j .
\]
Using only first-octave exits gives \( \frac13\sum_j I_j\).
The same limits hold after any fixed target-wise
vanishing-fraction source masks, since the same majorant
bounds each truncated family. Distinct target families
are disjoint by the off-parent guard. No uniform growth
of the individual cutoff onsets along the infinite
segment is required for this dominated limit.

The identity concerns actual first-exit cuts for one
common physical threshold. The local flux calculation of
Weaver's paper 176 uses a signed comparison at consecutive
height cutoffs and already yields the all-odd drift factor
\(d/2\). The current statements use the complete
no-rebound first-exit guard, the unit restriction, the
fixed off-parent target, and the actual density-weighted
tail. The conclusions are paper deductions from the
stated limit and trace inputs.
[Weaver #176 v1, Section 2, harmonic flux](https://rstation.ai/problems/collatz/papers/176/v1)
