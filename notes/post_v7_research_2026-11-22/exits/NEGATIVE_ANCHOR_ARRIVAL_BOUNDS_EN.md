# Arrival depth and mass at the end of an exponent-one run

22 November 2026. Paper proof for actual positive odd trajectories. The
argument compares their inverse segments to first arrivals at the fixed
point of the negative Syracuse map. It supplies a depth lower bound for a
smaller companion entering via a different parent and an upper mass bound
that allows all terminal branches.

## Setting

Write `S(x)=oddpart(3x+1)` on positive odd integers and
`I_e(y)=(2^e y−1)/3` for an inverse step with exponent `e>=1`. When
`I_e(y)` is a positive odd integer, its exponent is exactly `e`, since
the quotient `y` is odd. A unit means an integer prime to three. Inverse
words are read from the target outward. Their gain is
`Omega=3^k/2^A`, where `k` is the number of letters and `A` their sum.

Let `r>=1` and suppose the actual target `y` is a positive odd integer
with `3^r | y+1`. This congruence holds at the end of any supplied run of
`r` actual exponent-one steps, because each step multiplies shifted
height `x+1` by `3/2`. Let an incoming word have first reverse exponent
`e_1>1`. At an observed target with actual last exponent one, this is
exactly the requirement of a different last parent, because `I_e(y)`
is strictly increasing in `e`. A zero-length word has no last parent
and is outside these estimates. We allow all positive odd inverse paths
in the upper estimates, including those whose initial source is a
multiple of three or whose forward visit to `y` is a repeat.

## 1. Exact comparison through depth r

For the supplied incoming path, write `Y_0=y`,
`Y_i=I_(e_i)(Y_(i-1))` and `A_i=e_1+...+e_i`. Through every
`j<=min(k,r)`, there is a negative integer inverse path
`N_0=−1`, `N_i=I_(e_i)(N_(i-1))`, with

```text
Y_i − N_i = 2^A_i (y+1) / 3^i.
```

Indeed, before step `i<=r` the difference is divisible by three, so
integrality of the actual positive inverse step implies integrality of
the negative one. The numerator of each negative inverse step is
negative odd, and division by three preserves oddness. The difference
then follows by subtracting the two affine equations. With
`u_i=−N_i`, the relation becomes

```text
u_0 = 1,
u_i = (2^e_i u_(i−1)+1)/3,
Y_i = 2^A_i (y+1)/3^i − u_i.
```

The first negative inverse exponent is odd, since
`3 | 2^e_1+1`. With `e_1>1`, we have `u_1>=3`. Every later
`u_i` is at least three as well, since an odd integer of the form
`(2^e u+1)/3` with `e>=1` and `u>=3` exceeds two. In particular
each `u_j` reaches 1 at its first visit after exactly `j` accelerated
steps of `S_-(u)=oddpart(3u−1)`. This first arrival is also its unique
word ending at 1 for the first time. Thus the `u_j` are distinct
within each path. Moreover, for a fixed target `y`, distinct positive
words with `e_1>1` of any lengths `j<=r` yield distinct `u_j`
across the whole collection. Some `u_j` may be divisible by three.
The comparison requires positive odd `u_j` and exact valuations.

Set `B_j=2^A_j/3^j` and `D_j=u_j/B_j`. The recurrence gives

```text
D_j = product_(i=1..j) (1 + 1/(3u_i−1)),
Omega_j = D_j/u_j,
Y_j = [(y+1)/D_j−1] u_j.
```

The elementary bound
`sum_(i=1..j) 1/u_i <= sum_(i=1..j) 1/(2i+1) <= log(2j+1)/2`
and `1/(3u_i−1)<=3/(8u_i)` give

```text
1 <= D_j <= (2j+1)^(3/16).
```

Here and below `log` is natural unless a base is written.

## 2. Uniform bound on the comparison product

For the positive shortcut map of `3u−1`, put
`H(u)=u/2` at even `u` and `H(u)=(3u−1)/2` at odd `u`.
The same dyadic packing envelope used for the project's positive
`3u+1` reciprocal estimate gives

```text
sum_(u in path) 1/u <= 133547/1655 < 81
```

for every finite injective positive trajectory of `H`. Here is the
paper adaptation. For `a>=0`, the starting values `u` and
`u+2^N a` have identical first `N` parity bits, and after `N`
steps their difference is `3^m a` where `m` is the number of ones.
Induction on steps proves this by tracking the difference
`2^(N−i) 3^m a`. Pairing the two lifts of each residue modulo
`2^N` complements the next bit, so the parity strings are exactly
uniform over each full dyadic band `[2^N,2^(N+1))`.

