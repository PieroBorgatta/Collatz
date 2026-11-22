# Local and global Lp thresholds for ternary inverse weights

22 November 2026. Paper deduction using the prior finite moment
growth of Weaver and the stationary Syracuse law. Here the domain
is the full 3-adic unit space with its Haar measure. The
[positive-integer endpoint result](ONE_BALL_ENDPOINT_EN.md) has
a different domain and uses actual integer inverse words.

## Statement

Let `U=Z_3^×` and use Haar probability conditioned on `U`.
For `e>=1` put `F_e(x)=(1+3x)/2^e` and `g_e=3/2^e`.
The operator on nonnegative measurable functions on `U` is

`Kh(y)=sum_(e>=1) g_e 1_(F_e(U))(y) h(F_e^(-1)(y))`.

Fix `1<=p<infty` and `q>0`. Ask for a positive almost
everywhere function `h` satisfying `Kh<=q h` almost
everywhere and belonging to `L^p` on at least one unit
ternary ball. The possible values of `q` are exactly

| Order | Admissible q |
|---|---|
| `1<=p<2` | `q>=1` |
| `p=2` | `q>1` |
| `2<p<infty` | `q>[3^(p−1)/(2^p−1)]^(1/p)` |

For `q>1` in the relevant range the construction below also
has a global lower floor. At `q=1` a lower floor follows
for the canonical density using the separate El Jaouhari
atom bound. [Weaver #9 v2, Theorems 8–9](https://rstation.ai/problems/collatz/papers/9/v2)
[El Jaouhari, Theorem A](https://doi.org/10.5281/zenodo.23377671)

## Local integrability propagates to the full unit space

Let `B=a mod 3^l` be a unit ball on which
`h in L^p(B)`. Partition `U` by `x mod 3^(l−1)`.
On each part `C` choose a positive exponent `e_C` such
that `2^e_C a=1+3x mod 3^l` there. This is possible
because `2` generates the unit group modulo powers of
three. Therefore `F_(e_C)(C)⊆B`. Keeping that one branch
in the inequality gives

`g_(e_C) h(x)<=q h(F_(e_C)(x))`

for almost every `x in C`. The affine map `F_(e_C)`
scales Haar measure by `1/3` on its image, so

`integral_C h^p <= 3(q/g_(e_C))^p integral_B h^p`.

There are only finitely many parts. Thus local `L^p`
implies global `L^p`, also for essential boundedness with
the corresponding sup norm argument. This step uses the
ability to choose the affine branch on a 3-adic
state. Over positive odd integers its actual forward
valuation is fixed by that integer.

## Lower thresholds and strict endpoints

For nonnegative measurable `f`, each branch's integral change
has factor `g_e/3=2^(-e)`, so `integral Kf=integral f`.
Integrating `Kh<=q h` gives `q>=1`. For finite
`p>1`, write `K_e h` for the summand at exponent `e`.
The branch change of variables gives

`sum_e ||K_e h||_p^p = lambda_p ||h||_p^p`,

`lambda_p=3^(p−1)/(2^p−1)`.

The supports `F_e(U)` and `F_(e+6)(U)` coincide, since
both consist of the same two unit classes modulo nine.
On these supports both summands are positive almost
everywhere. The `p`-th power of their sum is strictly larger
than the sum of their separate `p`-th powers. Therefore

`q^p ||h||_p^p >= ||Kh||_p^p > lambda_p ||h||_p^p`.

This yields the strict endpoint at order two and above.
`lambda_2=1` and `lambda_p>1` for `p>2`; for
`1<p<2` it is less than one. The critical diagonal
coefficient and overlap mechanism are the same as in
Weaver's finite-energy argument and Sultanow's Appendix F.
[Weaver #9 v2, Theorems 8–9](https://rstation.ai/problems/collatz/papers/9/v2)
[Sultanow draft v4i, Appendix F](https://github.com/Sultanow/collatz/blob/cb850011197ffa8b3e8c3da674151ff5c4fd692b/07%20Basins%20of%20Attraction/docs/main.tex)

## Existence at the stated values

For `1<=p<2`, the normalized stationary Syracuse density
is positive almost everywhere and belongs to `L^p` by
the cited Syracuse regularity results. Its density equation
is `Kh=h`. This also gives a function for larger `q`.
Conversely, a positive integrable super-eigenfunction at
`q=1` must satisfy `Kh=h` by equality of integrals.
Its normalized invariant law is unique, since coupling
any two starting laws using the same sequence of
`F_e` makes their distances shrink by `3^(-k)` after
`k` steps. Thus it is a positive multiple of the
stationary density.

For `p>=2` and `q` strictly above the stated threshold,
use the nonnegative series

`h= sum_(k>=0) q^(-k) K^k 1_U`.

The `k`-th row on `U` is bounded by the full density
`rho_k` of the depth-`k` Syracuse law, obtained by
also allowing a nonunit initial state in the iterated
transfer. Hence the quadratic polynomial bound at
`p=2` and `||rho_k||_p^p<=C_p k^(p−1)lambda_p^k`
at `p>2` make the series converge in the required
norm. These finite moment bounds precede this note.
Monotone summation gives `Kh=q(h−1)` almost everywhere,
and the depth-zero term gives `h>=1`.
[Weaver #9 v2, equation (23) and Theorem 9](https://rstation.ai/problems/collatz/papers/9/v2)

## Essential bounds at infinite order

For `p=infty` with an additional positive lower floor
almost everywhere on some unit ball, the two-ball
argument gives the strict condition `q>3/2`. All
affine maps in any one finite chain and its side parents
preserve null sets under changes of variable. The finite
inequality underlying the two-ball contradiction
therefore holds on almost every point of the target
subball, which has positive Haar measure. The prior
supremum exponent and the resolvent give a bounded
function with global floor for every `q>3/2`.
Without the lower floor the finite-order argument
still gives `q>=3/2` for bounded positive almost
everywhere functions. The equality case under just
that hypothesis is outside this classification.

At `q=3/2`, a bounded nonnegative candidate with
essential maximum `M` has a necessary radial condition.
Extend `h` by zero on nonunits and use full Haar probability
for this calculation. Set `y_j=F_1^j(x)`, and fix an odd
exponent `e>1` whose parent `r_e=(-2^e−1)/3` of `-1`
is a unit. For all `j>=2` the side parent
`I_e(y_j)=(2^e y_j-1)/3` is legal and a unit, since
`y_j=-1 mod 9`. The normalized `e=1` coefficient is
one, and the `e` side coefficient is `2^(1-e)`. Hence
for Haar-almost every `x` all the inequalities

`h(y_j)>=h(y_(j−1))+2^(1-e) h(I_e(y_j))`

hold. The branch maps preserve null sets and the countable
intersection has full measure. Telescoping and integrating
over all `x` gives

`sum_(k>=1) avg_(r_e+3^k Z_3) h <= 2^(e−1) M`.

Indeed `F_1^j(x)+1=(3/2)^j(x+1)`, so `I_e(y_j)`
pushes full Haar to normalized Haar in the ball about `r_e`
of precision `j−1`. The centers `r_e` are dense in the
units. For any unit residue `a mod 3^k`, solve
`2^e=-3a-1 mod 3^(k+1)` with a positive `e>1` using
the primitive powers of two. The residue forces `e` odd
and the prescribed `r_e` a unit. At the distinct center
`-1`, by the `e=1` inequality alone, the radial averages
`avg_(-1+3^j Z_3) h = integral h(F_1^j(x)) dm(x)`
are nondecreasing and at least `integral h dm`. Thus a
strictly positive almost-everywhere candidate would have
summably vanishing radial means at a dense set of arithmetic
centers and a positive radial limit at `-1`. The necessary
condition leaves measurable existence open.

The result is a paper deduction about subinvariant
weights on a stationary 3-adic space. It gives
no lower allocation to the moving targets of an actual
integer orbit.
