# Conditional local irregularity of the canonical trace

17 November 2026. Semantic audit against the actual pinned canonical
definitions and the preceding one-ball paper theorem. This establishes
an implication from explicit external claims; it does not independently
accept those analytic inputs.

## Exact external interface

The pinned [Valbuena source](https://raw.githubusercontent.com/x1xhlol/collatz-two-coordinate-obstruction/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex)
defines the first-hit correction weight `w_N=1/P_N` and its weighted
logarithmic mean D_N. Its `ct-D-density` inequality is

`0<=D_N<=d_log(basin_N)<=1`.

The critical trace in `ct-Green-value` is

`g(N)=delta*B_N*N*D_N`, `delta=log(4/3)/2`.

Here B_N is the **cycle factor**, equal to one at a nonperiodic target
and `(1-beta_N)^(-1)` at a periodic target. It is not the first-hit
correction product P_N. Consequently, at nonperiodic positive targets,

`g(N)<=delta*N`.

The same theorem states g is finite and nonnegative and gives the finite
two-branch identity `ct-critical-harmonic`. Iterating that identity E
times at a positive odd target produces the first E true odd inverse
parents with weights `3/2^e` and the nonnegative remainder
`2^(-E)*g(2^E*N)`. Dropping the remainder and any omitted parents proves
the finite unit-parent inequality `Kg<=g`. This implication does not
need the subsequent theorem that the remainder vanishes or the existence
of the countable inverse Markov law.

Finally, `ct-uniform-canonical-floor` explicitly claims

`g(N)>=c0=3*delta/(128*K_seed*P0)>0`, for all positive units.

These statements have the exact domain and normalization required by the
earlier minimal-program contract. The lower floor and the existence/
identification of this canonical g remain external analytic claims.
The stopped atom-floor compilation and the manual dependency audits do
not turn them into new local Lean inputs.

## The one-ball consequence

Fix any nonperiodic positive odd unit root and restrict to its full
unit predecessor basin D. All its points are nonperiodic, the basin is
inverse closed, and it has unbounded representatives of every finite
ternary unit class. The stated contract therefore implies, in every such
class B,

`sup_(n in D intersect B) g(n)=infinity`,

`inf_(n in D intersect B) g(n)/n=0`.

For the first conclusion take W=1, alpha=0 and phi=g in the one-ball
theorem. The global floor already supplies its positive local lower
bound; a finite upper bound on any ball would be impossible at q=1.
For the second take W(n)=n, alpha=1 and phi=g/n. The linear upper bound
supplies a global upper delta; a positive lower bound in any ball would
contradict the finite-q conclusion. These applications use two different
height/profile factorizations of the same function.

There is no contradiction between the two statements or with
`c0<=g(n)<=delta*n`. The profile may become arbitrarily large while
remaining arbitrarily small relative to n. No actual numerical values
of g or a rate of oscillation have been obtained.

## What the sources already say

Valbuena's `ct-fixed-basin-boundary` already claims the stronger limit
`g(v)/v -> 0` as v tends to infinity among ancestors of any fixed root.
Its proof explicitly uses B_v=1 off the finitely many periodic targets
and the weighted-density upper bound. Thus the second classwise
conclusion is consistent with an explicit prior statement, rather than
an interface defect.

[Weaver12 v1](https://rstation.ai/problems/collatz/papers/12/v1), Known
Theorem6 and Corollary7, reproduce the canonical normalization and
odd-parent harmonicity. Its complete Sections8--11 were read for this
comparison. Theorem9 already proves oscillation between bounded values
and unbounded peaks along almost every canonical inverse path, and
Corollary10 proves forced inverse-tail spikes with near-minus-one parents.
These prior oscillation claims should be credited. They concern a
particular externally constructed trace and path law; the one-ball
theorem concerns arbitrary positive integer-domain profiles with one
uniform local comparison and a fixed-index height factor.

I found no statement in these read sections or in the pinned Valbuena
source asserting bounded g on a ternary unit ball or a positive local
floor for g/n. The words “bounded” used for inverse selection tests or
fixed-depth periodic reference densities do not refer to such a bound
on the canonical trace. Accordingly no specific inconsistent interface
has been identified. The research consequence is a necessary irregularity
of any proposed realization of the contract, not rejection or acceptance
of the external trace construction.
