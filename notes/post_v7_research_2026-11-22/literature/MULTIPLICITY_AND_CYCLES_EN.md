# When the first-arrival multiplicity can be two

22 November 2026. Paper consequence of determinism and the exact unit
inverse row. It concerns the catalogue guards of the mass bound.

Let S be the odd Syracuse map. Fix a finite actual path
n_0,...,n_J of pairwise distinct positive odd units, with J>=1. For a
positive odd unit v, call an index j eligible when 1<=j<=J and v has
a positive-length actual first hit of n_j whose last parent differs from
n_(j-1). A hit at time zero counts when testing whether the displayed
positive time is the first. There is at most one hit word for a given
pair (v,j), by determinism. A catalogue can impose inverse-prefix
freedom at each target, but the upper argument does not use it.

**Proposition.** If one source has eligible indices j<k, then j is
exactly the first cyclic position of the observed path. The positions
j and k belong to the same positive odd cycle, which has at least two
states. In particular there are at most two eligible indices for each
source. The bound one holds for all finite paths with these guards
if and only if there is no positive odd cycle with at least two states.

**Proof.** Write t_j,t_k for the positive first-hit clocks from v.
If t_j<t_k, the deterministic continuation from n_j reaches n_k
after k-j steps along the observed path. Since n_j,...,n_k are distinct,
the first such hit uses the observed parent n_(k-1), which would make
k ineligible. Equality of clocks is impossible because n_j!=n_k.
Thus t_k<t_j. The source path runs from n_k to n_j, and the observed
path runs from n_j to n_k, so both belong to the same cycle. The
predecessor at time t_j-1 lies on that cycle because t_j-1>=t_k.
If n_(j-1) were cyclic, it would be the same unique cyclic predecessor
of n_j, contrary to eligibility. Hence j is the first cyclic position
of the observed path, since all states after cycle entry are cyclic.
Three eligible indices would make two different positions the first
cyclic position, an impossibility.

Conversely let c_1,c_2=S(c_1) be consecutive, distinct states of a
positive odd cycle. Every cycle state is a unit, since every S-value
is prime to three. Every odd unit c has infinitely many odd unit
predecessors: solve 2^e c = 4 mod 9, using the order six of two
modulo nine, and vary e upwards in the same congruence class. The
positive odd predecessor (2^e c-1)/3 is 1 modulo 3 and its exact
exponent is e. In particular we can choose a noncyclic unit parent p
of c_1 and a noncyclic unit parent v of c_2. Use the observed path
(p,c_1,c_2). The first visit from v to c_2 is at time one, with parent
v!=c_1. Its first visit to c_1 is later, with the cyclic predecessor
as parent, which differs from p. Neither visit occurs at time zero.
Thus one source supplies two eligible indices. Taking a singleton at
each target meets any separate inverse-prefix-free guard.

The same argument gives the factor one on every infinite injective
observed path and on every finite observed path with no visited cycle
of length at least two. The earlier multiplicity-at-most-two Lean
result is valid for arbitrary deterministic maps. The sharper structural
observation and its converse here are paper deductions.
[17 November verification source](../../post_v7_research_2026-11-17/verification/B_FirstArrivalMultiplicity.lean).
