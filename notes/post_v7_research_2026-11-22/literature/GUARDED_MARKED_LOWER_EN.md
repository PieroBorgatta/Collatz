# Actual marked arrivals with a uniform positive raw mass

22 November 2026. This is a conditional paper construction at each
specified actual target of a supplied positive odd unit orbit. The
condition is the bounded-real fixed-total atom input of Weaver and
Wren, stated explicitly as Input 3.3 in Freelan Lab. The input is a
written analytic result, with the verification scope recorded in the
[sampling interface audit](SIBLING_COMPARISON_DEPENDENCIES_EN.md).

## Result and input

Fix a positive odd unit target `y` and the observed odd parent `p`
of `y`. There are absolute constants `c,theta>0` and a bounded
entrance exponent `E`, chosen at this target, with the following
property conditional on the stated input. For every sufficiently large
integer `D`, every integer `1<=L<=theta D` and every set `P`
of binary words of length `L` beginning with one, there is a finite
catalogue of actual odd unit arrivals at `y` whose total gain is at
least

`c * |P| / 2^L`.

Every arrival uses a different last parent from `p`, first hits
`y` with the time-zero test, has exact shortcut clock `D+L+E`,
and has a length-`L` source prefix in `P` with the endpoint
parity bit one. The inverse words are prefix-free, because any
proper extension would increase that common total clock.
The source heights are at least `2^(D/7) y` for all large `D`.
The exact depth can depend on the prefix and on the central row.

Write `beta_w=sum_(i=1)^k 3^(i−1) 2^(-D_i)` for the
outward inverse offset of a word of odd depth `k` with
partial totals `D_i`. The external input gives constants
`F,delta,c_1>0` and an onset such that, for all large
`k`, every exact total `D` with `|D−2k|<=sqrt k`,
every integer `0<=h<=delta k` and every unit residue
`s mod 3^(k+h)`, at least

`c_1 2^D / (3^(k+h) sqrt k)`

