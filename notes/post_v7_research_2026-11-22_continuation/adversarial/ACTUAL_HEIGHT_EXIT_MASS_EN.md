# Reciprocal mass of actual first height exits and thin-cut fibers

22 November 2026. These two paper deductions consume an actual
marked integer catalogue at the scale of its source band. They
give a reciprocal lower bound on genuine odd first height exits,
and an upper bound on the reciprocal cost of a different cut
catching the same source cohort. The latter cut contains an odd
unit whose marked finite arrival frequency is large. A uniform
finite-to-asymptotic comparison converts that frequency into
a density statement.
[Peak-bounded off-parent catalogues](../../post_v7_research_2026-11-22/literature/OFF_PARENT_DENSITY_CATALOGUES_EN.md) ·
[Accelerated reciprocal-cut transfer](../../post_v7_research_2026-11-22/adversarial/ACCELERATED_RECIPROCAL_CUTS_EN.md)

## Actual input cohort

Fix a nonperiodic positive odd unit \(y\) and its specified
odd parent \(p\) under \(S\). Let \(X\) be dyadic and greater
than \(\max(y,p)\). Suppose there are \(m\) positive odd units
\(v\in[X,2X)\) whose actual first arrivals at \(y\) are off
the parent \(p\). Suppose all ordinary values through arrival
are at most \(C_*X\), and every odd value at ordinary time
\(j\ge J_*\) before arrival is below \(X\). Write \(f=m/X\).
The conclusions below are finite in this input. In particular
the labels arise from verified paths.

The earlier asymptotic construction supplies such cohorts,
for every sufficiently large dyadic \(X\), with absolute
\(C_*,J_*\) and \(f\ge c\Delta_{y,p}\), where
\(\Delta_{y,p}=d(P(y))-d(P(p))\).
The height proof gives the bound after \(2J+2\) ordinary
steps before its subsequent rank selection. It applies to
the cohort at that stage. A finite certificate construction
with the same post-prefix height filter may instead be
used with its witnessed fraction \(f\).

## Comparable first odd height exits

Let an odd unit \(u\ge X\) be a first inverse height exit
if its actual path to \(y\) has all subsequent odd states
strictly below \(X\) through \(y\). Replace each \(v\) in
the cohort by its last odd state \(u\ge X\) before the hit
at \(y\). This is such an exit, and
\[
 X\le u\le C_*X.
\]
The elapsed shortcut clock \(v\to u\) is at most \(J_*\)
since its ordinary clock is smaller than \(J_*\). The
inverse shortcut tree has branching at most two. Thus each
\(u\) receives at most \(\sum_{j=0}^{J_*}2^j<2^{J_*+1}\)
sources. At most \(2^{J_*+1}\) arrivals can have their
representative at that same \(u\), even if their clocks
from \(v\) to \(u\) differ. The set \(\mathcal E_X\) of
distinct exit representatives is therefore of size
at least \(2^{-(J_*+1)}fX\).

