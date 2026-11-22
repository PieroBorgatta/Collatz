# Off-parent density increments realized at a common peak scale

22 November 2026. Paper deduction from Leen's Brownian descent law
on arithmetic progressions, with terminal labels, and Shaik's
quantitative descent construction. Fix a nonperiodic positive odd
unit target `y` and its observed odd parent `p`. Define

`A=P(y) \ P(p)`, `Delta=d(P(y))−d(P(p))`.

Here `P` denotes the ordinary predecessor set with time zero, and
`d` is natural density. For every sufficiently large `X` there is
a finite antichain of odd unit sources with first arrival at `y`
through some last parent other than `p`, with size at least
`c Delta X` and all ordinary states through arrival at most `X`.
The constant `c>0` is absolute. The onset can depend on the
fixed target, parent and mask. All sources can avoid any prescribed
complete-band parity masks whose fair proportions tend to zero.
Their ordinary first arrival lies within `O_y,p(sqrt(ln X))`
of `(3/ln(4/3)) ln X`. Their total raw gain is at least
`c' y Delta` with an absolute `c'>0`.

The statement is nontrivial when `Delta>0`. Positivity follows
from individual positive predecessor density at a nonperiodic
off-parent unit, which is a separate external input. The deduction
also holds with its stated value of `Delta` without that positivity
assertion. The earlier [fixed-parent example](PEAK_BOUNDED_ANTICHAINS_EN.md)
uses weaker timing information and gives target-dependent constants.
[Leen, *Brownian motion in Collatz orbits*, v1, Theorems 2–4 and Remark 7.6](https://doi.org/10.5281/zenodo.23252395)
[Shaik, *Polylogarithmic Descent*, Proposition 6.4](https://shaikidris.github.io/polylog/paper/)

Leen's 9 October v1 specifies two written ingredients for this
application. The quantitative timed passage law comes from his
Gaussian stopping-time paper, Theorem 5.3 and Corollary 5.4.
The progression theorem imports Said Duran's Corollary C on
same-count coalescence. It is a written consequence of two
Lean results, and neither this note nor Leen's manuscript
reports an independent build of that dependency. The separate
orbit-sparsity input for Leen's terminal residue statistic is
unneeded because the label here uses Theorem 4(a).
[Leen, timed relative passage](https://doi.org/10.5281/zenodo.23046896)
[Said Duran, written Corollary C](https://doi.org/10.5281/zenodo.23003524)

## The terminal label and the first-arrival clock

Because `p` reaches `y`, `P(p)⊆P(y)`. Their difference is
invariant under the ordinary map above `B=max(y,p)`: an
ordinary step from a larger value cannot remove a time-zero
visit to either marked state. Leen's invariant-set result
gives existence of the densities. Any odd positive source
in `A` that differs from `y` has a first arrival through an
odd parent different from `p`. Conversely, for a nonperiodic
`y`, a first arrival with a different parent cannot visit `p`
before or after its arrival. A later visit would make `y`
periodic because `p` reaches `y` again.

Use the terminal label `1_A` in Leen's joint theorem. For
`v>B` in `A`, its first entry into `[1,B]` is at or before
its visit to `y`. After this entry its future is one of a
finite list, determined by the landing state `u<=B`. Both
the first visit to `y` and first visit to its eventual minimum
occur within a bounded additional number of ordinary steps.
For the latter, all earlier states exceeded `B` and the
minimum of the future is at most `u`. For the former, only
landing states that reach `y` occur on `A`. Thus the two
times differ by `O_y,p(1)` on `A`.

Put `c_0=3/ln(4/3)` and `sigma_6^2=2(ln 6)^2/(ln(4/3))^3`.
Fix a nonempty interval `I` with Gaussian probability
bounded away from zero, for example `[-1,1]`. For every
fixed binary prefix `w` of length `K`, Leen's two theorems
and the ordinary-clock remark give natural density

`2^(-K) Delta P(Z in I)`

of sources in `A` with that prefix and with their normalized
ordinary first hit `(tau_y(v)-c_0 ln v)/(sigma_6 sqrt(ln v))`
in `I`, where `Z` is standard normal. The parity word defines
one exact class modulo `2^K`. The bounded time replacement
uses continuity at the endpoints of `I`. For a word starting
with one, the extra unit condition selects two of its three
refinements modulo `3*2^K`. The progression theorem for this
larger modulus gives joint natural density
`(2/3) 2^(-K) Delta P(Z in I)`. In particular odd unit
sources alone carry one third of the unrestricted Gaussian mass.

## Universal height and comparability constants

Let `T=2^(M+1)` and work on `[T/2,T)`. For the first
`M` shortcut parity bits write `F_j=3^s_j/2^j`, where
`s_j` is the number of ones through departure `j`. In the
fair bit ensemble the positive martingale `F_j` starts at
one. Also for any fixed `0<theta<1`, `E F_j^theta=r^j`
with `r=((1/2)^theta+(3/2)^theta)/2<1`. Choose absolute constants
`R>=16` and `J>=1` so the combined fair probability of

`sup_(j>=0) F_j > R/4` or `sup_(j>=J) F_j >= 1/16`

is less than `1/8`. The martingale maximum bound pays the
first event by `4/R`. A geometric union bound using the
fractional moment pays the second. For every fixed `K>=J`
the two events truncated at `K` are finite unions of fixed
prefixes. Their joint density with the selected label and
Gaussian clock is the fair probability times
`Delta P(Z in I)`. The tail after `K` is bounded on each
complete dyadic band by an absolute exponentially decreasing
function of `K`, even without selecting a label. First
letting `T` tend to infinity for a fixed `K`, and then
letting `K` grow, gives the same bound for the two events
truncated at the actual `M`. The combined exclusions cost
less than one eighth of the unrestricted labelled Gaussian
mass. Restricting to odd unit sources therefore still leaves
a fixed positive multiple of `Delta T`.

In Shaik's Proposition 6.4 proof, the timeout and high
prefix failures have density zero for an arbitrary fixed
polylog exponent strictly above `A_FP`. These are the
first two terms of (6.24), before its additional maximum
exception. The selected `F_j` bound handles that maximum
separately on the current label. The first high block
lasts at most `M` shortcut steps, with multiplicative
correction factor at most two. All its ordinary heights
are at most `Rv`, and after `2J+2` ordinary steps they
are below `T/2` within this block. Later high blocks have
height `O(v^(r_hi(1+tau)))=o(T)` with `r_hi(1+tau)<1`,
and the low blocks are polylogarithmic in `v`. The
ordinary witness has time `c_0 ln v+O(sqrt(ln v lnln v))`.
If the actual visit to `y` occurs later, the chosen Gaussian
clock leaves only `O_y,p(sqrt(ln v lnln v))` additional
ordinary steps. The witness value is polylogarithmic, so
even fourfold growth per step keeps the remaining path
at `v^o(1)=o(T)`. Earlier visits already satisfy the same
height and comparison bounds.
[Shaik, Proposition 6.4 proof and (6.28), (6.31)–(6.34)](https://shaikidris.github.io/polylog/paper/)

## Actual unit sources and finite catalogues

The selected odd unit sources all lie in `[T/2,T)` and have
height at most `RT`. From any selected source, another can
occur before `y` only within the first `2J+2` ordinary steps,
since they are all at least `T/2`. The predecessor poset
restricted to the selected starts therefore has uniformly
bounded chain length. Rank by maximum chain length ending
at each source. Each same-rank class is incomparable, so one
of the finitely many ranks gives an antichain with absolute
proportional size. Any comparison after the first `y`
would make `y` periodic.

Before taking the rank, discard the given parity masks.
Their union has natural density zero by exact fair coding
on complete source bands. Shallow arrivals at fixed `y`
have only a bounded number of odd steps and at height
`RT` have a polylogarithmic number of possible words.
Remove them too. Every remaining word is deep, and the
exact affine inequality supplies every bit of its full
source-band prefix. Taking the largest dyadic `T<=X/R`
gives `T` comparable to `X` by absolute factors. The total
raw gain lower bound follows from the first-arrival affine
correction estimate and `u<T`. Equal ordinary arrival
clocks can further select order `Delta X/sqrt(ln X)`
members, at the corresponding loss in total gain.
[Exact full prefix](../TERNARY_DEPTH_AND_FIXED_TOTAL_EN.md)
[Published first-arrival correction bound](https://doi.org/10.5281/zenodo.24284425)

The linear coefficient has the sharp order in `Delta` for
comparable sources. Fix the absolute `eta=1/(4R)` from the
construction. There are at most `(1−eta) Delta X+o_y,p(X)`
possible starts in `[eta X,X]` with a first arrival through a
different parent, by subtracting the two natural-density counts
for `A`. The word's raw gain is at most `y/u<=y/(eta X)`
because its forward affine correction is nonnegative. Thus
every catalogue in this comparable range has total raw gain
at most `(1−eta)y Delta/eta+o_y,p(1)`. In particular zero
increment implies sublinear width and vanishing comparable
raw mass. For positive increment, the construction and this
bound determine the order of both quantities with absolute
constants and a target-dependent onset.

On any finite nonperiodic distinct observed segment
`n_0=b,...,n_J`, apply this construction at every
`y=n_j` with `p=n_(j−1)` and use one sufficiently large
common peak cutoff `X`. This requires only the maximum of
the finitely many individual onsets. The predecessor sets
`P(n_j)` are nested, so their consecutive differences
`P(n_j) \ P(n_(j−1))` are disjoint. Each selected start
belongs to its own difference, excluding duplicates across
targets. More generally each start's predecessor set lies
in its target's same difference. Otherwise a trajectory
visiting it would previously have met the observed parent
and then `n_j`, before returning to `n_j` on the selected
branch. Nonperiodicity excludes that return. The unweighted gains divided by
their respective observed gains are at least an absolute
constant times

`b sum_j (d(P(n_j))−d(P(n_(j−1))))`.

Thus the realized relative lower mass is a fixed fraction
of `b` times the actual density increment, while avoiding
the prescribed masks and using controlled actual clocks.
The comparable-range upper bound has the same order after
dividing by the observed gains, using the published
first-arrival correction estimate on the observed segment.
The sum of density increments is bounded by one. The
construction uses external limit laws and proves no
divergent relative allocation along a supplied orbit.
[Canonical trace comparison](../CANONICAL_TRACE_SATURATION_EN.md)

## Prescribing additional fixed source marks

One may prescribe a nonempty family of fixed odd prefixes of
one length `K` and either unit class modulo three. The same
passage and terminal-label theorem gives a factor of
`(1/3) 2^(-K)` for each word with that class. In the fair
ensemble after a fixed prefix, the martingale and fractional
moment bounds start with its multiplier `F_K`. Choose the
peak factor `R` larger than 64 times the maximum of its
finitely many prefix multipliers, uniformly over the family.
Choose `J>=K` so
`16^theta F_K^theta r^(J−K)/(1−r)<1/16` for all its words.
The same truncation then leaves a positive fraction of the
jointly marked mass. The resulting width is at least a
positive constant times `Delta X`, where the constant may
depend on the prescribed family. All other guards and the
ordinary clock window remain valid. This is a fixed-mark
result, with no uniform claim for `K` growing with the band.

A second session reader independently checked the exact AP
and terminal-label interfaces, truncation of parity events,
ordinary clock replacement, comparability rank, and final gain
and source guards. The final unit selection uses a progression
of modulus `3*2^K` directly within that same AP theorem.
