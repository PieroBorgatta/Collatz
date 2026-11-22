# Actual inverse mass from sparse source-band parity prefixes

Working proof, 22 November 2026. The discussion concerns upper bounds for
actual arrivals on a supplied observed orbit. It uses the classical
Terras–Everett shortcut parity correspondence, the project's observed
first-arrival product bound, and the earlier deterministic source multiplicity
theorem. The complete mathematical proof below is on paper. See the
verification records for the scope of the standalone Lean checks.

## 1. Setting and exact clocks

Let `T(x)=x/2` on even positive integers and `T(x)=(3x+1)/2` on odd
ones. On positive odd integers let `S(x)=(3x+1)/2^a`, where
`a=nu_2(3x+1)`. A unit is an odd positive integer prime to 3.
An actual word `w=(a_1,...,a_l)` from `v` has length `l`, exponent
sum `A`, gain `Omega(w)=3^l/2^A`, and shortcut departure bits

`pi(w) = 1 0^(a_1-1) ... 1 0^(a_l-1)`.

The state at shortcut time `A` is odd. Thus the full exact cylinder
specifies the first `A` departure bits and also the final bit `1` at
time `A`. A prefix of the departure bits is only a necessary
source condition. An allowed prefix supplies no claimed arrival.
An exact word actually arriving at an odd target cannot visit that
target during one of its even intermediate shortcut states.

Let `n_0=b,...,n_J` be an actual finite injective segment of the unit
map `S`. At each index `j=1,...,J` select a finite set of distinct
nonempty actual words from unit sources `v` reaching `n_j` for the
first time, including the test at time zero. Require the last odd
parent to differ from `n_{j-1}`. Put `Gamma(w,j)=Omega(w)/Omega_j`,
where `Omega_j` is the homogeneous gain from `b` to `n_j`.
There is at most one selected word per pair `(v,j)` by deterministic
first arrival. A source has multiplicity at most two across all
indices, even if the continuation enters a cycle. On an infinite
injective observed orbit the multiplicity is at most one. These are the
earlier deterministic bounds from 17 November, including the checked
finite declaration `PostV7.FirstArrivalMultiplicity.card_off_first_arrivals_le_two`.
Inverse prefix freedom is valid in the v7 lower-allocation problem and
need not be added to these upper bounds.

Put `M=floor(log2(v))` and `N_j=floor(log2(n_j))`. Fix an integer
`d>=1`. Call a word deep when `N_j<d*l`. The actual affine identity

`2^A n_j=3^l v+C_w`, with `C_w>=0`,

gives `2^(M+l)<=3^l v<=2^A n_j<2^(A+d*l)`, so
`M<A+(d-1)*l<=d*A`. Consequently `L_M=floor(M/d)` satisfies
`L_M <= M` and `L_M < A`. This ensures that the first `L_M` bits
are a prefix of the actual arrival word. The stronger split used in
this session is shallow when `3^len(w)<=2^N_j`. Its complementary
word has `M<=A` by the exact inequality
`2^(M+N_j)<3^len(w)*2^M<=2^A*n_j<2^(A+N_j+1)`.
It therefore supplies the full length `L_M=M` source prefix.
The [quadratic row note](TERNARY_DEPTH_AND_FIXED_TOTAL_EN.md) pays
the shallow side of that split.

## 2. Per-band mass theorem

For each source band `M`, let `P_M` be any set of binary words of a
common length `L_M <= M` and set `p_M=|P_M|/2^L_M`.
For the moment assume that each selected arrival in the band has its
actual source parity prefix in `P_M`. The sets must bound the union
of all selected prefixes in the band, across the observed targets.
The same proof works for any prefix length `L_M <= M` under this
actual-source test. The choice `floor(M/d)` above makes it a test of
the supplied arrival word for deep incidences.

For completeness, the shortcut affine lift proves the classical exact
count. For any source `x` and `L`, replacing `x` by `x+2^L t`
preserves the first `L` departure bits and shifts `T^L(x)` by
`3^q t`, where `q` counts their ones. To see this, through time
`i<=L` the shift is `2^(L-i)3^q_i t`. It preserves parity for
`i<L` and the next affine step multiplies it by `1/2` or `3/2`.
In particular the two lifts of each residue mod `2^L` have identical
first `L` bits and opposite next bit. Induction from length zero gives
one source residue per prefix. The band `[2^M,2^(M+1))` is exactly
aligned modulo `2^L`, so each prefix occurs on exactly `2^(M-L)`
integers in the band, before requiring units or actual arrivals.

