# Source-height cost of the many-small-exit counterfamily

17 November 2026. Paper calculation, independently checked by the
construction and adversarial agents. This quantifies the source-size
qualification in `A_MANY_SMALL_EXITS_EN.md`. It does not prove a global
amortization theorem for arbitrary companion changes.

## Exact word counts at the r-th designated exit

Put `E=(1,2)`, `D=(1,3,1)`,

`alpha=9/8`, `beta=27/32`, `C=alpha^5`.

After the preload `E^5`, start a macro gain `H=1`. Apply `E` when
`H<1/beta=32/27`, and otherwise apply `D`. The established invariant is
`1<=H<4/3`. Stop immediately after the `r`-th `D`, for `r>=1`; call
the full observed word `W_r`.

Let `u_r` be its number of post-preload `E` blocks. Immediately after
each `D` one has `1<=H<alpha`. The rule performs the smallest number of
`E` blocks needed to make the next `D` leave `H>=1`. Consequently

`u_r=ceil(c*r)`, where `c=log(32/27)/log(9/8)`.

The number `c` is irrational: a rational equality would give an equality
between positive powers of two and three. Thus for `r>=1`,
`theta_r=u_r-c*r` lies strictly between zero and one, and

`H_r=alpha^theta_r`.

The word length and exponent total are exactly

`L_r=10+2*u_r+3*r`,

`A_r=15+3*u_r+5*r`.

Each designated `D=131` has an exit13 followed immediately by exponent1,
so its local hidden valuation is exactly1. The sum of these selected
local costs is therefore `r`. Other possible descriptions or resets are
not added to this selected cost sum.

## An exponential-size representative is sufficient

The exact valuation cylinder of `W_r` is one odd class modulo
`2^(A_r+1)`. Impose the additional unit class `b=1 mod3`; their
intersection is one class modulo

`P_r=3*2^(A_r+1)=6*2^A_r`.

Every interval of length `P_r` contains a representative. In particular
choose `b_r` in

`2^A_r <= b_r < 7*2^A_r`.

For `r>=1`, this automatically gives `b_r>=max(L_r,16)`. Every
nonempty homogeneous prefix gain is greater than one, so all actual
observed states exceed `b_r`. The same bounded-gain argument as in the
original family gives endpoint `n_r/b_r<4`.

The logarithmic cost is explicit:

`A_r <= log2(b_r) < A_r+log2(7)`.

The elementary logarithmic identity

`3*c+5=log(3)/log(9/8)`

therefore yields

`r/log2(b_r) -> log(9/8)/log(3)`.

Equivalently, for this controlled selection the local cost is of order
the initial bit length. The asymptotic ratio concerns the chosen
representatives, not the least compatible positive source.

One may instead choose the first compatible representative above
`max(L_r,16)`. It satisfies

`b < max(L_r,16)+6*2^A_r < 7*2^A_r`.

This also proves an exponential upper bound for the minimum source in
the construction. It supplies no exponential lower bound for that
minimum.

## A linear source allowance pays every bounded-endpoint realization

There is a stronger uniform statement that does not depend on choosing
a particularly large CRT representative. Consider **any** positive odd
source realizing `W_r` with endpoint `n/b<4`.

Let `G_i` be the gain of its first `i` observed letters, with `G_0=1`.
The preload and balanced rule imply

`G_i<=2*C` for every displayed prefix, and `G_(L_r)>=C`.

Indeed macro boundary gains lie between `C` and `4C/3`; an internal
first exponent1 multiplies by3/2 and is the largest internal gain.
The preload itself also stays below `2C`.

The exact affine summation identity is

`n=G_(L_r)*[b+(1/3)*sum_(i=0..L_r-1)1/G_i]`.

Thus the additive term inside brackets is at least `L_r/(6C)`, and

`n >= C*b+L_r/6`.

Combining with `n<4b` gives

`L_r<6*(4-C)*b`.

Since `3r<=L_r` and `C>3/2`, it follows that

`r<2*(4-C)*b<5b`.

Therefore an initial allowance `5b` pays all the selected local costs
in **every** realization of this family with the stated bounded endpoint
ratio. This is a proved family-wide source-dependent bound, not merely
the observation that arbitrary constants can be attached to one example.

It remains specific to this symbolic family and these local costs.
Nothing here bounds the cost of arbitrary global controller histories.

## What is and is not known about the least source

Let `b_min(r)` be the least unit source `b=1 mod3` realizing `W_r` and
having `n/b<4`. Such sources exist by the controlled CRT construction.
The preceding arguments give the genuine bounds

`r/[2*(4-C)] < b_min(r) < 7*2^A_r`.

They leave a substantial gap between linear and exponential source
height. In particular, this note does not prove that
`r=O(log(b_min(r)))`, and does not prove its negation. A claim about all
least representatives would require additional arithmetic information
about their exact binary cylinder residues.

For the explicitly selected exponential-size representatives, a
logarithmic initial allowance is compatible with the examples, with the
ratio computed above. For all bounded-endpoint realizations a linear
initial allowance is rigorously sufficient. These two different
quantifiers must not be conflated.

The counterfamily still refutes uniform net-height-only debits: `r`
can be arbitrarily large while the endpoint ratio stays below4. It
does not refute arbitrary source-dependent allowances. The unresolved
possibility of a global potential including initial source information
therefore remains, for a precise quantitative reason.
