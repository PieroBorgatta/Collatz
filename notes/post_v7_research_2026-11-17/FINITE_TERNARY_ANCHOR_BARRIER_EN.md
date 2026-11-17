# Finite ternary-anchor profiles cannot give an inverse-superharmonic weight

17 November 2026. Paper theorem developed by the coordinator and checked
by the adversarial agent. The target-first construction below is essential
for the restricted-basin statement. No new Lean verification of these
height limits or finite-anchor arguments is claimed.

## 1. Precise class of weights

Let `A` be a fixed finite set of distinct rational anchors, each with a
denominator not divisible by three. Thus every anchor is ternarily integral.
For a rational number with such a denominator, use its usual ternary
valuation, with `nu_3(0)=infinity`. For a positive odd unit `n`, define

`phase_A(n)=(nu_3(n-a))_(a in A)`.

Let `G` be an arbitrary strictly positive finite real function on these
phase tuples, including any infinite components. It need not be bounded,
monotone, computable or given by a finite lookup table. Put

`H(n)=W(n)*G(phase_A(n))`.

The positive height factor has fixed rational-affine scaling limits of
index `alpha`: for every fixed affine change needed below, `x=c*n+d`
with rational `c>0` and either sign of `d`, along the indicated unbounded
positive odd classes,

`W(x)/W(n) -> c^alpha`.

This includes `W(n)=(n+1)^alpha*[log(n+3)]^beta`, for arbitrary real
`alpha,beta`. It does not assert regularity for arbitrary arithmetic
weights outside this explicit hypothesis.

The inverse operator is the actual unit-parent sum with gains `3/2^e`.
The bound `K H<=q H` means every finite parent subsum is bounded by the
finite right side. The target domain may be all positive odd units, their
nonperiodic part, or any one full positive odd unit predecessor basin of
a supplied unit root, including a periodic root. The proof needs inverse
closure and unbounded representatives of every finite ternary unit class,
not nonperiodicity. The domain construction and its precise scope are in
`agents/B_NONPERIODIC_DOMAIN_WITNESSES_EN.md`.

## 2. The theorem

If `alpha<1`, every finite majorant satisfies

`q >= (3/2)^(1-alpha)>1`.

If `alpha>=1`, no finite uniform majorant is possible. In particular no
weight in this finite-anchor class is inverse-superharmonic.

For each fixed finite anchor set there is also a constant `q_A>1`,
independent of `G`, `alpha` and the choice of height factor with that
index, such that every possible finite majorant satisfies `q>=q_A`.
An explicit construction of such a constant is given in Section5.
No uniform constant over all possible finite anchor sets is claimed.

The one-anchor theorem is therefore not repaired merely by adding the
anchor `-1/2` to the anchor `-1`, or by any other fixed finite enlargement.
Infinite anchor families, more general ternary information and nonseparable
height/phase dependence remain outside the theorem.

## 3. The expanding anchor minus one forces pressure

Choose a sufficiently large integer `K`. At states with
`nu_3(n+1)=k>=K`, every anchor other than `-1` has the constant phase

`nu_3(n-a)=nu_3(-1-a)`.

This follows from the ultrametric valuation rule once
`k>nu_3(-1-a)`. Consequently the phase profile near minus one is either
one constant (if `-1` is absent from `A`) or a single positive sequence
`F_k` indexed by that one varying component. This observation imposes
no global restriction on `G`.

This near-anchor sequence has a uniform finite upper bound under any
finite majorant. If `-1` is absent, it is already constant. Otherwise
choose a fixed exponent `e>=2` such that

`a_e=(3*(-1)+1)/2^e=-1/2^(e-1)`

is not in `A`. There are infinitely many distinct such rational unit
anchors, so a finite `A` cannot contain all of them. In a sufficiently
small ternary neighborhood of `a_e`, every component of `phase_A` is
constant; call the positive profile value there `C`.

For every sufficiently large fixed `k`, choose arbitrarily large positive
odd unit **targets** `y` in the ternary annulus

`nu_3(y-a_e)=k+1`.

All such targets have profile `C`. Their exponent-`e` parent

`x=(2^e*y-1)/3`

is automatically a positive odd unit, is actual because `y` is odd,
and satisfies

`x+1=(2^e/3)*(y-a_e)`, hence `nu_3(x+1)=k`.

If the domain is one supplied basin, choose the target `y` in that basin
using its ternary-class representatives. Its true parent stays in the
same basin. There is no unsupported assumption that arbitrary binary CRT
conditions can be imposed on a source while retaining basin membership.

The single-edge majorant, after taking the height limit with `k` fixed,
gives

`(3/2^e)^(1-alpha)*F_k <= q*C`.

