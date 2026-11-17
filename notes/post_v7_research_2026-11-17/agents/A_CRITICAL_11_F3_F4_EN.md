# Critical 11 exits: guarded mergers and negative-anchor expansion

17 November 2026. Paper proofs with small exact witness replay. The initial
companion valuation is called `g=3 or4`; the later unbounded valuation is
called `t`, so the two parameters are not conflated. These are local
continuation and negative-control results, not a coverage theorem or a
solution of Collatz.

## The two critical states on an actual given pair

At a paired-language boundary `(x,x-2)`, suppose the observed word begins
`11`. Write `g=nu_2(3x-5)` and `u=(3x-5)/2^g`. The v7 continuation table
completed in this session gives

- `g=3`: observed `111` reaches `z=9u+8`, while the companion reaches `u`
  after its first exponent-three step;
- `g=4`: observed `112` reaches `z=9u+4`, while the companion reaches `u`
  after its first exponent-four step.

These are actual positive odd states, with different clocks. They do not
assert that every positive `u` meets the ternary source guard; the explicit
families below check that guard.

The following transitions are identities on the respective actual
branches, not choices of future bits. At relation `z=9u+8`, an actual
companion exponent three gives new relation `z'=9v+2`, with observed
exponent three. At relation `z=9u+4`, an actual companion exponent one
also gives relation `z'=9v+2`, with observed exponent one. Finally,
if `z=9u+2` and the companion has actual exponent `t>=2` to `v`, then

`3z+1=9*(3u+1)-2=2*(9*2^(t-1)*v-1)`.

The observed exponent is exactly one and its next state is

`z'=9*2^(t-1)*v-1`.

Hence `nu_2(z'+1)=t-1`, and the next `t-2` observed exponents are all
one. A large hidden valuation in these branches therefore exposes the
negative anchor `-1` and forces expansion, in contrast to v7's positive
anchor `1` and forced exponent-two contraction. This is one precisely
identified uncovered regime for an amortization proposal.

## A guarded positive continuation

For `(c,h)=(4,2)` or `(8,4)`, the relation `3c-8=2^h` gives the affine
identity

`F_(h,1,1,3)(u)=F_(h+4,1)(9u+c)`.

Both words have total exponent `h+5`; their lengths are four and two.
For example their common affine numerator is
`81u+27+19*2^h`. If `z=9u+c` has actual observed continuation `(h+4,1)`,
its endpoint is a positive odd integer. The exact-cylinder criterion
therefore makes the displayed alternative word actual from positive odd
`u`, and the paths merge. The last observed exponent is one and the last
alternative exponent three, so the last parents differ.

Combining this identity with the initial critical state produces two
short guarded merger gates:

| initial critical class | observed gate from x | alternative gate from x-2 | total |
| --- | --- | --- | --- |
| `g=3` | `(1,1,1,8,1)` | `(3,4,1,1,3)` | 12 |
| `g=4` | `(1,1,2,6,1)` | `(4,2,1,1,3)` | 11 |

They preserve length five and total exponent. Either can follow any
actual paired-language prefix `p`, with the companion following `sigma(p)`.
Thus the merger retains the same original companion across `p`.

These guards are proper source cylinders. Their local endpoint maps are

`F_11181(x)=(243x+2243)/4096`,

`F_11261(x)=(243x+1243)/2048`.

Both are strictly below `x` for every positive integer `x` in their actual
cylinders. A sufficiently expansive earlier prefix can still place the
whole segment above the original source. There is no proof that a supplied
critical orbit must choose either continuation, and these gates do not
supply repeated off-spine ingress from one retained companion.

If a unit source has `x-2` divisible by three, delete its first actual
step. For the bare gates this gives the positive unit source
`(3x-5)/8` or `(3x-5)/16`, respectively, below `x`. With a prior paired
prefix, its first alternative step and unit repair are exactly the ones
already specified in v7. No new unit descent is inferred when that repair
would exceed the original reference source.

## No fixed affine restoration within three observed steps

This statement concerns a whole-cylinder identity with fixed words, not
an isolated numerical equality. Let `z=9u+c`, `c=4 or8`. Suppose a fixed
observed continuation `W` of length `k>=1` and an alternative continuation
`V` restore difference two:

`F_V(u)=F_W(9u+c)-2`.

