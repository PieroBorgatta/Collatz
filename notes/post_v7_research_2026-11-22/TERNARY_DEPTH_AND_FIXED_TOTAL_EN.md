# Quadratic inverse rows and the full source parity budget

Paper proofs, 22 November 2026. The shallow gain bound here strengthens
the pointwise row application in [the depth-12 note](SHALLOW_DEPTH_EN.md).
A complete finite source-prefix application pairs it with the deep
estimate in [the mass note](PARITY_PREFIX_MASS_EN.md).

## 1. Exact fixed-total bounds

For a depth `k>=1` and an inverse word of positive exponents
`e_1,...,e_k`, let `D_i=e_1+...+e_i`, `D=D_k`, `Q=3^k`,
and let the numerator be

`C_w=sum_(i=1)^k 3^(i-1) 2^(D-D_i)`.

At any fixed total `D=d` the numerators are distinct, by recovering
their strictly decreasing binary exponents from smallest to largest.
The full proof is in [Section 1 of the depth-12 note](SHALLOW_DEPTH_EN.md).
Let `N_d(z)` count such words with `C_w=2^d z (mod Q)`.
Their unnormalized density on the ternary quotient is

`rho_(k,d)(z)=Q 2^(-d) N_d(z)`, and `rho_k=sum_d rho_(k,d)`.

Every genuine depth-`k` word at a positive odd target `y` contributes
its actual gain to a term in `rho_k(y mod Q)`. This follows from its
affine identity. Including all words in the congruence costs only an
upper bound. These are probability weights of words, not a sampling
model for the individual moving orbit.

If one congruence class has `m` numerators, their increasing order
gives `C_i/Q>=i-1`. Hence

`m^2 <= m+2 sum_i C_i/Q`.

Use two independent-letter laws, the fair-gap law
`p(e)=2^(-e)` and the tilted law `g(e)=3*4^(-e)`.
Write `D_i^p,D_i^g` for totals of independent samples from the
indicated laws, with a zero total for zero letters. The quotient
`C_w/Q=(1/3) sum_(i=1)^k prod_(j=i+1)^k (2^(e_j)/3)`.
Under the initial product law `g`, multiplication by one
`2^(e_j)/3` replaces `g(e_j)` exactly by `p(e_j)`. Consequently,
with normalized counting measure on the quotient,

`||rho_(k,d)||_2^2 <= Pr(D_k^g=d)
  + (2/3) sum_(i=1)^k Pr(D_i^g+D_(k-i)^p=d)`.

The probability generating functions for a single letter are
`G(z)=3z/(4-z)` and `P(z)=z/(2-z)`. Exact finite telescoping gives

`sum_(i=1)^k G^i P^(k-i)
 = (3/2) (2-z)/(1-z) (G^k-P^k)`.

Indeed multiply the sum by `G-P=2z(1-z)/[(4-z)(2-z)]`.
As `(2-z)/(1-z)=1+1/(1-z)`, its coefficient at any total is
`(3/2)` times the sum of a difference of two probabilities
and a difference of two cumulative probabilities. Each difference
is at most one, so the coefficient is at most three. All series
here are formal coefficient identities, and every coefficient
contains only finitely many terms. The bound rewrites exactly as
`2 Pr(D_k^g=d)-Pr(D_k^p=d)` plus the difference of the two
cumulative probabilities. Convolution cannot increase the largest
point probability, so `Pr(D_k^g=d)<=3/4` for `k>=1`. Thus for
every `k,d`,

`||rho_(k,d)||_2^2 <= 5/2`.

This bound is for the **unnormalized** slice of total `d`.
Its mean is `Pr_p(D_k=d)`, which may be small. Dividing by that
mean can lose a large factor.

## 2. Full row energy and attributed ingredients

An elementary consequence is `||rho_k||_2=O(k+1)`.
For `k<=d<7k`, the triangle inequality and the preceding bound
cost at most `6 sqrt(5/2) k`. The discarded tail has sup norm at
most `[6(3/4)^7]^k<1` by applying Markov's inequality at
`4/3` to the independent fair gaps, as in the depth-12 note.
The depth-zero row is the constant one.

A shorter way to obtain the full bound alone is to use Cauchy–Schwarz
over the `6k` totals and then the numerator spacing inequality.
After summing those totals, the `g`-law expectation of `C_w/Q`
is `k/3`, since each suffix factor has expectation one.
The bulk energy is at most `6k(1+2k/3)` and the tail estimate
then gives `||rho_k||_2^2 <=12k(1+2k/3)+2`.

