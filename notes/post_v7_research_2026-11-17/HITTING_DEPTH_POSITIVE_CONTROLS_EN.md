# Positive inverse majorants from hitting depth: a calibration

17 November 2026. Paper proof checked by the adversarial agent. This uses
the classical hitting-depth/gauge mechanism. It is a positive control for
the restricted-weight obstructions, not a new convergence theorem or an
originality claim for the general construction.

## A supplied nonperiodic predecessor basin

Fix a positive odd unit `b` which is not periodic under Syracuse iteration.
Let `B(b)` be its positive odd unit predecessor basin, including `b` itself.
For `n in B(b)`, let `tau_b(n)` be the least nonnegative integer `k` with
`S^k(n)=b`. This is finite by the definition of the domain. Every true unit
parent of a basin vertex remains in the basin.

For every edge `x -> n` inside this basin,

`tau_b(x)=tau_b(n)+1`.

Indeed the path through `n` supplies the upper bound. A shorter first hit
from `x` would supply a shorter hit from `n`, except for the possibility
`x=b`. That possibility would make `b` periodic and is excluded. The
identity therefore holds even for parents of the root `b`.

Fix `t>0` and define the strictly positive function

`h_t(n)=t^(tau_b(n))`.

Using the true inverse edge gains `omega_e=3/2^e`, one has exactly

`(K h_t)(n)/h_t(n)=t*(K 1)(n) <= (40/21)*t`.

The last constant is the maximum of the six complete unit inverse rows.
Thus every prescribed `q>0` is a valid majorant constant for some positive
function on this supplied basin: choose `t=21q/40`. In particular a
positive inverse-superharmonic function on one rooted predecessor basin
exists without an analytic mixing theorem.

This does not contradict the valuation-only lower bound, which applies
on the same basin: the hitting-depth function is not required to be a
function of `nu_3(n+1)` or to satisfy the height-scaling hypotheses. When
`t<1`, it has infimum zero. Arbitrarily large depths exist, for example
by repeatedly choosing positive unit parents larger than the current
vertex; nonperiodicity makes all states on such a backward path distinct.

## Why reducing the displayed constant alone buys no unweighted mass

More generally let `h_0>0` on this basin, with `K h_0<=q_0*h_0`, and put

`h_t(n)=t^(tau_b(n))*h_0(n)`.

Then exactly `K h_t=t^(tau_b+1)*K h_0`, so `q_t=t*q_0` is a majorant.
However the normalized edge kernel is unchanged:

`omega_e*h_t(x)/(q_t*h_t(n))`
`=omega_e*h_0(x)/(q_0*h_0(n))`.

Likewise every depth-`k` leaf acquires the factor `t^k` relative to its
root, exactly cancelling the factor `t^k` in `q_t^k`. The conversion of
a weighted inverse-tree bound back to unweighted `Omega` must retain the
leaf weights; discarding their vanishing floor would be an error.
A small majorant constant without a controlled comparison of weights
therefore supplies no new relative-mass allocation or sharper unweighted
shallow bound. The gauge observation is exact, rather than an inference
from a finite numerical experiment.

## The known basin of the fixed point one

The cyclic root needs a separate check. On the unit basin `B(1)`, let
`tau(n)` be the first odd hitting depth of one and again put `h_t=t^tau`.
For `n!=1`, all parents have depth `tau(n)+1`, so

`(K h_t)(n)/h_t(n) <= (40/21)*t`.

At one, its true exponent-two parent is one itself, with gain `3/4`.
Every other unit parent has hitting depth one. The complete unit row at
one is `20/21`; hence

`(K h_t)(1)=3/4+(17/84)*t`.

For example, `t=1/8` gives the uniform majorant

`K h_t <= (521/672)*h_t`, with `521/672<1`.

For strictly positive arbitrary functions on `B(1)`, every possible
majorant constant is strictly greater than `3/4`: the self-parent already
contributes `3/4`, and the different true parent five contributes a
strictly positive extra term. Conversely the displayed family has
majorant constants tending to `3/4` as `t` tends to zero. Therefore the
infimum of all possible positive-function majorant constants on this
basin is exactly `3/4`, and is not attained.

No unproved termination claim is used on either defined basin. Extending
this particular first-hit-to-one definition to all positive odd units
would require every such unit to reach one. No claim is made that an
arbitrary positive global majorant would itself imply that termination
statement.

## Consequence for the research programme

Existence of an unrestricted positive inverse majorant on a known
predecessor basin is too weak a target by itself. A useful proposal must
also give an independently controlled normalization, growth/comparison
bound or physical lower allocation. The session's one-valuation and
height-times-phase obstructions address explicit restricted classes of
such proposals; they do not exclude arbitrary positive arithmetic
functions. These positive controls make that distinction concrete.
