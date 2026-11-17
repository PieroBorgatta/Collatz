# The exact atom-floor implication needed by v7

17 November 2026. This is a direct paper verification of the implication
in Weaver, *First-landing bounds and canonical inverse laws for Collatz*,
paper 12 v1, Section 2,
<https://rstation.ai/problems/collatz/papers/12/v1>.
The implication is attributed, not claimed as new. Its hypothesis remains
external; no natural-density, trace, or first-passage theorem is used.

Assume the genuine finite Syracuse laws satisfy, with one `alpha>0`,

`Pr(Y_n=v mod 3^n)>=alpha/3^n`

for every `n>=1` and positive odd unit target `v`. Fix one nonperiodic
such `v`. A geometric word has probability `2^(-A)`, total exponent `A`,
and length `n`. Reversing an iid exponent word preserves its law, so the
standard two composition conventions give the same finite distribution.
The endpoint congruence reconstructs exactly one integer
ancestor `u` with that forward word. Intermediate integrality follows by
successively reducing the endpoint congruence modulo powers of three;
every integral inverse step from a positive odd state is positive odd.
Explicitly, `2^e*y-1>0` for `e>=1,y>=1`; if its quotient by three is
integral it cannot be zero and is odd. Thus the endpoint congruence cannot
silently add negative or zero ancestors to this lower count.
For its nonnegative affine constant `C_w`,

`3^n*u=2^A*v-C_w`, hence `1/u>=3^n*2^(-A)/v` and `u<=2^A*v`.

Consequently, deleting ancestors above `X` costs at most the word
probability with `A>log2(X/v)`. Put `beta=log2(4/3)`. For geometric
positive letters, `E[(4/3)^a]=2`, so Markov's inequality gives

`Pr(A>log2(X/v))<=2^n*(X/v)^(-beta)`.

The contribution below `X` at depth `n` is therefore at least

`alpha/v-(6^n/v)*(X/v)^(-beta)`.

Nonperiodicity makes the depth sets disjoint: a source reaching `v` at
two distinct depths would make `v` periodic. Sum from `n=1` to
`K=floor(log(X)/8)`. The total error tends to zero, since

`log(6)/8<beta`.

For example, `(4/3)^3=64/27>2` gives `beta>1/3`, while
`exp(2)>1+2+2+8/6>6` gives `log(6)/8<1/4`.
Thus

`liminf_(X->infinity) (2/log(X))*sum_(odd u<=X, u reaches v) 1/u`
`>=alpha/(4v)`.

The tail constant may depend on the fixed target `v`; the limiting lower
coefficient uses the same `alpha` for every target. The order of
quantifiers is sufficient for v7's finite disjoint-basin argument. This
proof does not establish the atom hypothesis or replace its pending
formal/analytic audit.


The every-level floor is stronger than this implication needs. Replacing
its depth contribution by `a_n(v)/v`, with
`a_n(v)=3^n Pr(Y_n=v mod3^n)`, shows that a common positive lower Cesàro
average of these level masses suffices. A uniform inverse-linear lower
natural count also implies the required odd logarithmic bound directly,
without a canonical limit. Exact quantifiers, prior statements and the
alternate Mazur/Said Duran dependency chain are recorded in
`C_D_CESARO_DEPENDENCIES_EN.md`. Neither weakening proves its own external
analytic premise; the count/periodic-census route is already in Weaver12.
