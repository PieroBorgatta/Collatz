# Halved companions through repeated expansive preloads

22 November 2026. Two actual merger families for supplied critical
exits. They preserve a single smaller companion chosen at the original
seed through any number of preceding `12` blocks.

## Statement

Let `b` be a positive odd unit and `K>=0`. Suppose the actual
Syracuse exponent word from `b` has one of the prefixes below.
Here `e` is one exponent, and `12` and `21` are two-letter words.

| Observed prefix | Guard | Alternate source | Exact alternate word |
| --- | --- | --- | --- |
| `(12)^K (1,1,1,e)` | `e>=7` | `(b−9)/2` | `(21)^K (1,4,3,e−6)` |
| `(12)^K (1,1,2,e)` | `e>=5` | `(b−5)/2` | `(12)^K (2,2,3,e−4)` |

Each alternate source is positive odd and less than the **original**
`b`. Each alternate word ends at exactly the observed endpoint.
The last parents differ. The two full words have equal odd-step counts.
The alternate total exponent is smaller by one, so its gain is exactly
twice the observed gain. In the first row the alternate source is a
unit. In the second row, if it is a nonunit, deleting its first actual
step gives a unit source still below `b`, with the same endpoint and
different last parent.

In particular no least divergent odd unit source can begin with one
of these two prefixes. If a least divergent odd unit exists, every
positive unit merging into its future also diverges. The repaired
or unrepaired source above would contradict leastness. This uses the
actual future of the supplied orbit.

## Exact gate proof

For a word `W=(a_1,...,a_L)` let `A(W)=sum a_i` and
`F_W(x)=(3^L x+C_W)/2^A(W)` be its formal affine evaluation.
When the source is positive odd and the letters are positive,
an odd integer endpoint makes the whole word actual by the exact
cylinder criterion.

The first observed block `12`, if present, confines `b` to
`11 mod16` because its odd endpoint is `(9b+5)/8`.
If the preload is empty, the first critical triple `111` confines
`b` to `15 mod16`, and `112` confines it to `7 mod32`.
These congruences follow directly from their exact word constants.
Thus `b=3 mod4`, and `b` exceeds the corresponding shift
`d=9` or `d=5`. The alternate source `L_d(b)=(b−d)/2`
is a positive odd integer below `b`.

At the observed boundary after the preload write `x=F_(12)^K(b)`.
It satisfies `x>=b` since each block has gain `9/8` and
positive constant. Its critical triple starts with exponent one,
so `x=3 mod4` and `L_d(x)` is a positive odd integer. Direct
affine multiplication gives the identities

```text
F_21(L_9(w)) = L_9(F_12(w)),
F_12(L_5(w)) = L_5(F_12(w)).
```

Indeed `F_21(w)=(9w+7)/8` and `F_12(w)=(9w+5)/8`.
Iterating the appropriate identity gives the required alternate
preload endpoint `L_d(x)`. Its oddness gives exact legality of
the whole alternate preload for `K>0`. For `K=0` it is
the alternate source itself.

The four-letter constants at the critical boundary are as follows.

| Role | Word | Total exponent | Affine constant |
| --- | --- | --- | --- |
| Observed f3 | `(1,1,1,e)` | `e+3` | `65` |
| Alternate f3 | `(1,4,3,e−6)` | `e+2` | `397` |
| Observed f4 | `(1,1,2,e)` | `e+4` | `73` |
| Alternate f4 | `(2,2,3,e−4)` | `e+3` | `239` |

With four letters, substitution of the half-source yields the same
endpoint exactly when `2 C_alt = C_obs+d*81`, which holds in
both rows. The stated guards make the alternate final exponent
positive. The common endpoint is positive odd, so the alternate
gate word is exact. Its final exponent differs from `e` by
six or four. Two equal odd parents would have the same actual
exponent, so these parents are distinct.

