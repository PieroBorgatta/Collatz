# Formal boundary of the refined one-valuation quadratic

17 November 2026. Companion verification note for the paper proof in
`../VALUATION_WEIGHT_SHARPENING_EN.md`. The earlier positive-profile
bootstrap and minimum-at-zero proof are retained in
`A_VALUATION_WEIGHT_RIGIDITY_EN.md`; they are not silently assumed to be a
new proof of the actual inverse operator in this module.

## Mathematical target

Let

`c=195/16384`, `B=131/84-c/2`.

The refined paper theorem proves

`q^2-B*q-585/32768>=0`

for a strictly positive valuation-only inverse majorant, hence a lower
bound about 1.5649805527. A separate complete exact rational row certificate
gives upper constant `59978/38325`, about 1.5649836921. Neither is asserted
to be the optimum of the entire profile class.

The new formal file is
`../verification/A_ValuationWeightRefinedCore.lean`. Its normalized sequence
premises are a real sequence `F_k>=1`, bounded above, and the three
strengthened row consequences, with

`R=5/84+c*(F_1-1)`:

`(3/2)*F_(k+2)+2R<=q*F_(k+3)`,

`(3/4)*F_(k+2)+R<=q`,

`(3/8)*F_(k+2)+3/2+R/2<=q*F_1`.

All three inequalities quantify over every `k>=0`. Thus the tail index set
is consistently `k>=2`. No convergence of `F_k`, attained maximum or
numerical optimization is assumed.

## Accepted obligations checked by the source

- The scalar elimination takes `F_1>=1`, a positive tail bound `H`, and the
  three supremum inequalities. It derives `q>3/2`, `R<=q-3/2`, the positive
  factor needed for the final multiplication and the exact quadratic.
- The sequence theorem constructs `H=sup_(k>=2) F_k` from boundedness and
  nonemptiness, and derives each supremum inequality from its explicit
  row premise. It does not replace an infinite supremum by a finite sample.
- The rational corollary proves the strict bound
  `q>78249/50000` (exactly 1.56498), using rational polynomial comparisons.
  No floating value or square-root approximation is part of the formal
  statement.

The strengthened inequalities themselves imply the coarse lower bound
needed to keep denominators positive; the normalized scalar proof does
not import a numerical guess for `q`.

## What remains outside this formal source

For the original operator theorem, positivity first forces uniform bounds
by the earlier three single-edge comparisons. Below the trivial large-q
branch, its actual infimum is `F_0`; dividing by this positive number
produces the normalized profile used here. The existing earlier Lean core
checks the positive-profile bootstrap and actual-infimum logic, but this
new file does not construct an operator or a full rescaling wrapper.

The six particular phase-one parent calculations, completeness of the
geometric row sums, arithmetic CRT witnesses and their restriction to a
single inverse-closed nonperiodic basin remain paper bridges. They are
proved explicitly in the cited paper notes and reviewed separately.
A successful normalized sequence check is therefore a precise verification
of the supremum and quadratic step, rather than an end-to-end formalization
of the full inverse-operator theorem.

The final compiler check exits zero under the pinned Lean 4.29.1 and
Mathlib revision `5e932f97dd25535344f80f9dd8da3aab83df0fe6`, with one thread and
a 4 GiB memory cap. All three transitive axiom sets contain exactly
`propext`, `Classical.choice` and `Quot.sound`. The receipt
`../verification/A_ValuationWeightRefinedCore_receipt.json` binds
source SHA-256 `f4afc493588ab956f63ca2a282382b57a579e9d990b9d135d7fafe50bcc3331c` and the final successful
compiler log. This file stays outside the frozen
canonical library, and no independent/current-kernel replay or full
aggregate-library build is claimed.
