# Two guarded terminal mergers at critical 11 exits

17 November 2026. Paper proof. These are proper-cylinder positive rules
using the classical paired-word mechanism. They do not cover all critical
exits, produce nonsummable off-spine mass or establish a new general
paired-path construction. Their simplest unprefixed instances already
have ordinary descent.

## Exact gates and legality

Put

`G3=(1,1,1,8,1)`, `H3=(3,4,1,1,3)`,

`G4=(1,1,2,6,1)`, `H4=(4,2,1,1,3)`.

For the standard affine constants, direct recursion gives

| word | length | total exponent | C |
| --- | --- | --- | --- |
| G3 | 5 | 12 | 2243 |
| H3 | 5 | 12 | 2729 |
| G4 | 5 | 11 | 1243 |
| H4 | 5 | 11 | 1729 |

In both rows the alternative constant exceeds the observed one by
`486=2*3^5`. Therefore

`F_H3(x-2)=F_G3(x)`, `F_H4(x-2)=F_G4(x)`.

If a positive odd source `x` realizes either observed gate, then `x!=1`
(the word from one consists only of twos), so `x-2` is positive odd.
Its alternative affine endpoint is the same positive odd integer.
The exact-cylinder criterion makes the entire alternative word actual.
The observed last exponent is one and the alternative last exponent
three; their last parents therefore differ.

These gates also follow directly from the critical states. At relation
`z=9u+c`, use `(c,h)=(4,2)` or `(8,4)`. Since `3c-8=2^h`,

`F_(h,1,1,3)(u)=F_(h+4,1)(9u+c)`.

Thus the `g=3` critical state from observed `111` merges when its actual
next continuation is `(8,1)`; the `g=4` state from observed `112` merges
when that continuation is `(6,1)`. An observed continuation already
exposed on a given source can be certified by this identity. Choosing
such a continuation in a newly selected cylinder does not force it on a
supplied source whose future bits are unknown.

## Retaining the original companion through a mixed prefix

Recall the v7 exact substitutions

`W1=12 -> V1=21`, `W2=212 -> V2=113`.

At every block boundary they preserve the relation `(x,x-2)`. Therefore
for every actual word `pG_i` with `p in {W1,W2}*`, the original source
`b-2` follows `sigma(p)H_i` and merges at the final endpoint. The two
whole words have the same length, exponent total and homogeneous gain,
and have different last parents.

For a unit initial source, the alternative unit-source repair is:

| condition | alternative unit source | alternative/observed gain |
| --- | --- | --- |
| `b=1 mod3` | `b-2` | 1 |
| `b=2 mod3`, p begins W1 | `(3b-5)/4` | `4/3` |
| `b=2 mod3`, p begins W2 | `(3b-5)/2` | `2/3` |
| `b=2 mod3`, p empty, gate G3 | `(3b-5)/8` | `8/3` |
| `b=2 mod3`, p empty, gate G4 | `(3b-5)/16` | `16/3` |

The last four sources are obtained by deleting the first actual step
from the positive multiple-of-three companion. They are positive odd
units. Except for the W2 row, they are below `b`. The W2 row can exceed
`b`; it is not a smaller-unit certificate. A least divergent unit source
could not start with W2 anyway, because its initial observed exponent two
already gives strict descent.

These are merger identities. First-arrival or inverse-prefix-free
hypotheses required for a selected mass theorem are not inferred from
merger alone. On an infinite injective observed orbit the targets are
nonperiodic, so actual arrivals are automatically their unique arrivals;
a finite application must check the relevant first-arrival guards.

## A necessary exclusion for the least divergent unit source

If a divergent positive odd unit orbit exists, let `b` be its least unit
starting value. Then its actual word cannot begin with `pG3` or `pG4`
for any `p in {12,212}*`.

Indeed, `b>1` and its first observed exponent must be one: an exponent
at least two gives the smaller divergent unit
`S(b)<=(3b+1)/4<b`. Thus a nonempty `p` begins with W1, not W2. The
merger above gives a divergent orbit from `b-2` if that source is a unit.
If `b-2` is divisible by three, remove its first actual step. Its
exponent is two for a W1 prefix, three for the bare G3 gate and four for
the bare G4 gate. In every case the resulting positive odd unit is
`(3b-5)/2^e<b` and merges into the same divergent tail. Both possibilities
contradict minimality. QED.

This certifies two proper classes of observed first-`11` exits without
an external analytic premise. It does not show that the actual future
of every critical exit must encounter either class.

## Descent, preload and the fair quantitative comparison

The bare gates have endpoint formulas

`F_G3(x)=(243x+2243)/4096 < x`,

`F_G4(x)=(243x+1243)/2048 < x`,

for every positive integer `x` in their actual cylinders. Thus each gives
a local descent certificate before the companion argument is used.
Their homogeneous prefixes are strongly contracting near the end:

`min prefix gain(G3)=81/2048`,

`min prefix gain(G4)=81/1024`.

If one wants every observed prefix to stay above the original source by
homogeneous gain, earlier expansion must supply this buffer. For the
specific prefix `p=(12)^K`, the least sufficient values are

`K=28` for G3, and `K=22` for G4.

For G3 the exact comparisons are `9^29<2^92` and `9^30>2^95`;
for G4 they are `9^23<2^73` and `9^24>2^76`. These compare the smallest
gate prefix gain multiplied by `(9/8)^K` with one. Smaller `K` in this
particular repeated-prefix family fails that homogeneous sufficient test;
no assertion about all possible prefixes is made.

For completeness, ignoring any pre-descent requirement, the relative odd
2-adic cylinder measure of the whole merger language
`{12,212}*{G3,G4}` is

`(2^(-12)+2^(-11))/(1-2^(-3)-2^(-5))=1/1152`.

Its cylinders are disjoint: the two blocks start with12 or212, both gates
start with11, and the gates differ at their third exponent. This is a
proper finite-terminal merger cover only. The raw measure must not be
advertised as an improvement on v7's prefix-expansive binary terminal
word: that word works without this preload, whereas the new gates are
locally descending and have much larger individual exponents. The
compared dynamical requirements would differ.

Retaining the same original companion also cannot yield a new ingress at
every later gate: after its first merger it follows the observed path.
The distinct-source and first-arrival constraints from the mass budget
still govern any attempted repeated allocation.

## Status and attribution

The affine/cylinder proof, nearby-source repair and paired-word mechanism
have classical antecedents. The rules above are concrete local additions,
not an original general method. The literature audit compares their exact
statements individually; no worldwide priority claim is made. The
coordinator and adversarial-review agent checked the gate constants,
legality, last-parent distinction, unit repairs and preload requirement.
Small exact replay is supporting evidence, not a substitute for the
paper proof. No new Lean theorem is claimed for these gates.

No exact matching gate statement was found in the primary portions
consulted by the literature-audit agent. This is not a worldwide priority
guarantee; Garner's full 1985 proof was not accessible in that audit. The
comparison and classical mechanism antecedents are recorded in
`C_LOW_EXIT_FAMILY_COMPARISON_EN.md`. The finite replay and witness digest
are the ones specified in `A_CRITICAL_11_F3_F4_EN.md`.
