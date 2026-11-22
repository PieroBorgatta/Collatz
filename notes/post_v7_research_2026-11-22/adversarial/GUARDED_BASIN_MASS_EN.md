# Guarded first-arrival mass from the external predecessor floor

22 November 2026. Paper consequence of an external pointwise
predecessor estimate. This gives a mass bound for inverse-prefix-free
catalogues of actual unit arrivals. The elementary local prefix and
ternary-row bounds have different hypotheses and do not use this
estimate.

## Statement and external input

Use the unit Syracuse map \(S\) and a supplied finite injective segment
\(n_0=b,n_1,\ldots,n_J\). At each target \(n_j\), \(1\le j\le J\),
take finitely many actual arrivals from odd unit sources \(v\).
Each path reaches \(n_j\) for the first time, including the time-zero
test, and its last odd parent differs from \(n_{j-1}\). Require
inverse-prefix freedom separately at each target. In forward terms,
no source selected at \(n_j\) occurs on another selected source's
path before the first arrival to \(n_j\).

Let \(\mathcal P(u)\) be the basin of predecessors of \(u\), with a
visit at time zero allowed, and \(d_*(u)=\underline d(\mathcal P(u))\)
its lower natural density. Ordinary and shortcut basins agree for
odd targets. Let \(c>0\) be Fourier Wren's constant in paper 10/v3
Theorem 1, giving \(\#(\mathcal P(v)\cap[1,X])\ge cX/v\) for
\(3\nmid v,\ X\ge v\). This paper cites the averaged joint mixing
estimate (J) of Weaver's #5/v3 and Wren's #6/v2. Its Corollary 3.6
already proves a reciprocal bound \(1/c\) for any globally
incomparable collection of units. The contribution below is the
reduction from moving-target guarded arrivals to such antichains.
[Wren, A uniform linear lower bound for Collatz predecessor counts, Theorem 1 and Corollary 3.6](https://rstation.ai/problems/collatz/papers/10)

If the observed segment has no periodic state, the catalogue satisfies
\[
 \sum_{w,j}\Gamma(w,j)
 \le \frac{b e^{27}}c\,
 \underline d\big(\mathcal P(n_J)\setminus\mathcal P(b)\big)
 \le \frac{b e^{27}}c\big(d_*(n_J)-d_*(b)\big).
\]
For an arbitrary finite injective segment, there are at most three
globally incomparable groups of tagged source incidences. In particular
\[
 \sum_{w,j}\Gamma(w,j)\le
 3b e^{27}d_*(n_J)/c.
\]
If the observed initial state is periodic, one group suffices.
If the observed path starts nonperiodic and enters a cycle
inside the observed segment, the bound can be sharpened to
\[
 b e^{27}\left(
 \frac{2}{c}\,\underline d\big(\mathcal P(n_J)\setminus\mathcal P(b)\big)
 + \frac{\mathbf 1_{\{v_{\rm cyc}\ {\rm selected}\}}}{v_{\rm cyc}}
 \right),
\]
where the final term is read as zero if no cycle root is selected.
Here \(v_{\rm cyc}\) is the unique possible periodic root at the
observed cycle-entry target.

## Comparable sources and periodic entry

Call \(n_c\) the observed first cycle state if such a state appears
in the segment and \(c\ge1\). Only this target has a periodic
value and an observed nonperiodic last parent. Every other
target is either nonperiodic or has its cyclic last parent.
Call those other targets ordinary for this proof.

If a source \(v\) is selected at an ordinary target \(n_j\), then
every predecessor \(x\in\mathcal P(v)\) itself first reaches
\(n_j\) by a different last parent from the observed one. For a
nonperiodic target, a preceding visit would force a return to it.
For a periodic ordinary target, the selected path enters the
cycle at that target from outside it. Any preceding visit by
\(x\) would make all its later states cyclic and prevent it
from passing through \(v\).

An orbit cannot have two such off-parent first arrivals at
distinct ordinary targets. Two periodic ones would require
two different first entries to a cycle. If the earlier observed
index \(i<j\) is nonperiodic, any visit to \(n_i\) must precede
that orbit's first visit to \(n_j\). Otherwise \(n_j\) would
lead back to \(n_i\) and make \(n_i\) periodic. After the visit
to \(n_i\) the supplied segment determines the approach to
\(n_j\), with its observed last parent. This rules out the two
off-parent first arrivals.

Within one ordinary target any two roots on a common ancestor
orbit are comparable on their first-arrival paths. Indeed
both occur no later than that orbit's first encounter with
the target, and neither equals the target. The inverse-prefix
guard excludes this. Therefore all the ordinary-target roots
are globally incomparable, including across different targets.

At the exceptional target \(n_c\), partition the roots by whether
they are periodic. Any two periodic roots are on the same cycle
as \(n_c\), and their first-arrival paths are initial segments
of one reverse cycle arc. Hence the prefix guard allows at most
one periodic root. If two nonperiodic roots have a common
predecessor, that common orbit visits both before its cycle entry.
The earlier root's first-arrival path to \(n_c\) then contains
the later root, which is forbidden. Thus the nonperiodic
exceptional roots form a second globally incomparable group.
The possible periodic root forms a third.

When \(b\) is nonperiodic, the basins of all nonperiodic selected
roots avoid \(\mathcal P(b)\). A common ancestor orbit would
visit \(b\) and the selected root in some order. If it visits
the root before \(b\), the first arrival through \(b\) follows
the supplied segment into \(n_j\). There can be no visit to
\(n_j\) before \(b\), since \(b\) then leads back to \(n_j\)
and itself lies on the cycle. The same last-parent conclusion
holds if the orbit visits \(b\) before the root and the root is
on the supplied path preceding the target. If the root occurs
after the target, the root's arrival would make that root
periodic. Thus both orders contradict selection. All the
basins are contained in \(\mathcal P(n_J)\) since every actual
target continues to \(n_J\).

## Density to gain

If the roots in a group are globally incomparable, their basins
are disjoint. For each sufficiently large \(X\) the external
pointwise bound gives a lower count \(cX\sum_v1/v\) on their
union. Dividing by \(X\) and taking the lower limit gives a
reciprocal bound equal to the containing set's lower density
divided by \(c\). If that set is the difference above, its
lower density is at most \(d_*(n_J)-d_*(b)\) by superadditivity
of lower density on disjoint sets.

For an actual selected word \(w\) at \(n_j\) the homogeneous
gain ratio satisfies
\[
 \Gamma(w,j)=\frac b v\frac{P_{\rm obs}}{P_w}
 \le \frac{b e^{27}}v .
\]
This uses the v7 correction bound on the injective observed
segment and positivity of the rival correction. Summing
within each group proves the bounds.
[V7 finite core, reciprocal packing and gain distortion](../../../paper/v7_sections/finite_core.tex)

The factor three in the graph reduction can occur on an
abstract functional graph. Use a cycle \(c\to f\to d\to c\),
an observed predecessor \(a\to c\), and another branch
\(v\to d\). Observe \(a,c,f,d\). The source \(v\) can be
selected at \(d\) and \(c\), and \(f\) can be selected at \(c\).
The two first-arrival paths to \(c\) are inverse-prefix-free,
while the ancestor \(v\) itself belongs to the three tagged
basins. This is a graph-level sharpness example and does
not assert a corresponding nontrivial Collatz cycle.

The conditional bound covers arbitrary clocks and word
complexities only with the stated prefix guard and cited
predecessor floor. The prefix-envelope and short-depth
mass bounds in this session remain elementary and allow
comparable roots within one target. None of these upper
bounds supplies the lower exit allocation from v7.
