# A barrier for inverse weights depending only on nu_3(n+1)

17 November 2026. Paper proof. This is an unconditional statement about the
true positive odd unit inverse operator. It does not use an external atom
floor, canonical inverse law, or a conjectural density theorem. The real-sequence core is checked in an isolated Lean file; the bridge
from the arithmetic inverse operator to its row hypotheses remains a paper
proof. The exact formal boundary is recorded below.

## Operator and exact rows

Let `U` be the positive odd integers not divisible by three. For a bounded
function `h:U -> (0,infinity)`, define

`(Kh)(n) = sum_(x in U, S(x)=n) (3/2^a(x))*h(x)`.

An exponent `e>=1` contributes exactly when
`I_e(n)=(2^e n-1)/3` is a positive odd unit. Equivalently,
`2^e n=1 mod3` and `2^e n!=1 mod9`. The sum is finite as a real series
because `h` is bounded and the edge gains are summable.

The exact unweighted row totals, obtained by summing the two allowed
exponent classes modulo six, are

`K1(n)=34/21` for `n=8 mod9`,

`K1(n)=40/21` for `n=2 mod9`,

`K1(n)=17/21` for `n=4 mod9`.

These are a subset of the complete table in
`B_BOUNDED_DEPTH_OBSTRUCTION_EN.md`. The exponent-one edge has gain `3/2`,
and the exponent-two edge has gain `3/4`.

## Theorem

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
uniform over this class.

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
The theorem leaves an interval of width `1/84` for improvement within the
whole valuation-only bounded class. It does not assert that `131/84` is
attainable or that `11/7` is optimal in that larger class. Weights using
additional ternary digits can escape the theorem, as can a different
operator or a weight without the stated uniform bounds.

Weighted inverse-tree and positive-operator arguments are classical. The
specific restricted-class obstruction and the rational constant above were
derived during this session. The adversarial-review agent and coordinator independently checked the
proof and its infimum/CRT guards. A targeted literature audit is pending;
no guarantee of mathematical priority is claimed. The statement should be compared
individually with previous inverse-tree and difference-inequality work,
rather than dismissed because the general weighting mechanism is known.

## Checked real-sequence core

The standalone file `../verification/A_ValuationWeightCore.lean` contains
two accepted declarations:

- `PostV7.ValuationWeightCore.majorant_ge_131_84` assumes the actual
  greatest lower bound, boundedness above and the three explicit row
  consequences. It checks the minimum-at-zero argument, constructs the
  supremum of the positive-index tail, derives its two inequalities and
  proves the exact constant.
- `PostV7.ValuationWeightCore.majorant_ge_131_84_of_uniform_bounds`
  constructs the positive actual infimum from `0<a<=F_k<=M` and applies
  the first theorem to the row consequences at that infimum.

The final compiler check exits zero under the repository's pinned
Lean 4.29.1 / Mathlib revision
`5e932f97dd25535344f80f9dd8da3aab83df0fe6`. The transitive `#print axioms`
lists contain exactly `propext`, `Classical.choice` and `Quot.sound` for
both roots. The saved strict receipt binds source SHA-256
`54e5c226f44cf999acc7eb21d9d88debd77b2f79fe4777a5eded730b45132376`
and the final compiler log.

The Lean statements do not define or formalize the operator `K`, its exact
row sums, the prescribed-valuation CRT witnesses, or the implication from
the operator inequality to the three row premises. Those remain explicit
paper obligations proved above. The file is outside the canonical main
library; no aggregate-library build, independent checker replay or rebuild
of all dependencies is claimed.