words have that length and total, with
`beta_w<=F` and `beta_w=s mod 3^(k+h)`.
The input comes from Lemma 7's selected-block floor on a
fixed unit cylinder, spread to the other cylinders by a
bounded first exponent, with the exact total adjusted in the
central window. [Weaver and Wren #48 v2, Lemma 7 and Theorem 8](https://rstation.ai/problems/collatz/papers/48/v2)
[Freelan Lab #200 v1, Input 3.3](https://rstation.ai/problems/collatz/papers/200/v1)

## Exact guards and summation

Choose an interval of 12 consecutive exponents beginning above
an absolute constant large enough that every integral parent
`y'=(2^E y−1)/3` there exceeds `max(2F,y)`.
There are four unit parents in that interval, since `2` has
order six modulo nine. Exclude the observed parent `p` and the
at most one parent on the forward orbit of `y`. Choose one
remaining parent `y'` with exponent `E`. Its gain
`g_E=3/2^E` has a uniform positive lower bound.

For any `u in P`, parse its shortcut departures as the
concatenation of one followed by zero or more zeros, completing
the last gap at a stipulated odd endpoint. This stipulates a
bit after the `L` prescribed departures. Its forward
exponent word has total `L`, odd depth `m` with
`1<=m<=L`, and offset numerator `C_u` in
`2^L x=3^m v+C_u`. Here `C_u` is odd and is a unit
modulo three. Prescribe

`2^L r=C_u+3^m mod 3^(m+1)`.

If the source `x` of the base word has this residue,
backward application of the prescribed word yields an
integer `v=1 mod 3` at its new initial state. At each
step integrality follows by reducing the numerator modulo
three and cancelling the corresponding odd-step factor.
The exact odd endpoints give each stipulated valuation,
including when the last departure bit in `u` is zero.

Take all integer `k` with
`|k−D/2|<=sqrt D/10`. There are order `sqrt D`
of them, and each lies in `|D−2k|<=sqrt k` for large
`D`. Set `h=m+1`. Taking
`theta=min(delta/10,1/100)` ensures `h<=delta k`.
Use the fixed-total input at the unit residue

`s=y'−3^k 2^(-D) r mod 3^(k+m+1)`.

The resulting base words have actual positive odd source
`x=2^D(y'−beta_w)/3^k` and prescribed terminal inverse
residue `r`. Full numerator integrality forces each partial
inverse to be integral. The real offsets are nonnegative
and each partial offset is at most the terminal offset,
so positivity holds throughout by `y'>2F`. Further,
`x>=2^(D/6−1)y'` for large `D`, because
`D−k log_2 3>=D/6` in the central row. Every inverse
step at a state at least two retains at least half its value.
Thus reversing the `m` programmed steps leaves every
state above `y'`, and gives `v>=2^(D/7)y'` for large
`D`. Starting from the unit `v`, all subsequent odd
states are units. At the other end use the chosen branch
from `y'` to `y`. A path through `y'` cannot visit
`y` earlier, since that would put `y'` on the forward
orbit of `y`. The time-zero test follows from the lower
source height.

The base words from each `k` and each prescribed prefix
have total mass at least their count times their common
weight. After adding the prefix and entrance, this gives

`[c_1 2^D/(3^(k+m+1) sqrt k)] (3^k/2^D)
 (3^m/2^L) g_E = (c_1 g_E/3) 2^(-L)/sqrt k`.

All complete words have shortcut duration `L+D+E`. At
a fixed source the actual bits and all odd valuations up to
this duration are deterministic. Thus different words give
different sources, also across `k` and across prescribed
prefixes. The marked prefixes occupy their requested initial
positions. Summing over `k` and over `u in P` proves the
claimed lower mass. Each individual gain is at most
`(3/2)^L 2^(-D/6) g_E<=2^(-D/7)` for large `D`.
Consequently any choice with a fixed positive fair fraction
contains exponentially many distinct sources.

## Actual families outside sparse prefix classes

The mask theorem may now be applied in the opposite direction.
For any predetermined summable fair envelope `p_M` on the
first `M` shortcut bits in the aligned source bands, the
sum of the gains of the above sources in those masks is at
most

`y * sum_(M>=floor(D/7)) p_M`,

since the weights are at most `y/v` and all sources are
distinct. For a fixed target this tends to zero. For varying
targets one can choose `D` sufficiently large at each actual
target. Enlarging `D` also puts every complete arrival in
the deep regime, where the full `M`-bit source prefix
belongs to the arrival word. Thus for any positive fixed
fraction of prescribed length-`L` words one can discard
the mask and still retain order-one raw mass and exponentially
many paths. One example discards all words surviving any
transient binary automaton of size at most
`floor(log_2(M/[16 ln M ln ln M]))` for large `M`.
The survival union bound in the DFA note is summable at
that schedule. A separately prescribed summable gap or
periodic-piece mask can be discarded as well.
[Source-band mass theorem](../PARITY_PREFIX_MASS_EN.md)
[Sharp DFA and union estimate](TRANSIENT_DFA_SURVIVAL_EN.md)

At a supplied observed target `y=n_j`, division by its
observed gain `Omega_j` gives a relative lower bound of
order `b/y` for a positive fraction of prefixes. The
construction works at actual moving targets by choosing
their separate depths. It takes large sources. The sum
of this guaranteed scale over a distinct forward orbit
is finite by the earlier uniform orbit packing, so the
lower bound alone supplies no divergent total.

## Earlier constructions

The same central exact-total input is already converted to
physical counts in Freelan Lab's reflected-root Lemma 4.1
and Wren's uniform predecessor count. Weaver's paper 9,
Appendix C, equations (C12)–(C13), supplies compatible
upper counts at actual positive roots with retained clock.
Shaik gives positive natural density for visits to any
fixed positive unit target on the optimal first-order
ordinary-clock scale. Recent rapid-octave work instead
uses faster tilted clocks and dyadic padding with a
different gain scale. These sources precede the physical
fixed-target counts. The deduction here inserts an
arbitrary prescribed fair prefix at its natural mass cost,
uses common shortcut duration across the central rows,
and preserves the last-parent and inverse-prefix guards.
[Freelan Lab #200 v1](https://rstation.ai/problems/collatz/papers/200/v1)
[Wren #10 v3](https://rstation.ai/problems/collatz/papers/10/v3)
[Weaver #9 v2, Appendix C](https://rstation.ai/problems/collatz/papers/9/v2)
[Shaik, positive-density fixed-target result](https://doi.org/10.5281/zenodo.22871622)
[Weaver, rapid-octave discussion](https://rstation.ai/r/collatz/posts/102)

## A weaker floor for unmarked branching

The weaker El Jaouhari uniform unit-atom lower bound suffices
for catalogue mass bounded away from zero at every large odd
depth, if the quantitative location and the programmed marking
are dropped. Choose the same nonperiodic off-parent entrance
`y'` as above. At each depth `k`, integrality of the full
numerator at the positive odd `y'` gives the exact positive
odd inverse path. The terminal source can be divisible by three.
Replacing its final outward letter `e` by `e+2` takes a
nonunit source `x` to the unit `4x+1`, injectively, with
one quarter of the weight. A sharper comparison comes
from admitting one extra outward step. All sources at depth
`k` that extend to depth `k+1` are units, and each
all-odd one-step row sum is at most two. Therefore the
genuine unit row has gain sum at least
`rho_(k+1)(y')/2>=alpha/2`. Appending the fixed
entrance retains a uniform positive constant.

The least physical source of these rows tends to infinity
with `k` for each fixed `y'`. Every fixed finite set of
sources can hit the nonperiodic `y'` at most once per source
and can therefore meet only finitely many depth rows. This
pays every predetermined summable source-band mask with
gain tending to zero as above. After discarding that mask
one may retain a finite subsum of at least half of the
remaining raw gain. The maximum gain per word tends to
zero by the reciprocal source bound, so the cardinalities
of such finite subsums tend to infinity. The common odd
depth gives inverse-prefix freedom. The stronger synchronized
result yields the additional exponential count and exact
fair marking. [El Jaouhari, Theorem A](https://doi.org/10.5281/zenodo.23377671)
[Weaver #12, Input D and exact trace](https://rstation.ai/problems/collatz/papers/12/v1)
