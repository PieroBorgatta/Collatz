# An attributed stronger packing input and a depth-14 corollary

17 November 2026. Paper derivation and independent interface audit. No new
Lean theorem is asserted in this note. The new application is a shallow
inverse-catalogue summability interface; the stronger packing estimate is
already stated and proved in the primary source below.
The review is by collaborating AI agents, not independent human referees.

## Source and scope

Lucas Valbuena, *Collatz basin densities and canonical traces from
first-passage stabilization*, source front matter dated 7 October 2026,
commit `a7275d5a73814d3d9a400c6fe6577de9542b03a3`, section *Uniform
control of finite distinct trajectories*, lemma labelled `ct-packing`:

<https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex>.

Its relevant conclusion is uniform power-law packing for every finite
distinct shortcut trajectory, for exponents above
`beta_*=H2(log_3(2))`. This local argument needs none of that manuscript's
separate external density, coalescence, first-passage or formal-artifact
claims. The recurrence and its induction were read and checked on paper;
the external formal development was not rebuilt.

Here `H2(s)=-s*log2(s)-(1-s)*log2(1-s)`. Numerically,
`beta_*=0.9499555271883305...`. This is stronger than the exponent
obtained by the one-shot parity split in v7. The reason is a recursive
count of the low-parity images, rather than counting all small integers
as possible images. It is not a contradiction between the two estimates.

## A uniform finite packing proof at one convenient exponent

The following verification spells out the elementary mechanism in our
notation so that its mathematical interface can be assessed without
importing the source's other conclusions.

Take `theta=17/27` and `beta=20/21`. Exact integer comparisons give

`3^17<2^27`,

`27^567 < 2^540 * 10^210 * 17^357`.

The first says `a=theta*log2(3)<1`. The second is exactly
`H2(theta)<beta`, after clearing the positive denominators in the
logarithms. Also `theta>1/2`.

Let `x_0,...,x_L` be any finite shortcut path with distinct positive
integer states. Put `A(X)=#{i:x_i<=X}`, and `h=floor(log2(X))`.
For a length-`h` parity pattern with `r` odd positions, the affine slope
of its shortcut word is `3^r/2^h`. Its additive offset is at most
`(3/2)^r-1`: this is the offset for `r` odd steps with no intervening
even steps, and inserting even steps can only decrease it.

If a start is at most `X` and `r<=theta*h`, its `h`-step image is less
than `3*3^(theta*h)<=3*X^a`. Discard the at most `h` source indices
whose full windows would go beyond the displayed path. The remaining
images are distinct states of the same path, so their count is at most
`A(3*X^a)`.

The high-parity patterns number at most `2^(h*H2(theta))`, by the
elementary binomial-tail bound. A parity pattern fixes one source class
modulo `2^h`; since `2^h<=X<2^(h+1)`, there are at most two sources in
that class below `X`. Thus, uniformly in the path and its length,

`A(X) <= A(3*X^a) + 2*X^beta + floor(log2(X))`.

If the displayed path is shorter than `h`, discarding all its source
indices still costs at most `h`, so the same inequality holds. No global
injectivity of the shortcut map on arbitrary sets is assumed.

Choose `X0` large enough that, for `X>=X0`,

`3*X^a<X`, and `3^beta*X^(-beta*(1-a))<=1/2`.

Let `D_beta` be a finite constant with `log2(X)<=D_beta*X^beta` for
`X>=1`. Choose

`K >= max(X0^(1-beta), 2*(2+D_beta))`.

Strong induction on the integer `X`, using `A(X)<=X` below `X0`, now
gives `A(X)<=K*X^beta`. In the induction step the recursive term is at
most `K*3^beta*X^(a*beta)<=K*X^beta/2`; the other terms cost at most
`(2+D_beta)*X^beta`. Taking integer parts handles the real recursive
threshold and real `X`. The same `K` works for every finite trajectory.

The constants are uniform and not numerically evaluated here. This
packing statement does not bound predecessor visiting times and is not
an effective search cutoff for an inverse catalogue.

## Discounted occupation and the inverse-depth application

Put `rho=31/30`. The following are exact rational comparisons:

`11/7<rho^14`, and `rho^21<2`.

For the trajectory above, its `N`th dyadic band contains at most
`K*2^(beta*(N+1))` states. Consequently

`sum_(states x) rho^floor(log2(x))/x <= C`,

where the uniform finite constant can be taken as

`C=K*2^beta / (1-rho*2^(-1/21))`.

The denominator is positive because `rho^21<2`. This is obtained by a
nonnegative geometric bound on every finite band sum; no infinite signed
interchange is used.

Now let `n_j=S^j(b)` be an infinite injective positive odd unit orbit.
At each selected index choose a finite catalogue of distinct actual
unit inverse words, all of length at most `L_j`, with

`14*L_j <= floor(log2(n_j))`.

The exact unit inverse-edge majorant in the main shallow-catalogue note
has `q=11/7`. Thus `q^L_j<=rho^floor(log2(n_j))`. For inverse-prefix-free
catalogues its finite-tree bound is `sum_w Omega(w)<=2*q^L_j`.
For arbitrary distinct-word catalogues the bound is
`sum_w Omega(w)<(11/2)*q^L_j`.

The observed first-arrival product from v7 gives
`1/Omega_j <= b*exp(27)/n_j`. Any finite observed Syracuse prefix has an
injective shortcut realization through its final odd state, so its odd
subsequence is bounded by the discounted shortcut occupation estimate.
It follows that all finite relative-mass sums satisfy

`sum_j sum_w Gamma_w <= 2*b*exp(27)*C` for prefix-free catalogues,

and `sum_j sum_w Gamma_w <= (11/2)*b*exp(27)*C` for arbitrary distinct
words. In particular their infinite nonnegative sums converge.

This `/14` corollary has a stronger depth range than the explicit `/23`
Lean-assisted and `/20` paper-only variants. Its constant is uniform but
not evaluated here. It is an application of the attributed stronger
packing lemma, not a new claim to that packing exponent.

## The continuous sufficient range

The same argument works whenever the depth constraint is
`L_j<=c*log2(n_j)` and

`c < (1-H2(log_3(2)))/log2(11/7) = 0.0767462985...`.

Indeed choose a packing exponent `beta` strictly between
`H2(log_3(2))` and `1-c*log2(11/7)`. Then the tree bound and
first-arrival product reduce the mass sum to
`sum_j n_j^(-s)` with `s=1-c*log2(11/7)>beta`, which converges by the
uniform power packing estimate. This is a sufficient range, with no
optimality claim for the inverse-depth interface or for finer weights.

The conclusion prunes one architecture: shallow words cannot supply the
required nonsummable first-order mass. It neither constructs that mass
at larger depths nor excludes all local algorithms, retained long
companion paths, or a different global potential.