The physical sources therefore contribute reciprocal sum at most `p_M`,
since each reciprocal is at most `2^(-M)`. Counting all incidences
costs at most `2 p_M` (at most `p_M` on an infinite injective
orbit). Actual affinity and the observed first-arrival correction bound
`P_j<=exp(27)` give

`Gamma(w,j) <= b exp(27)/v`.

Thus for any finite collection of tested source bands `E` the selected
incidences have total relative mass at most

`2 b exp(27) sum_(M in E) p_M`.

The factor two can again be removed for the infinite injective orbit.
This is a finite bound, including when `p_M=0` or `L_M=0`.
If `sum_M p_M<infinity`, it is uniform over all finite selections
using that envelope. Finitely many exceptional bands may use `p_M=1`.
The word-specific cylinder is never inverted to produce an arrival.

Adding the complementary shallow bound from the quadratic row note
gives uniform summability over the full catalogue class. That shallow
bound works on arbitrary finite distinct-word sets. No density floor
or unverified analytic claim enters.

## 3. Linear periodic-piece budget, with band-dependent dictionaries

Fix a band. A dictionary `D_M` is a finite set of nonempty
positive-exponent words. A piece is either one positive exponent or a
positive power of a dictionary member. The dictionary is shared across
the whole band's selected sources and targets. It may vary with the
band, and its members can have arbitrary length. Let
`K_M=|D_M|+1`, and let `P=ceil(log2(4K_M))`.

If the word has at most `s_M` pieces, cut its shortcut bit expansion
after `L=L_M` departures. The resulting prefix consists of `r<=s_M`
positive-length chunks. Each complete chunk and the possibly truncated
last chunk is determined by its length and piece type. A free exponent
type is a prefix of `1000...`. A power of a given `q in D_M`
is a prefix of `pi(q)pi(q)...`. The lengths sum to `L`. In the
upper count we may admit arbitrary lengths for every chunk, ignoring
the divisibility restrictions on complete dictionary pieces. Thus the
number of distinct possible length-`L` prefixes is at most

`sum_(1<=r<=min(s_M,L)) binom(L-1,r-1) K_M^r`.

For `L>=1`, set `z=1/(4K_M)`. Since `0<z<1`, the displayed
count is at most

`z^(-s_M) K_M z (1+K_M z)^(L-1)
 <= 2^(P s_M) (5/4)^L`.

If `2P s_M<=L`, the allowed fraction is at most
`2^floor(L/2)(5/8)^L`. For `L=0` the same bound is 1. Splitting
even and odd lengths sums this bound exactly to
`(1+5/8)/(1-2(5/8)^2)=52/7`. In particular the
cutoff

`comp_{D_M}(w) <= floor(floor(M/d)/(2 ceil(log2(4(|D_M|+1)))))`

makes the deep mass at most `(104d/7)b exp(27)`, since each value
`L=floor(M/d)` occurs on exactly `d` bands. The full-prefix split
takes `L=M`, so its stronger restriction is
`comp_{D_M}(w)<=floor(M/(2 ceil(log2(4(|D_M|+1)))))`, with deep mass
at most `(104/7)b exp(27)`. This includes a
positive coefficient times `log2(v)` for every fixed dictionary.
The previous `(4/9) sqrt(M)` restriction was a full-word coding
criterion. Here the prefix lengths are bounded by the observed
precision, including a cut inside a gap, so there is no parameter clock
or whole-word Kraft charge.

For a sharper entropy form, replace `binom(L-1,r-1)` by
`binom(L,r)` and optimize `z=delta/(K_M(1-delta))`, where
`delta=s_M/L` and `0<delta<K_M/(1+K_M)`. This gives fraction at most

`2^(-L [1-H_2(delta)-delta log2(K_M)])`.

In particular a uniform positive margin in brackets is sufficient.
More generally it suffices that the margin times `L` is eventually
at least `(1+epsilon)log2(M)` for some `epsilon>0`. The uniform
union premise is essential. Independently chosen dictionaries for
individual words can encode each word as one piece without paying for
the union.

## 4. Arbitrary branching under a growing gap cap or factor restriction

Suppose every selected word in band `M` has all exponents at most
`B=B_M>=1`. Its first `L` departure bits avoid the factor `0^B`.
For fair binary words let `p_t(B)` be the probability of no `0^B`
in `t` bits. Then `p_t=1` for `t<B`, `p_B=1-2^(-B)`, and for
`t>B`

`p_t=p_(t-1)-2^(-B-1) p_(t-B-1)`.

