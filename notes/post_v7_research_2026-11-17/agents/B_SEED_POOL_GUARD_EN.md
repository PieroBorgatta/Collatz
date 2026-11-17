# A finite pool of retained companion trajectories cannot supply mass

17 November 2026. An elementary deterministic guard, not a novelty claim.
It records a restriction already implicit in the v7 antichain proof and
the existing `SiblingBasins` development. No analytic input is needed.

## Statement

Let `f` be a deterministic map and let `n_j=f^j(b)`, `j>=0`, be an
infinite injective observed orbit. At selected indices `j>=1`, let finite
families of nonempty actual paths end at `n_j`, with last parent different
from `n_(j-1)`, and be prefix-free when read inversely from `n_j`.

Fix any companion trajectory `v_t=f^t(c)`, `t>=0`. Across all the selected
families, at most one selected path can have its source on this companion
trajectory. Consequently, if every source is drawn from the union of `Q`
fixed companion trajectories, there are at most `Q` selected paths.

The trajectories need not be disjoint; overlapping trajectories only make
the bound less sharp. Sources are forward iterates of the fixed seeds,
not arbitrary new predecessors added to their inverse trees.

## Proof

If a companion path never hits the observed orbit, it provides no selected
path. Otherwise let `t0` be its first time on the observed orbit, at state
`n_(j0)`. Thereafter determinism gives

`v_(t0+s)=n_(j0+s)` for every `s>=0`.

Every observed target is nonperiodic: a positive return would contradict
injectivity of the infinite observed orbit. Hence every source that
reaches such a target has a unique hitting time. A nonempty arrival to
any `n_j` with `j>j0` from this companion trajectory has last parent
`n_(j-1)` and is forbidden. No later state of the trajectory can reach an
earlier observed point. Thus a permitted off-spine arrival can occur only
at `j=j0`, and only from sources before `t0`.

At this one target, sources `v_t` with `t<t0` lie on a single chain. The
inverse path ending at a later source is a prefix of the inverse path
ending at an earlier source. Prefix-freeness therefore selects at most
one of them. This proves the first statement. The finite-pool bound
follows by taking the union of the at-most-one contribution from each
fixed companion trajectory. QED.

## Syracuse consequence and scope

For an injective unit Syracuse orbit, first-arrival correction products
give every selected path from source `v` the relative gain bound

`Gamma <= b*exp(27)/v <= b*exp(27)`.

Thus a fixed pool of `Q` retained companion trajectories has total
relative off-spine mass at most `Q*b*exp(27)` and cannot supply the
nonsummable mass required by the conditional v7 criterion. Deleting the
first step to repair a unit source only chooses a later state on the same
companion trajectory; it does not create an additional branch allocation.

All valid alternative paths eventually coalesce with the observed orbit,
so “different eventual-coalescence orbit classes” would be the wrong
criterion. A successful repeated allocation needs new forward-incomparable
seed branches. A controlled change in the *description* of a retained pair
is useful for tracking, but does not automatically supply one.

The infinite injective observed orbit is part of the statement. A finite
observed segment whose cycle status is undecided has the exceptional first
cyclic target discussed in v7, and must not silently be treated by this
simpler argument. The guard also does not limit one companion's use for a
minimum-seed contradiction or a single terminal merger; it limits using a
fixed finite pool as an unbounded source of distinct mass certificates.
