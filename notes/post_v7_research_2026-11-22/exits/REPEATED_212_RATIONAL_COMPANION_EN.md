# A rational test for halved companions across repeated 212 blocks

22 November 2026. Paper proof and exact finite examples. The test uses a
single companion chosen from the original source. It handles arbitrarily
many preceding `12` blocks and gives a test for each supplied number of
consecutive `212` blocks. The test can fail.

## 1. The actual companion throughout both preloads

Let `T` be the shortcut map with affine branches `x/2` and
`(3x+1)/2` on even and odd inputs. On rationals with odd denominator,
use the parity of the numerator in lowest terms, and use the same
formulas. For such rationals that agree modulo `2^m`, the first
`m` parity bits agree. If these bits contain `a` ones, the
state difference at time `m` is `3^a/2^m` times the initial
difference. This follows by induction, since the difference
retains at least one factor of two before each required step.

Consider an actual positive odd unit source `b` beginning with
`P^K Q^J`, where `P=(1,2)`, `Q=(2,1,2)`, `K>=1` and
`J>=2`. Let `x` be the actual state after `P^K` and `y` the
actual state after `Q^J`. Let the original companion be
`s=(b−9)/2`. The first observed (12) places `b=11 mod16`,
so `s` is positive odd and strictly smaller than `b`.
It is a unit since `2s=b−9`.

At the end of `3K` shortcut steps the actual companion state is
`(x−9)/2`. Use the preceding note's affine identity that
`L_9=(x−9)/2` intertwines `F_12` and `F_21`.
Here the alternate parity prefix is `(101)^K` and its
endpoint need only be integral. An integral formal endpoint
certifies a shortcut parity prefix even when that endpoint is
even. Reducing the affine numerator modulo two fixes the first
source bit, after which the same argument applies to the suffix.
The further odd endpoint bit would be needed to claim the last
accelerated valuation is already complete. See the
[halved-gate proof](HALVED_COMPANION_GATES_EN.md).

The observed map `F_Q(x)=(27x+29)/32` has rational fixed
point `a=29/5`. Therefore

```text
y−a = (27/32)^J (x−a).
```

Since `y` is odd, `x−a` has dyadic valuation at least
`5J+1`. Thus the companion `(x−9)/2` follows the shortcut
parities of the rational reference `(a−9)/2=−8/5` for
its next `5J` ticks. In the rational comparison the
numerators over denominator five run

```text
−8, −4, −2, −1, 1, 4, 2, 1, 4, 2, 1.
```

There are three odd departures in these ten ticks. Thereafter
the reference follows the three-cycle of numerators (1,4,2).
Put `m=5J−10`, let `v_m` be 1, 4 or 2 according as
`m=0,1,2 mod3`, and put

```text
lambda = 3J−3−ceil(m/3),
d = (2 * 3^lambda * v_m −29)/5.
```

The companion at shortcut time `3K+5J` is exactly
`(y+d)/(2*3^lambda)`. Indeed its comparison reference is
`v_m/5`, and its affine displacement from that reference
is `(y−29/5)/(2*3^lambda)`. The real gains in
this computation only serve the affine equality. Each
actual positive step is guaranteed by the parity comparison.

For (J=2,3,4) the pairs `(lambda,d)` are `(3,5)`,
`(4,59)` and `(5,383)`. Increasing (J) by three
increases `lambda` by four and leaves `v_m` fixed.
Thus `d` is a positive odd integer in all cases, since
`3^4=1 mod20`. More precisely it is `5 mod8` when
`J=2 mod3`, and `3 mod4` otherwise. For the first claim,
the factor `2*3^lambda*v_m` repeats modulo 40, because
`3^4=1 mod20` and its coefficient is even. For the other
classes reduction modulo 20 suffices.

Assume that the actual observed critical triple at `y` is
`111` or `112`. Then `y=7 mod8`. When `J=2 mod3`
the companion after its `5J` comparison ticks has exactly
one remaining factor of two, because `y+d=4 mod8`.
Halve once then. In the other two cases `y+d=2 mod4`,
and the companion is already odd. Set `c=2` in the
first case and `c=1` otherwise. The resulting actual odd
companion state is

```text
w = (y+d)/(2^c 3^lambda).
```

It is positive, since it occurs on the actual positive
orbit from `s`. The alternate path has spent
`3K+5J+c−1` shortcut ticks and
`2K+3+ceil(m/3)` odd steps, where the final optional
halving counts no new odd step.

## 2. A precise critical gate criterion

The next actual observed exponent after the critical triple
will be called `e`. Put `A_0=3,C_0=65` for the triple
`111`, and `A_0=4,C_0=73` for `112`. The actual
endpoint `Z` of the triple followed by `e` satisfies
`2^(A_0+e) Z=81y+C_0`. Consequently

```text
w = w_* + 2^(A_0+e−c) Z/3^(lambda+4),
w_* = (81d−C_0)/(2^c 3^(lambda+4)).
```

The integer `n=(81d−C_0)/2^c` is positive, odd and prime
to three. For oddness, in the case `c=2` use
`d=5 mod8` and `C_0=1 mod8`. In the case `c=1`
use `d=3 mod4` and `C_0=1 mod4`. Positivity follows
from `d>=5` and `C_0<=73`. Prime-to-three status follows
from `C_0` being a unit.

The rational reference `w_*` reaches a first positive odd
integer (q_*) after exactly `lambda+4` odd steps.
Its full shortcut clock to this state is denoted `tau`.
For (n/3^j) in lowest terms with `j>=1` and odd
numerator `n`, the next odd numerator is

```text
(n+3^(j−1)) / 2^v2(n+3^(j−1)),
```

