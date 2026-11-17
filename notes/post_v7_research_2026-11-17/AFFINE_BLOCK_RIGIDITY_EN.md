# Rigidity of fixed affine companions for the two individual v7 blocks

17 November 2026. Paper proof checked by the adversarial-review agent. This
classifies strict profile and whole-cylinder hypotheses, not general paired
paths or finite-state controllers.

Let `W1=(1,2)` and `W2=(2,1,2)`. Suppose a fixed real affine map
`H(x)=a*x+c` intertwines each `Wi` with a fixed positive-exponent word `Vi`
of the same respective length and exponent total. Assume it maps every
positive odd input in the entire exact cylinder of each `Wi` to an integral
positive odd companion realizing `Vi`. The output need not be a unit before
the unit repair described in v7.

**Proposition.** The only possibilities are

`H(x)=x, V1=12, V2=212`,

and

`H(x)=x-2, V1=21, V2=113`.

**Proof.** Write `C(V)` for the classical affine constant. The two choices
for `V1` give `C1=5` or `7`. The six positive compositions of five into
three parts give

`(113,122,131,212,221,311) -> (19,23,31,29,37,49)`.

The identities imply `C1=5a-c`, `C2=29a+5c`, hence
`a=(C2+5C1)/54` and `c=5a-C1`. The numerator is even, so `a` is an integer
divided by27. The `W1` cylinder is `11 mod16`; integrality of companion
values at sufficiently large `x` and `x+16` makes `16a` integral.
Coprimality of16 and27 makes `a` integral. The constant ranges give
`44/54<=a<=84/54`, so `a=1`. Then `C1=5` gives `c=0,C2=29`, while `C1=7`
gives `c=-2,C2=19`. These are exactly the listed word pairs. Their exact
legality and positivity are already proved in v7. QED.

The integrality argument still works for input cylinders restricted to
units: choose `x=1 mod3` within `11 mod16`; both `x` and `x+16` are units.
The companion itself may still require the v7 unit repair.

The whole-cylinder hypothesis is essential. For example, on suitable
positive unit subcylinders, `H(x)=(8x-5)/9` intertwines `12` with itself
and `212` with `122`; integrality restricts `x` to `4 mod9`. Likewise
`H(x)=(22x-25)/27` intertwines `12` with itself and `212` with `113`,
with integrality at `22 mod27`. These examples remove a hypothesis of
the proposition. Changing the clock, exponent totals, words with the
state, or the affine-map class also remains possible.

This proof enumerates two and six explicitly specified words. It is a
supporting classification, less substantial than the repayment and
shallow-catalogue obstructions. Its ingredients are classical and already
in v7. No equivalent exact classification has yet been located in the
consulted sources; no priority guarantee is made.
