# Arbitrary-source renewal after the critical f=3 and f=4 exits

17 November 2026. Exact paper identities for an inherited companion, not a
chosen-future construction. This note uses the classical valuation-run
formula near the negative anchor -1 in the project's paired coordinates.
It supplies no global amortization, new mass allocation or Collatz proof.
No new Lean declaration or finite word enumeration is used.

## 1. Actual critical coordinates and units

Write `S(n)=(3n+1)/2^nu2(3n+1)` on positive odd integers. A positive odd
output of S is always a unit modulo3, because its numerator is1 modulo3
and the removed power of two is invertible modulo3.

Let x>2 be a positive odd unit, with companion x-2. The companion is
positive odd, but may be divisible by3. Put `f=nu2(3x-5)` and
`u=(3x-5)/2^f`. This u is the **actual next companion state**. It is
positive odd and a unit. The two relevant exact exits are:

| f | actual observed word | observed intermediate states and endpoint | actual companion word |
|---|---|---|---|
|3|111|`4u+3, 6u+5, z=9u+8`|3, ending at u|
|4|112|`8u+3, 12u+5, z=9u+4`|4, ending at u|

All listed states are positive odd units. Exactness follows directly by
multiplying each state by3 and adding1; the remaining quotients are odd.
In the first row `x=(8u+5)/3`; integrality gives `u=2 mod3` and the
source-unit guard is precisely `u=2 or8 mod9`. In the second row
`x=(16u+5)/3`; integrality gives `u=1 mod3` and the source-unit guard
is precisely `u=1 or4 mod9`. Conversely, every positive odd u with the
indicated residue guard gives an actual positive odd unit x in its row.
No arbitrary u is substituted into an original source without these guards.

If x is the original source and x-2 is a nonunit leaf, the displayed first
companion step is its unit repair. It lands at u<x and does not require
an extra unproved predecessor. If x is a later observed boundary, this
local inequality does **not** imply u is smaller than the original source.

More generally, suppose an already legal paired prefix has brought the
observed orbit and one original companion orbit to x and x-2. Appending
these actual steps and the renewals below stays on that same original
companion orbit. There is no reset to a new companion at z. Observed and
companion clocks are different: the critical exit has taken three
observed odd steps and one companion odd step.

## 2. The complete synchronized one-run in the f=3 coordinate

The following statement is valid for every positive odd unit u, whether
or not a particular original x is being used. Set z=9u+8 and

`t=nu2(u+1)>=1`, `r=t-1>=0`.

For 0<=i<=r define

`u_i=3^i*(u+1)/2^i-1`, `z_i=9u_i+8`.

These are the actual states `S^i(u)` and `S^i(z)`. For each i<r both
next exponents are exactly1. All the states are positive odd units.
Indeed, `nu2(u_i+1)=t-i`; while this is at least2, u_i is3 modulo4 and
its next exponent is1. Also

`z_i+1=9*(u_i+1)`,

so z_i has the same binary depth and the same exponent-one step.
The displayed identity is preserved because

`S(9u_i+8)=9*S(u_i)+8`

when those steps both have exponent1. At i=r the common depth is exactly1,
so the companion has an actual next exponent

`g=nu2(3u_r+1)>=2`, `v=S(u_r)`.

Thus r is the entire synchronized one-run: its end is determined from the
supplied u, with no guessed continuation. Positivity makes t finite.
For an original f=3 boundary, `u+1=3*(x+1)/8`, so equivalently

`r=nu2(x+1)-4`.

The initial 111 plus this run is just the classical full exponent-one run
of x, now tracked together with the original companion.

## 3. Exact next renewal after that run

Let `z_r=9u_r+8` and v,g be the actual companion data just defined. Then

`3z_r+1=9*(3u_r+1)+16=9*2^g*v+16`.

Consequently the next observed exponent e and endpoint z' are exactly:

| actual companion g | actual observed e | actual observed z' |
|---|---|---|
|2|2|`9v+4`|
|3|3|`9v+2`|
|4|`4+nu2(9v+1)`|`oddpart(9v+1)`|
|g>=5|4|`1+9*2^(g-4)*v`|