with new denominator `3^(j−1)`. When `j>=2` the
new numerator remains a unit. When `j=1` the denominator
becomes one and the quotient is the positive odd
integer sought. Summing the removed powers of two gives
`tau`. This algorithm stops after exactly the stated
number of odd steps and invokes no convergence theorem.

Suppose `q_*=(4^a−1)/3` for some integer `a>=1`.
If the supplied observed exponent equals

```text
e = tau−A_0+c+2a,
```

then the same original companion merges into the observed
orbit one actual odd step beyond `Z`. The displacement
`w−w_*` has valuation `tau+2a`, so the actual
companion follows the entire comparison through time
`tau` and reaches the positive odd state

```text
q_*+4^a Z.
```

Its numerator is `4^a(3Z+1)`. Thus, whatever the
actual exponent `h` of the next observed step from
`Z`, the alternate exponent is exactly `h+2a` and
the endpoints agree. The last parents differ. Total odd
clocks agree and the alternate shortcut clock is one
smaller. To check the latter, subtract the observed
`3K+5J+A_0+e+h` from the alternate
`3K+5J+c−1+tau+h+2a`.
Both paths start before either expansive preload, and the
companion is strictly smaller than the original `b`.
On nonperiodic endpoints the resulting arrival is first.

### A limitation of this exact architecture

Suppose one attempts a fixed alternate word from the same
original half source to the next observed target after
`Z`, valid on the whole corresponding observed cylinder,
with alternate terminal exponent `h+2a` for (a>=1).
Equality of affine slopes forces equal total odd counts,
and the alternate total exponent must be smaller by one.
The alternate last parent is strictly after `w`, since its
odd count exceeds that at `w` by `lambda+4`. The intervening
prefix must use exactly `lambda+4` odd branches in
`t=A_0+e−c−2a` shortcut ticks. The dyadic precision
above makes its exact comparison path through time `t`
the same as the one from `w_*`. Its competing parent
must equal `4^a Z+(4^a−1)/3`, since both paths have
the asserted last exponents and the same endpoint.
Thus `T^t(w_*)=(4^a−1)/3` is an odd integer after
exactly `lambda+4` odd departures. It occurs only at
`t=tau`. The remaining states before `tau` after the final odd
departure are even, and the next departure from the
first odd integer increases the odd count. This proves
necessity of the stated anchor and clock tests in this
architecture. It leaves open a different final exponent
direction, a later observed target, a different companion,
or a gate that works only at an individual numerical source.

## 3. Exact examples and a failure

The reference numerators, integer endpoints and clocks
below follow the displayed recurrence with initial
denominator `3^(lambda+4)`. In successful rows the
anchor is one and (a=1).

| Repetitions (J) | Critical triple | Initial numerator | Odd integer anchor | Shortcut clock `tau` | Observed `e` |
| --- | --- | --- | --- | --- | --- |
| 2 | 111 | 85 | 9 | 8 | outside the criterion |
| 2 | 112 | 83 | 1 | 16 | 16 |
| 3 | 111 | 2357 | 1 | 26 | 26 |
| 3 | 112 | 2353 | 1 | 17 | 16 |
| 11 | 111 | 116226013 | 3 | 32 | outside the criterion |
| 11 | 112 | 116226011 | 3 | 35 | outside the criterion |

For example the (J=2), f4 reference exponents are
`(2,1,4,1,5,2,1)`, of sum 16. Every actual observed
word `(12)^K(212)^2(1,1,2,16,h)` therefore gives a
merger from the original unit `(b−9)/2` for every
`K>=1` and actual `h>=1`. For (J=11) neither
critical triple passes the anchor test, since
`3*3+1=10` is no power of four. This explicitly
excludes extending this particular gate architecture to
all numbers of consecutive (212) blocks.

For each successful fixed (J,e,h), there are such
prefixes with no strict observed descent before the
merger. A sufficiently long preload of (12) blocks
makes every remaining homogeneous prefix gain greater
than one for any positive unit in that exact observed cylinder. The CRT supplies arbitrarily large
such unit sources.

## 4. Why a long trailing 12 run after a single 212 needs another rule

With (J=1), the same initial comparison through five
shortcut ticks gives the companion `u=(y−1)/6` after
the observed (212). Suppose (R>=1) further observed
(12) blocks lead to (x), whose next observed exponent
is one. Then (x+5=(9/8)^R(y+5)) and
`u+1=(y+5)/6` has dyadic valuation at least (3R+1).
The companion is odd and its actual next (3R)
accelerated exponents are all one. If an observed suffix
after (x) has length (L>=1) and
(R>=max(2,L+1)), an alternate arrival at equal full
odd count from the same original source must take exactly
(2R+L+1) odd steps after (u). The extra one comes
from the deficit of one odd departure during the
(212) bridge. These alternate exponents are all
one. Its shifted endpoint is

```text
(3/2)^(L+1) 2^R (x+5)/6.
```

The observed shifted endpoint is at most
`(3/2)^L (x+1)`, since every accelerated step obeys
`S(v)+1<=(3/2)(v+1)` on positive odd inputs.
The alternate value is strictly larger even when (R=2),
because (2^R/4>=1). Thus this prescribed half companion
has no equal-odd-clock merger at such short suffix
endpoints. It rules out a fixed such suffix gate through
arbitrarily long trailing (12) runs. The obstruction
still permits longer suffixes, other companions, and
isolated arrivals at different clocks.

## Scope

The parity-lift mechanism and affine-cylinder argument
are classical. The rational reference orbit, the explicit
terminal criterion for a supplied repeated (212) prefix,
and the displayed success and failure examples are
deductions for this particular companion. They offer no
general coverage of the remaining critical exits.
