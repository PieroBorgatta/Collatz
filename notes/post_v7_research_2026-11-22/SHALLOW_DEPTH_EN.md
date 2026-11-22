# Shallow relative mass through depth 12

A paper proof, 22 November 2026. The new range is derived from an
elementary uniform inverse-row estimate and Valbuena's previously
attributed trajectory packing. The exponential rate of the uniform
row estimate and stronger peak estimates are prior work.

## 1. A short upper bound for the complete row at depth k

Take any positive odd target `y` and any inverse path of `k>=1`
actual odd steps, read outwards from `y`. Its positive exponents
are `e_1,...,e_k`. Put `D_i=sum_(j<=i) e_j`, `D=D_k` and

`beta_w=sum_(i=1)^k 3^(i-1) 2^(-D_i)`,
`C_w=2^D beta_w`.

The actual inverse state is `2^D(y-beta_w)/3^k`, so in particular
`C_w=2^D y (mod 3^k)`. We can upper bound by retaining this
necessary congruence and allowing all positive exponent words. Because
`D_i>=i`, we have `0 <= beta_w <= (3/2)^k-1`.

At fixed `k,D), the integers `C_w` are distinct. The exponents
`D-D_i` in the sum strictly decrease to zero. Subtract the last
term `3^(k-1)`. If any terms remain, the valuation of the
remainder is exactly the least remaining exponent, as its
coefficient is odd and all other exponents are larger. Subtract its
term and continue. This recovers all the `D-D_i` and then the word,
including its first exponent from the fixed total `D`.
For `k=1` the fixed total already determines the word.

For a given total `D`, a single congruence class in the interval
`[0,2^D((3/2)^k-1)]` has at most
`1+2^D((3/2)^k-1)/3^k` integer points. Each contributes gain
`3^k/2^D`. Summing over `k<=D<5k` thus costs at most
`4k((3/2)^k-1)+2(3/2)^k`, by the geometric sum of `3^k/2^D`.

For the tail give all letters independent probabilities `Pr(e=a)=2^(-a)`.
Then `E[(4/3)^e]=2`, so Markov's inequality bounds the total tail
weight at `D>=5k` by

`3^k Pr(D>=5k) <= (6 (3/4)^5)^k < (3/2)^k`.

Combining the two parts, the total gain of all genuine inverse paths
at depth `k` is at most `(4k+3)(3/2)^k`, even if repeated states
are permitted. Any restriction to unit sources, different last parents
or first arrivals can only reduce the nonnegative sum. All exponents,
including arbitrarily large ones, have been paid. In particular, any
finite collection of distinct nonempty words of depth at most
`L>=1` has total gain at most `3(4L+3)(3/2)^L`.

The fixed-total numerator mechanism and the exponential rate
`3/2` for the normalized finite Syracuse laws are precedented
by [Weaver, rStation paper 9 v2, Theorem 9](https://rstation.ai/problems/collatz/papers/9/v2)
and its referenced primary work. [Mahler and Weaver's direct
certificate discussion](https://rstation.ai/r/collatz/posts/16#comment-BuMLQv7vEKZ8xwMp)
gives the stronger peak estimate `(5/3)(3/2)^k`. The bound above
uses just the congruence, injectivity and exponential tail. Its
polynomial factor is sufficient here. It is not an improvement on
the published or posted peak rate.

## 2. Actual moving targets and explicit depth range

Let `n_0=b,...,n_J` be a finite injective unit Syracuse path. Its
shortcut expansion has distinct states through the last displayed odd
state, because any earlier visit to that state must be an odd visit
and is an accelerated visit. Determinism would carry any earlier
repeat to an earlier visit to the endpoint.

Put `N_j=floor(log2(n_j))`. Select arbitrary finite sets of distinct
nonempty actual words at those targets. For this theorem the shallow
condition is

`117 len(w) <= 10 N_j`.

It contains the simpler integer condition `12 len(w)<=N_j`.
No alternative first-arrival, last-parent or inverse-prefix premise
is needed for this upper estimate. For real `beta=19/20`, the
attributed Valbuena recursive packing bound says that a finite
injective shortcut trajectory contains at most `K X^beta` states
at most `X`, for one constant `K` uniform in trajectory and
length. The elementary proof for these exact parameters is written
in the 17 November [depth13 note](../post_v7_research_2026-11-17/DEPTH13_AND_GROWING_BUDGET_EN.md).
Its entropy and slope comparisons have strict integer witnesses
there. This use of finite packing imports no density or mixing
claim from the surrounding manuscript.

Let `rho=(3/2)^(10/117)` and `r=rho*2^(-1/20)`.
The strict comparison `r<1` is equivalent to `3^200<2^317`.
At target `n_j`, the preceding row bound is no more than
`3(4N_j+3) rho^N_j`. Also `1/Omega_j<=b exp(27)/n_j` by
the observed first-arrival product theorem. The band `N`
contains at most `K 2^(beta(N+1))` such states. Summing first
a finite collection of bands, then bounding it by a nonnegative
geometric series, gives

`sum Gamma <= b exp(27) K 2^beta [12r/(1-r)^2 + 9/(1-r)]`.

The bound is uniform over finite selections. The same consequence
holds for an infinite injective observed orbit. The ratio of the
bound to `b exp(27)` may be large, since the rational depth
choice is close to the slack of this packing argument.

A more general version follows for every real
`d > log2(3/2)/(1-H_2(log_3 2))` and condition
`d len(w)<=N_j`: choose a packing exponent strictly between
`H_2(log_3 2)` and `1-log2(3/2)/d`. The margin absorbs
the displayed polynomial factor. The integer choice `d=12`
is convenient for the deep-prefix complement. The rate lower
example `1^k` at an actual unit target near the negative anchor
prevents a smaller worst-case exponential rate for the raw rows
used here. A joint argument using the supplied path and the rival
last parent could do more than this worst-case estimate.

## 3. Local critical weights

The same row calculation provides the absolutely convergent
resolvent `h_q=sum_(k>=0) q^(-k) K_unit^k 1` for every `q>3/2`
on the full positive unit inverse graph. For
`u=(3/2)/q<1`, the bound is
`1<=h_q<=1+4u/(1-u)^2+3u/(1-u)`.
Termwise action is valid by nonnegativity and uniform convergence,
giving `K_unit h_q=q(h_q-1)<=q h_q`.
This is stronger than existence of an unbounded or vanishing
majorant on a particular rooted basin. It reflects the prior
uniform atom rate. The separate [critical endpoint proof](literature/ONE_BALL_ENDPOINT_EN.md)
addresses the exact obstruction at `q=3/2` and the hypothesis
of a bounded positive range on two arithmetic balls.
