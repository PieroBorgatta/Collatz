# Exact common clocks can require source height ratio six

22 November 2026. This is a paper deduction from the
published dyadic orbit packing and the session's exact
first-exit certificate. The obstruction concerns actual
positive odd unit targets of one fixed finite supplied
segment. It applies at every source scale and to arbitrary
arrival times.
[Published v7, finite orbit packing](https://doi.org/10.5281/zenodo.24284425) ·
[Exact first-exit cut certificate](../../post_v7_research_2026-11-22/KRASIKOV_EXIT_CUT_EN.md)

## Uniform small correction on high predecessor paths

For a positive finite injective shortcut orbit, the count
in \([2^N,2^{N+1})\), divided by \(2^N\), is at most
\[
 \frac N{2^N}
 + (5/4)^N(2/3)^{\lfloor3N/5\rfloor}
 + 3^{\lfloor3N/5\rfloor}/2^N .
\]
This is the actual finite-orbit dyadic bound in the frozen
v7 Lean development, with its terminal contribution included.
In consecutive groups of five bands, the second and third
terms have exact ratios \(3125/3456\) and \(27/32\).
Their first five sums are \(3271/576\) and \(51/16\).
Thus for any finite injective shortcut segment,
\[
 \sum_{v\text{ on the segment},\,v\ge 2^{5R}}\frac1v
 \le \frac{10R+2}{2^{5R}}
   +\frac{3271}{576}\frac{(3125/3456)^R}{1-3125/3456}
   +\frac{51}{16}\frac{(27/32)^R}{1-27/32}.
 \tag{1}
\]
This follows by bounding each reciprocal by the inverse
of its dyadic lower endpoint and summing. The first term
is the exact tail of \(\sum N/2^N\). In particular the
right side tends to zero uniformly in the segment length.
The underlying band estimates and five-band identities
are checked in Lean. Formula (1) is their paper
restriction to the upper tail.
[OrbitReciprocal.lean, dyadic estimate and envelopes](../../../lean/CollatzShadowing/OrbitReciprocal.lean)

If a nonperiodic odd \(y\) has no predecessor at most \(B\),
then every state in any shortcut first-arrival segment to
\(y\) exceeds \(B\). Predecessors here include starts at time
zero and the first endpoint itself. The segment is injective:
an earlier repeat would make its later \(y\) periodic or
would already have hit \(y\) strictly before the first
arrival. In particular the positive correction product
\[
 P(v;y)=\prod_{\substack{x\ \mathrm{odd}\\
                        \text{before the first hit}}}
          (1+1/(3x))
\]
satisfies \(0\le\ln P(v;y)<\varepsilon\) simultaneously for
all \(v\) reaching \(y\), once \(B=2^{5R}\) is chosen so the
right hand side of (1) is less than \(3\varepsilon\).
This conclusion is independent of the first-arrival clock.

## Constructing actual high endpoints

Fix any integer \(k\ge1\), large \(B\), and a nonperiodic
root \(a=5\). Take more than \(B\) distinct unit shortcut
first-exit leaves \(x\) of its inverse tree, all arbitrarily
large at one cutoff. The checked level-14 coefficient gives
such finite antichains at every sufficiently large cutoff.

For each \(x\), choose its first odd ancestor
\[
 z=\frac{2^E x-1}{3},\qquad
 2^E x\equiv-2\pmod{3^{k+2}},
\]
with \(E\ge3\). Since \(x\) is a unit and two generates
the units modulo powers of three, the exponent can be
chosen in a fixed interval depending only on \(k\).
The shortcut path from \(z\) reaches \(x\) in \(E\)
ticks, even when \(x\) is even. It samples the odd branch
once and then halves. It gives \(z\equiv-1\bmod3^{k+1}\).

The full predecessor sets of distinct \(z\)'s are disjoint.
A source reaching two such \(z\)'s would reach the two
associated incomparable leaves \(x\) on its unique shortcut
trajectory, which would contradict their antichain property.
All \(z\)'s reach the nonperiodic \(a\), so partition
comparability after that root is excluded as well. If
predecessors are taken in the ordinary map, visits to
the odd \(z\)'s coincide with shortcut visits and the
same conclusion holds. Thus at most \(B\) candidates
\(z\) have any predecessor at most \(B\). Choose one
of the remaining candidates.

Since \(z+1\) is divisible by \(3^{k+1}\), put
\[
 y_i=(2/3)^{k-i}(z+1)-1,\qquad 0\le i\le k.
\]
These are positive odd units, \(y_k=z\), and each of the
\(k\) successive accelerated exponents is exactly one:
\(y_{i+1}=(3y_i+1)/2\) is odd. All the \(y_i\) are
nonperiodic and reach \(a\) and then one. Their full
predecessor sets are contained in that of \(z\). Thus
they all have the uniformly small correction in (1).
Choose any legal odd unit parent \(p\) of \(y_0\) with
\(p>y_0\). The actual supplied finite segment can start
with \(p,y_0,y_1,\ldots,y_k\), so each of the displayed
targets has a specified observed parent. These are actual
positive integers on a convergent trajectory. Selecting
one of the candidates by the disjointness argument is
existential and requires no global decision about the
orbits of starts at most \(B\).

## The width obstruction

For each real \(1<W<6\) there is one such fixed finite
segment for which no common ordinary clock works at
every target \(y_i\) from source band \([X,WX)\), for
any \(X>0\). This holds even when all parent choices
are admitted. Thus it also holds for the corresponding
off-parent marks.

Indeed, if \(v\) reaches \(y_i\) in ordinary time \(t\)
with \(j\) odd departures, the exact affine identity is
\[
 2^t y_i=6^j vP(v;y_i).
\]
Hence, on the circle of length \(\ln6\),
\[
 t\ln2+\ln(y_i/X)
   \ \in\ [0,\ln W+\varepsilon]\pmod{\ln6}.
 \tag{2}
\]
This is a necessary condition on every possible source
in that band, with no restriction on its elapsed clock.

The real number \(\ln(3/2)/\ln6\) is irrational. For a
rational value \(p/q\) with \(q>0\), unique factorization
in \(3^q/2^q=6^p\) would require both \(p=q\) and \(p=-q\).
Choose \(\varepsilon>0\) with \(3\varepsilon<\ln6-\ln W\).
Density of this irrational rotation gives a finite \(k\)
such that the points \(i\ln(3/2)\bmod\ln6\), \(0\le i\le k\),
have every circular gap less than
\(\ln6-\ln W-3\varepsilon\). Use this \(k\) in the preceding
construction, with \(y_0\) sufficiently large that
\(1/y_0<\varepsilon\). The observed heights satisfy
\[
 0\le \ln(y_i/y_0)-i\ln(3/2)
   =\ln\!\left(1+\frac{1-(2/3)^i}{y_0}\right)
   <\varepsilon .
\]
Therefore every circular gap of the actual phase set
\(\{\ln(y_i/y_0)\bmod\ln6\}\) is less than
\(\ln6-\ln W-\varepsilon\). In fact an empty arc in the
actual set, shortened by \(\varepsilon\) at each end,
is empty in the ideal set. The actual phases cannot all
lie in an arc of length \(\ln W+\varepsilon\), since
its complementary open arc would be too long.
Translation by \(t\ln2+\ln(y_0/X)\) does not change
this property. Thus (2) cannot hold at every target
simultaneously.

For the dyadic octave \(W=2\), two targets suffice.
Choose \(k=2\) and compare \(y_0\) and \(y_2\) only.
For \(y_0\ge5\) their ratio lies in \((9/4,5/2]\), so
the phase separation lies strictly between
\(\ln2+1/32\) and \(\ln6-\ln2-1/32\).
Take \(B=2^{325}\). Formula (1) at \(R=65\), divided
by three, is less than \(1/32\) by exact rational
arithmetic. No translate of these two phases lies in
a common arc of length \(\ln2+1/32\), proving the
two-target claim. The intermediate target \(y_1\)
is simply another point on the supplied segment.

This obstruction concerns an identical ordinary clock
at all targets. A comparison that adds each target's
observed suffix time changes the phases. In particular
for the observed \(k\) ones the relative shift \(2k\)
nearly cancels the phase difference, since
\(2^{2k}(3/2)^k=6^k\). The result does not forbid that
alternative synchronization.

## Relation to exact-clock catalogues

The ratio-six obstruction also precedes any mask or peak
constraint. Matching lower bounds on wider source bands
come from choosing an inverse row with the required
exact ordinary time. In that construction adjacent
nominal radii differ by six. The finite anchor argument
uses all actual paths and supplies distinct guarded sources
with no assumption that the targets are arbitrary residues.
[Exact finite synchronized anchor construction](FINITE_SYNCHRONIZED_ANCHORS_EN.md)

Leen's exact-clock histogram paper already derives empty
central clock bins in a narrow source window from the
ordinary clock lattice and a restricted correction support.
The present use is simultaneous across actual targets
on one supplied trajectory. The frozen orbit packing
makes the support bound uniform over every finite path
to these high-minimum targets. Irrational rotation then
excludes every shared clock, every source scale, and all
band ratios below six. No local histogram limit is needed
for this obstruction.
[Leen, *Collatz teeth*, Theorem E and ordinary-clock paragraph](https://doi.org/10.5281/zenodo.23252397)