Modulo three, `2 L_9(b)=b−9` proves the first unit claim.
For the second row, the first alternate exponent is one when
`K>0` and two when `K=0`. The resulting odd image is
`(3b−13)/4` or `(3b−13)/8`, respectively. Both are positive
and less than `b` by the actual word and the arithmetic
inequality. Every positive odd Syracuse output is a unit since
its numerator is one modulo three. Omitting the first step
preserves the final parent because the alternate gate has four
letters. The repaired gain divided by the observed gain is
`4/3` or `8/3`, respectively.

On a supplied nonperiodic target, any actual arrival is unique
for its source and is therefore a first arrival, including the
time-zero check. For a general finite periodic target the merger
identity alone supplies no first-arrival certificate. A collection
of these gates must separately satisfy any inverse-prefix
condition required by a lower mass argument.

Both gates also control the companion's peak up to the merger.
Let `x` be the observed boundary after the preload. Every alternate
odd parent up to the merger is at most `3x/4`. The alternate
preload boundaries are `L_d(x_i)<x/2`, since the observed
`12` block boundaries increase up to `x`. In a `21` block
the first step contracts. In a `12` block the first image from
`L_5(x_i)` is `(3x_i−13)/4<3x/4`. Inside the gate, the first
alternate odd state is `(3x−25)/4` or `(3x−13)/8`.
The two subsequent fixed exponents in each gate are at least two,
so the remaining odd parents obey the same bound.

For the shortcut clock, the largest state after departure from
an odd parent `p` in its block is at most `(3p+1)/2`,
since the other steps in that block are halvings. Thus the entire
alternate shortcut peak is at most `(9x+4)/8`. The first
three shortcut departures from `x` are odd in both observed
triples and attain `(27x+19)/8`. The alternate peak is
strictly below one third of the observed peak through the
merger. Deleting the alternate first step keeps this bound.

## Comparison with earlier critical rows

The first triple `111` is exactly the critical f3 branch of the
old pair `(x,x−2)`, because `x=15 mod16` gives
`v_2(3x−5)=3`. The triple `112` is the f4 branch, because
`x=7 mod32` gives `v_2(3x−5)=4`. If the old companion's
next exponent is `g`, the new guards occupy part of the
previously unresolved cancellation rows. In f3, `e>=7`
forces `g=4`. In f4, `e>=5` forces `g=2`.
In both cases the remaining valuation of `9v+1` is at least
three, where `v` is the old companion's next state. The
previous renewal table proves these implications using
`3z+1=9*2^g*v+16` or `9*2^g*v+4`.
See the [previous renewal table](../../post_v7_research_2026-11-17/agents/A_CRITICAL_F3_F4_RENEWAL_EN.md).

Earlier fixed merger gates used observed `111,8,1` and
`112,6,1`, with the original `b−2` companion transported
through a mixed `{12,212}` preload. The current gates
allow a variable next exponent, including `e=7` or `e=5`,
and finish without one more prescribed exponent. They pay for
any length of the repeated `12` preload by the exact half
relation. The mixed-preload case requires additional work.
See the [previous terminal gates](../../post_v7_research_2026-11-17/agents/A_POSITIVE_TERMINAL_GATES_EN.md).

### Removing the final guard in the earlier mixed-prefix gates

The previous affine calculation gives a useful extension in the
same mixed-prefix setting. For every `h>=1`,

```text
F_(3,4,1,1,h+2)(x−2) = F_(1,1,1,8,h)(x),
F_(4,2,1,1,h+2)(x−2) = F_(1,1,2,6,h)(x).
```

The affine constants in the two pairs remain `2243,2729`
and `1243,1729`. The total exponents in the two words
of a pair are respectively `11+h` and `10+h`.
Each equality follows from the same constant difference
`2*3^5` as before. Thus the final observed exponent can be
whatever the actual next step gives. Positivity and oddness
of the actual endpoint certify the alternative word, whose
last exponent is greater by two. This removes a future
condition on every supplied prefix `p (1,1,1,8)` or
`p (1,1,2,6)` for `p in {12,212}*`.

