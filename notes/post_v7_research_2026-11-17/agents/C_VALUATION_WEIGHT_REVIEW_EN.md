# Review of the valuation-only inverse-weight obstruction

17 November 2026. Independent paper review of
`A_VALUATION_WEIGHT_RIGIDITY_EN.md`; no Lean claim is made here.

The stated class-wide implication passes this review: if
`h(n)=F_(nu_3(n+1))` is bounded above and uniformly bounded away from zero,
and the actual positive odd unit inverse operator satisfies `Kh<=q h`
pointwise, then `q>=131/84`. This conclusion is unconditional.

The infimum argument needs its uniform gap and has one: when `q<34/21`,
all `F_k`, `k>=1`, exceed the infimum `m` by the common factor
`34/(21q)>1`. Thus `F_0=m` even if no positive-index infimum is attained.
Every required positive odd unit target exists with arbitrarily large
size by the Chinese remainder theorem. The exponent-one parent has
valuation `k-1`; the removed-row remainder is exactly `5/42`.
The recurrence gives the lower bound on `H/m` even when `H` is not
attained, by iteration and a limit. The exponent-two family gives the
upper bound for every positive index, and also controls index zero since
`q>3/2`. The two bounds cancel their constant terms exactly, producing
`q(q-131/84)>=0`.

The exponent-two witness itself is already local prior work. U15's
`U15_PHASE_BARRIER_IT.md` uses `x_R=2*3^R-1` and
`n_R=(3^(R+1)-1)/2`, with even positive `R`. It rejects a particular
max-plus logarithmic potential. The initial statement concerns the full
bounded positive valuation-only class for a sum operator. Its final
extension below removes the boundedness restriction; it still says
nothing about weights using more ternary digits or a different operator.
It does not establish attainability of `131/84`.

## Primary-source comparisons

Krasikov and Lagarias, *Bounds for the 3x+1 Problem using Difference
Inequalities*, arXiv:math/0205002v1, 30 April 2002; Acta Arithmetica 109
(2003), 237–258,
<https://arxiv.org/html/math/0205002v1>, Proposition 2.1 and the
`L_k^NT(lambda)` system (2.7)–(2.15), give the classical framework of
positive residue-dependent feasible weights and ternary class minima.
I read the original definitions, inequalities, and main theorem. These
are counting lower bounds with shifted scale arguments, rather than the
present pointwise majorant or its one-valuation obstruction. Their
framework is an antecedent for the method, not a matching `131/84`
statement.

Weaver, *Sublinear valuation budgets for pointwise modular routing in
Collatz inverse trees*, paper 37 v2, 25 October 2026 18:06 UTC,
<https://rstation.ai/problems/collatz/papers/37/v2>, Section 2, equations
(5)–(10), studies the same affine inverse edge gains raised to an
exponent, with a finite valuation cap. Its Haar integration identity
gives a necessary condition for positive subsolutions. I read the
operator, proof by change of variables, and the precise direction of
the condition. That averaged obstruction differs from our pointwise
super-solution bound and does not imply it. Its later analytic
construction is not imported here.

The focused searches for bounded inverse weights, one-anchor valuation
potentials, and their critical constants found no matching class-wide
barrier in the sources read. This is a candidate project deduction with
an explicit local antecedent, not an exhaustive priority finding.

## Final positive-profile bootstrap and basin extension

I read the revised final theorem and `B_NONPERIODIC_DOMAIN_WITNESSES_EN.md`.
The extension passes: with any strictly positive profile, a true exponent-two
return gives `F_k<=(4q/3)F_0` for every positive index. At depths at least two,
the exponent-five parent has phase zero and gives
`F_k>=3F_0/(32q)`; the selected depth-one target has an exponent-one
phase-zero parent and a stronger bound. Thus positivity and the finite-subsum
majorant automatically supply the boundedness and uniform floor required
by the core. No assumption about summability of an initially unbounded real
`tsum` is silently used.

The explicit witnesses cover every finite ternary unit class in the
nonperiodic domain, and even in any supplied nonperiodic unit predecessor
basin. All selected parents stay in that inverse-closed domain. Hence the
final `131/84` barrier has those narrower-domain versions as stated.
The modular access mechanism is classical and gives no useful lower mass.

The further height-times-phase theorem has a separate review in
`C_HEIGHT_WEIGHT_SOURCE_REVIEW_EN.md`; its profile need not be bounded.


## Refined six-edge quadratic and formal core

I read the complete `VALUATION_WEIGHT_SHARPENING_EN.md` proof. The three
strengthened rows pass an independent arithmetic and scalar check: the
exponents7/13 have phase1 at target depth at least3, and the return rows
use exponents8/14 and9/15, whose parent-plus-one expressions coincide.
The exact combined gain `c=195/16384`, tail-index suprema, positive
elimination factor and final quadratic all agree. This refines the lower
bound to the positive root of
`q^2-(1069057/688128)q-585/32768`, about1.5649805527, without asserting
optimality. The small rational upper certificate is a separate complete
periodic-row computation, not an assumption that the lower bound is sharp.

I also read all of `A_ValuationWeightRefinedCore.lean`, its three-root log,
receipt and formal-boundary note. The source/log hashes independently match
`f4afc493588ab956f63ca2a282382b57a579e9d990b9d135d7fafe50bcc3331c` and
`a58f3c0d8e713a4e663a53281561469f8ec3ce71dae35417ac16595474e51ed9`.
Its premises are normalized positive bounded sequence consequences, with
the three rows stated explicitly. Its conclusion is the exact quadratic
and strict rational `q>78249/50000`; no decimal/square-root approximation
is formalized. The axiom logs contain only the three standard principles.
I did not recompile or independently kernel-replay it. Actual inverse rows,
normalization, CRT witnesses and basin scope remain paper bridges.

The sharpened constant does not change the primary comparison: Béhani's
weighted preimage-ratio norm formula and Krasikov–Lagarias positive weights
are established mechanisms for different operators/inequalities. Targeted
radial/valuation-profile searches found no equivalent restricted-profile
bound in the primary portions read. This remains a narrowly stated project
candidate, without an exhaustive priority or spectral-optimality claim.
