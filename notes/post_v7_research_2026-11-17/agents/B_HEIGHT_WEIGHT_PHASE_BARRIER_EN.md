# A height factor times one valuation phase cannot be inverse-superharmonic

17 November 2026. Paper proof proposed by the coordinator and checked by
the adversarial agent. This is a restriction on positive inverse-operator
majorants, not a no-go theorem for all forward Lyapunov functions,
two-path cost potentials, or source-dependent constructions. No new Lean
declaration is asserted in this note.

## Precise operator and height premise

For a positive odd unit `n`, its unit parents are the positive odd units
`x=(2^e*n-1)/3` with exact exponent `e>=1`. The edge gain is `3/2^e`.
The inequality `K H<=q H` means that **every finite parent subsum** at
each target is at most `q*H(n)`. Equivalently one may use the extended
nonnegative sum and require a finite upper bound. A real-valued `tsum`
without a summability premise is not an adequate definition: its default
value for a nonsummable series must not turn the inequality vacuous.

Let `W(n)>0` be a height factor. Assume that for some real `alpha`,
under every fixed rational affine change `x=a*n+b` needed below,
where `a>0` and the rational offset `b` may have either sign, with
`x,n` positive odd integers tending to infinity,

`W(x)/W(n) -> a^alpha`.

It is enough to assume these limits along the specific unbounded ternary
classes used in the proof. This explicit premise avoids importing a
general regular-variation theorem or unstated regularity assumptions.

For any positive real profile `F_k`, define

`H(n)=W(n)*F_(nu3(n+1))`.

Neither boundedness nor a uniform floor for the profile is assumed.
The majorant `q` is one finite real constant, uniform in the target.

## Theorem

If `alpha<1` and `K H<=q H` pointwise, then

`q >= (3/2)^(1-alpha) > 1`.

If `alpha>=1`, no finite uniform `q` is possible.

Consequently no such positive profile makes `H` inverse-superharmonic
(`K H<=H`) for any real `alpha`.

The statement is valid on all positive odd units, on the nonperiodic
unit domain, or inside any one inverse-closed nonperiodic unit basin.
The required unbounded ternary witness classes in those restricted
domains are constructed in `B_NONPERIODIC_DOMAIN_WITNESSES_EN.md`.
Only the selected parents, which stay in the same domain, are used.

## Proof for alpha below one

Positivity of one parent contribution forces `q>0`. Fix `k>=1` and
choose arbitrarily large targets `n=4 mod9` whose exponent-two parent

`x=(4n-1)/3`

has `nu3(x+1)=k`. The target phase is zero. Their single edge gives

`q*F_0 >= (3/4)*[W(x)/W(n)]*F_k`.

First hold `k` fixed and send `n` to infinity in this prescribed class.
Since `x/n -> 4/3`, the height premise yields

`F_k <= q*(4/3)^(1-alpha)*F_0`.

This is a uniform finite upper bound for all `k>=1`; the constant after
taking each fixed-class limit does not depend on `k`.

Next fix a positive integer `L`. Choose arbitrarily large roots `n`
with `nu3(n+1)=L+1`, and follow `L` genuine unit inverse exponent-one
edges. Their leaf `y` has phase1 and the exact relation

`y+1=(2/3)^L*(n+1)`.

Iteration of the single-edge majorant gives

`q^L*W(n)*F_(L+1) >= (3/2)^L*W(y)*F_1`.

Hold `L` fixed and let the root tend to infinity. The height premise
therefore gives

`F_(L+1) >= [((3/2)^(1-alpha))/q]^L*F_1`.

The uniform upper bound from the return edge and `F_1>0` make growth
with a base greater than one impossible. Only now let `L` vary. This
proves `q>=(3/2)^(1-alpha)`, and the final strict inequality follows
from `alpha<1`.

No bound uniform in a moving chain length was obtained by interchanging
limits: the root limit is taken separately for every fixed `L`, and the
resulting profile inequalities are then considered as `L` grows.

## Proof for alpha at least one

Choose targets `n=4 mod9` tending to infinity. For every `r>=1`, the
exponent `e=6r` gives an actual unit parent

`x_e=(2^e*n-1)/3`

of phase zero, the same phase as the target. Fix any integer `J>=1`.
The finite subsum over exponents `6,12,...,6J` gives, after cancelling
the positive `F_0*W(n)`,

`q >= sum_(r=1..J) (3/2^(6r))*[W(x_(6r))/W(n)]`.

Take the root to infinity while `J` remains fixed. The affine limits
give

`q >= sum_(r=1..J) (3/2^(6r))^(1-alpha) >= J`.

The last inequality uses `alpha>=1` and `3/2^(6r)<1`. Since `J` was
arbitrary, no finite `q` can satisfy the majorant. This proof uses only
finite parent sums and finite sums of limits; no infinite parent series
is interchanged with a limit.

## Concrete power and logarithmic factors

For any real `alpha,beta`, the positive height weight

`W(n)=(n+1)^alpha * [log(n+3)]^beta`

satisfies the stated affine limits. Indeed, when `x=a*n+b` with fixed
`a>0`, `(x+1)/(n+1)` tends to `a`, and
`log(x+3)/log(n+3)` tends to1. The latter follows by subtracting the
two logarithms: their difference tends to the finite number `log(a)`
while the denominator tends to infinity. Continuity of real powers on
positive arguments gives the required ratio limit.

Thus adding a fixed power of logarithmic height to a pure-power
height/valuation-phase ansatz does not produce a positive inverse
superharmonic majorant. At the critical power `alpha=1`, a negative
logarithmic factor can make individual fixed-root parent series
converge; that does not evade the uniform-target finite-subsum argument.
It is therefore important not to justify the logarithmic extension by
the simpler fixed-root divergence argument alone.

For `W=1`, the separate exact-row theorem strengthens the elementary
lower bound `q>=3/2` to `q>=131/84`; its positive-profile bootstrap has
a checked real-sequence core. That quantitative refinement is not
required for the present impossibility of `q=1`.

## What remains outside the theorem

The external canonical or superharmonic trace need not factor into a
height weight and this one valuation phase. A function depending on
finer ternary information, nonseparable height-phase data, or other
arithmetic features can escape this result. The theorem also does not
exclude nonpositive functions, target-dependent majorants, arbitrary
forward ranks, or potentials accounting for companion replacement.

The pressure and finite-subsummation mechanisms have substantial
precedents. The literature comparison is separate; no claim of priority
is made for the general positive-kernel principle. The narrow contribution
is this explicit ansatz obstruction with all positivity, domain and limit
guards stated.
