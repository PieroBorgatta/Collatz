# Linear-size peak-bounded actual antichains at a fixed target

22 November 2026. This deduction combines two written results of
Idris Ali Shaik with an exact parity-prefix estimate. Fix an actual
positive odd unit target `y` and its observed odd parent `p`. For any
predetermined source-band masks whose fair proportions `p_M` tend to
zero, and all sufficiently large `X`, there are `c_y X` distinct
odd unit sources, for some `c_y>0`, forming an inverse antichain.
Each source first reaches `y` through an odd parent other than `p`,
all its ordinary states before arrival are at most `X`, and the full
first `floor(log2 v)` departure bits at the source `v` belong to the
actual arrival and avoid its mask. Its ordinary first-arrival time
can also be required to be `c_0 ln X+o(ln X)` uniformly across the
chosen family, with `c_0=3/ln(4/3)`. The conditional lower constant
can depend on the target, the chosen entrance and the fixed
parameters. The mask influences the onset.

The cardinality is an asymptotic lower bound with a fixed target.
The new argument is a paper deduction. Its two analytic inputs are
external even where the source projects verify closely related Lean
declarations. For the quantitative shell and terminal-clock details
the written proofs are used.
[Shaik, *Positive density of Collatz convergence at every rate above 3/log(4/3)*, Theorems I.2 and 10.10](https://doi.org/10.5281/zenodo.22871622)
[Shaik, *Polylogarithmic Descent for Almost All Collatz Orbits in Natural Density* v4.0.2, Proposition 6.4](https://shaikidris.github.io/polylog/paper/)

## Height bound with positive density

Choose a legal odd unit parent `a` of `y` different from `p` and
outside the forward orbit of `y`. Among any twelve consecutive
exponents there are four legal unit parents and at most one can
lie on that orbit. Thus `a` is nonperiodic. Its ordinary path to
`y` is a fixed finite terminal segment. A visit to `a` followed
by that segment cannot have visited `y` earlier, because that
would put `a` on the forward orbit of `y`.

Put `c_0=3/ln(4/3)`. Choose a fixed `epsilon>0` with
`epsilon ln 4<1`, for example `epsilon=1/4`. The fixed-target
theorem guarantees lower density `d_a>0` of integers that reach
`a` in at most `(c_0+epsilon)ln v` ordinary steps. Its constant
is fixed independently of `epsilon`. For large `T`, there are
at least `(d_a/2)T` such `v<=T`. Replace `d_a` by the smaller
positive constant `d=d_a/2` for the counting argument.

For the polylogarithmic result choose a fixed `B>1/(2 kappa_*)`
and terminal rank `L_M=floor(B log2(M ln 2))` on the shell
`[2^M,2^(M+1))`. Use a fixed constant `R>=4` for `R_M`.
Proposition 6.4 bounds the exceptional fraction by
`C/R+o_M(1)`, with `C` independent of `R`. Shell summation
gives at most `(C'/R+o(1))T` exceptions below `T`. Increase
`R` so this is at most `dT/8` for all large `T`.

On each surviving source the construction has an ordinary witness
at time `ell=c_0 ln v+O(sqrt(ln v lnln v))` of height at most
`(ln v)^B`, with all earlier ordinary heights at most `Rv`.
If the visit to `a` occurs later, the remaining ordinary time is
at most `epsilon ln v+O(sqrt(ln v lnln v))`. Each ordinary
step multiplies a positive value by at most four. Thus every
value between the witness and such a visit is at most
`v^(epsilon ln 4+o(1))=o(v)`. If the visit occurs before
the witness, its entire path is already in the height bound.
Appending the fixed segment to `y` gives total height at most
`RT` for all large `T`.

## Remove long dependence among large sources

Retain sources `v>=dT/8`. To get positive odd units, remove
the inputs with `nu_2(v)>J_2`, and after stripping their at
most `J_2` halvings let `s` be the resulting odd number.
For `3|s` remove those with `nu_2(3s+1)>J_3`, and replace
every remaining such `s` by its next odd state. The removed
counts are at most `T/2^(J_2+1)` and
`T/2^J_3+J_2+1`, respectively, by summing the corresponding
dyadic progressions for each initial halving count. Choose
fixed `J_2,J_3` so each removes at most `dT/8` for all
large `T`. All normalized odd starts `u` are units with
`u>=bT` for a constant `b>0`, for example
`b=(d/8)2^(-J_2-J_3)`. For each `u`, there are at most
`(J_2+1)(J_3+1)` original starts, by solving separately for
each number of initial halvings and each later odd valuation.
The bounded preprocessing takes place before the first `a`
or `y` for all large `T`, since its values are bounded below
by a fixed multiple of `T`. The normalized paths preserve
the ordinary height cap.

For comparison among the resulting sources, impose one further
condition on the original `v`. In the notation of Shaik's
proof, for the first `M` shortcut departures let
`F_j=3^s_j / 2^j`, where `s_j` is the number of odd bits
before time `j`. Fix `0<theta<1` and set
`r_theta=((1/2)^theta+(3/2)^theta)/2<1` by strict concavity.
On a full dyadic band the first `M` bits are exactly fair.
Thus the probability that `F_j>=b/8` for some `J<=j<=M`
is at most `(8/b)^theta r_theta^J/(1-r_theta)` by a union
bound and Markov's inequality. Its natural upper density
is at most twice this bound by counting full bands and rounding
up the last incomplete band. Take a fixed `J` large enough
to remove at most `dT/8` sources below every large `T`.

The first high block of the polylogarithmic construction lasts
at most `M` shortcut steps, and its multiplicative affine correction
factor is at most two. On a retained path, all its shortcut values from the `J`-th
step onward are below `(b/4)T`, and the inserted ordinary states
are at most twice the following shortcut state. Every later
high block is at most `2*2^(r(1+tau)M)` in the ordinary clock,
with `r(1+tau)<1` by equation (6.28). The low blocks are
polylogarithmic in `v`. Both latter bounds are `o(T)`.
After the witness the earlier crude fourfold estimate also
gives values `o(T)` until `a`, and the terminal segment to
`y` has fixed height. Consequently no retained trajectory
contains a state of height at least `bT` after `2J+2` ordinary
steps and before arrival. This remains true relative to the
normalized start, since normalization only removes initial
steps.
[Shaik, Proposition 6.4, equations (6.28) and (6.31)–(6.34)](https://shaikidris.github.io/polylog/paper/)

## Antichain, genuine full source bits and mass

Set `T=floor(X/R)`. The normalized starts number at least
a fixed positive constant times `T` and lie in `[bT,X]`.
On the way to `y` each passes `a` and uses its off-parent
edge. The shortcut inverse order is the order of being met
subsequently on these actual paths before arrival. A chain of
distinct selected starts has length at most `2J+3`, because
every step to another selected start costs a positive ordinary
step and their heights are all at least `bT`. Assign each
start the maximum chain length ending there. Starts of equal
rank are pairwise incomparable. A largest rank class is an
inverse antichain of size a fixed positive multiple of `X`.

The arbitrary masks can be removed before ranking. Exact fair
parity coding on each aligned band makes their union have
natural density zero whenever `p_M -> 0`. Shallow words also
have negligible count. With `y` fixed, the condition
`3^k<=2^floor(log2 y)` permits only a fixed number of depths
`k`, and peak `X` bounds each odd exponent by `log2(3X+1)`.
Thus their finite count is bounded by a fixed power of
`1+ln X`. Removing both sets leaves linear cardinality.
The complementary depth gives `floor(log2 u)<=A` exactly,
where `A` is the actual shortcut arrival duration. The full
source prefix therefore belongs to the actual word.
[Source-band mass and the exact deep clock](../PARITY_PREFIX_MASS_EN.md)

The first-arrival correction bound gives each raw gain at least
`exp(-27)y/u>=exp(-27)y/X`. The linear-size antichain has a
positive total raw gain bounded below independently of `X`.
Its guaranteed constant can deteriorate with `y`. This yields
no divergent relative allocation along a supplied orbit.
[Published first-arrival correction bound](https://doi.org/10.5281/zenodo.24284425)

For the asserted near-optimal ordinary clock, the fixed-target
density `d_a` remains valid for every fixed positive `epsilon`
with the same lower constant. Choose a decreasing sequence
`epsilon_T` tending to zero sufficiently slowly, using the
onset at each fixed `epsilon` before moving to the next. The
same counts and height estimates remain valid. Equations (6.32)
and (6.33) identify the polylogarithmic witness as the direct
first passage to its own threshold `2^q_f`, which tends to
infinity. Eventually this threshold is at least the fixed odd
target `a`. Any visit to `a` in the ordinary map is a visit in
the shortcut map as well, so it cannot strictly precede that
witness. The lower time bound is consequently
`c_0 ln v-O(sqrt(ln v lnln v))`, and the upper one is
`(c_0+epsilon_T) ln v`. The normalizations and the final
off-parent step change the time only by a bounded amount.
Every retained start has height between `bT` and `RT`, so
this gives the claimed clock with `ln X` up to bounded offsets.
[Shaik, fixed-target density Theorem I.2](https://doi.org/10.5281/zenodo.22871622)
[Shaik, polylogarithmic Proposition 6.4](https://shaikidris.github.io/polylog/paper/)

## A sharper clock and density dependence with Leen's limit law

Leen's every-target corollary, in its ordinary-clock form,
gives a Gaussian window for the fixed target `a`. If `d(a)>0`
is its ordinary basin density, the count of odd sources at
most `T` arriving within one normalized standard deviation
of `c_0 ln v` is asymptotic to
`(d(a)/2)(Phi(1)-Phi(-1))T`. Indeed, odd `a` satisfies
`tau_a(2v)=1+tau_a(v)` for ordinary hitting times. The
normalization changes the threshold by `O(1)` on the even
lifts. The continuity of `Phi` shows that the even part
gives exactly half of each limiting cutoff probability.
Taking the difference between normalized cutoffs `-1,1`
gives the stated window. The fixed-target density results
above ensure the required positivity for a unit `a`.
[Leen, *Brownian motion in Collatz orbits*, Corollary Every target and Remark The ordinary clock](https://doi.org/10.5281/zenodo.23252395)

Select this odd basin subset instead of the positive-density
start set in the proof above. Use `b` a sufficiently small
absolute multiple of `d(a)`, remove sources less than `bT`,
and choose `R` with `C'/R` sufficiently small compared with
`d(a)`. There is no need for the two valuation censuses.
An odd source `s` divisible by three may instead be replaced by
the odd unit `u=4s+1`. This replacement is injective among
the nonunit starts and has the same next odd state, since
`3u+1=4(3s+1)`. In ordinary time it inserts two initial
even states and then follows the same path. Their heights
are at most `12T+4` when `s<=T`. A unit source is retained
unchanged. The combined multiplicity is at most two and all
sources are at most `5T`. Increase `R` to at least `16`.

The comparison rank has `O(1+ln(1/d(a)))` possible values.
Indeed the fair-tail exceptional fraction is at most
`2(8/b)^theta r_theta^J/(1-r_theta)`, and is small
compared with `d(a)` for a sufficiently large
`J=O(1+ln(1/d(a)))`. The source replacement delays the
rank bound by at most two ordinary steps. Taking the
largest rank and removing the same zero-density masks and
shallow paths gives antichain cardinality at least a positive
absolute constant times `d(a) T/(1+ln(1/d(a)))`. Since the
individual gain is at least `exp(-27)y/(5T)`, the raw mass
at `y` is bounded below by a positive absolute constant times

`y d(a)/(1+ln(1/d(a)))`.

All these arrivals have ordinary clock `c_0 ln X+O_y(sqrt(ln X))`.
The near-optimal placement here already comes from Leen's fixed
target limit. The new use is its combination with the independent
path height and short comparability control. One exact arrival clock
also supports order `X/sqrt(ln X)` of the sources, with a constant
depending on `y`, by choosing a largest clock class. This exact-clock
subselection loses the corresponding factor in the raw gain bound.

The original Krasikov–Lagarias linear program is a separate
source of power-growth antichains through the positivity and
monotonicity transfer. Its auxiliary finite feasibility avoids
both Shaik analytic inputs. The present argument gets linear
cardinality and removes all masks with vanishing fair proportion
without programming any extra word. It gives no prescribed
exact clock or marked arbitrary positive-fraction prefix
subset. [Krasikov–Lagarias, Theorem 2.2 and Table 2](https://arxiv.org/abs/math/0205002)

A second session reader independently checked Shaik's two input
interfaces, the placement of the path bounds, the valuation
censuses, and the final antichain and prefix guards.

The joint terminal-label and ordinary-clock theorem in Leen's full
Brownian manuscript allows fixed parity exclusions to be charged
relative to the off-parent density increment. Combined with the
same height analysis, it gives an absolute linear coefficient
times the increment and an absolute peak factor. The [off-parent
density deduction](OFF_PARENT_DENSITY_CATALOGUES_EN.md) records
that stronger fixed-target result and its common-cutoff application
to a finite segment.