The full-row energy and numerator injectivity have precedents.
[Weaver, paper 9 v2, Section 7 and Theorem 8](https://rstation.ai/problems/collatz/papers/9/v2)
gives an elementary proof of `||rho_k||_2^2<=12k^2`,
with primary antecedents in
[Tao, Proposition 1.14 and the collision estimate](https://arxiv.org/html/1909.03562v7).
An even stronger linear full-row bound is stated in
[Weaver, paper 146 v1](https://rstation.ai/problems/collatz/papers/146/v1).
Cassian Mahler uses the same spacing and change of law on suffixes at a
subcritical tilt. [Paper 164 v1, (2.7)–(2.11)](https://rstation.ai/problems/collatz/papers/164/v1)
The fixed-total comparison above keeps the total in the
spacing argument and evaluates its finite geometric sum exactly.
It is distinct from a uniform second moment of the conditioned law.
See the literature audit for known related fixed-total estimates.

## 3. The shallow mass bound

Use a finite actual positive odd unit segment
`n_0=b,...,n_J` with distinct states. The shortcut expansion
is injective through `n_J`. An earlier visit to that endpoint
would already be a displayed odd visit, and any earlier repeated
state would force such a visit by determinism. Write
`N_j=floor(log2(n_j))`. A selected nonempty word reaching
`n_j` is shallow if

`3^len(w) <= 2^N_j`.

It may have arbitrary complexity. Fix one dyadic target band
`[X,2X)` with `X=2^N`, and one depth `k` occurring in the
shallow part. Thus `Q=3^k<=X`. Each residue mod `Q`
occurs at most `1+X/Q` times in this band. Therefore

`sum_(X<=n<2X) rho_k(n)^2
 <= (X+Q) ||rho_k||_2^2 <= C X (k+1)^2`.

Use the [previously attributed finite trajectory packing](../post_v7_research_2026-11-17/DEPTH13_AND_GROWING_BUDGET_EN.md)
`A(X)<=K X^beta` at `beta=19/20`, which applies to
the injective shortcut expansion. The target states in
the band are distinct and number at most `K (2X)^beta`.
Cauchy–Schwarz gives

`sum_(j:n_j in band) rho_k(n_j)
 <= C' (k+1) X^((1+beta)/2)`.

The row bounds distinct words at that same target and depth.
For each of them the conversion from gain to relative gain
is multiplication by `1/Omega_j<=b exp(27)/n_j`.
So this band's depth-`k` relative mass is at most
`C' b exp(27) (k+1) X^(-(1-beta)/2)`.
There are `O(N+1)` possible depths, each at most `O(N+1)`.
Summing `O((N+1)^2) 2^(-(1-beta)N/2)` over the bands
gives a uniform finite upper bound. All intermediate sums are
nonnegative. No alternative first arrival, different last parent,
inverse prefix freedom or density assumption is needed in the
shallow argument.

The cutoff and integer residue counting have a close antecedent.
Weaver's Theorem 12 and Corollary 17 use `3^k<=X` with multiplicity
at most a constant times `X/3^k` and a Hölder comparison to lower
bound a number of selected physical sources for a fixed root.
Here the integer samples are the actual target states of a single
observed segment, the bound is an upper bound, and the complementary
depth certifies the full dyadic source prefix.
[Weaver, paper 9 v2, (36) and (B13)–(B14)](https://rstation.ai/problems/collatz/papers/9/v2)

The same calculation covers slightly larger depths if
`Q<=X^(1+delta)` with any fixed `0<delta<1-beta`, since
`X+Q<=2X^(1+delta)` and the remaining exponent is still
negative. For instance `20N>=31k` is within this range:
`(20/31) log2(3)<21/20` by the integer comparison
`3^400<2^651`. We use `Q<=X` as the standard split
because it exposes a particularly simple exact deep guard.

## 4. Full source clock for the deep complement

For a genuine complementary word from source `v` of depth
`k` to target `y`, put `M=floor(log2(v))`,
`N=floor(log2(y))`, and `A=D`. The affine identity gives

`2^(M+N) < 3^k 2^M <= 3^k v <= 2^A y < 2^(A+N+1)`.

Hence `M<=A` by integer exponents. The first `M` source
departure bits are entirely in the actual word. At equality they
use every departure bit, and the final odd endpoint bit remains
part of the exact arrival premise. The whole length-`M` fair cube
is realized exactly once in the aligned dyadic source band.
Thus the exponential piece budget and the growing-gap or transient
DFA bound can use the full source band, together with the deterministic
multiplicity of guarded first arrivals.

The improved split is a paper consequence of combining the
classical finite energy and the attributed finite trajectory packing.
`verification/ExactDeparturePrefix.lean` checks the exact deep
clock and the finite guarded source-prefix inequality.
`verification/ShallowBandEnergy.lean` checks the finite
relative-mass to selected-row energy inequality at a fixed depth,
total, and target band.
The power packing, row-probability analysis and resulting infinite
shallow sum are paper steps in this session.
