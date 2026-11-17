# Shallow inverse catalogues cannot supply nonsummable relative mass

17 November 2026. A post-v7 paper theorem. Its finite discounted shortcut-band and state-sum
estimates are separately formalized in `verification/DiscountedOrbitBudget.lean`;
that file does not formalize the entire inverse-tree or moving-orbit argument.
No external density, atom-floor, canonical-trace or mixing theorem is an input.

## Definitions and statement

Let `U` be the positive odd integers not divisible by three, and let `S` be
the Syracuse map. Suppose `n_j=S^j(b)` is an injective orbit in `U`. Write
`Omega_j=3^j/2^A_j` for its homogeneous gain and `P0=exp(27)`.
An inverse word at `n` is an actual positive-unit path `v -> n`, read from
`n` to `v` when discussing prefixes. Its gain is `Omega(w)=3^len(w)/2^sum(w)`.
The word set, rather than just the set of endpoints, is counted.

**Theorem.** At every selected time `j>=1`, take any finite set `W_j` of
actual inverse words at `n_j`, with lengths bounded by an integer `L_j`.
Put `N_j=floor(log2(n_j))` and `Gamma_w=Omega(w)/Omega_j`. If

`23 L_j <= N_j`,

then every finite sum of these relative gains satisfies

`sum_j sum_(w in W_j) Gamma_w < 19844 b exp(27)`.

If each `W_j` is prefix-free in the inverse direction, the smaller bound
`7216 b exp(27)` holds. In particular, the corresponding nonnegative
infinite sums converge. First arrival, a last parent different from the
observed one, additional conditions on inverse-word returns, and inverse prefix freedom
are not needed for the first bound. The per-root tree estimate also allows
periodic targets; the infinite observed orbit here is injective. Duplicate copies of the same word are
not allowed.

The stronger paper corollary `20 L_j <= N_j` is also proved in
`agents/B_BOUNDED_DEPTH_OBSTRUCTION_EN.md`, using a different rational
parity split. Its bounds are respectively `55231 b exp(27)` and
`20084 b exp(27)`. The `/20` corollary is not a new Lean declaration.
A further attributed recursive-packing corollary in
`agents/B_RECURSIVE_PACKING_DEPTH14_EN.md` excludes depth up to
`floor(log2(n_j)/14)`, with a uniform finite constant not numerically evaluated.
None of these thresholds is asserted optimal.

## 1. Complete one-step arithmetic

For `n in U`, a unit parent is `I_e(n)=(2^e n-1)/3`, with `e>=1`,
`2^e n=1 mod3`, and `2^e n!=1 mod9`. Positivity, oddness and the exact
valuation follow from these conditions. Powers of two modulo nine have
period six. Summing the complete geometric progressions of legal exponents
gives the two components of the gain sum, according to the parent modulo
three:

| n modulo 9 | parent class 1 contribution | parent class 2 contribution |
| --- | ---: | ---: |
| 1 | 16/21 | 4/21 |
| 2 | 32/21 | 8/21 |
| 4 | 1/21 | 16/21 |
| 5 | 8/21 | 2/21 |
| 7 | 4/21 | 1/21 |
| 8 | 2/21 | 32/21 |

Set `h(n)=1` in class `1 mod3` and `h(n)=2` in class `2 mod3`. Then

`sum_(Sx=n, x in U) (3/2^a(x)) h(x) <= q h(n)`, with `q=11/7`.

The six row ratios are `8/7,8/7,11/7,2/7,2/7,11/7`. This `q` is optimal
among weights constant on the two unit classes modulo three: if their
ratio is `r>0`, the rows `4 mod9` and `8 mod9` force

`21q >= 1+16r`, and `21q >= 32+2/r`.

The first expression increases and the second decreases; they cross at
`r=2`, with value33. This restricted optimization says nothing about
finer or unbounded weights.

## 2. A finite-tree bound

On each actual inverse edge assign the nonnegative quantity

`p(n->x)=(3/2^a(x)) h(x)/(q h(n))`.

Its complete row sum is at most one. For a finite inverse-prefix-free word
family, upward induction on its finite prefix tree gives

`sum_w Omega(w) h(v_w)/q^len(w) <= h(n)`.

The proof works with cyclic targets: the tree consists of word labels,
so two nodes can represent the same integer. Infinite branching also
causes no exchange of limits, because only a finite selected subtree is
used. At depth at most `L`, it follows that

