# Physical descent required of nonexceptional deep arrivals

Paper consequence, 22 November 2026. This applies to the actual
guarded catalogues in [the parity-prefix theorem](PARITY_PREFIX_MASS_EN.md).
It uses exact finite fair-bit counts and the earlier first-arrival
reciprocal estimate. It is a necessary condition for a particular
relative-mass construction, with no lower allocation.

Write `g=log2(3)`, `h=1-g/2>0`, and take an integer `d>=2`.
For a selected actual word from `v` to `n_j), write
`M=floor(log2(v))`, `A=sum(w)`, and `l=len(w)`.
As before, deep means `floor(log2(n_j))<d*l`. The exact positive
affine identity and integer endpoint floor give the more precise
inequality

`M < A+(d-g)*l`.

For an arbitrary positive source, let `r_t(v)` be the number of
ones among its first `t` shortcut departure bits. For fixed
`c>0` and `eps>0`, call band `M) exceptional at a source
if any integer `t` with `floor(c M)<=t<=M` has
`|r_t(v)-t/2|>eps*t`. We use `0<c<1` and ignore finitely many
initial bands. Chernoff's inequality and a finite union bound in
the fair length-`M` cube give fair fraction at most

`2(M+1) exp(-2 eps^2 floor(c M))`.

The exact source-band theorem therefore pays the entire exceptional
relative mass. It also pays the tail above any band cutoff with
an exponentially decaying bound in that cutoff (times `b exp(27)`).
The masks run on the source's actual parity prefix whether or
not a proposed arrival uses all those bits.

Set `mu=1+(d-g)/2`. Choose `c<1/mu`, then choose `eps>0`
small enough that
`c[1+(d-g)(1/2+eps)]<=1` and `h-g eps>0`.
On a nonexceptional source of a deep word, put `L=floor(cM)`.
If `A<L`, its `l` odd departures are included in
`r_L(v)<=L(1/2+eps)`, even though this count extends past its
actual arrival. This would give

`A+(d-g)l <= L[1+(d-g)(1/2+eps)] <= M`,

a contradiction. So `A>=L` and the observed word contains
the entire length-`L` prefix.

The shortcut trajectory through the alternative first arrival is
injective, including its intermediate even states. The earlier
first-arrival reciprocal estimate gives an additive product at most
`exp(27)` through every time `t<=A`, since these are
subsegments of an injective shortcut trajectory. At any
`L<=t<=min(A,M)` this gives

`v 2^(-(h+g eps)t) <= T^t(v) <= v exp(27) 2^(-(h-g eps)t)`.

The left inequality uses positivity of the correction factors.
This quantitative statement concerns the first finite source window,
not long-run statistical behavior of an individual orbit.

## Consequences for admissible source and target sizes

1. Fix any `eta<h/mu=(2-log2(3))/(d+2-log2(3))`. Choose `c,eps`
   as above with `eta<c(h-g eps)`. At sufficiently large
   nonexceptional sources, the deep word reaches
   `T^L(v)<=v^(1-eta)`. It then reaches an odd state no larger
   than that value, since it can only halve until the next odd visit,
   and its specified endpoint is odd. Thus the full mass of
   guarded words with no such odd descent is uniformly finite,
   adding the shallow theorem. For `d=12` the endpoint of the
   range is approximately `0.03343`.
2. With the same parameters, if the specified target satisfies
   `n_j>=v^(1-eta)` and the source is sufficiently large, then
   `A>M`. Otherwise applying the upper estimate at `t=A`
   gives `n_j<v^(1-eta)`. An admissible catalogue restricted to
   comparable targets and `A<=M` therefore has uniformly finite
   total mass. The same holds for any fixed multiplicative
   comparison `n_j>=c_0 v` with `c_0>0`.
3. For those comparable targets outside the paid classes, choose
   `eps` arbitrarily small. At time `M`, still inside the
   arrival, the path has fallen to
   `T^M(v) <= C_eps v^(g/2+g eps)`. It subsequently reaches
   `n_j>=v^(1-eta)`, requiring a rebound factor at least
   `C_eps^(-1) v^(h-eta-g eps)`. This is a physical constraint
   on newly selected source/target pairs. It does not choose new
   targets or force any such pair to exist.
4. If `b` is hypothetically the least positive seed on any
   divergent orbit, any actual source that reaches its orbit
   cannot encounter a smaller odd state. Such a state would
   have the same divergent future. Fix `eta` as in item 1.
   Deep guarded sources with `v^(1-eta)<b`, above the fixed
   cutoff, must therefore lie in the paid exceptional masks.
   This excludes a strategy based on unbounded mass entirely
   from sources at a bounded power of the minimal seed. The
   finite-height part could not itself supply unbounded mass
   for one fixed seed by the earlier multiplicity theorem.
   The added conclusion is the uniform rare-prefix tail bound
   at that moving seed scale, not a contradiction.

The step from rare source prefixes to a bound after repeated descent
and reascension is open here. Grouping the post-descent states can
merge many selected source incidences. Their earlier relative gains
must be accounted for before reusing a source multiplicity bound.
