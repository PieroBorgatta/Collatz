# A bounded-depth obstruction for genuine inverse catalogues

17 November 2026. Paper proof developed by the adversarial-review agent,
with a two-residue weight improvement supplied by the coordinator. This is
not a new Lean declaration. It uses the published v7 finite reciprocal and
band-count estimates as already proved inputs. No external density theorem
or atom-floor hypothesis is needed. Priority has not been established.

## 1. Exact unit-parent sums

Let `U` be the positive odd integers not divisible by three, and let
`S(x)=(3x+1)/2^a(x)`. An actual unit parent of `n in U` has the form

`I_e(n)=(2^e n-1)/3`, with `e>=1`,

and is allowed exactly when `2^e n=1 mod3` and `2^e n!=1 mod9`.
These conditions ensure an integral positive odd unit parent and exact
valuation `e`; positivity is automatic for the allowed positive targets.
The edge gain is `w_e=3/2^e`.

The powers of two modulo nine have period six. Exactly two classes of
exponents modulo six survive. Summing the two geometric series gives the
following exact row sums. The two components separate parents congruent
to one and two modulo three.

| n mod9 | allowed exponent representatives in 1..6 | component sums, denominator21 | total gain |
| --- | --- | --- | --- |
| 1 | 2,4 | (16,4) | 20/21 |
| 2 | 1,3 | (32,8) | 40/21 |
| 4 | 2,6 | (1,16) | 17/21 |
| 5 | 3,5 | (8,2) | 10/21 |
| 7 | 4,6 | (4,1) | 5/21 |
| 8 | 1,5 | (2,32) | 34/21 |

For example, `n=4 mod9` permits exponents `2 mod6` giving a parent
`2 mod3`, and `0 mod6` giving a parent `1 mod3`. Their gains are
`(3/4)/(1-1/64)=16/21` and `(3/64)/(1-1/64)=1/21`.
Thus the unweighted row bound is `q0=40/21`.

There is a better elementary weight. Put `h(n)=1` when `n=1 mod3`
and `h(n)=2` when `n=2 mod3`. The exact table gives

`sum_(Sx=n, x in U) (3/2^a(x))*h(x) <= q*h(n)`,

with `q=11/7`. The six row ratios are respectively
`8/7,8/7,11/7,2/7,2/7,11/7`.

This value is optimal among positive weights constant on each of the two
unit classes modulo three. Indeed, normalize `h1=1,h2=r>0`. Targets
`4 mod9` force `21q>=1+16r`, and targets `8 mod9` force
`21q>=32+2/r`. The increasing and decreasing expressions cross at `r=2`,
where both equal33. For `r<2` the latter is larger than33; for `r>2`
the former is larger. This is a restricted weight optimization, not an
optimality claim for weights depending on more ternary digits.

## 2. Weighted inverse Kraft inequality

**Lemma.** Fix a unit target `n` and any finite family `W` of actual
inverse words from `n` to unit seeds `v_w`, prefix-free when read in the
inverse direction. The empty word is allowed. Then

`sum_(w in W) Omega(w)*h(v_w)/q^len(w) <= h(n)`.

In particular, if all lengths are at most `L`,

`sum_(w in W) Omega(w) <= h(n)*q^L <= 2*q^L`.

**Proof.** At each inverse node define the nonnegative edge quantity

`p(n -> x)=(3/2^a(x))*h(x)/(q*h(n))`.

The exact row inequality says that its sum over all unit parents is at
most one. The product along an inverse word telescopes to
`Omega(w)*h(v_w)/(q^len(w)*h(n))`.
Take the finite tree consisting of all prefixes of words in `W`. Its
leaves are exactly the selected words, because `W` is prefix-free.
Induction upwards on this finite tree shows that the sum of all leaf
products is at most one. Infinitely many available parents cause no
problem: only finitely many edges are retained at each node, so their sum
is also at most one. This proves the first statement. For the second,
use `h(v_w)>=1`, `q>1`, and `len(w)<=L`. QED.

The proof does not require first arrivals or nonperiodicity. If a target
is periodic, distinct inverse words may describe repeated visits; their
word labels still define a tree, and prefix-freeness prevents an ancestor
and its extension from being counted together. The later moving-orbit
application does require an injective observed orbit.

Without prefix-freeness, a bound valid for all distinct actual words of
length at most `L` is `2*sum_(ell=0..L) q^ell`. This follows by applying
the fixed-depth case at each level. A catalogue with duplicate words is
not a set of different certificates and is excluded.
Since `q=11/7`, this upper bound is strictly smaller than `(11/2)*q^L`.
Thus the summability conclusions also hold without prefix-freeness,
with this larger factor in place of two.

## 3. Fixed-depth moving targets cannot supply nonsummable mass

Let `n_j=S^j(b)` be an injective positive odd unit orbit. Let
`Omega_j=3^j/2^A_j` be its observed gain. At each selected time `j>=1`,
choose any finite inverse-prefix-free catalogue `W_j` of actual unit
arrivals at `n_j`, all of length at most the same `L`. They may be
off-spine or not. Set `Gamma_w=Omega(w)/Omega_j`.

**Theorem.** For every finite set of selected times,

