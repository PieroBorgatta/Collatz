# Actual optimum certificates with unfinished trajectories

24 November 2026. A scan can certify a strict improvement
over the actual first-exit cut without finishing every
trajectory. The bounds use the union of observed integer
edges, exact gain ratios and independent antichain optima
inside the unresolved groups.

Fix the target, excluded parent and source band as before.
Record an arbitrary finite collection of actual forward odd
edges, stopping at the target, excluded parent or another
state with a certified failing suffix. A recorded cycle
disjoint from the marked target and the excluded parent is
also a failing suffix. A physical peak violation already
visible along a recorded path disqualifies its source.
Following the union of recorded edges can extend a source's
known path beyond its own original scan deadline.

Every remaining source ends at the marked target or an
unresolved odd terminal \(u\) with no recorded outgoing edge.
The former have exact marks, weights and comparabilities.
For each unresolved terminal use the forest of its sources
in the observed edges, linked to their nearest future
candidate. Let \(V_u\) be its optimum with weights
\(\Omega_u(v)=3^{m(v,u)}2^{-D(v,u)}\). If a source in this
group eventually acquires the required mark, its weight is
\(\Omega_y(v)=\Omega_u(v)\Omega_y(u)\) and
\(\Omega_y(u)\le y/u\), since all affine corrections are
positive. The same bound is valid if the group fails the
mark or some of its paths exceed the cap later. An actual
antichain obeys every comparability already recorded.

Writing \(V_y\) for the exact marked optimum over the
currently confirmed candidates, the whole actual optimum
therefore satisfies
\[
 V_y\le G_X(R)\le V_y+\sum_{u\ \mathrm{unresolved}}(y/u)V_u.
\]
The same proof uses any valid common upper bound on the
terminal gain in place of \(y/u\). The lower certificate
uses only confirmed targets and their optimal witness.
The upper accounts for every unresolved source. Enlarging
the observed edge graph can only raise the lower bound and
lower the unrounded upper bound. New comparabilities are
additional constraints, weights through extended prefixes
can only decrease as upper weights, and rejection can only
remove candidates. Verified groups that become positive
have the actual weight they were previously upper-bounded
by, with any earlier known comparisons retained.

The first-exit cut itself has a related finite bracket.
Any source with a later observed odd state at or above
\(X\) is excluded from that cut. Sum exact gains of confirmed
cut members. For its upper estimate, also sum the surviving
possible cut gains in each unresolved group, multiplied by
\(y/u\). The cut upper can be compared to the optimum lower
using only their finite observed prefixes.

## Exact replays

The verifier tested three marked target pairs, five dyadic
scales through \(2^{17}\), two cap settings and seven
exploration budgets. Every bracket contains a separate
complete ordinary-map reference, and the output can also
be generated in prefix-only mode. At \(X=2^{17}\), eight
odd steps per source already certify that the actual
optimum beats its first-exit cut at each target, with or
without the ordinary cap \(6X\). Under that cap, sixteen
odd steps per source give a zero-width bracket in all
three cases, via shared prefixes and visible cap violations.
Without the cap the relative bracket widths at 32 steps
are approximately \(0.00638,0.01259,0.05778\), respectively.

Processing each group uses exact dyadic optimization. Only
the final \(y/u\) scaling may have a non-dyadic denominator.
Each unresolved group is rounded up separately at scale
\(10^{15}\) to avoid an unnecessary common denominator.
The executable checks containment and monotonicity with
this explicit rounding allowance.
[Finite prefix replay](verification/check_partial_optima.py) ·
[Full optimum and separate replay](EXACT_REPLAY_EN.md)
