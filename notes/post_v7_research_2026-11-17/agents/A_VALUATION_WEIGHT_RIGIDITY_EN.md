# A barrier for inverse weights depending only on nu_3(n+1)

17 November 2026. Paper proof. This is an unconditional statement about the
true positive odd unit inverse operator. It does not use an external atom
floor, canonical inverse law, or a conjectural density theorem. The real-sequence core is checked in an isolated Lean file; the bridge
from the arithmetic inverse operator to its row hypotheses remains a paper
proof. The exact formal boundary is recorded below.

## Operator and exact rows

Let `U` be the positive odd integers not divisible by three. For a positive function `h:U -> (0,infinity)`, define

`(Kh)(n) = sum_(x in U, S(x)=n) (3/2^a(x))*h(x)`.

An exponent `e>=1` contributes exactly when
`I_e(n)=(2^e n-1)/3` is a positive odd unit. Equivalently,
`2^e n=1 mod3` and `2^e n!=1 mod9`. The sum is interpreted as an extended nonnegative sum, equivalently the
supremum of all finite parent subsums. A majorant `Kh<=q*h` therefore
means that every finite subsum is at most the displayed finite right
side; a divergent real `tsum` must not be assigned the value zero.
Bounded `h` guarantees an ordinary finite real sum. The bootstrap below
shows that every valuation-only positive majorant is automatically in
that bounded case.

The exact unweighted row totals, obtained by summing the two allowed
exponent classes modulo six, are

`K1(n)=34/21` for `n=8 mod9`,

`K1(n)=40/21` for `n=2 mod9`,

`K1(n)=17/21` for `n=4 mod9`.

These are a subset of the complete table in
`B_BOUNDED_DEPTH_OBSTRUCTION_EN.md`. The exponent-one edge has gain `3/2`,
and the exponent-two edge has gain `3/4`.

## The bounded-profile core

Suppose

`h(n)=F_(nu_3(n+1))`,

where the sequence `F_0,F_1,...` is uniformly bounded above and away from
zero: `0<m=inf_k F_k<=sup_k F_k=H<infinity`.
If the pointwise majorant

`Kh(n)<=q*h(n)` for every `n in U`

holds, then

`q>=131/84 = 1.559523809523...`.

In particular, no sequence of uniformly positive bounded weights of this
valuation-only form can produce majorant constants approaching `3/2`.
The bounds `m,H` may vary between weights; the lower bound on `q` is still
uniform over this class. The stronger final theorem below removes the
a priori boundedness and floor assumptions for every strictly positive
valuation profile.

## Proof

Since the rows are positive, `q>0`. If `q>=34/21`, the conclusion is already
stronger than required, so assume `q<34/21`.

For every `k>=2`, positive odd unit targets with `nu_3(n+1)=k` exist by the
Chinese remainder theorem. Such targets are `8 mod9`. Since all parent
weights are at least `m`, their row gives

`q*F_k >= (34/21)*m`.

For `k=1`, choose a positive odd target `n=2 mod9`. Its valuation is one
and its row gives `q*F_1 >= (40/21)*m`. Therefore for every `k>=1`,

`F_k >= [34/(21q)]*m > m`.

The lower factor is independent of `k`. Since `m` is the infimum over all
indices including zero, this forces `F_0=m`.

For `k>=2`, the genuine exponent-one parent
`x=I_1(n)=(2n-1)/3` has

`x+1=2(n+1)/3`, hence `nu_3(x+1)=k-1`.

Remove that edge of gain `3/2` from the row total `34/21`. The remaining
gain is `5/42`, and each remaining weight is at least `m`. Thus

`q*F_k >= (3/2)*F_(k-1)+(5/42)*m`.                 (1)

If `q<=3/2`, this recurrence makes the sequence unbounded, a contradiction.
Hence `q>3/2`. Iterating (1) and letting `k` grow gives

`H/m >= 5/[42*(q-3/2)]`.                         (2)

For an upper bound, fix any `k>=1`. Use the Chinese remainder theorem to
choose an arbitrarily large positive odd integer `x` satisfying