Indeed a word first failing at bit `t` has a surviving prefix of
length `t-B-1` followed by `10^B`. Since the probabilities are
nonincreasing, this gives

`p_L(B) <= exp(-(L-B)_+/2^(B+1))`.

Consequently it is sufficient that
`(L_M-B_M)_+/2^(B_M+1) >= (1+epsilon) ln M` eventually.
For the deterministic length `floor(M/d)`, one explicit choice is
`B_M=floor(log2(M/(8d ln M)))` for sufficiently large `M`.
It grows as `log2 M-log2 ln M-O_d(1)`. With the full `L=M`
prefix, the sharp worst-case probability scale and the exact floor
grouping at the threshold are in the [DFA and run note](adversarial/PREFIX_DFA_AND_RUN_THRESHOLD_EN.md).
In particular every fixed
gap cap is paid, whatever the recurring branching. The same method
pays any fixed forbidden nonempty binary factor by splitting into
disjoint trials of its length. A proper regular restriction on complete
words need not exclude any prefix or factor, so properness alone does
not suffice.

The growing cap has a sharp probability scale. Write `a=2^(-B-1)`.
The recurrence gives, by induction,
`p_t/p_(t-1)>=1-2a`: for `t>B` the subtraction as a fraction of
`p_(t-1)` is at most `a(1-2a)^(-B)<=2a`, since
`(1-2^(-B))^B>=1-B2^(-B)>=1/2`. Therefore for `t>B` the ratio
belongs to `[1-a(1-2a)^(-B),1-a]`. Uniformly as `B` grows,
`-ln p_L = La+O(Ba+LBa^2)` for `L>=B`. For
`B=log_2 M-log_2 ln M+O(1)` and `L` a fixed positive
fraction of `M`, the error tends to zero. Thus summability of
`p_L` is exactly that of `exp(-La)` in this scaling. Failure
of that summability test alone says nothing about actual selected
first arrivals or their mass.

## 5. A check that the branching extension has actual realizations

At every positive odd unit target `y`, among six consecutive
exponents `3,...,8` exactly two give an odd unit parent
`(2^a y-1)/3`. Exactly three have the required parity for
integrality, and among them the residues of `2^a y` modulo 9
are `1,4,7` in some order. Only the first gives a parent
divisible by 3. These parents exceed `y` (also at `y=1`), and
their exponent is exact since `y` is odd.

At each chosen actual target `n_j`, omit the observed last parent
from these two, choose a remaining branch, and grow the complete
binary inverse tree below it to depth `l`. At least `2^(l-1)`
distinct positive unit sources arrive for the first time at `n_j`,
through different last parents from the observed one. Same-depth
words are inverse-prefix-free. Monotone reverse height excludes any
earlier target occurrence. Distinct words cannot give the same
source at this common depth by determinism. This construction works
at the targets of the supplied orbit. It provides no unbounded
relative-mass lower bound.

For each fixed target, these sources have `M<=N_j+8l`. For any
fixed periodic dictionary, the number of length-`l` words on the
six-letter alphabet with at most `O(sqrt(l))` pieces is
`exp(O(sqrt(l) log l))`: at each piece choose one of six free
exponents or one dictionary type and a power at most `l`.
So an exponentially large subfamily escapes the old square-root
restriction. It also cannot all have an injective full-word binary
code of length `<=M/13+c` for fixed `c`, since there are only
`O(2^(8l/13))` such binary strings at fixed target. The gap cap
pays this family by actual source counts.

## 6. Attribution and logical boundary

Riho Terras, *A stopping time problem on the positive integers*,
Acta Arithmetica 30 (1976), and C. J. Everett, *Iteration of the
number-theoretic function f(2n)=n, f(2n+1)=3n+2* (1977), supply the
classical parity mechanism. The transfer from short parity events
to source reciprocity is also explicit in *Reciprocal cuts of the
Collatz inverse graph and a uniform hitting deadline* (rStation
paper 195 v1, 22 November 2026, Proposition E and Section 6.3),
there applied to exceptional first-descent/window sets, not to the
actual moving-target Gamma class with a shared dictionary and
last-parent multiplicity. The run recursion is classical. The
local candidate contribution is the moving-target combination and the
linear periodic-piece consequence. No independent human review or
priority is claimed.

A sufficient unbounded-mass certificate must leave the paid classes.
This includes respecting the original first-arrival, different-parent
and inverse-prefix conditions and doing so at the actual supplied
targets. The upper results do not exclude a finite budget threshold
for an unrelated constant and furnish no positive lower allocation.
