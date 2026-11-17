# Arbitrarily many unit-cost exits at bounded net height

17 November 2026. Paper proof. This is a second, complementary obstruction
to paying local exit charges using only the net observed height. Unlike
the one-exit construction, every selected hidden valuation is exactly one.
Companions are reset locally; no claim is made about one inherited pair
across all the exits.

## Proposition

For each integer `J>=1`, there is a finite actual positive odd unit-source
Syracuse word having at least `J` selected exits of type `13`, each with
`nu_2(z-1)=1` at its exit endpoint `z`, with these properties:

- all observed exponents are at most three;
- every noninitial observed state exceeds the original source `b`;
- if `n` is the terminal observed state, then `1<n/b<4` and
  `1<(n-1)/(b-1)<5`;
- `b` can be chosen arbitrarily large.

At each selected exit a new local companion `x-2` at the relevant code
boundary is used, with the v7 exit relation `oddpart(z-1)`. A nonunit local
companion can be repaired by removing its first actual exponent-two step.
The proposition does not say that the original source `b-2` remains the
companion after earlier exits.

Thus no bound `sum selected t_i <= C0+C1*log(n/b)`, or its shifted-height
version, with fixed nonnegative constants can cover these finite paths,
even when every selected `t_i` equals one. Time, the expansion work, an
intermediate height or the costs and semantics of companion replacements
would have to enter a different proposed bound.

## A balanced macro language

Put `E=(1,2)`, `D=(1,3,1)`. Their homogeneous gains are

`alpha=9/8>1`, `beta=27/32<1`.

Starting with `H_0=1`, choose the next macro deterministically:

- if `H_i<32/27`, choose `E` and put `H_(i+1)=alpha*H_i`;
- otherwise choose `D` and put `H_(i+1)=beta*H_i`.

The interval `1<=H_i<4/3` is invariant. In the first case the new value is
less than `(9/8)(32/27)=4/3`; in the second it is at least one and less
than `(27/32)(4/3)=9/8`. Both macro choices occur infinitely often: an
eventual tail of `E` alone would escape the upper bound, whereas a tail
of `D` alone would fall below the lower bound.

Prepend the fixed buffer `E^5`, whose gain is
`C=(9/8)^5<2`. At a later macro boundary the full gain is `C*H_i`.
Inside `E` its two partial gains relative to that boundary exceed one.
Inside `D` the smallest partial gain is `9/16`, after its first two
letters. Since

`C*(9/16)=9^6/(16*8^5)=531441/524288>1`,

every nonempty letter prefix of the resulting word has gain greater
than one. The full gain at every macro endpoint is bounded by

`G=C*H_i<(4/3)C<8/3`.

Choose a finite macro prefix containing at least `J` copies of `D`. Each
such `D` contains `13` immediately followed by exponent one. At the state
`z` just after that `13`, the next exponent-one condition means
`z=3 mod4`, hence `nu_2(z-1)=1` exactly.

## Integer realization and a rational height bound

Let this finite exponent word be `W`, of length `L`, and let `G_i` be its
homogeneous prefix gains, with `G_0=1`. The exact cylinder of `W` is one
odd residue class modulo a power of two. Intersect it with `b=1 mod3` by
the Chinese remainder theorem. The resulting progression supplies
arbitrarily large positive odd unit sources realizing `W`; choose
`b>=max(L,16)`.

The affine formula gives the exact expression

`F_W(b)=G_L*(b+(1/3)*sum_(i=0,...,L-1) 1/G_i)`.

This follows directly by expanding the affine correction one odd step
at a time. Since all `G_i>=1`, the correction inside parentheses is at
most `L/3`. Hence the actual terminal state satisfies

`n/b <= G_L*(1+L/(3b)) <= (4/3)G_L <32/9<4`.

Every earlier noninitial state exceeds `b`, because its homogeneous gain
is greater than one and its affine correction is positive. Finally,

`(n-1)/(b-1) = n/b + (n/b-1)/(b-1) <4+3/15<5`.

All statements are finite, and restrictions on `b` leave an unbounded
arithmetic progression. QED.

## Scope and relation to the other counterfamily

The selected exit charge sum is at least `J`, while both net height
ratios have a common bound. This addresses repeated recharge directly,
rather than obtaining an unbounded charge from one large hidden valuation.
It uses only exponents one, two and three and fixed finite macros.

A new local pair is installed at macro boundaries after exits. Its
replacement cost has not been paid or proved useful for a global mass
construction. The proposition therefore rejects the stated endpoint-height
charge ansatz; it does not prove failure of every potential or finite-state
controller and does not supply nonsummable off-spine arrivals. No supplied
integer is asserted to realize the infinite balanced word. Only each
finite exact cylinder, with its own selectable source, is used.

The balancing argument is elementary and does not itself carry a novelty
claim. It extends this session's specific v7 exit counterexample. The
stronger same-original-companion conclusion, at the price of an unbounded
individual exit parameter, is proved in
`A_AFFINE_MENU_AFTER_REPAYMENT_EN.md`.

The adversarial-review agent checked the balancing invariant, exact affine
sum, absence of a drop, both height constants, and the finite-cylinder and
local-reset quantifiers. This is collaborating AI review of a paper proof;
no new Lean theorem or infinite integer realization is claimed here.

The original source also varies as the requested number of exits grows.
The refuted constants are universal, independent of that source. An
arbitrary `b`-dependent initial budget, a potential including `log(b)` or
a proposed `O_b(log(j))` bound on one fixed source is not excluded. The
construction gives no fixed-source contradiction to such a budget.

The sharper calculation in `B_MANY_EXIT_SOURCE_COST_EN.md` now proves a
family-wide allowance: every realization stopped after `r` selected D
blocks with `n/b<4` has `r<5b`. Thus a linear initial-source budget actually
pays the entire counterfamily. For selected CRT representatives in
`[2^A,7*2^A)`, it also computes
`r/log2(b)->log(9/8)/log(3)`. No logarithmic bound for every least compatible
source is proved. This quantifies the distinction between a net-height-only
counterexample and a failure of all source-dependent amortization.