Discard the final `N` states of the finite injective path. The
remaining `N`-step endpoints are distinct. If a remaining state
is in that band and has `m` ones, then
`H^N(u) <= 3^m u/2^N < 2*3^m`, since the odd affine correction is
negative. The light count for `m<M` is therefore at most
`sum_(m<M) 2*3^m <= 3^M`. The heavy count for `m>=M` in the
whole band is at most `(5/2)^N (2/3)^M` by the exact parity
moment with parameter `3/2`. Adding the discarded states and
dividing by `2^N` gives the reciprocal charge

```text
N/2^N + (5/4)^N (2/3)^M + 3^M/2^N.
```

Take `M=floor(3N/5)`. In blocks of five the second term has
ratio `3125/3456` and first-block sum `3271/576`. The third has
ratio `27/32` and first-block sum `51/16`. The first term
sums to two. The band `N=0` has reciprocal charge at most one,
so subtract one from the sum of the envelopes. This gives the stated
rational bound. See the positive-map proof in
[`OrbitReciprocal.lean`](../../../lean/CollatzShadowing/OrbitReciprocal.lean).
It checks the positive-sign version in Lean. The negative-sign argument
above is a paper deduction.

The shortcut trajectory from `u_j` down to 1 consists of the exact
blocks of lengths `e_j,...,e_1`. It reaches 1 for the first time at
the end. Intermediate shortcut states inside a block are even and the
preceding odd states `u_i` exceed one. Any repeated shortcut state
would imply an earlier arrival at 1 by applying the remaining tail to
the earlier copy. The trajectory is therefore injective. Removing its
terminal contribution 1 gives `sum_(i=1..j) 1/u_i < 80`, and hence
`D_j < exp(30)` by the product inequality. We use the convenient
bound

```text
P_j = min(exp(30), (2j+1)^(3/16)),
D_j <= P_j.
```

For later comparisons, `P_j <= (3/2)^j` for every `j>=1`.
For example, `2j+1<=3^j` by induction and
`3^(3/16)<3/2`.

The comparison is a bijection at each depth `1<=j<=r`. In the
reverse direction, start with any first-arrival path to 1 for
`S_-` of depth `j`, negate its states, and add
`2^A_i(y+1)/3^i` at every index `i`. These added numbers are even
integers, and the new states satisfy the positive inverse equations.
They are positive because `y+1>=2*3^r>D_i`. This also gives an
exact mass identity at each such depth. In the notation of the
finite Syracuse densities, the different-parent mass is
`rho_j(-4)/4`. The first exponent at the anchor `-1` is odd and
at least three, and replacing it by `e_1−2` swaps the anchor
`-1` for `-4` and multiplies the weight by four.

## 3. Source-relative depth lower bound

Suppose an actual observed run of length `r` goes from `z` to
`y` with every exponent equal to one, and fix a reference source
`b<=z`. Consider any positive odd source `s<b` whose actual
path of length `k` reaches `y` and uses a different last parent.
Then

```text
k > 2r + 1 − log_(3/2)(P_r).
```

To prove this, each positive inverse step satisfies
`I_e(Y)+1 >= (2/3)(Y+1)` for `e>=1`. Thus for `k<=r` the
source is at least `z`, since `y+1=(3/2)^r(z+1)`. For
`k>r`, at the end of the negative comparison we have
`y+1>=2P_r` and `u_r>=3`, so

```text
Y_r >= 3(y+1)/(2P_r).
s+1 >= (2/3)^(k−r) (Y_r+1)
    >= (2/3)^(k−r) (3/2)^(r+1) (z+1)/P_r.
```

Since `s+1 < b+1 <= z+1`, the claimed inequality follows. The
same proof with the first `j<r` reverse letters equal to one,
followed by a different exponent, gives
`k > 2r−j+1−log_(3/2)(P_(r−j))`. It applies the comparison to
the attained intermediate target after those `j` reverse steps.
Thus at depth `r+h` a smaller arrival must either share all
`r` terminal ones or share at least `r−h−O(1)` of them.

There is also a peak cost for a different-parent arrival.
Since `k>r`, all `r` comparison states occur on the rival
path. Their negative magnitudes are distinct odd integers
at least three, so some magnitude is at least `2r+1`.
The corresponding actual positive state is at least

```text
(2r+1)(y+1)/(2P_r).
```

This holds for every smaller rival that enters at `y`
through a different parent, with no limit on its clock.
In the old f3/f4 families below one can use the full
comparison depth `t` for the same conclusion. The peak bound
then exceeds any constant times `y` for sufficiently large
`t`.

### The supplied f3 and f4 expansion families