`sum_j sum_(w in W_j) Gamma_w < 162*b*exp(27)*q^L`.

Consequently the corresponding infinite nonnegative series converges.

**Proof.** The observed first-arrival product satisfies
`n_j=b*Omega_j*P_j`, `1<=P_j<=exp(27)`. The previous lemma therefore
bounds the catalogue's contribution at time `j` by
`2*q^L/Omega_j <= 2*b*exp(27)*q^L/n_j`.
The v7 reciprocal bound on the injective shortcut orbit applies to its
odd Syracuse subsequence and gives `sum_j 1/n_j<81`, interpreted as a
uniform bound on all finite sums. Multiply. QED.

All genuine off-spine catalogues satisfy this upper bound, because they
are subsets of the permitted arrivals. The theorem cannot produce the
missing lower allocation. It shows that a plan restricted to uniformly
bounded inverse depth cannot produce a nonsummable relative first-order
mass, even if it allows unbounded exponents, all legal branches, and an
arbitrarily large finite number of leaves per target. This is stronger
than ruling out a fixed finite dictionary.

The conclusion is specific to inverse depth. The paired companion path
from the original seed may have depth comparable to `j`; it is not
excluded by this theorem. The theorem also does not rule out a construction
that changes targets, uses increasing depth, or has a different objective
than the nonsummable-Gamma criterion.

## 4. Logarithmically growing depth: checked scope

The same argument combines with the sharper band-count estimate in v7.
For `N_j=floor(log2(n_j))`, its bound is

`b_N/2^N <= N/2^N+h_N+l_N`,

where `h_(5r+s)=(3125/3456)^r*h_s` and
`l_(5r+s)=(27/32)^r*l_s`, `0<=s<5`.
Thus a prefix-free catalogue depth `L_j<=c*log2(n_j)` remains summable
whenever

`c*log2(q) < min(log2(3456/3125),log2(32/27))/5`.

For `q=11/7`, `c=1/23` satisfies this strictly: the exact rational tests
are `q^5*(3125/3456)^23<1` and `q^5*(27/32)^23<1`.
For instance, the stricter integral condition `23*L_j<=N_j` is enough.
The coordinator's consolidation supplies explicit grouped constants and
the final selected formulation. The geometric-series argument proves the
claim for an infinite injective orbit by bounding every finite family;
no interchange of signed limits is involved.

For comparison, the raw unweighted `q0=40/21` gives `c=1/33`. The tempting
`c=1/32` fails that particular envelope by a small margin:
`q0^5*(3125/3456)^32>1`. Failure of this sufficient test is not a
counterexample to summability for depth `log2(n)/32`; it says only that
the unweighted band-envelope proof does not establish it.

### A stronger paper corollary from a different parity split

The finite parity-count argument preceding the selected `M=floor(3N/5)`
specialization in v7 in fact gives, for every integer `M>=0`,

`b_N/2^N <= N/2^N + (5/4)^N*(2/3)^M + 3^M/2^N`.

Take `M=floor(14N/23)`. Define

`H_s=(5/4)^s*(2/3)^floor(14s/23)`,

`J_s=3^floor(14s/23)/2^s`,

`a=(5/4)^23*(2/3)^14`, `d=3^14/2^23`, `rho=43/42`.

Then `H_(23r+s)=a^r*H_s` and `J_(23r+s)=d^r*J_s`.
The following three comparisons are exact rational inequalities:

`11/7 < rho^20`, `rho^23*a<1`, `rho^23*d<1`.

Consequently, for any catalogue depths satisfying `20*L_j<=N_j`,
`q^L_j<=rho^N_j`, and the same grouped-series proof gives

`sum_j rho^N_j/n_j <= C_20`,

where

`C_20 = (rho/2)/(1-rho/2)^2`

`       + (sum_(s=0..22) rho^s*H_s)/(1-rho^23*a)`

`       + (sum_(s=0..22) rho^s*J_s)/(1-rho^23*d)`.

Direct exact rational arithmetic proves `C_20<10042`. Therefore every
finite family of inverse-prefix-free catalogues at these depths satisfies

`sum_j sum_w Gamma_w < 20084*b*exp(27)`.

For arbitrary finite catalogues of distinct words at these depths,
without prefix-freeness, the corresponding bound is
`sum_j sum_w Gamma_w < 55231*b*exp(27)`.

Only the finiteness, rather than these deliberately loose constants, is
the research conclusion. This `/20` corollary uses a new paper-level
choice of the parity cutoff. It is separate from any new Lean module
using the simpler frozen v7 `/23` envelope; no automatic formalization of
the different cutoff is asserted.

## 5. Verification and originality boundary

The accompanying exact-rational script checks the six legal exponent
classes, component row sums, weight ratios, and strict threshold
comparisons. The proof above is general; a finite script is not its
substitute. No external analytic hypothesis is used. The main input is the
existing v7 reciprocal/sparsity theorem, and the tree inequality is the
standard positive-supermartingale/Kraft argument. The potentially useful
addition is their specific composition into an obstruction for genuine
moving-target inverse catalogues. It should be compared with existing
weighted inverse-tree literature before any priority claim.
