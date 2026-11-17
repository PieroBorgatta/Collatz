# Checked actual-cylinder source-band estimate

17 November 2026. The standalone source
`verification/B_ExactCylinderBand.lean` passed Lean 4.29.1 with one compiler
thread and a 3 GiB memory cap. Its log and receipt are adjacent to the source.
Six selected transitive axiom reports contain only `propext`,
`Classical.choice`, and `Quot.sound`. No canonical source was changed.

## What is proved

For a finite natural-number set `s` contained in `[lo,lo+len)`, if every
two members are congruent modulo `q`, the checked theorem gives

`card(s)<=len/q+1`,

with natural division. The injection is `n -> (n-lo)/q`: equal quotient
and equal shifted remainder force equal sources. In particular the
arithmetic-progression remainder term is retained when the modulus exceeds
the interval length. This cardinality statement even permits `q=0`, where
the congruence condition forces equality of all members.

For positive `lo,q`, the resulting checked real reciprocal bound is

`sum_(n in s) 1/n <= len/(q*lo)+1/lo`.

The actual-word bridge is not an assumed residue interface. It imports
the project's existing `CollatzShadowing.ExactCylinders` theorem for a
nonempty word of positive exponents. Two actual matches have congruent
affine numerators modulo `2^(A+1)`; addition cancellation and the
coprimality of `3^length` with that modulus show that the sources themselves
are congruent. Every lower precision `r<=A+1` is inherited.

Consequently any finite set of actual matching sources in
`[2^M,2^(M+1))` obeys the checked estimate

`sum 1/n <= 2^(-r)+2^(-M)`, for `r<=A+1`.

No initial source-unit hypothesis is required for this upper estimate;
it therefore also applies to the unit-source subfamilies in the mass
paper. Actual matching, nonempty word and positive exponent letters are
explicit hypotheses, and the final odd cylinder bit is retained.

## The genuine depth-to-precision bridge

The same source proves exact affine positivity for a matched word implies

`M<=A+N`

whenever `2^M<=v` and its actual evaluated endpoint is below `2^(N+1)`.
It does not assume an expansive complete word. Positive exponent letters
give `length<=A`. Thus `N<d*length` implies

`M<(d+1)*A`, hence `floor(M/(d+1))+2<=A+1`.

The final wrapper uses actual natural logarithmic bands:

`Nat.log 2 (evalWord(w,v)) < d*length(w)`

and `v>0` imply exactly the source precision required by the coded
source-band argument. This is derived from actual word matching and the
affine identity, not postulated as a desired scalar inequality.
The theorem `actual_word_band_envelope` therefore gives the full paper
one-word envelope

`E_M=2^(-floor(M/p)-2)+2^(-M)`

under its strict deep-word inequality `M<p*A`.

The six printed roots are `card_le_div_add_one`, `matches_modEq_exact`,
`actual_word_band_reciprocal`, `actual_word_band_envelope`,
`source_precision_of_deep_match`, and `actual_deep_word_precision`, all in
namespace `PostV7.ExactCylinderBand`.

## Trust and composition boundary

The new source was checked against the project's pinned Lean 4.29.1 and
cached Mathlib plus canonical project objects. The imported exact-cylinder
source and object hashes are recorded. The complete canonical dependency
closure was not rebuilt in this check, and no independent checker replay
is claimed. The initial check exposed one natural-cast field-inference
error; the final source fixes it with an explicitly typed real inequality.
The final log contains only two harmless unused trailing-tactic sites.

This module does not itself assert the complete binary-code sum, an
encoder's prefix-freedom, moving-target incidence uniqueness, the
occupation estimate, the `Gamma<=b*exp(27)/v` conversion, or any lower mass
allocation. The separate code/Kraft module and combined finite actual
coded-source theorem have their own acceptance boundaries. The complete
moving-target mass application remains a separately stated paper theorem.