The earlier unit repairs apply verbatim because the first
alternate exponents are unchanged. For a hypothetical least
divergent odd unit, a nonempty `p` must start with `12`
because an initial exponent two already drops below the
source. The transported or repaired `b−2` companion
then lies below `b`. These longer gates require one more
actual odd step after the displayed prefix and allow either
preload block. The half gates in the table use the narrower
preload and admit arbitrary larger `e` immediately.

The new guards have witnesses with no observed strict descent
through the merger. At the lower f3 guard `e=7`, take
`K=22`. At the lower f4 guard `e=5`, take `K=16`.
The last homogeneous gain in the displayed prefix is greater
than one because `9^24>2^76` and `9^18>2^57`,
respectively. Every earlier nonempty homogeneous prefix gain
is greater than one as well. The exact dyadic cylinder for
the requested observed word, intersected with a chosen unit
class modulo three, contains arbitrarily large positive
sources. All displayed observed values then exceed `b`,
while the explicit alternate seed lies below it.

## The separate one-run gate without a preload

If `x` follows `1^j e` with `j>=1` and `e>=3`,
then `s=(x−1)/2` follows `1^(j−1),2,e−2` to the same
endpoint. After the first runs of ones the two states satisfy
`p=3q+2`. The observed exponent `e>=3` gives
`p=5 mod8`, so the next exact companion exponent is
two, with endpoint `(p−1)/4`. Its numerator is
`(3p+1)/4`, so the final exponent is exactly `e−2`.
The two last parents differ. If the smaller source is a
nonunit, its first actual image is at most
`(3x−1)/4<x`.

This is the earlier pairing of `s` and `2s+1` in
accelerated notation. It excludes, in particular, the bare
f3 negative-control prefix `1113` from a least divergent unit,
before the later exponent-one expansion. It need not place
the alternate seed below a source that precedes `x` after
a large expansive preload. The pairing proof was posted by
its author in July 2025. [Septembrino, *Paired Collatz sequences
p/2p+1, for odd p, theorem*](https://www.reddit.com/r/Collatz/comments/1lias5m/paired_collatz_sequences_p2p1_for_odd_p_theorem/).

## Proof and verification scope

The paper proof uses classical affine parity-cylinder and
paired-word mechanisms. The new arithmetic lies in the
explicit half-source relations through arbitrary repeated
`12` preloads and their two terminal cancellations. The
gates concern proper observed cylinders. They supply no
coverage of the remaining exits or global mass lower bound.

The standalone pinned Lean check establishes `f3_halved_companion`,
`f4_halved_companion`, `f3_companion_unit` and `f4_companion_repaired`
in namespace `PostV7.HalvedCompanionGates`. This covers the exact
full words and their common endpoint, positivity, smaller-source
and distinct-parent guards, and the unit conclusions. Compilation
took 68.76 seconds using the pinned cached imports. The four roots
use only `propext`, `Classical.choice` and `Quot.sound`. The peak
comparison and mixed-prefix extension are paper deductions.
[Lean source](verification/HalvedCompanionGates.lean)
[Verification receipt](verification/HALVED_COMPANION_RECEIPT.json)

Sylve recursions' Proposition 1 describes uniform bounded-clock
meetings for one prescribed affine companion on a dyadic lift.
Its slope test for a half-source requires equal odd counts and a
one-step shortcut-clock difference. The gates here meet these
requirements and supply the exact intercept, positive unit source
and distinct-parent conditions through a repeated `12` preload.
Its delay Theorem 2 and Weaver's competing-peak examples concern
other supplied classes. The stronger peak ratio above follows
from the actual words in the two guarded families. [Sylve
recursions, *Eight-step Collatz descent with arbitrarily delayed
coalescence of a designated affine pair*, v1](https://rstation.ai/problems/collatz/papers/204/v1).
[Weaver, *Source floors and the least competing peak before
the first Collatz descent*, v1](https://rstation.ai/problems/collatz/papers/177/v1).