Here `oddpart(a)=a/2^nu2(a)` for a>0. In the first, second and fourth rows,
the quotients after the displayed power of two are odd. In the third row
`9v+1` is positive even, so its remaining valuation is at least1 and must
be removed exactly. Every endpoint is positive odd and a unit; in the
odd-part row the numerator is1 modulo3 and division by a power of two
preserves nondivisibility by3. The companion v itself is positive odd unit.

This is a finite, exhaustive case distinction for the **actual** next
companion exponent. It neither prescribes g nor proves one of the small
rows is forced. It jumps an arbitrarily long supplied synchronized run
without losing the inherited companion, then exposes the next precise
uncertainty.

## 4. The f=4 coordinate has a different one-step renewal

For a supplied positive odd unit u and z=9u+4, take its actual companion
step `g=nu2(3u+1)>=1`, `v=S(u)`. This time

`3z+1=9*(3u+1)+4=9*2^g*v+4`.

The exhaustive next observed step is:

| actual companion g | actual observed e | actual observed z' |
|---|---|---|
|1|1|`9v+2`|
|2|`2+nu2(9v+1)`|`oddpart(9v+1)`|
|g>=3|2|`1+9*2^(g-2)*v`|

The same positivity, oddness and unit proofs apply. In particular the
cancellation row has e>=3. There is no invariant `z_i=9u_i+4` throughout
a companion one-run: one paired exponent-one step changes the constant
from4 to2. It would be incorrect to copy the f=3 synchronized-run assertion
into this row.

## 5. Explicit uncovered classes

Both renewals can reach the coordinate z=9u+2. Its next actual companion
step `g=nu2(3u+1)`, v=S(u), gives

`3z+1=9*2^g*v-2`.

Thus g=1 gives observed exponent `1+nu2(9v-1)` and endpoint
`oddpart(9v-1)`; g>=2 gives observed exponent1 and endpoint
`9*2^(g-1)*v-1`. The integer `9v-1` is positive even. Every resulting
endpoint is again positive odd unit.

The unresolved outputs are therefore explicit rather than suppressed:
variable odd parts of `9v+1` or `9v-1`, and families with an unbounded
power of two multiplying v near the positive or negative anchor. Their
future trajectories are not determined by this classification. In
particular a positive-anchor contraction relative to the current boundary
need not descend below the original observed source after an expansive
paired prefix. A negative-anchor run can force expansion. The earlier
`A_CRITICAL_11_F3_F4_EN.md` examples enter exactly such uncontrolled
classes, and `B_CRITICAL_EXIT_TOWER_BRIDGE_EN.md` reconnects their special
family to the old cancellation tower.

For the full paths from x and x-2, the critical observed and companion
exponent totals agree, while their odd-step counts differ by two. During
the synchronized run this homogeneous ratio stays1/9. After the paired
next step it is exactly

`Omega(companion word)/Omega(observed word)=2^(e-g)/9`,

where `Omega(w)=3^length(w)/2^sum(w)`. This is an intermediate-clock
identity, **not** an incoming Gamma mass: the two endpoints generally
remain different. If an initial nonunit leaf step has been deleted for a
unit repair, its known gain must also be deleted from this ratio.
There is no bounded global cost or positive lower mass consequence.

Finally, the finite inherited-affine-menu observation is just the finite
seed-pool guard in `B_SEED_POOL_GUARD_EN.md`: if a fixed original smaller
unit companion converges, its orbit has finitely many states. A fixed
finite collection of affine maps of those states yields only finitely
many observed values. Such relations can occur only finitely often on an
injective observed orbit. This elementary conditional pigeonhole fact is
not a new impossibility theorem for unbounded registers, new companions,
nonseparable potentials or all finite-state algorithms.

The adversarial collaborator read the complete note and passed the source
residue guards, actual run and terminal exponents, all unit/positivity
conditions, inherited-clock distinction and uncovered outputs. This is a
collaborating-agent check, not independent human review. The valuation-run
mechanism is classical; the contribution here is its exact inherited-pair
renewal table and the explicit boundary it leaves open.
