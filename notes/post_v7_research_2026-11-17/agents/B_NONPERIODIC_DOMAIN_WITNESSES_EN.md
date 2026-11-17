# Nonperiodic witnesses for every finite ternary unit condition

17 November 2026. Elementary paper construction, checked by the construction
and adversarial agents. No external density or routing theorem is used.
The modular mechanism is classical; the purpose is to check the domain
of the inverse-weight obstructions, not to claim a new routing primitive.

## Explicit witnesses

For every integer `m>=1`, put

`n_m=(13*4^m-1)/3`.

This is a positive odd integer and its actual Syracuse exponent is `2m`,
since `3*n_m+1=13*2^(2m)`. Thus

`n_m -> 13 -> 5 -> 1 -> 1`.

As `n_m>=17`, it is nonperiodic. Some `n_m` are divisible by three
(for example `n_2=69`); the unit condition is imposed by the prescribed
residue in the next paragraph and is not automatic for every `m`.

Fix `r>=1` and a unit residue `a` modulo `3^r`. The elementary lifting
identity `nu3(4^h-1)=1+nu3(h)` shows that4 has order `3^r` modulo
`3^(r+1)`, and hence generates its subgroup of units congruent to1
modulo3. Both `(3a+1)/13` and its denominator inverse are in that
subgroup. Consequently one can solve

`4^m=(3a+1)*13^(-1) mod3^(r+1)`.

Adding multiples of `3^r` gives arbitrarily large positive solutions `m`.
Their `n_m` satisfy `n_m=a mod3^r`; therefore they are positive odd
nonperiodic units in the required ternary class. No height or valuation
efficiency is asserted: the exponent may grow exponentially with the
number of prescribed ternary digits.

## Inverse rows on the nonperiodic domain

Let `D` be the positive odd nonperiodic units. Every unit parent of a
point in `D` also belongs to `D`, because a periodic source has only
periodic forward images. Therefore the inverse operator restricted to
`D` has exactly the full unit-parent rows at every target in `D`.

The explicit witnesses above realize every finite ternary class in `D`.
In particular they realize every exact depth `k=nu3(n+1)` and the
`2 mod9` targets needed by the valuation-profile row argument.

For its return row, prescribe for each `k>=1`

`nu3(2n+1)=k+1`.

This is a finite ternary condition, requiring a class modulo `3^(k+2)`.
It forces `n=4 mod9`, so the construction supplies such a target in `D`.
Its actual exponent-two parent

`x=(4n-1)/3`

is a positive odd unit, belongs to `D`, and satisfies
`nu3(x+1)=nu3(2*(2n+1)/3)=k`. Also `x=1 mod8`, since an odd `n=1 mod3`
has the form `6h+1` and then `x=8h+1`.

Thus every target and parent used in the proof of the `131/84` barrier
for uniformly positive bounded profiles `h(n)=F_(nu3(n+1))` can be chosen
within `D`. The same scalar row consequences hold there. The paper
barrier therefore remains valid if its operator hypothesis is assumed
only on the nonperiodic unit domain. The existing Lean real-sequence
core is unchanged; this explicit arithmetic/domain bridge remains a
paper proof.

Likewise, the bounded-weight lower pressure `q>=3/2` and its strict
finite-ternary-resolution variant can use nonperiodic witnesses near
`-1 mod3^(L+1)` from this construction. Their selected inverse exponent-one
chains remain within `D`. These obstructions do not rely on testing an
unknown cycle or assuming that every unit converges.

This does not eliminate the inverse-weight hypothesis or construct a
superharmonic function. It only verifies that restricting to the domain
actually used by the minimal programme does not evade these particular
weight obstructions.

## The witnesses can lie inside one supplied nonperiodic basin

There is also a basin-local version. Given any positive odd nonperiodic
unit `b`, choose one actual unit parent `R=1 mod3` by the following finite
table:

| b mod9 | 1 | 2 | 4 | 5 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- |
| e | 2 | 1 | 6 | 3 | 4 | 5 |

Set `R=(2^e*b-1)/3`. The table checks positivity, oddness, `R=1 mod3`,
and the exact relation `S(R)=b`. In particular `R` is nonperiodic.
Replacing13 by this `R` in the construction gives

`n_m=(R*4^m-1)/3 -> R -> b`.

The same elementary subgroup argument realizes every finite unit ternary
condition among these actual ancestors. All their unit parents remain
in the unit predecessor basin of `b` and are nonperiodic. Therefore the
inverse-row witnesses for the valuation-only and bounded-residue weight
barriers can be confined to this one inverse-closed basin.

This does not provide useful source heights or lower mass: imposing many
ternary digits by this short word can require enormous exponents. It is
a classical qualitative modular construction used only to verify domain
scope. Restricting a proposed bounded valuation-only majorant to one
hypothetical divergent basin does not by itself evade these obstructions.

## Density in any unit basin does not require nonperiodicity

The same table and modular construction work for **every** positive odd
unit root `b`, including a periodic root such as one. The nonperiodicity
assumption above was needed only to label all witnesses nonperiodic.
It was not used to construct `R`, to prove `S(n_m)=R`, or to solve the
finite ternary congruences. Thus the full unit predecessor basin `B(b)`
is inverse closed and has arbitrarily large representatives of every
finite ternary unit class, with no cycle-status assumption.

This is sufficient for pointwise inverse-weight arguments whose only
domain requirements are inverse closure and those unbounded ternary
representatives. It does not remove first-arrival or nonperiodicity
hypotheses from local periodic-piece clocks, hitting-depth identities,
or off-spine source-allocation lemmas. Those are different uses of the
domain.

One must also avoid silently upgrading ternary density to joint binary
and ternary density inside this basin. If a proof needs a source near
`-1` of exact exponent `e>=2`, choose its **target** `y` inside the basin
instead. Put `a_e=-2^(1-e)` and prescribe

`nu3(y-a_e)=k+1`.

This is one finite ternary unit annulus. Its actual parent

`x=(2^e*y-1)/3`

is automatically positive, odd, a unit for `k>=1`, and in the same basin.
Since `y` is odd its exponent is exactly `e`, while

`x+1=(2^e/3)*(y-a_e)`

gives `nu3(x+1)=k`. No unproved simultaneous binary-class density is
needed. Rational ternary anchors are interpreted by denominator inversion
modulo powers of three; their denominators here are powers of two.

## Hitting-depth gauges have zero infimum in every ternary class

Fix a nonperiodic unit root `b`, and write `tau_b` for first Syracuse
hitting depth inside its basin. Repeatedly applying the six-case table
constructs an actual ancestor `R_L=1 mod3` of every desired depth `L>=1`.
Nonperiodicity gives `tau_b(R_L)=L`: a shorter hit would repeat the root
on the displayed forward path. For each desired finite unit ternary class,
the construction `n_m=(R_L*4^m-1)/3` then supplies arbitrarily large sources
in that class with `tau_b(n_m)=L+1`.

Consequently, for each fixed `0<t<1`, the positive hitting-depth weight
`h_t(n)=t^(tau_b(n))` has infimum zero in **every** ternary unit class
within this basin. It admits no positive ternary local lower bound at any
unit point. This gives an explicit reason why the unrestricted positive
majorants in `HITTING_DEPTH_POSITIVE_CONTROLS_EN.md` escape hypotheses
requiring local upper and positive lower bounds away from finitely many
ternary singularities.

The same assertion holds for the known basin of one: first use the
nonperiodic ancestor `13 -> 5 -> 1`, then take arbitrarily deep ancestors
of13 by the preceding argument. Their first depths to one differ from
their depths to13 by the fixed constant two. No unknown termination or
basin-density estimate is used.
