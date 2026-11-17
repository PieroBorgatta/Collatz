# Actual one-ball word: independent semantic boundary review

17 November 2026. Complete read of `B_OneBallConnector.lean`, its
formal-boundary note, receipt and log. No additional compiler run.

The source genuinely builds the word `1^L e` as a list, proves its
length/sum and affine constant from that list, and uses the canonical
exact-cylinder equivalence for positive letters. From natural v,Y,
`e>0`, odd Y and the exact integer equation

`2^(L+e)*Y+2^(L+1)=3^(L+1)*(v+1)`,

it derives actual `SyracuseWordMatchesFrom` and evaluated endpoint Y.
The odd endpoint supplies the extra final binary bit. This is actual
valuation legality, not an assumption of formal divisions matching.
The L=0 case is covered, and e only needs to be positive in this checked
statement; the paper chooses e>=2 for its dense family of centres.

I independently rehashed five artifacts: source, log, overlay olean,
canonical ExactCylinders source and cached olean. All match the receipt.
The standalone source hash is
`a5bec403e72cb84820bdb5e66b84d4c526fd4b78d6bf3bb5f65a840ea0e970cd`;
the log hash is
`9b26a102d5173ee7a5df194000bd6453e7fb857f3403fa743624423993393d78`.
All three printed roots have only the standard three axioms on the
reported pinned cached Lean4.29.1 checker.

The paper still supplies target-first ternary-ball selection, source and
intermediate unit membership, domain closure, endpoint local comparisons,
operator iteration and any height scaling. No topological or inverse
pressure statement follows from this formal root alone. Its boundary
note says this accurately; neither a cold import-closure rebuild nor an
independent current-kernel replay was performed.