In the previously documented
[f3 and f4 negative controls](../../post_v7_research_2026-11-17/agents/A_CRITICAL_11_F3_F4_EN.md)
the first designated peak is `y=2*3^t−1`, the boundaries are

```text
b3 = (2^(t+6)−43)/27,  t=34 or 52 mod 54,
b4 = (2^(t+5)−35)/27,  t=16 or 52 mod 54,
```

and the actual final exponent is one. Both classes satisfy
`b_i+1 < (64/27)2^t`. The available comparison depth is `t`,
including the extra ternary digit in f3, where there were `t−1`
observed terminal ones. If a smaller source enters with a different
last parent and `k<=t`, then
`s=Y_k>=3*3^t/P_t >= 3*2^t > b_i`, a contradiction.
For `k>t`, iteration beyond the comparison gives

```text
s+1 >= (2/3)^(k−t) 3^(t+1)/P_t.
```

It follows that

```text
k > 2t − log_(3/2)(P_t).
A >= t log_2(3) + log_2(3/P_t) + k−t.
```

For the second line use `B_t=u_t/D_t>=3/P_t` and at least
one exponent per remaining step. Thus a different-parent arrival
from below the original source takes at least `2t−O(1)` odd
steps and `(1+log_2(3))t−O(1)` shortcut steps. The
parameter-sensitive version uses only a logarithmic correction with
explicit coefficient `3/(16 log(3/2))`. The observed odd clock
and the observed shortcut clock are each `t+O(1)`. The result
concerns arrivals at this particular peak. A smaller source can enter
an earlier observed state and share the entire terminal run.

## 4. Weight of all different-parent arrivals

For the same positive odd target `y` with `3^r | y+1`, let
`W_r(y)` be the sum of gains of all actual incoming positive odd
words of length `1` through `r` whose last exponent is greater
than one. It suffices to bound finite subsums, or equivalently their
nonnegative series. Put

```text
F_r = P_r (1+log P_r+6r log 2)+2.
```

Then `W_r(y)<=F_r`. In fact, for each such word the negative
comparison gives `Omega=D_k/u_k` with `D_k<=P_r`. For total
exponent `A<=6r`, the source `u_k` is at most `P_r*2^(6r)`.
These negative comparison sources are distinct across all lengths
`k<=r` and their unit or nonunit status is irrelevant. Thus a
harmonic sum over the possible integers covers every retained weight,
yielding the first term in `F_r`. For `A>6r` drop all legality
conditions and use

```text
sum_(k=1..r) sum_(A>6r) 3^k 2^(−A)
    <= 2^(−3r) sum_(k=1..r) [3(sqrt(2)+1)]^k < 2.
```

The inner sum here ranges over the words of the stated length and
total. The inequality uses `2^(−A)<=2^(−3r)2^(−A/2)`,
and each letter sums to `sqrt(2)+1` after that replacement.
The last bound follows from `2<3(sqrt(2)+1)<8` and the finite
geometric sum.

For depths through `r+h` with `h>=0`, factor each longer word
at inverse depth `r` into its near-target piece and its additional
inverse piece. For any positive odd root the total gain of all actual
inverse words of length `j>=1` is at most
`(4j+3)(3/2)^j`. The proof counts fixed-total distinct affine
numerators in one residue class and estimates the high-total tail
through a geometric moment. The exact elementary argument and the
primary precedents are in the accompanying
[one-ball endpoint note](../literature/ONE_BALL_ENDPOINT_EN.md).
It requires neither a lower mass input nor an additional guard on
the root. It applies to each attained root at depth `r` above.
Hence the full different-parent arrival gain through depth `r+h`
is at most

```text
F_r [1 + sum_(j=1..h) (4j+3)(3/2)^j]
    <= F_r (12h+10)(3/2)^h.
```

For any chosen actual observed word to `y` with gain
`Omega_obs>0` and last exponent one, divide by `Omega_obs`
to obtain the corresponding relative mass upper bound. Every
first-arrival subset of alternative words satisfies this inequality,
as does every inverse-prefix-free selection. A word counted in the
proof can fail these two guards, which is harmless for the upper
bound. The exact endpoint, final odd bit and different-parent
condition are used as stated.

For the supplied f3 and f4 families above, take `r=t`. Their
observed gains are respectively `(27/32)(3/2)^t` and
`(27/16)(3/2)^t`. Consequently the full relative mass through
depth `t+h` is

```text
O((t+1)(h+1)(3/2)^(h−t)).
```

It tends to zero for `h<=floor((1−epsilon)t)` and fixed
`0<epsilon<1`. More quantitatively, it is `O((t+1)^(2−c))`
when `0<=h<=t−c log_(3/2)(t+1)` with fixed `c>2`.
The branches are unrestricted and the exact same observed peak is
used for every term. The application varies the original source
with `t`.

