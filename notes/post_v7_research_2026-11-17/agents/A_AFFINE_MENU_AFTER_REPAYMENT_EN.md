# Infinitely many inherited affine relations after a complete contraction debit

17 November 2026. Paper proof; no new Lean declaration. This strengthens the
net-height counterfamily in `B_NET_HEIGHT_COUNTERFAMILY_EN.md` by imposing the
same repayment word on the original companion. The construction is local and
uses chosen source cylinders. It does not produce a divergent integer, exclude
an arbitrary controller, or settle the Collatz conjecture.

## Statement

Let `S` be the positive odd Syracuse map, with exact exponent
`a(x)=nu_2(3x+1)`. For each integer `r>=0`, put

- `t=2r+1`;
- `K` equal to the least nonnegative integer for which
  `G=(9/8)^K (9/16) (3/4)^r > 1`;
- `P=(1,2)^K (1,3) (2)^r`.

There is an unbounded arithmetic progression of positive odd units `b` such
that all of the following statements hold.

1. The actual observed exponent word begins with `P(1)`. Every nonempty
   prefix of `P(1)` has homogeneous gain greater than one, and consequently
   every displayed noninitial observed state exceeds `b`. All observed
   exponents in this prefix are at most three.
2. The same original companion `b-2` is a positive odd unit. Its actual word
   through the endpoint of `P` is
   `V=(2,1)^K (2,t+2) (2)^r`. Thus the two displayed paths have the same
   number of odd steps, and the alternative total exponent exceeds the
   observed total by exactly `t`.
3. Write `n=S^|P|(b)` and `m=S^|P|(b-2)`. On this whole arithmetic
   progression the inherited affine identity is

   `m=2^(-t) n + 1-(3/4)^r-2^(-t)`.

4. The exact observed endpoint formula is

   `n=G(b+5)+1-(7/2)(3/4)^r`, with `1<G<=9/8`.

   In particular, after restricting to `b>=16`, both
   `1<n/b<2` and `1<(n-1)/(b-1)<2` hold uniformly in `r`, while
   `t=2r+1` is unbounded.

Consequently no finite fixed collection of affine relations `m=alpha*n+beta`
can describe the inherited pair at the end of all these repayment intervals.
For any such finite collection, there are parameters `r` and arbitrarily
large sources in the constructed progression for which none of the listed
relations holds. The same conclusion applies when those relations are
intended as universal exact identities on the relevant source cylinders.

This is a failure of a specified finite inherited-pair representation. A
controller may choose a new companion, carry an unbounded parameter, alter its
clock, or use a richer invariant; none of those possibilities is refuted.

## Proof of the arithmetic construction

Since `(9/8)^K` tends to infinity, `K` exists. Its minimality gives
`1<G<9/8`: equality at the upper endpoint would force a positive power
of three to equal a power of two. Every nonempty prefix of
`(1,2)^K` has gain greater than one. The gain after the exit `(1,3)` is
`G(4/3)^r`, and each subsequent exponent two multiplies it by `3/4` until
it reaches `G>1`. The appended exponent one multiplies the gain by `3/2`.
Hence every nonempty prefix of `P(1)` has gain greater than one.

Choose a positive integer `u` satisfying the two congruences

`u = 1 mod 2^(2r+1)`,

`2^(t+1) u + 7 = 0 mod 3^(2K+3)`.

The Chinese remainder theorem applies, since the moduli are coprime and
`2^(t+1)` is a unit modulo the second modulus. It supplies an unbounded
arithmetic progression of such `u`. Define

`z=2^t u+1`,

`x=(2^(t+4)u+11)/9`,

`b=8^(K+1)(2^(t+1)u+7)/9^(K+1)-5`.

The ternary congruence makes `x` and `b` integral. The identity
`x+5=(9/8)^K(b+5)` shows that the affine evaluation of `(1,2)^K`
from `b` is `x`. Both are odd; for sufficiently large `u` both exceed two.
The exact-cylinder final-odd-quotient criterion therefore makes the word
actual, rather than merely affine. The stronger factor `3^(2K+3)` makes
`b+5` divisible by three, so `b=1 mod3` and `b-2=2 mod3`; both sources are
units. The v7 translation rule gives the actual companion word `(2,1)^K`
ending at `x-2`.

The exit states can be checked without any asymptotic argument:

`x --1--> (2^(t+3)u+7)/3 --3--> z`,

`x-2 --2--> (2^(t+2)u-1)/3 --(t+2)--> u`.

Each displayed quotient is a positive odd integer for large `u`. Thus the
valuations written above are exact. Since `nu_2(z-1)=t=2r+1`, the observed
path from `z` has exactly `r` forced exponents two, reaches

`n=1+2*3^r*u`,

and has next exponent one (`n=3 mod4`). The congruence
`u=1 mod2^(2r+1)` independently makes `(2)^r` actual from the companion
state `u`, and its endpoint is

`m=1+(3/4)^r(u-1)`.

Combining these formulas proves the inherited identity

`m=2^(-t)n+1-(3/4)^r-2^(-t)`.