Thus all sufficiently large `F_k` are bounded by one finite constant `M`.
The exponent and target profile are fixed before `k` varies, so this is
a genuine uniform tail bound. Positivity of any parent contribution also
forces `q>0`.

Now fix one `k0>=max(K,1)` for which the near-anchor description and bound
hold. For every fixed `L>=1`, choose arbitrarily large roots `n` with
phase `k0+L` and take `L` true unit inverse exponent-one edges. The leaf
`z` has phase `k0` and

`z+1=(2/3)^L*(n+1)`.

Iteration of the single-edge inequality, followed by the height limit at
this fixed `L`, gives

`q^L*F_(k0+L) >= (3/2)^((1-alpha)*L)*F_k0`.

The left profile is bounded by `M`, while `F_k0>0`. Varying `L` now forces
`q>=(3/2)^(1-alpha)`. The root limit and the chain-length limit have not
been interchanged. This proves the first part of the theorem.

## 4. A nonsingular fixed point supplies arbitrarily many same-profile parents

Choose an integer `e0>=2` whose rational affine fixed point

`a0=1/(2^e0-3)`

is outside `A`. These are infinitely many distinct ternary units, so such
a choice is possible. Choose `K>=1` with

`K>nu_3(a0-a)` for every `a in A`.

The whole ternary ball `a0+3^K Z_3` has one constant positive profile,
say `C0`. Choose a positive even period `P` with

`2^P=1 mod3^(K+1)`.

For example `P=2*3^K` works, by the elementary valuation formula for powers
of four. Choose arbitrarily large positive odd target units
`n=a0 mod3^(K+1)`, inside the supplied basin if required. For every fixed
`r>=0`, let `e=e0+P*r`. The genuine parent `x_e=I_e(n)` obeys

`x_e-a0=[2^e*(n-a0)+(2^e-2^e0)*a0]/3`.

Both numerator terms have valuation at least `K+1`; hence the parent lies
in `a0+3^K Z_3`. It is a unit and has exactly the same profile `C0` as the
target. Oddness of the target makes the exponent exact. The rational
congruences are legitimate because all fixed-point denominators are
prime to three. Every parent stays in the target's basin.

Fix `J` and sum only the first `J` such parents. Take the target to
infinity while `J` remains fixed. The profile cancels, and the height
limits give

`q >= sum_(r=0..J-1) (3/2^(e0+P*r))^(1-alpha)`.

When `alpha>=1`, every term is at least one, since `e0>=2`. Thus `q>=J`
for arbitrary `J`, a contradiction to finite `q`. This proves the second
part. No infinite parent sum has been interchanged with a limit.

## 5. A profile-independent gap for each fixed anchor set

Retain the fixed point and exponent family from Section4. For
`t=1-alpha>0`, first take each finite target limit and then the
nonnegative geometric limit in `J`. This yields the second necessary bound

`q>=B_A(t)=(3/2^e0)^t/(1-2^(-P*t))`.

Together with `q>=A(t)=(3/2)^t`, this gives a uniform gap. The first
function strictly increases from one to infinity. The second strictly
decreases from infinity to zero, as is also clear termwise from its
geometric sum. They have one crossing, with value `q_A>1`.

If desired, enlarge `P` by a positive integer multiple so that
`P>=e0-1`. With `z=2^t>1`, the crossing is exactly

`z^P-z^(P+1-e0)-1=0`.

Its unique root above one is explicit as a real algebraic number:
`z^(P+1-e0)*(z^(e0-1)-1)` increases continuously from zero to infinity.
Then `q_A=(3/2)^(log2(z))`. All choices depend only on the finite anchors,
not on their profile values. This is the optimum of these two elementary
necessary bounds, not an optimality theorem for the full weight class.

For a fixed anchor set, merely changing the real height exponent cannot
make the majorant approach one. As anchor sets themselves change or grow,
the constants may deteriorate; that different quantifier is not excluded.

## 6. Boundary and attribution

Finite-anchor valuations are locally constant away from those anchors.
The proof exploits an expanding ternary anchor and an affine fixed point
outside any supplied finite set. These are classical positive-kernel and
local valuation mechanisms. The specific inverse-sum ansatz obstruction
is the candidate deduction here; its literature comparison is separate,
and no worldwide priority guarantee is asserted.

An unrestricted positive weight on a known basin is not excluded:
`HITTING_DEPTH_POSITIVE_CONTROLS_EN.md` gives arbitrarily small majorants
on a nonperiodic-root basin by hitting-depth weights and explains the lost
uniform floor; on the basin of one their infimum is instead `3/4`.
No forward
ranking theorem, general cost potential, arbitrary infinite arithmetic
profile, lower mass construction or Collatz convergence claim follows
from this finite-anchor result.