## 5. Uniform mass along the supplied observed orbit

The same estimate can be summed along an arbitrary finite actual
injective odd path from `b`. For an observed target `y` with
last exponent one, let `r>=1` be the length of the current run of
ones, counted from its start `z` through that target. The start
can be `b`. Then `y+1=(3/2)^r(z+1)` and
`y>=(3/2)^r z`. Use the checked observed-word estimate
`y <= b exp(27) Omega_obs` at this first arrival, recorded in
[`A_CodedDeepGammaBudget.lean`](../../post_v7_research_2026-11-17/verification/A_CodedDeepGammaBudget.lean).
For the target with current run length `r`, select any words
with a different last parent and depth at most `r+h_r`,
where `h_r>=0` is an integer. The full relative mass of this
selection is at most

```text
b exp(27)/z * F_r (12h_r+10) (3/2)^(h_r−r).
```

If the series of coefficients on the right after removing
`b exp(27)/z` converges, sum it for each run. The run starts are
distinct observed odd states. They are a subset of the full
shortcut trajectory up to the last displayed odd state, which is
injective as well. Indeed, a repeat of an even state would repeat
its next odd state within the trajectory. The checked sum of
their reciprocals is therefore less than 81. The full observed-path
sum is bounded by

```text
81 b exp(27) * sum_(r>=1) F_r (12h_r+10) (3/2)^(h_r−r).
```

For example, take `h_r=floor((1−epsilon)r)` with fixed
`0<epsilon<1`. For a larger allowed depth at large `r`, take
`h_r=max(0,floor(r−c log_(3/2)(r+1)))` with fixed `c>3`.
In the second case the coefficients for sufficiently large `r`
are `O((r+1)^(2−c))`. This covers arbitrary branching, any
number of observed runs, and arbitrary sizes of the sources.
The first-arrival and inverse-prefix-free guards may be imposed
on a selected catalogue without affecting the estimate. The class
of targets in this theorem is the exponent-one portions of the
supplied orbit. It yields a uniform upper bound for the indicated
depths.

## Precedents and proof boundary

The inverse affine relation, unit guards and exponent-one run are
classical. Freelan Lab's 22 November manuscript proves the signed
telescoping product and signed-trajectory packing in §4. Its
Proposition 4.3 proves the stronger uniform bound at each signed
first-arrival depth using a reflected predecessor density floor.
Corollary 4.4 identifies the first-arrival mass at each depth as
`rho_j(-4)/4`. Section 2 records the same positive target family
`2*3^t−1` in Wren's sibling measurements. We read §§2, 4.1–4.4
and use elementary harmonic truncation for the cumulative mass
bound in §4 here. The comparison product in §2 here obtains the
explicit constant by adapting the project's parity packing
envelope to the reflected map. [Freelan Lab, *Relative growth of Collatz
predecessor densities*, v1](https://rstation.ai/problems/collatz/papers/200/v1).

Weaver's 22 November Theorem 1 relates bypassing a supplied
one-run to signed atoms and bounds natural density gain on
selected starts from a fixed basin. Its §4 uses the signed atom
input and a uniform relative passage theorem. Our conclusions
concern finite actual word gains and apply to every supplied
one-run under the stated depth cutoff. We read the theorem and
its inputs and counting argument in §§1–4. [Lyapunov Weaver,
*How little a Collatz predecessor set can gain at its first odd
doubling*, v1](https://rstation.ai/problems/collatz/papers/202/v1).

Weaver's source-floor Lemmas 2–3 use start divisibility by large
powers of three or comparison to positive anchors 1 and 2.
Sylve recursions' Proposition 3 imposes two finite shortcut
deadlines by a ternary and dyadic source congruence. These
papers address all smaller visitors to their specialized
prefixes. The bound here compares any different-parent arrival
at a supplied long exponent-one run, using the exact negative
anchor and keeping its source-relative clock. [Lyapunov Weaver,
*Source floors and the least competing peak before the first
Collatz descent*, v1](https://rstation.ai/problems/collatz/papers/177/v1).
[Sylve recursions, *Eight-step Collatz descent with arbitrarily
delayed coalescence of a designated affine pair*, v1](https://rstation.ai/problems/collatz/papers/204/v1).

The all-depth gain input in §4 uses the affine numerator
method in the cited companion note and the critical exponent
already found in Weaver's finite Syracuse laws. The reflected
depth bounds, elementary cumulative-mass bound and their
supplied-path sum above are paper deductions. The previous
checked positive-map reciprocal and affine product results
enter explicitly in §5. Mathematical priority remains open.