The observed and companion words both have length `2K+2+r`. Their exponent
totals are respectively `3K+4+2r` and `3K+4+2r+t`, confirming directly
that the inherited slope is `2^(-t)`.

For the exact observed height, use `F_12(x)+5=(9/8)(x+5)` and
`F_13(x)=(9x+5)/16` to obtain

`z=(9/16)(9/8)^K(b+5)-5/2`.

Following the `r` exponents two gives

`n-1=(3/4)^r(z-1)=G(b+5)-(7/2)(3/4)^r`.

This proves the claimed endpoint formula. Every actual prefix value is
strictly larger than its homogeneous gain times `b`, because all affine
corrections are positive; the prefix gain bound therefore proves the stated
absence of a drop below the original source. More explicitly,

`n/b <= 9/8 + 53/(8b)`,

`(n-1)/(b-1) <= 9/8 + 27/(4(b-1))`.

For `b>=16` both upper bounds are smaller than two. All restrictions leave
an unbounded arithmetic progression.

## Proof of the finite-menu obstruction

For distinct `r`, the slopes `2^(-(2r+1))` are distinct. Given a finite menu
of affine lines, choose `r` whose inherited slope is absent from the menu.
Every menu line then intersects this particular inherited line in at most
one real point. The arithmetic progression above gives infinitely many
increasing values of `n`. Removing the finitely many intersection points
leaves arbitrarily large legal sources covered by no menu line.

It is essential that this argument concerns identities across an infinite
source family. One isolated pair `(n,m)` can satisfy many affine relations;
a single point does not determine the inherited slope.

## What this rules out, and what remains

The same `b-2` companion is legal before the exit, through the exit, and
through the whole forced contraction debit. Both paths can execute the
repayment word `(2)^r`; that repayment does not restore a finite set of inherited affine
relations. The slopes remain bounded as real numbers but their dyadic
denominators are unbounded. At the same time, the net observed growth
through the whole prefix stays bounded while the hidden valuation cost
`t` tends to infinity. Thus even net shifted logarithmic height
`log((n-1)/(b-1))` cannot uniformly pay `t` by a bound
`t<=C0+C1*log((n-1)/(b-1))` with fixed nonnegative constants.

The expansion `(1,2)^K` refills the buffer; `K` grows with `r`. A potential
that records the intermediate height, the time or expansion work, an
unbounded carry, or the cost of replacing the original companion is still
possible. The example addresses exactly the gap left by v7's local
contraction charge. It does not show that any one supplied integer realizes
arbitrarily many of these prefixes, and it is not an obstruction to all
finite-state algorithms with different semantics.

## Attribution and verification boundary

The exact-cylinder criterion and affine perturbations are classical
(parity-vector literature, including Terras and the sources cited in v7).
The paired rules `(1,2)->(2,1)` and the exit `(1,3)` formulas are already in
v7; paired-word methods precede this project (Garner; Elia and Tucker).
The underlying net-height recharge counterfamily was proposed by agent
`adversarial_review` in this session. The simultaneous companion repayment,
its exact endpoint affine identity and the finite-menu consequence are the
present additional deduction. No universal priority claim is made.

Agent `adversarial_review` checked the congruences, both exact paths and the
finite-line argument. This is collaborating AI review of a paper proof,
not independent human refereeing or a Lean check. Agent `literature_audit` also read the full proof and found no gap in the
stated local quantifiers. The literature comparison is recorded separately.

The small exact replay `../verification/A_affine_repayment_check.py` verifies
13 witnesses, `r=0,...,12`, with identical output under Python normal and
optimized modes. The JSON witness digest is
`cfb2dfaff5e466d51be14749d4358a7f5f7124472357d48659ba18fb33993a98`.
This replay checks the formulas on finite examples and does not replace the
general proof above.

## A quantitative bound for this exact representation model

The fixed-line lower bound already occurs at linear word lengths. Indeed,
`K_r<=5+3r`, because the base choice `K=5` works for `r=0`, and each
increment `r -> r+1`, `K -> K+3` multiplies the gain by
`(9/8)^3(3/4)=2187/2048>1`. Therefore

`|P_r|=2K_r+2+r <=12+7r`.

For every `R>=0`, exact representation of all the inherited source families
with observed length at most `12+7R` requires at least `R+1` distinct fixed
affine lines. Each of the `R+1` infinite progressions needs its own line:
any finite union of nonmatching lines covers only finitely many points on
that progression. A finite-state representation whose states are precisely
fixed affine pair identities thus has no state bound uniform in word length.

A register storing `r` compactly is allowed by a different model; this
corollary is not a lower bound against all computational representations.

## Dependence on the original source

The counterfamilies vary the original source `b` with the parameter. They
refute the stated bounds with universal constants independent of `b`, and
the finite fixed affine menu across all the constructed source families.
They do not refute a bound with an arbitrary source-dependent initial
allowance, a potential including `log(b)`, or a statement of the form
`O_b(log(j))` along one fixed original source. No one fixed `b` is shown
to violate all such allowances. Likewise a menu chosen separately for each
fixed `b` is outside the finite universal-menu statement. The example
isolates a missing finite-prefix implication; it does not prove that
global amortization with an initial source budget is impossible.
