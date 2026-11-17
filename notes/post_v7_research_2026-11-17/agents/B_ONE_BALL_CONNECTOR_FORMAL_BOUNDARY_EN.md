# Checked actual legality of the one-ball connector

17 November 2026. Standalone source
`verification/B_OneBallConnector.lean` passed its first Lean 4.29.1 check,
with no warnings or errors. Three selected transitive axiom reports use
only `propext`, `Classical.choice`, and `Quot.sound`. Its source, log,
overlay object and canonical import hashes are in the adjacent receipt.

## Exact semantic statement

Let `w` be `L` copies of exponent one followed by a terminal exponent
`e>0`. The source checks

`length(w)=L+1`, `sum(w)=L+e`,

and the subtraction-free affine constant identity

`C_w+2^(L+1)=3^(L+1)`.

Given natural numbers `v,Y`, an odd `Y`, and the exact integer balance

`2^(L+e)*Y+2^(L+1)=3^(L+1)*(v+1)`,

the checked root `connector_actual_endpoint` proves both

`SyracuseWordMatchesFrom w v`,

`evalSyracuseWord w v=Y`.

Thus all displayed exponents are actual valuations, not merely prescribed
formal divisions. The proof derives the word's true affine identity,
uses the odd endpoint to obtain the exact cylinder modulo
`2^(sum(w)+1)`, invokes the canonical exact-cylinder theorem, and cancels
the positive power of two to identify the evaluated endpoint.

The affine certificate is sufficient even without separately assuming
positivity or the unit property of `v`. The one-ball application supplies
positive unit sources and targets separately. The terminal exponent
need only be positive for this checked legality theorem; its dense
escape-centre application uses `e>=2`.

## What remains paper

This source does not choose a target from a ternary residue class,
construct a point in an arbitrary inverse-closed domain, or prove both
endpoints lie in a supplied ball. It does not assert the source-unit
guard, local two-sided profile bounds, inverse-majorant iteration,
fixed-affine height limits, or the resulting pressure bound. Those are
the paper deductions in `C_RATIONAL_BALL_PROFILE_BARRIER_EN.md`.
The checked word theorem certifies the central actual-valuation step
once that paper construction supplies its integer affine certificate.

No canonical library source was changed. The new standalone source was
checked using pinned Lean 4.29.1 and cached Mathlib/canonical imports,
including `CollatzShadowing.ExactCylinders`; the complete imported closure
was not rebuilt. There was no independent checker replay or formal
verification of the whole one-ball theorem.
