# Large inherited-pair cost at bounded net height

17 November 2026. A general paper proof, with an exact finite diagnostic.
This family strengthens the scope of the v7 fixed-prefix collapse example:
the observed path is followed through its forced contractions and still
has no descent below its original source. It does not construct an
infinite exceptional integer orbit or disprove a richer global potential.

## Proposition

For every integer `r>=0`, there are arbitrarily large positive odd unit
sources `b=1 mod3` and an actual observed prefix

`P=(12)^K (1,3) 2^r`,

with one additional actual lookahead valuation1, satisfying:

1. Every nonempty observed prefix through `P` has homogeneous gain
   greater than one. Consequently every actual observed state through
   `P`, other than its initial state, is strictly greater than `b`.
2. The total gain `G=Omega(P)` satisfies `1<G<9/8`.
3. If `z` is the state immediately after the displayed `13`, then
   `t=nu2(z-1)=2r+1`. Writing `z=2^(2r+1)*u+1` gives an odd positive
   unit `u`.
4. The original unit companion `b-2` follows the exact word
   `(21)^K (2,2r+3)` and reaches `u`. The observed endpoint of `P` is
   exactly `n=2*3^r*u+1`.
5. The companion gain divided by the observed gain through `P` is
   exactly `1/(2*3^r)`. Thus the residual homogeneous pair cost is
   `E=1+r*log2(3)`, even after the observed forced contraction run.
6. Given any `epsilon>0`, the source can be chosen so large that
   `1<n/b<9/8+epsilon`.

The two compared paths have different endpoints and different lengths.
The ratio in item5 is not an off-spine arrival weight `Gamma` from the
v7 conditional mass theorem, which requires a common endpoint.

## Proof

Choose `K` to be the least nonnegative integer such that

`G=(9/8)^K*(9/16)*(3/4)^r>1`.

Such `K` exists because `9/8>1`. The value at `K=0` is less than one,
so `K>=1`. Minimality gives `G<=9/8`; equality would force the previous
gain to equal one, an equality between a positive power of three and a
positive power of two, which is impossible. Hence `1<G<9/8`.

Every prefix of `(12)^K` has gain greater than one. The gain increases
on the first letter of `13`; after its second letter, the subsequent
`r` letters2 decrease the gain monotonically to `G>1`. Thus every
nonempty prefix of `P` has gain greater than one. The appended lookahead1
also has gain greater than one.

The classical exact-cylinder criterion supplies a unique odd residue
class modulo `2^(A(P1)+1)` realizing the finite word `P1`. Combining it
with `b=1 mod3` by the Chinese remainder theorem gives arbitrarily large
positive sources. They and `b-2` are positive odd units when `b>2`.
All observed intermediate affine constants are nonnegative, so a prefix
gain greater than one implies its actual state is greater than `b`.

Write `z_r=S^r(z)` along the displayed `r` valuations2. Their exact affine
identity is

`z_r-1=(3/4)^r*(z-1)`.

The next valuation1 means `z_r=3 mod4`, and hence
`nu2(z_r-1)=1`. Taking two-adic valuations in the previous identity gives
`nu2(z-1)=2r+1`. Since `z>1`, its odd part `u=(z-1)/2^(2r+1)` is
positive. The same identity gives `z_r=2*3^r*u+1`.

The paired rule `12 -> 21` carries the original companion to `x-2`
when the observed path reaches the boundary `x` immediately before13.
The first observed valuation1 and following valuation3 force the
companion's two valuations to be `2` and `t+2`; the resulting companion
endpoint is `oddpart(z-1)=u`. This follows directly from

`z=(9x+5)/16`,

`S(x-2)=(3x-5)/4`,

`3*S(x-2)+1=4*(z-1)`.

Positivity and exactness hold because these are actual positive odd
states, and `t=2r+1`. As an actual Syracuse image, `u` is a unit.
This proves item4.

The observed word `P` has length `2K+2+r` and exponent total
`3K+4+2r`. The companion word has length `2K+2` and exponent total
`3K+5+2r`. Therefore its gain divided by `G` is exactly

`3^(-r)*2^(-1)=1/(2*3^r)`.

Finally the actual endpoint is `n=G*b+D`, where the finite affine
constant `D=C_P/2^A(P)>0` is fixed once `r,K` are fixed. Along arbitrarily
large sources in the exact cylinder, `D/b` tends to zero. Choosing
`b>D/epsilon` gives item6. QED.

## Consequences with precise quantifiers

Taking `epsilon=1/8` gives actual finite no-descent segments with
`n/b<5/4`, but both the valuation `t=2r+1` and residual pair cost
`E=1+r*log2(3)` are unbounded. Thus there are no constants `C,D>=0`
such that either of the following holds for every such legal segment:

`t <= C*log(n/b)+D`,

`E <= C*log(n/b)+D`.

Indeed their right sides are bounded by `C*log(5/4)+D`, while the left
sides tend to infinity. In the same examples the original companion
reaches the smaller unit `u=(n-1)/(2*3^r)<b`; no divergence of that unit
is asserted.

This excludes using only the current net height buffer to bound the
inherited pair's accumulated cost after paying subsequent contractions.
It does not exclude a potential retaining peak height, total positive
height variation, elapsed time, detailed carry, or the cost of changing
to a genuinely new companion branch. It also does not exclude a theorem
restricted to one actual minimum divergent seed: the construction chooses
new finite source cylinders as `r` changes, and makes no assertion about
their infinite futures.

The mechanism is explicit. About `r*log(4/3)/log(9/8)` expansive12 blocks
build a large temporary height buffer; the later forced2 run consumes
most of it. The net gain remains between one and9/8, yet the retained
companion's relative gain loses an additional factor of order `3^r`.
A global controller must account for more than the endpoint buffer.

## Relation to the frozen v7 example

The v7 collapse family fixes `K` and lets the exit valuation grow; its
observed forced run eventually descends below the original source.
Here `K` grows with `r`, so all observed prefixes, including the entire
forced run, remain above the original source. This is a genuine change
in quantifiers. The underlying paired-word and exact-cylinder identities
are classical and already used in v7. No mathematical priority claim is
made for this counterfamily before comparison with the literature.
