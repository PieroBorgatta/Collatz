# First-exit table and the positive-anchor debit boundary

17 November 2026. Paper deductions. This note completes the local algebra
left parametric in v7; it does not close a global recurrence or claim priority
for the classical affine/cylinder mechanism. The useful new obstruction is
in `A_AFFINE_MENU_AFTER_REPAYMENT_EN.md`; this table is supporting context.

## A complete first-exit description

Use the actual pair `(x,x-2)` at a boundary of the code `{12,212}`, with
`x>2` a positive odd integer. Write `z` for the observed state at the end of
the displayed observed word. The only first-exit forms are a first exponent
`e>=3`, `11`, `1d` with `d>=3`, `2d` with `d>=2`, and `21d` with
`d=1` or `d>=3`. The two nonexit words are `12` and `212`.

The following table gives the actual companion word and endpoint. No row
is an assertion that the endpoint lies below the original source `b`.

| observed exit | companion word | companion endpoint |
| --- | --- | --- |
| `e>=3` | `1` | `2^(e-1)z-3` |
| `2d`, `d>=2` | `11` | `2^d z-5` |
| `13` | `(2,2+t)` | `oddpart(z-1)`, `t=nu_2(z-1)>=1` |
| `1d`, `d>=4` | `22` | `2^(d-3)z-1` |
| `211` | `112` | `z-4` |
| `213` | `(1,1,4+t)` | `oddpart(z-1)`, `t=nu_2(z-1)>=1` |
| `21d`, `d>=4` | `114` | `2^(d-3)z-1` |

For the rows involving `oddpart(z-1)`, `z=1` cannot occur: an exponent-three
predecessor of one would be `7/3`, which is not integral. Positivity of all
companion endpoints follows from the actual positive source and exact steps;
for example the `211` cylinder has positive endpoints at least seventeen.

Here is a direct derivation. One observed step of exponent `e>=2` makes the
companion exponent one and relation `y=2^(e-1)z-3`. For a first observed
exponent one the companion exponent is `1+nu_2(z-3)`. If the next observed
exponent is at least two, this first companion exponent is exactly two.
After observed prefix `21`, the relation is `y=2x-5`. Substituting each
next actual observed numerator into `3y+1` yields the table; its displayed
odd quotients certify the valuations. These formulas and the table were
checked by the adversarial-review agent.

## The critical `11` table

If the first two observed exponents are `11`, put

`f=nu_2(3x-5)>=3`, `u=(3x-5)/2^f`.

Then `u` is positive odd, the companion's first step is exactly exponent
`f`, and the first observed states are

`x1=2^(f-1)u+3`, `x2=3*2^(f-2)u+5`.

Hence `3x2+1=9*2^(f-2)u+16`, giving the complete table:

| f | third observed exponent | third observed state |
| --- | --- | --- |
| 3 | 1 | `9u+8` |
| 4 | 2 | `9u+4` |
| 5 | 3 | `9u+2` |
| 6 | `4+nu_2(9u+1)` | `oddpart(9u+1)` |
| `>=7` | 4 | `1+9*2^(f-6)u` |

The guard for integral `x` is `u=(-1)^f mod3`. If `x` is required to be a
unit, also exclude `2^f u+5=0 mod9`. In particular the `f=6` branch allows
`u=1 or7 mod9`. Its remaining valuation is unbounded. Thus “four remaining
classes `f=3,4,5,6`” never meant four finite numerical carry states.

Every positive odd unit target `z` is the third observed state of some
chosen source in the `f=6` branch: choose `t>=1` with
`2^t z=10 mod81` (possible since two generates the units modulo81), put
`u=(2^t z-1)/9`, and `x=(64u+5)/3`. Adding multiples of54 to `t` makes
`u,x` positive; the congruence gives `u=1 mod9` and a unit `x`. Then
`nu_2(9u+1)=t` and the table gives endpoint `z`. This is an application of
classical modular inverse lifting, not a new routing theorem. It also gives
an immediate drop below this boundary `x`; a prior expansive prefix may
place the original source far below both values. It supplies no coverage
or descent theorem for a prescribed source.

## A reusable anchored debit, and its limitation

Suppose a fixed positive odd anchor `c` has an actual word `W` to one,
with length `h`, exponent total `A`, and gain `lambda=3^h/2^A`.
Let `x=c+2^t u`, where `u` is positive odd and `t>=A+1`. Then the exact
word `W` is actual from `x`, since its affine endpoint is the odd integer

`1+3^h*2^(t-A)*u`.

Put `r=floor((t-A-1)/2)`. This is followed by `r` forced exponents two,
with endpoint

`1+lambda*(3/4)^r*(x-c)`.

If this endpoint is at least a reference `b>1`, then

`t<=A+2 + (2/log(4/3))*log(lambda*(x-c)/(b-1))`.

Indeed the endpoint inequality bounds `r*log(4/3)` by the displayed
logarithm, and `t-A<=2r+2`. If the logarithm is negative, that endpoint
already lies below `b`.

This lemma is an immediate composition of exact shadowing and v7's forced
exponent-two run; it is a short new formulation of known ingredients. It
identifies a concrete obligation: a cancellation anchor must have a known
contracting tail before closeness to it can be charged to future descent.
Merely calling a rational expression an anchor does not establish such a
tail. For clarity, there is also a precisely guarded rational-anchor version.
Let `c>0` be an odd 2-adic rational, let a fixed rational exact word `W`
have affine endpoint `F_W(c)=1`, and let `x>c` be a positive odd integer
with finite `t=nu_2(x-c)>=A+1`. Then `3^h(x-c)` is an integer, since
`3^h c=2^A-C_W` is integral. Its dyadic valuation is `t`, so
`F_W(x)=1+3^h(x-c)/2^A` is a positive odd integer. The integer exact-cylinder
criterion makes `W` actual from `x`. Its endpoint minus one has valuation
`t-A`, and the same forced run, endpoint formula and debit inequality
follow. Here `x-c` is a positive rational; it is not silently written as
`2^t` times an integer.

Even when every local anchored charge is valid, later expansion can refill
the buffer. The recharge counterfamily and simultaneous-companion theorem
show that the net endpoint height cannot pay the whole collection of such
charges with fixed constants. Intermediate height, expansion work, time or
an unbounded companion parameter would have to enter a stronger potential.

## A finite diagnostic that was not promoted to a theorem

One exact algebra diagnostic examined binary observed prefixes starting
`11`, length at most22, with every homogeneous prefix gain greater than
one. Among1,462,369 such prefixes it found no equal-clock/equal-total return
to translation by minus two, and exactly one same-clock merger: the already
attributed Mahler length22 word in v7. The check took less than five seconds.
This was only a targeted finite search; no general nonreturn statement or
novel merger was inferred. The transcript preserves the diagnostic. It is
secondary to the paper proofs and is not used by any theorem in this session.
