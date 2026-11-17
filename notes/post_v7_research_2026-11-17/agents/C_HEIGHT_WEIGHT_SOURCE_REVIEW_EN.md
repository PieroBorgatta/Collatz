# Height times valuation phase: proof and source review

17 November 2026. I independently read the complete paper proof in
`B_HEIGHT_WEIGHT_PHASE_BARRIER_EN.md` and its explicit domain witnesses
in `B_NONPERIODIC_DOMAIN_WITNESSES_EN.md`. The proof passes this check.
This note does not assert a new Lean declaration or a worldwide priority
claim.

## Exact statement checked

The kernel here is the unnormalised unit-parent kernel with edge weight
`3/2^e`. Its majorant is required for every finite parent subsum, uniformly
in the target. For `H(n)=W(n)F_(nu3(n+1))`, all profile entries are positive,
but need not be bounded or bounded away from zero. The height factor has
the explicitly stated fixed-affine ratio limits of index `alpha`.

For each fixed phase `k`, the exponent-two return from phase zero yields
one upper bound on `F_k/F_0` after the target tends to infinity in its
prescribed ternary class. The resulting constant does not depend on `k`.
For each fixed `L`, the inverse exponent-one chain then yields a lower
bound growing as `[((3/2)^(1-alpha))/q]^L`. These two scalar inequalities
are incompatible with `q<(3/2)^(1-alpha)` when `alpha<1`. The root limit
is taken separately for every fixed `L`; no limit uniform in moving chain
length is claimed.

For `alpha>=1`, the phase-zero parents with exponents `6,12,...,6J`
give `q>=J` after taking the target limit with `J` fixed. Only finite sums
of limits are used. This covers the critical power with any logarithmic
factor, including negative factors for which a fixed-root infinite series
could converge. A fixed-root divergence argument alone would not prove
that extension.

The one-basin assertion is also justified. The finite table selects an
actual unit parent `R=1 mod3` of a supplied nonperiodic unit endpoint.
The family `(R*4^m-1)/3` then supplies arbitrarily large ancestors in every
fixed unit ternary class. Every further unit parent remains in that basin.
The proof needs qualitative access only, not an efficient height bound.

In particular, no positive profile in this ansatz produces `K H<=H` for
`W(n)=(n+1)^alpha[log(n+3)]^beta`, for any real `alpha,beta`. The result
does not exclude a function with nonseparable height/phase dependence or
finer arithmetic information. The local phase-corrected U15 weights are
outside this factorisation.

## Primary comparison, with the operator kept explicit

Vincent Béhani, *Linear dynamics of an operator associated to the Collatz
map*, [arXiv:2303.03203v1](https://arxiv.org/abs/2303.03203v1), submitted
6 March 2023, provides a precise older weighted-preimage comparison.
I read the definitions in Sections 1–2 and the proof of Proposition 2.1.
There, a coefficient-merging operator on a weighted Bergman space has
norm squared equal to the supremum of a preimage sum of weight ratios.
This makes weighted row bounds classical in a concrete Collatz setting.
Its map retains individual even steps, its coefficients and norm are
different, and Proposition 2.1 does not state the present one-valuation
ansatz obstruction. The rendered HTML contains a later generated date;
the version date above follows arXiv's submission history.

Mikhail Neklyudov, *Functional analysis approach to the Collatz conjecture*,
[arXiv:2106.11859v9](https://arxiv.org/abs/2106.11859v9), 1 June 2022
(initial version 22 June 2021), was read for its operator definitions in
Section 1, the fixed-point constructions in Section 2, and the distinction
between the coefficient-composition operator and its adjoint. Those
operators act on analytic-function spaces for the reduced map. Their
fixed-point statements are not the pointwise unit-parent inequality here.
I did not audit all resolvent or hypercyclicity proofs.

The already consulted Krasikov–Lagarias inequalities and Weaver's capped
transfer operators are also relevant precedents for positive weights and
spectral/branch-growth reasoning. The capped lower-flow inequality is in
the opposite direction from this uniform majorant. It cannot be imported
as this theorem or contradicted by it. Weaver's later v3 routing bounds
use still more analytic premises and a precision-dependent block alphabet;
they do not provide a smaller-source or off-spine-mass conclusion.

Targeted searches used the alternate terms inverse-tree weight,
transfer/adjoint operator, positive eigenfunction, Mellin/height power,
regular variation and logarithmic factors. No equivalent complete
height-times-this-valuation impossibility statement was found in the
primary portions read. Several search hits make much stronger unresolved
Collatz claims for different kernels; they were not treated as validated
inputs. The defensible contribution is the explicit project ansatz
obstruction with its positivity, uniformity, finite-subsum and basin
guards. The positive-kernel pressure and affine scaling mechanisms do not
receive a priority claim.