`sum_w Omega(w) <= h(n) q^L <= 2 q^L`.

For an arbitrary finite set of distinct words of length at most `L`,
apply the fixed-depth bound separately at each level. Thus

`sum_w Omega(w) <= 2 sum_(ell=0..L) q^ell < (11/2) q^L`.

This upper bound deliberately allows every actual word, including words
that would fail the guards of v7's off-path conditional budget. The
obstruction therefore also holds for its more restricted legal catalogues.

## 3. A finite discounted occupation estimate

Put `rho=51/50`. The v7 shortcut band estimate, for any finite injective
positive shortcut segment, reads

`b_N/2^N <= N/2^N + h_N + l_N`,

`h_N=(5/4)^N (2/3)^floor(3N/5)`,

`l_N=3^floor(3N/5)/2^N`.

These envelope names are unrelated to the two-residue weight `h(n)`.
The temporal deletion of the last `N` points is part of that already
proved estimate; injectivity of the map on arbitrary integer sets is
not assumed.

Multiply by `rho^N` and sum finitely many bands. The terminal term is
bounded by

`sum_(N>=0) N (51/100)^N = 5100/2401`.

For `N=5r+s`, `0<=s<5`, the heavy and light ratios are

`rho^5 * 3125/3456`, and `rho^5 * 27/32`,

both strictly below one. The resulting bounds, valid for every finite
band cutoff, are

`C = 5100/2401 + 75712580/21287 + 32971210900/684318223`

`  = 18022694394927687820/4996509130459343 < 3608`.

All comparisons and geometric sums are rational. No asymptotic estimate
has been imported in this step. Since `1/n <= 1/2^N` in the `N`th band,
this gives the uniform finite bound

`sum_(n in segment) rho^floor(log2 n)/n < 3608`.

The standalone Lean file checks the discounted band bound, the state-sum
reduction and the final finite shortcut occupation theorem, together with
the exact numerical certificates. The inverse-tree and moving-Syracuse
application remain paper proofs. The final declaration is
`CollatzShadowing.PostV7.finite_orbit_discounted_reciprocal_sum_lt`.

## 4. Moving targets and the depth restriction

The exact rational comparison `q < rho^23` implies

`q^L_j <= rho^N_j` whenever `23L_j<=N_j`.

For the observed path, first arrival gives

`n_j=b Omega_j P_j`, with `1<=P_j<=exp(27)`.

The shortcut realization of any finite observed prefix is injective,
including its final odd state. Indeed a repeated shortcut state would
force a repeated later odd state, or contradict first arrival at the
last displayed odd state. Therefore the discounted shortcut bound also
bounds its Syracuse subsequence.

The inverse-tree estimate now gives, for prefix-free families,

`sum_(w in W_j) Gamma_w <= 2 b exp(27) rho^N_j/n_j`.

Sum over any finite set of selected times and use the finite occupation
bound. This proves `7216 b exp(27)`. Replacing2 by `11/2` proves19844
for arbitrary distinct-word sets. Every step uses nonnegative finite
sums; bounded partial sums then give the infinite-series conclusion.

## Consequence for the research programme

In any successful nonsummable-Gamma construction, the words deeper than
`floor(log2(n_j)/23)` must themselves carry nonsummable total relative
mass: the shallow part is always summable. The `/20` paper refinement
strengthens this exclusion. Unbounded exponents, an arbitrary number of
legal branches per target, and ignoring prefix overlaps do not rescue a
catalogue confined to this depth range.

This does not rule out all local algorithms, all finite-state algorithms,
or paired paths retained from an initial seed. Such a companion can have
depth comparable to `j`, far beyond the excluded logarithmic range. The
result supplies a necessary architectural condition for one mass strategy;
it does not produce a lower bound, a descent certificate, or an effective
search cutoff for all possible predecessors.

## Attribution and originality boundary

Exact inverse rows, positive-operator majorants, Kraft inequalities, and
parity-count orbit sparsity all have precedents. The prior project horizon
bound is a reciprocal-square estimate; its bounded-slope suffix obstruction
fixes targets and controls source counts. Those statements have different
quantifiers from this first-order moving-target theorem. The focused
literature comparison found no equivalent of this exact shallow-catalogue
summability interface in the sources consulted. This is not a guarantee
of worldwide priority. Any publication should present it as a narrow
candidate deduction with its proof and the stated previous ingredients.
