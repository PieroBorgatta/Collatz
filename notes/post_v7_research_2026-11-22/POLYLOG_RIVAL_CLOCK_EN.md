# Polylogarithmic descent before an actual high rival arrival

Paper deduction, 22 November 2026. This uses the proof construction in
Idris Ali Shaik's *Polylogarithmic Descent for Almost All Collatz Orbits
in Natural Density*, manuscript v4.0.2 (4 October 2026), in particular
Proposition 6.4, (6.4), (6.16)–(6.17) and (6.28)–(6.36).
The novelty considered here is the application to the actual off-spine
mass and the lower clock of a high first arrival. The underlying
generic polylogarithmic descent belongs to Shaik. The source is
[the author-hosted full manuscript](https://shaikidris.github.io/polylog/paper/).

Let `a_0=log2(3)/2`, `kappa=1-H_2(log_3(2))`, and
`c_*=2/ln(4/3)`. Use the finite guarded moving-target catalogue
of [the source-prefix mass theorem](PARITY_PREFIX_MASS_EN.md).
Fix `theta>a_0` and a polylogarithmic exponent
`B>3/(2 kappa)`, for example `B=30`.

The following exceptional source set has summable reciprocal mass,
uniformly over the supplied orbit. Outside it, every sufficiently
large source `v` of a **deep** selected arrival satisfying
`n_j >= v^theta` reaches a value below `(ln v)^B` strictly before
the actual first arrival. The time of this constructed visit is

`t = c_* ln v + O_B(sqrt(ln v lnln v))`

with constants also allowed to depend on the chosen threshold
parameters. The same statement holds for the next odd state, as
far as the value and the strict order before the target are
concerned. No restriction on the rival's word complexity occurs.

## 1. The primary shell estimate and placement of its witness

Write `M=floor(log2(v))`. In Shaik's Proposition 6.4 use the
terminal rank `L_M=floor(B log2(M ln2))` for all sufficiently
large `M`. Take `N>2` for the arbitrary-power error and
an orbit-bound parameter `R_M` growing faster than `M^2`.
The proof gives a constructed descent through a sequence of first
passages. Its exceptional fraction on the source band is at most

`C [sqrt((M+2) ln(M+2)/(L_M+1)) 2^(-kappa L_M)
    +(M+2)^(-N)+R_M^(-1)]`.

In particular it is `O(M^(-q))` with `q=kappa B-1/2>1`,
after taking `N>q+2` and `R_M>=M^(q+2)`. This is an estimate
for the specific failure set of the passage construction. The
later parts of the argument use the actual blocks of that
construction, beyond the fact that some good witness exists.

Choose the large-rank factor `r` and tolerance cap `tau` in
(6.28) with

`a_0<r<min(theta,1)` and `r(1+tau)<theta`.

This is permitted by the strict inequalities of (6.28).
The first large-rank block starts at `v` and crosses
`2^floor(r M)` in at most `M` shortcut steps.
The exact deep bound `M<=A`, where `A` is the actual total
shortcut clock of the rival, puts that first crossing through
time `A`. It has height below the target. Thus the crossing
is strictly before time `A`, even if its time equals `M`.

Every subsequent large-rank block starts at a value
`x<=2^floor(rM)` and satisfies the paper's prefix estimate
`T^s(x)<= (sqrt(3)/2)^s x^(1+eta)` throughout its block, where
`eta<=tau`. All these states stay below `v^theta`.
A final small-rank block starts in a shell of rank
less than `S_M=O(ln M)` and lasts at most `S_M` steps.
The elementary per-step bound `T(u)<=2u` puts its entire
height below `2^(2S_M+2)`, also below `v^theta` for large `M`.
Halving at a dyadic endpoint satisfies the same bound.
Thus the first visit to the specified high target cannot occur
anywhere between the first crossing and the constructed terminal
state. The terminal state is actually on the supplied rival
before its first arrival. Its odd part is reached by halving,
which cannot pass through the larger target.

The source-band counting proof is applicable to any marked set
of actual sources, even a test that uses more than `M` future bits:
a band has exactly `2^M` distinct integers, and each reciprocal
is at most `2^-M`. The preceding exceptional fraction is
summable. Deterministic multiplicity pays at most two incidences
per source, or one for an infinite injective observed orbit.
The relative gain bound converts this to at most a finite
constant times `b exp(27)`. The shallow part is paid by
[the quadratic row theorem](TERNARY_DEPTH_AND_FIXED_TOTAL_EN.md).
There is no independence assumption after the first block.

## 2. The resulting lower clocks

For a good rival let `u=T^t(v)<(ln v)^B` be the constructed
physical visit. The homogeneous multiplier through time `t`
is `3^s/2^t`, where `s` counts its odd departures.
Since this is an initial part of the actual first arrival,
its correction product lies in `[1,exp(27)]`.
Using `1<=u< (ln v)^B` and the quantitative clock gives

`s = (c_*/2) ln v + O_B(sqrt(ln v lnln v))`.

For example the identity follows by taking logarithms of
`u=v 3^s 2^(-t) P` and using
`(c_* ln2-1)/ln3=c_*/2`.
The remaining actual segment must climb from `u` to
`n_j`. At an odd step `T(x)+1=(3/2)(x+1)`; at an even
step the shifted value cannot increase. Its number of odd
departures is therefore at least
`ln((n_j+1)/(u+1))/ln(3/2)`. This also lower bounds its
number of shortcut steps.

Writing `A` for the complete shortcut clock and `l` for
the complete odd depth, outside the paid exceptional mass,

`A >= c_* ln v + ln(n_j+1)/ln(3/2)
        - O_B(sqrt(ln v lnln v))`,

`l >= (c_*/2) ln v + ln(n_j+1)/ln(3/2)
        - O_B(sqrt(ln v lnln v))`.

For any fixed positive margin `epsilon`, guarded comparable-target
catalogues entirely below either corresponding coefficient
`c_*+theta/ln(3/2)-epsilon` or
`c_*/2+theta/ln(3/2)-epsilon` times `ln v` therefore have
uniformly finite total relative mass. This conclusion applies
at the given targets, with actual paths and first arrival.
It does not control the catalogue of rivals with arbitrary larger
clocks. It gives no new arrival lower bound.

## 3. Compression of the target set and a minimal-seed corollary

Fix a target-height bound `Y`. For every selected good
deep arrival with `n_j<=Y` and `n_j>=v^theta`, choose
one of its intervening odd states
`z<=(ln v)^B<=theta^(-B)(ln Y)^B`.
The suffix from `z` remains a true positive-length first
arrival at the same target and uses the same different last
parent. All its odd states are units, since the original source
and all its successors are units. By choosing one witness per
index and applying deterministic source multiplicity to these
compressed sources, there are at most
`2 floor(theta^(-B)(ln Y)^B)` such target indices. A single
compressed source may stand for many original sources at one
target. The count of target indices does not estimate that
incoming mass.

If a least divergent unit seed `b` exists, every actual
source reaching its orbit is itself divergent and has no
odd unit iterate below `b`. Hence every such source with
`b<=v<exp(b^(1/B))` must be in Shaik's exceptional set:
a good eventual landing already produces a smaller odd unit.
This argument needs neither comparability with the target nor
placement of the landing before the specified arrival. Its
guarded relative mass on that source range is
`O(b exp(27) (ln b)^(1-q))` as `b` tends to infinity
across the hypothetical family. This follows by summing the
upper binade fractions `O(M^(-q))` for
`M>=floor(log2(b))`. The lower-density input by itself
provides no incompatible mass estimate on that source range.

## 4. Verification scope

Sections 3 and 6 of the primary passage proof were read at the cited
interfaces, including its high-rank prefix bound, the first
crossing order, the low-rank duration and the stated exceptional
fraction. The paper's proof of the quantitative rate rests on its
first-passage counting and finite ballot estimates. The published
external Lean artifact was inspected for exact declarations and
normalizations by the literature agent with no independent compiler
replay. The local deduction of witness placement and the two lower
clocks is on paper.
