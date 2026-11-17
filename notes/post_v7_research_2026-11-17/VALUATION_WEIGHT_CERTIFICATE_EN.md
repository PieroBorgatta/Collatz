# A small rational upper certificate for the valuation-only weight class

17 November 2026. This is a supporting quantitative certificate, not a new
best bound for arbitrary ternary residue weights. Its purpose is to avoid
confusing the optimal two-class bound `11/7` with optimality in the larger
valuation-only class.

For positive odd units, put

`h(n)=1` when `nu_3(n+1)=0`,

`h(n)=2917/2000` when `nu_3(n+1)=1`,

`h(n)=2` when `nu_3(n+1)>=2`.

Then the true inverse operator satisfies

`Kh(n) <= (59978/38325) h(n) < (313/200) h(n)`.

The maximum is approximately1.564983692. This improves `11/7` within that
restricted profile family, while the strengthened quadratic lower barrier `1.56498055274852...` remains
strictly smaller (see `VALUATION_WEIGHT_SHARPENING_EN.md`). Neither endpoint is asserted optimal for the full class.
General weights using other ternary digits can do better still.

## Why the finite certificate proves a general row inequality

This weight depends only on the parent residue modulo9. The complete
inverse row therefore depends only on the target residue modulo27 and
the exponent modulo18: two has order18 modulo27. Increasing an exponent
by18 leaves the parent's residue modulo9 unchanged, because
`(2^18-1)/3` is divisible by9. The unit guard is also preserved. The
coefficient is multiplied by `2^(-18)`.

Thus the full infinite exponent series for each of the18 unit target
residues modulo27 is exactly the finite representative sum multiplied by
`1/(1-2^(-18))`. The exact rational script
`verification/R_check_valuation_weight.py` checks all these rows and the
stated maximum; it is not a sample of target heights. At a positive odd
unit target, all allowed inverse parents are positive odd units and their
valuations are exact, as established in the main inverse-row proof.

The profile was suggested by a small floating-point linear programme.
Only the subsequent complete rational inequalities certify the statement;
no floating-point feasibility or numerical optimality is used as a proof.
Normal and optimized Python outputs are byte-identical. This arithmetic
certificate is separate from the Lean real-sequence lower-bound proofs.

The simple `11/7` weight remains in the main shallow-catalogue theorem for
clarity. Combining this sharper row certificate with a tighter rational
packing witness does improve the paper depth range from `/14` to `/13`;
see `DEPTH13_AND_GROWING_BUDGET_EN.md`. No equivalent specific profile was found in the targeted
sources consulted, and no priority guarantee is asserted.
