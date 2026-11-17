# A depth13 shallow bound and a larger growing piece budget

17 November 2026. Paper application of an attributed packing estimate and a
complete exact inverse-row certificate. The packing exponent belongs to the
pinned public source identified below. The present deduction improves the
integer inverse-depth range and then the stated word-complexity coefficient;
it does not prove lower mass or a Collatz convergence theorem.

## Ingredients and attribution

The recursive packing proof in Lucas Valbuena's public source, pinned at
commit `a7275d5a73814d3d9a400c6fe6577de9542b03a3`, gives uniform power packing
for finite distinct shortcut trajectories at any exponent strictly above
`H2(log_3(2))`. See the exact source link and complete local proof in
`agents/B_RECURSIVE_PACKING_DEPTH14_EN.md`. Only that elementary finite
trajectory argument is used, not the source's separate analytic or formal
claims.

The complete18-row periodic certificate in
`VALUATION_WEIGHT_CERTIFICATE_EN.md` proves for the true unit inverse
operator

`Kh <= Q*h`, with `Q=59978/38325`,

for the positive valuation profile `F_0=1`, `F_1=2917/2000`, and `F_k=2`
for `k>=2`. Thus `1<=h<=2`. This general operator inequality follows from
the stated periodicity proof and exact rational rows, not a sample of roots
and not the exploratory floating-point programme.

## Exact choices crossing the integer depth threshold

Take

`theta=94/149`, `beta=19/20`, `rho=59/57`.

The following exact integer comparisons hold:

`3^94 < 2^149`,

`149^2980 < 2^2831 * 94^1880 * 55^1100`,

`59^20 < 2*57^20`,

`59978*57^13 < 38325*59^13`.

They state respectively `theta*log2(3)<1`, `H2(theta)<beta`,
`rho*2^(beta-1)<1`, and `Q<rho^13`. Notice that the entropy margin is
small but strict. These are integer facts, so no rounding margin is used.
The script `verification/R_check_depth13.py` checks all four, the tree
constant below, and the later entropy coefficient, with exact arithmetic.
Its normal and optimized Python outputs are identical.

Apply the previously attributed recursive argument with these parameters.
There is one finite `K`, independent of the finite simple trajectory, such
that its counting function satisfies `A(X)<=K*X^beta`. Hence

`sum_(shortcut states x) rho^floor(log2(x))/x <= C`,

where the uniform finite constant

`C=K*2^beta/[1-rho*2^(-1/20)]`

is valid. The denominator is positive by the third integer comparison.
No numerical value of this potentially large constant is asserted.

## Shallow relative-mass theorem

Take a finite actual positive odd unit path `n_0=b,...,n_J` with distinct
states. At each `j>=1` select a finite set of distinct nonempty actual
inverse words from unit sources to `n_j`, satisfying

`13*len(w) <= floor(log2(n_j))`.

Use v7's actual correction-product bound `P_j<=P0=exp(27)`, and set
`Gamma_w=Omega(w)/Omega_j`.

The weighted finite inverse-tree estimate, since `1<=h<=2`, gives
`sum_w Omega(w)<=2*Q^L` for inverse-prefix-free sets of depth at most `L`.
For arbitrary distinct words of depth at most `L`, summing the complete
levels gives the safe bound

`sum_w Omega(w) < [2Q/(Q-1)]*Q^L < 6*Q^L`.

The same bound applies to a selected subset; no inverse-prefix-freeness is
needed for this second form. The exact inequality `2Q/(Q-1)<6` is checked
in the script. Empty selected sets are harmless.

Put `N_j=floor(log2(n_j))`. The fourth integer comparison makes
`Q^L<=rho^N_j` at the displayed depth. Since
`1/Omega_j=b*P_j/n_j<=b*P0/n_j`, the finite occupation estimate pays
all relative masses:

`sum_j sum_w Gamma_w <= 2*b*P0*C` in the prefix-free case,

and `sum_j sum_w Gamma_w < 6*b*P0*C` for arbitrary distinct words.

The same bounds hold uniformly over all finite selections from an infinite
injective observed orbit. This is a depth13 version of the earlier depth14
interface. Its constant is existential but uniform, as in that earlier
paper variant. It has not replaced the simpler explicitly evaluated
Lean-assisted depth23 statement.

## Growing periodic-piece consequence

Fix a finite dictionary `D` of nonempty positive-exponent words. A piece is
an arbitrary singleton exponent or a power of a word in `D`. Let `comp_D`
be the minimum piece count. Consider actual nonempty first-arrival words
from unit sources to distinct states of a finite observed path, with last
parent different from the observed one. First arrival forbids all earlier
occurrences of the target including at time zero.

Fix a source-band exception cutoff `M0` before choosing the path/catalogues.
For a source `v`, write `M=floor(log2(v))`. If for every selected source
above the cutoff

`comp_D(w) <= (3/8)*sqrt(M)`,

then all finite relative-mass sums have a uniform finite upper bound of the
form `C_D,M0*b*exp(27)`. The corresponding nonnegative sum on an infinite
injective observed orbit is finite.

Indeed, apply the general theorem in
`agents/A_VARIABLE_TEMPLATE_BUDGET_EN.md` with `d=13`. Its deep-word source
precision is `1/(d+1)=1/14`, while its description entropy coefficient is

`(3/8)^2/2=9/128`.

The strict margin is exactly

`1/14-9/128=1/896>0`.

The sublinear `O(sqrt(M)*log(M))` description terms are absorbed by this
strict linear margin for all sufficiently large bands. The indispensable
arithmetic-progression rounding term remains included. Finite first-arrival
source multiplicity is at most two, by the complete generic deterministic
Lean theorem; the infinite injective version uses each source once.
Finitely many exceptional source bands are paid separately.

## Interpretation

The previous clean coefficient was `1/3` with the depth14 interface. The
coefficient `3/8` is larger, so it excludes a larger source-dependent word
class from an unbounded-total mass construction. This does not exclude
every finite certificate against an unrelated threshold and supplies no
physical lower allocation. It makes no statement about a changing
dictionary or unrestricted recurrent branching.

The threshold improvement is a project-specific combination of previously
attributed packing with a new explicit row certificate and the separately
proved description-count interface. No optimality or priority guarantee
is asserted. Main trajectory, tree and mass arguments remain paper proofs;
this note's exact script checks only the stated finite coefficients.