These representatives form an actual odd inverse antichain.
If one representative is a later state of another before
\(y\), the first one has a subsequent odd state at least
\(X\), contrary to its defining guard. The relation after
\(y\) is excluded by nonperiodicity of \(y\). They still
arrive off \(p\), since \(p<X\) and so cannot be one of
the representatives. Consequently
\[
 \sum_{u\in\mathcal E_X}\frac1u
      \ \ge\ \frac{2^{-(J_*+1)}}{C_*}f,\qquad
 \sum_{u\in\mathcal E_X}\Omega(u\to y)
      \ \ge\ e^{-27}y\,\frac{2^{-(J_*+1)}}{C_*}f .
\]
The second estimate is the first-arrival correction bound
on the actual odd unit paths. The gains relative to the
observed segment from \(b_0\) have total at least a fixed
multiple of \(b_0 f\), since its observed gain to \(y\)
is at most \(y/b_0\).
[Published correction bound](https://doi.org/10.5281/zenodo.24284425)

At a fixed target and observed parent, natural density in
the comparable interval gives at most
\((C_*-1)\Delta_{y,p}X+o_{y,p}(X)\) possible exit
representatives there. Thus the two mass scales just
obtained have matching orders for \(\Delta_{y,p}>0\)
using the earlier asymptotic cohort. The proof concerns
first exits in the full odd unit tree. It allows valuations
beyond any fixed cap. It does not change the finite
certificate for capped power-capacity flows.
[Earlier finite capped first-exit flow](../../post_v7_research_2026-11-22/KRASIKOV_EXIT_CUT_EN.md)

## Thin-cut capture and finite marked frequency

Now also assume \(X\) exceeds the absolute cutoff in
Freelan Lab's Theorem A and that \(y,p<X^{0.9}/2\).
Let \(B_X\) be its finite first shortcut cut at \(y\).
Lift this cut to the accelerated unit tree by replacing
each even cut vertex by all its first odd unit predecessors,
as in the earlier transfer. The lifted cut \(A_X\) is an
antichain, all its heights are at least \(X^{0.9}/2\), and
\[
 \sum_{u\in A_X}\frac1u\le\frac{C_0}{\ln X}.
\]
The proof of Theorem A cuts every finite shortcut inverse
segment by its first crossing of height \(X\). Thus a
cohort source \(v\ge X\) has a shortcut cut vertex on its
finite inverse path from \(y\). An even such vertex has a
next odd predecessor before or at the source, since the
source itself is odd. This is exactly its accelerated cut
representative. Each such representative lies on the
original trajectory, so is at most \(C_*X\), and its
path to \(y\) uses a last parent other than \(p\).

Write \(n_u\) for the number of cohort sources represented
by \(u\), and \(\mathcal D_X\) for the occupied representatives.
They lie in \([X^{0.9}/2,C_*X]\), and \(\sum n_u=m\).
Since
\[
 f=\sum_{u\in\mathcal D_X}\frac{u(n_u/X)}{u}
     \le \left(\max_{u\in\mathcal D_X}u\,n_u/X\right)
              \frac{C_0}{\ln X},
\]
some actual odd unit has \(u(n_u/X)\ge f\ln X/C_0\).
More strongly, discard all representatives with
\(u(n_u/X)< f\ln X/(2C_0)\). Their total represented
count is at most \(m/2\). Thus at least half of the input
cohort passes through finite actual marked ancestors with
that enlarged normalized frequency.

The total raw gain of all occupied thin-cut representatives
as individual sources is at most \(C_0y/\ln X\), from the
same reciprocal cost and the positive affine correction.
This can hold while the input cohort has raw gain of
order \(yf\). A cut intersecting all the paths controls
which ancestors they pass through. Its reciprocal cost
alone does not count the distinct sources above it.
[Freelan Lab #195 v1, Theorem A, Corollary B and Remark 5.3](https://rstation.ai/problems/collatz/papers/195/v1)

## Odd unit density floor inside the marked branch

Apply Weaver's finite predecessor inequality at source
scale \(2X\) separately to each occupied representative.
It applies to every unit target \(u\), uniformly even
if \(u\) is outside the source band. Each cohort source
assigned to \(u\) is among its actual predecessors in
\((X/2,2X]\). Thus
\[
 d(P(u))\ge c\,n_u/X .
\]
No convergence rate for the varying ancestors \(u\)
is needed. The high-frequency subset above is a finite
antichain, so its full predecessor sets are disjoint.
Their total density is at least \(cf\); each satisfies
\[
 u\,d(P(u))\ge c f\ln X,
\]
and each is contained in \(P(y)\setminus P(p)\).
The finite-to-asymptotic comparison charges the actual
observed integer count.
[Weaver #12 v1, Theorem 17](https://rstation.ai/problems/collatz/papers/12/v1)

At fixed \(y,p\) with positive increment, taking
\(f\ge c\Delta_{y,p}\) yields this high-density subcut
at every large \(X\). The older Remark 5.3 already
produces an unidentified shortcut cut vertex with
normalized upper density of order \(\ln X\). The
additional statements here retain the odd unit and
off-parent guards, put a finite height ceiling on
the lifted representatives, and capture a fixed
fraction of the actual cohort by vertices satisfying
the finite frequency inequality. No reciprocal
capacity estimate supplies a divergent allocation
along an arbitrary observed orbit.

## Prescribed first exits at the exact common ordinary clock

The finite synchronized-anchor construction can make its
sources themselves the first odd height exits, when combined
with the same quantitative path filter. Its count and exact
clock survive a further fixed parity prescription. In the
comparable band \([X,16X)\), take an absolute integer \(e\)
large and prescribe the initial shortcut word \(10^{e-1}\).
There is no other odd state before shortcut time \(e\), and
\(F_e=3/2^e\). Require \(F_i\le1/128\) for \(e\le i\le K\).

Conditional on the fixed word, the fair positive martingale
bounds the chance of a violation by \(128F_e\). The balance
count window in the anchor construction still has a fixed
positive conditional fraction. The prefix changes its mean
by an absolute \(O(e)\) and its variance is at most \(K\).
With sufficiently small \(\kappa\), the count-window
failure has conditional probability less than \(1/4\) for
large \(X\). The same argument under the soft biased
construction uses the uniform fractional moment
\(\mathbf E F_{e+j}^\theta\le F_e^\theta\rho_0^j\)
for \(j\ge0\). Thus the cost of the new prescription is
only an absolute factor in the claimed counts.

As before, the unconditioned failures of this late test
for \(K<i\le\lfloor\log_2 v\rfloor\) on the four complete
dyadic bands are \(O(X\rho^K)\). A quantitative path filter
with first-block affine correction at most two then puts
all its shortcut states after time \(e\) below \(X\) in
that block, since \(2\cdot16X/128<X\). Assume the
rest of the path through arrival stays below \(X\) by
the independent later-block and continuation estimates.
Thus the actual start \(v\) is already a first odd
height exit. In particular the near-central exact clock
requires neither projection nor an additional rank step.
With the size and filter conditions of the finite anchor
construction, one gets \(csX/\sqrt{\ln X}\) actual first
exits simultaneously at each supplied target for every
integer clock in its common central window. The same
fixed prefix works with the broad-window first-entry
construction at its \(csX\) count.
[Finite synchronized anchors](FINITE_SYNCHRONIZED_ANCHORS_EN.md)