Equality of slopes forces `len(V)=k+2` and `A(V)=A(W)=A`, by the
multiplicative independence of two and three. The constants must satisfy

`C_V=3^k*c+C_W-2^(A+1)`.

Since all exponents are positive, `A>=k+2`,

`C_V>=3^(k+2)-2^(k+2)`,

and

`C_W<=3^(k-1)+2^(A-k+1)*(3^(k-1)-2^(k-1))`.

For completeness, the first bound minimizes each prefix exponent by
putting all excess in the last letter. The second maximizes each nonempty
proper prefix exponent by putting all excess in the first letter.
For the larger case `c=8`, these bounds yield:

| k | upper bound for required C_V | universal lower bound for C_V |
| --- | --- | --- |
| 1 | `25-2^(A+1)<=9` | 19 |
| 2 | `75-3*2^(A-1)<=51` | 65 |
| 3 | `225-(3/4)*2^A<=201` | 211 |

Each is impossible, and `c=4` only decreases the upper bound. Hence no
such fixed affine restoration uses one, two or three observed steps,
regardless of the exponent sizes. Residue-conditioned numerical resets,
mergers to difference zero, longer words or a newly selected companion
are outside this statement. The guarded mergers above are therefore not
in conflict with it.

## Negative-control family in the g=3 class

Let `t>=2` satisfy `t=34 or52 mod54`, and define

`v=(2^t-1)/3`,

`u_3=(2^(t+3)-11)/9`,

`b_3=(2^(t+6)-43)/27`.

These are positive odd integers. The source is a unit. Its companion has
exact path

`b_3-2 --3--> u_3 --3--> v --t--> 1`.

Indeed, the three numerators are `8u_3`, `8v` and `2^t`. The observed
path satisfies

`b_3 --111--> 2^(t+3)-3 --3--> 3*2^t-1`

followed by exactly `t-1` exponent-one steps, ending at

`2*3^t-1`.

The first observed word is exact by its positive odd affine quotient;
the exponent-three numerator at the next step is
`8*(3*2^t-1)`. For a state `y+1=2^a*w`, `w` odd and `a>=1`, precisely
`a-1` initial exponents are one, with final value `2*3^(a-1)*w-1`.
This proves the stated expansion run.

Every nonempty observed prefix has gain greater than one, with minimum
`81/64` after `1113`. Every observed exponent through this run is at most
three. Thus no displayed observed state falls below `b_3`, while the
companion reaches one after only three odd steps.

The complete ternary guard is worth retaining. Integrality requires
`t=16 mod18`. Modulo54, the three possibilities are16,34,52. The first
makes `b_3` divisible by three and is excluded. Class34 gives `b_3=1 mod3`,
so `b_3-2` is a unit. Class52 gives `b_3=2 mod3`, so the original companion
is a multiple of three; its first image `u_3=(3b_3-5)/8` is a positive odd
unit below `b_3` and converges to one. One can restrict to class34 if both
initial sources are required to be units.

## Negative-control family in the g=4 class

Let `t>=2` satisfy `t=16 or52 mod54`, and define

`v=(2^t-1)/3`,

`u_4=(2^(t+1)-5)/9`,

`b_4=(2^(t+5)-35)/27`.

Again all are positive odd integers, with unit source. The companion path
is exactly

`b_4-2 --4--> u_4 --1--> v --t--> 1`.

The observed path has exact word `112` to `2^(t+1)-1`, followed by
exactly `t` exponents one to `2*3^t-1`. Every nonempty observed prefix
has gain greater than one; its minimum is `3/2` at the first step.
All observed exponents in the displayed segment are at most two.

Integrality again requires `t=16 mod18`. Class34 mod54 makes `b_4`
divisible by three and is excluded. Class16 gives `b_4=1 mod3` and unit
companion. Class52 gives `b_4=2 mod3`; remove the companion's first
exponent-four step to obtain the smaller positive unit
`u_4=(3b_4-5)/16`. It reaches one. Restricting to class16 gives a clean
family with both initial sources units. For example `t=16` gives
`b_4=77671` and companion77669.

## What the counterfamilies do and do not establish