`x+1=3^k mod3^(k+1)`, `x=1 mod8`.

Then `x` is a unit with `nu_3(x+1)=k`. The integer
`n=(3x+1)/4` is a positive odd unit, `a(x)=2` exactly, and `n=4 mod9`.
In particular, `nu_3(n+1)=0`, so `h(n)=F_0=m`. Remove its exponent-two
edge of gain `3/4` from the row total `17/21`. The remaining gain is
`5/84`, whence

`q*m >= (3/4)*F_k+(5/84)*m`.

This holds for every `k>=1`. Together with `F_0=m` and `q>3/2`, it yields

`H/m <= (4/3)*(q-5/84)`.                         (3)

Combining (2) and (3) gives

`(q-3/2)*(q-5/84)>=5/56`.

The constant terms cancel exactly, so the last inequality is

`q*(q-131/84)>=0`.

Since `q>0`, the theorem follows. QED.

## No boundedness assumption is needed for a positive profile

**Final theorem.** Let `h(n)=F_(nu_3(n+1))` with every `F_k>0`. Assume a finite real constant `q` gives
the pointwise finite-subsum majorant `Kh<=q*h`. Then automatically the
profile is uniformly bounded above and away from zero, and

`q>=131/84`.

Indeed, for every `k>=1` the genuine exponent-two return construction
used above has parent depth `k` and target depth zero. Its one edge gives

`(3/4)*F_k<=q*F_0`.

As `F_0,F_1>0`, this already forces `q>0`, and yields the uniform upper
comparison `F_k<=(4q/3)*F_0` for all `k>=1`. For each `k>=2`, a target
of depth `k` is `8 mod9`; its genuine exponent-five parent is `1 mod3`,
so has depth zero and gives

`(3/32)*F_0<=q*F_k`.

For `k=1`, choose a target `2 mod9`; its exponent-one parent has depth
zero and gives `(3/2)*F_0<=q*F_1`. Therefore

`min(F_0,3F_0/(32q))<=F_k<=max(F_0,4qF_0/3)`

for every `k`. The lower bound is strictly positive and the upper bound
finite. The bounded-profile theorem now applies. This argument only used
single true inverse edges to obtain the bounds; it did not assume
convergence of an unbounded real parent series.

## The hypothesis can be restricted to one nonperiodic basin

The arithmetic witnesses need not range over unknown periodic states.
`B_NONPERIODIC_DOMAIN_WITNESSES_EN.md` proves that the positive odd
nonperiodic unit domain contains a representative of every finite ternary
unit class, with all true unit parents still in that domain. Consequently
every target and parent used in the bootstrap and row proofs can lie in
the domain on which the minimal analytic programme is formulated.

More strongly, fix any nonperiodic unit `b` and use only its unit
predecessor basin. The cited note constructs a parent `R=1 mod3` with
`S(R)=b`, and actual ancestors

`n_m=(R*4^m-1)/3 -> R -> b`, `m>=1`.

Since four generates the principal unit subgroup modulo every power of
three, these ancestors realize every required finite ternary unit class.
All their unit parents remain in the same inverse-closed nonperiodic
basin. Thus the final theorem holds even when the majorant is assumed
only on this one supplied basin. No density estimate, efficient routing
or hypothesis that all integers converge is imported.

The modular mechanism is classical. This refinement checks the relevant
domain of the restricted-class obstruction; it does not build the
missing mass or exclude general positive functions depending on more
information than the single valuation.

## A simple proposed tower fails much more strongly

The tempting family

`h_d(n)=2^min(nu_3(n+1),d)`

does not even have a majorant bounded uniformly in `d`. The following
arithmetic family is already present in the local U15 phase-barrier note
(15 November); it is reused here, not newly discovered. Choose an odd
integer `j>=d+1` and let

`n=(3^j-1)/2`, `x=I_2(n)=2*3^(j-1)-1`.

Then `n,x` are positive odd units, `a(x)=2`, `h_d(n)=1`, and
`h_d(x)=2^d`. Consequently

