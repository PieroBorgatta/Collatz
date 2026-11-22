# Guarded branching with prescribed source parity factors

Paper proof, 22 November 2026. Fix an actual target and its incoming
observed parent on any supplied injective unit segment. At all sufficiently
large selectable depths there are exponentially many actual distinct-parent
first arrivals whose full source prefixes contain every factor up to a
growing length. These catalogues evade every fixed transient prefix
automaton and the logarithmic gap cutoff. Their gain is exponentially
small in the branching depth. This gives a controlled test of the
limits of the prefix-mask method.

## An exact bridge to an arbitrary odd departure prefix

Let `u` be a nonempty binary word beginning in `1`. Its runs starting
at each `1` give a positive exponent list `w` of depth `k`, sum `D=|u|`,
and affine constant `C`. Let `y` be a positive odd unit. For any
integer `L>=k+4`, there is an integer

`L<=E<L+2*3^(k+1)`

and a positive odd unit `v` with exact word `w,(E)` to `y`.
Every odd state before `y`, including `v`, exceeds `y`.

In fact choose `x_*` modulo `3^(k+1)` by

`2^D x_* = C+3^k (mod 3^(k+1))`.

The residue `C` is a unit modulo three, since the last summand of
the forward affine constant is a power of two. Also `3 x_*+1`
is a unit modulo `3^(k+2)`. As 2 generates the unit group modulo
`3^(k+2)`, the congruence

`2^E y = 3 x_*+1 (mod 3^(k+2))`

has one exponent class modulo `2*3^(k+1)`. Choose its first lift
at least `L`. Put `x=(2^E y-1)/3`, which is integral and odd, and
`v=(2^D x-C)/3^k`, which is integral and odd with `v=1 (mod 3)`.

To obtain the exact states for `w`, apply the inverse odd formulas
`I_e(z)=(2^e z-1)/3` backwards from `x`. The numerator congruence
modulo `3^k` first makes the last inverse integral, because the last
contribution to `C` is `2^(D-e_k)`. Removing that summand and
substituting the resulting parent leaves the prefix congruence modulo
`3^(k-1)`, after canceling an invertible power of two. Induction
gives all integral odd states. The inequality `E>=k+4` gives
`x>=2^(k+1)y`. Each inverse formula retains at least half of a
state at least 2, so all of those states exceed `y`. Each inverse
formula now has the exact exponent since its output under the odd
map is odd. The unit condition at `v` propagates forward. This
checks the actual endpoint bit, including when `u` ends in zeros.

## Insert the bridge behind a full inverse tree

Write `n=n_j` for the selected observed target and `n_(j-1)` for
its parent. As in the [prefix mass note](PARITY_PREFIX_MASS_EN.md),
each positive odd unit has exactly two unit parents with exponents
in `3,...,8`. Each parent is at least twice its child since the
child is at least 1. Keep one first inverse branch at `n` with
parent different from `n_(j-1)`, and then both branches at each
further depth. The tree at inverse depth `d` has `2^(d-1)` distinct
leaves `y`, each at least `2^d n`. Each word from `y` decreases
strictly to `n`.

For each leaf choose its own bridge exponent, with the same `u` on
all leaves, and concatenate `w,(E)` with the leaf-to-`n` word.
Every state before the leaf exceeds it, and the leaf-to-target
word visits `n` only at the endpoint. Thus the whole word is an
actual first arrival at `n`, including time zero, and uses the
prescribed different last parent. Each new source has the same odd
distance `d+k+1` to `n`. Two different leaves cannot give the
same source because the leaf appears after exactly `k+1` odd steps.
No selected word can extend another in the inverse direction, since
they have the same depth. These claims allow `n` itself to be
periodic.

For `M=floor(log2(v))` and `N=floor(log2(n))` the construction gives

`N+d<=M<=N+8d+E+D`.

The lower inequality follows from `v>y>=2^d n`; the upper
inequality follows from the inverse upper bound `I_e(z)<2^e z`.

## Escape from all fixed transient prefix restrictions

For `d` large set `h=floor((1/2)log2(log2(d)))` and take `u`
to be `1` followed by the concatenation of all binary words of
length `h` in lexicographic order. Then `D=1+h*2^h=o(log d)`.
Every binary word of length at most `h` occurs as a factor in `u`.
Choose `L=max(k+4,9+2 ceil(log2(d+2)))` in the bridge. Uniformly
over the leaves, `E< L+2*3^(k+1)=o(d)`. In particular `D+E<=M`
for large `d`. The full source prefix therefore contains `u` and
the factor `0^(E-1)` at the bridge. For a fixed target, or along
choices with `N<=d`, this last run eventually has length greater
than `log2 M`.

A fixed deterministic binary automaton with `m` reachable live
states, an absorbing dead state, and a route to death from each
live state has a single word of length at most `m^2` that sends
every live state to death. Starting with all the live states,
kill one current state by a shortest word of length at most `m`.
The number of distinct current live states then drops by at least
one, since deterministic updates cannot increase it. Iterate to
empty the live set. For `h>=m^2`, this killing word occurs inside
`u`. Consequently none of the constructed full source prefixes
survives that automaton. The same argument simultaneously covers
any finite collection of such machines and any fixed forbidden
factor. The bridge zero run exceeds the growing gap cap in the
[prefix mass note](PARITY_PREFIX_MASS_EN.md). The words are deep
at the fixed target for sufficiently large `d`.

## Relative gain and precedent

The mass of these catalogues has an independent small bound.
For two integral parents at any unit target the exponents have
the same parity. Among pairs in `3,...,8`, their total gain is
at most `3/8+3/32=15/32`. Thus the total gain of the leaf-to-target
words is at most `(15/32)^d`. Appending the bridges multiplies it
by at most `(3/2)^k * 3/2^L`. For the fixed observed prefix the
total relative gain is bounded by

`(15/32)^d (3/2)^k (3/2^L) / Omega_j`.

The bridge gain is at most `3/16`, since `L>=k+4` and
`(3/2)^k * (3/2^L) <= (3/4)^k * (3/16)`. The bound therefore
decays exponentially for a fixed target and is summable in `d`.
It also gives a uniform bound across the entire supplied orbit.
For each target and depth choose one bridge per leaf, and use
`1/Omega_j<=b exp(27)/n_j`. The checked v7 reciprocal orbit
bound is below 81 on the observed injective shortcut segment.
Summing over all `d>=1` and all selected observed targets gives
total at most `81 (3/16) (15/17) b exp(27)`, which bounds any
finite selection of these constructions. The proof identifies
actual departures outside all fixed transient masks whose mass
is controlled by their growing inverse tails.

The primitive-root bridge is classical. Stérin's thesis, Theorem
1.73, produces ancestors at every sufficiently large odd distance
in any specified dyadic class, following the primitive-root
construction in Lemma 1.72. Weaver's modular routing work also
uses prescribed unit classes and the primitive root. The extra
assertion here inserts a jointly growing factor condition in a
branching family, pays for the extra clock, and preserves the
observed first-arrival and inverse-prefix conditions.
[Stérin, thesis, Section 1.6](https://mural.maynoothuniversity.ie/id/eprint/19476/1/Tristan%20Sterin%20thesis.pdf)
[Weaver, modular routing, paper 37](https://rstation.ai/problems/collatz/papers/37)