Both families remain in the initial fixed critical class `g=3` or4 while
a later companion valuation `t` tends to infinity. The observed run is
expansive and the retained smaller companion converges to one. These finite observations do not force the retained companion to stay
large throughout the displayed observed expansion. They are not
counterexamples to an implication involving actual infinite divergence,
since observed divergence has not been proved. Any co-divergence theorem
for these classes would need a global argument beyond this finite pair
following. The positive-anchor forced-contraction debit does not
implicitly cover the displayed negative-anchor expansion branches.

The parameter changes the original source: `b_i` is comparable to `2^t`,
so `t=log2(b_i)+O(1)`. These examples do **not** rule out a bound with an
arbitrary source-dependent initial allowance, such as a term depending on
`log(b)`, or a claim of the form `O_b(log(j))` on one fixed source. They
also do not exclude a different potential, later contractions or a new
companion reset. No observed source is proved divergent.

Since `t` is even, the next step after `2*3^t-1` has exponent two and
reaches `(3^(t+1)-1)/2`. This is precisely the arithmetic family already
used in the local U15 phase-barrier note, not a new global dynamical
reduction. Its remaining future is not controlled by the displayed
identities.

The ratio of the two homogeneous path slopes is not an off-spine relative
mass certificate: the two displayed paths end at different states. A true
`Gamma` catalogue still requires a common target and its arrival guards.

## Return to the previously studied parameterized tower

The exact bridge is proved and scope-audited in
`B_CRITICAL_EXIT_TOWER_BRIDGE_EN.md`. Let

`v=nu_2(t+2)-1`, `q=(t+2)/2^(v+1)` (positive odd).

The two steps after the common observed endpoint have exponents
`2` and `v+2`, and land at

`Q_v(q)=(9^(2^v*q)-1)/2^(v+3)`.

Thus these small critical classes feed the same parameterized cancellation
tower already studied by the project. All allowed terminal exponents have
`t=16 mod18`, so `9|q`; in particular the distinguished fixed parameter
`q=1` is excluded from both counterfamilies. No result for that one fixed
tower follows.

For fixed `v>=1`, the existing checked quotient residue bijection and
parity theorem, combined on paper with the exact-cylinder criterion, make
every fixed finite positive-exponent word realizable at `Q_v(q)` by an
odd parameter class modulo a power of two. One may additionally impose
`2^v*q=18 mod27` for the g3 unit-companion family, or
`2^v*q=9 mod27` for the g4 unit-companion family. CRT leaves arbitrarily
large positive parameters in either case.

For any one fixed finite post-tower word, sufficiently large compatible
parameters keep every full observed prefix gain greater than one:
the gain accumulated before the two release steps grows like `(3/2)^t`,
while their exponents `(2,v+2)` and the later finite word are fixed.
This is a chosen-source finite universality statement, not a claim about
a fixed positive parameter or one infinite integer word. It shows why
repeating uniform finite forbidden-suffix filters at these exits would
repeat an already established project obstruction.

The direct-Q corollary is a paper composition of existing ingredients;
it is not literally `TowerSuffix.finite_suffix_arbitrarily_large`, which
applies at `burstEnd` with a different initial-exponent guard. Existing
quotient declarations assume `v>=1`. The bridge note records the separate
elementary LTE argument for `v=0` without changing that formal boundary.

## Attribution and verification boundary

Full inverse-word parametrization and long runs near negative anchor `-1`
are classical. The literature-audit agent identifies LaDue's exact
valuation-run formulas as a close mechanism antecedent, and Garner /
Elia–Tucker as paired-path antecedents. The particular critical-class
families are useful project-specific negative controls; no new general
construction or priority claim is made. The guarded short mergers are
likewise applications of the classical affine/cylinder criterion.

The coordinator and adversarial-review agent independently checked both
families, source-unit residue classes and absence-of-drop claims. The
bounded-restoration algebra was derived analytically, without a new word
search. A small exact replay is saved separately; finite checks do not
replace the general proofs here. No new Lean declaration is claimed for
these critical-family results.

The small exact replay `../verification/A_critical_exit_check.py` checks six
negative-family parameters (including original unit and repaired-leaf
companions), both guarded merger gates, their minimum homogeneous preloads
and the exact tower landing. Python normal and optimized outputs are
identical; witness SHA-256 is
`fa1eca68a1fb540180b3b927d1b3b852cc69f3b534e1ef60f1efc9db5f81ea80`.
The g3 parameters are 34,52,142 and the g4 parameters are 16,52,70; this is a
small finite validation, not a proof of their general formulas.