`(Kh_d)(n)/h_d(n) >= (3/4)*2^d`.

For example `d=2`, `n=13`, `x=17` already contributes three from that one
parent. The high valuation near ternary anchor `-1` is carried by the true
exponent-two forward edge into a target near anchor `-1/2`, where this
one-anchor weight remains one. Elevating only the `-1` valuation tower
therefore cannot control the inverse operator.

The earlier U15 note used this exponent-two family to reject the specific
max-plus supersolution
`U_s(n)=n/[log(n+1)-nu_3(n+1)*log(3/2)]^s`; the present claim concerns a
different sum operator and the entire uniformly bounded valuation-only
weight class. The theorem above is stronger than rejecting the particular
exponential family: every bounded, uniformly positive function of the single valuation
faces the same absolute lower constant `131/84`.

## Interpretation and originality boundary

The mod-three weight `h=1,2` from this session gives `q=11/7=132/84`.
The theorem leaves an interval of width `1/84` below that simple
certificate and does not assert that `131/84` is attainable. In fact this
session's separate complete rational row certificate,
`../VALUATION_WEIGHT_CERTIFICATE_EN.md`, gives the valuation profile
`F_0=1`, `F_1=2917/2000`, `F_k=2` for `k>=2`, with
`q=59978/38325<313/200<11/7`. Thus `11/7` is not optimal in the larger
valuation-only class. Neither the lower bound nor this supporting upper
certificate is asserted sharp. Weights using
additional ternary digits can escape this restricted theorem, as can a
different operator. Merely removing the stated uniform bounds from a
strictly positive valuation-only profile does not escape it: the
single-edge bootstrap forces those bounds.

Weighted inverse-tree and positive-operator arguments are classical. The
specific restricted-class obstruction and the rational constant above were
derived during this session. The adversarial-review agent and coordinator independently checked the
proof and its infimum/CRT guards. The targeted primary-source review
in `C_VALUATION_WEIGHT_REVIEW_EN.md` found no matching class-wide bound
in the portions consulted; the elementary positive-profile and basin
refinements retain their own proof and verification boundaries. No
guarantee of mathematical priority is claimed. The statement should be compared
individually with previous inverse-tree and difference-inequality work,
rather than dismissed because the general weighting mechanism is known.

## Checked real-sequence core

The standalone file `../verification/A_ValuationWeightCore.lean` contains
three accepted declarations:

- `PostV7.ValuationWeightCore.majorant_ge_131_84` assumes the actual
  greatest lower bound, boundedness above and the three explicit row
  consequences. It checks the minimum-at-zero argument, constructs the
  supremum of the positive-index tail, derives its two inequalities and
  proves the exact constant.
- `PostV7.ValuationWeightCore.majorant_ge_131_84_of_uniform_bounds`
  constructs the positive actual infimum from `0<a<=F_k<=M` and applies
  the first theorem to the row consequences at that infimum.

- `PostV7.ValuationWeightCore.majorant_ge_131_84_of_positive_profile`
  derives `q>0` and uniform positive lower/finite upper bounds from the
  three explicit single-edge comparisons, then applies the previous
  wrapper. Thus its sequence hypotheses require positivity, not an a
  priori floor or ceiling. The full operator still occurs only through
  the stated edge and row premises.

The final compiler check exits zero under the repository's pinned
Lean 4.29.1 / Mathlib revision
`5e932f97dd25535344f80f9dd8da3aab83df0fe6`. The transitive `#print axioms`
lists contain exactly `propext`, `Classical.choice` and `Quot.sound` for
all three roots. The saved strict receipt binds source SHA-256
`bdb9a67e2bab36b96c42d137f378fd0579012bc8cbd45017ad92067eda3caaec`
and the final compiler log.

The Lean statements do not define or formalize the operator `K`, its exact
row sums, the prescribed-valuation CRT witnesses, or the implication from
the operator inequality to the three row premises. Those remain explicit
paper obligations proved above. The file is outside the canonical main
library; no aggregate-library build, independent checker replay or rebuild
of all dependencies is claimed.
