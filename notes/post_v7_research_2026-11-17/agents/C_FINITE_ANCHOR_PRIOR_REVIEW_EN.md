# Finite ternary-anchor majorants: proof and prior comparison

17 November 2026. Full manual read of
`../FINITE_TERNARY_ANCHOR_BARRIER_EN.md`, plus targeted primary literature.
No additional compiler or finite experiment was run for this review.

## The actual candidate checked

For fixed finite ternarily integral rational anchors `A`, the paper allows
an arbitrary positive finite function `G` of the entire tuple
`(nu3(n-a))_(a in A)`, including infinite components, multiplied by a
positive height factor `W` having the stated fixed rational-affine scaling
limits of index `alpha`. No boundedness, linearity, monotonicity or
computability of `G` is required. The operator is the actual unit inverse
**sum** with gains `3/2^e`, interpreted through every finite parent subsum.
This is a specific separable inverse-majorant class, not a class of all
forward ranking functions or all arithmetic potentials.

The complete paper argument passes this independent read:

- The near-`-1` annulus leaves every other anchor coordinate constant.
  An exponent `e` with `-1/2^(e-1)` outside the finite anchor set gives
  a fixed target profile. Choosing the **target** in the supplied basin
  first, then taking its actual parent, preserves basin membership and
  forces the uniform upper bound on the near-anchor profile sequence.
  No binary CRT density of the basin is needed.
- The inverse-exponent-one chain stays in unit states and has the exact
  relation `z+1=(2/3)^L(n+1)`. The root limit is taken with `L` fixed,
  followed by the chain-length limit. This gives
  `q>=(3/2)^(1-alpha)` for `alpha<1`.
- A rational affine fixed point `a0=1/(2^e0-3)` outside the anchors has
  a whole small ball on which the profile is constant. Targets fixed
  modulo `3^(K+1)` and exponents `e0+Pr` have true parents in that same
  ball modulo `3^K`. The one-digit loss on dividing by three is paid.
  Every parent stays in the chosen basin. Finite `J` is fixed before the
  target height tends to infinity. For `alpha>=1` the resulting first
  `J` terms are each at least one, so no finite uniform `q` exists.
- For `t=1-alpha>0`, the fixed-point row also gives
  `q>=B_A(t)=(3/2^e0)^t/(1-2^(-Pt))`. Its decreasing graph crosses the
  increasing `(3/2)^t` once above one. After enlarging `P` to be at least
  `e0-1`, the crossing equation
  `z^P-z^(P+1-e0)-1=0` is correct. This supplies a gap depending only on
  `A`, without claiming a gap uniform over all finite anchor sets or an
  optimum over all possible witnesses.

The basin extension uses only the existing unbounded representatives of
each finite ternary unit class. All constructions in this proof choose
targets from such classes; this is stronger semantic control than merely
asserting that an arbitrary source CRT lift stays in the basin. The full
finite-anchor theorem and the height limits remain paper proofs, with no
new Lean acceptance claim.

## Closest finite-centre source actually read

Hiroyuki Nashida, *Expanding cycles are not enough: a dichotomy for
termination certificates of generalized Collatz maps*, revision r3.
[Version DOI 10.5281/zenodo.23081448](https://doi.org/10.5281/zenodo.23081448),
concept DOI 23081447. Zenodo metadata gives publication date 1 October
2026; the author's
[repository](https://github.com/harappa/collatz-termination-certificate-dichotomy)
labels the revision 2 October 2026. The 748746-byte paper has SHA256
`7be137f5a8c4518e4fd9d30ce3d137ca677c91a0f83abbc9b17c8889906a9b71`.
I read Definitions 3.1/3.3, the full proof of Theorem 5.2, the full proof of
Theorem 5.5, and the Collatz specialization in Section 9. No Nashida build
or unrelated classification theorem was checked here.

Definitions 3.1/3.3 use finite **linear** sums of a logarithm and valuations
at finitely many rational centres, allowing arbitrary primes, bounded
corrections and finitely many stages. Theorem 5.2 constructs long
expanding periodic shadows avoiding all the centres; its CRT argument
keeps other-prime valuations logarithmic in the shadow length.
Corollary 9.1 applies the resulting forward ranking obstruction to the
ordinary, shortcut and odd accelerated Collatz maps.

Theorem 5.5's first proof step, called “borrowing,” is a particularly close
mechanism: an unbounded valuation term can force a finite centre set to
contain its forward images, and affine-map closure then forces common
fixed points. Thus finite-centre escape and closure arguments are real
antecedents and should not be presented as invented here.

The complete theorem is nevertheless different. Nashida restricts the
valuation dependence to a finite linear sum; `log G` in the present class
can grow arbitrarily on valuation tuples, so its proof's logarithmic
valuation-error bound does not control it. Also, the inverse sum inequality
`KH<=qH` does not directly supply Nashida's required strict forward rank
decrease or lower-bounded rank. The new fixed-point **row sum** and its
arbitrarily many same-profile true parents are not the forward
single-shadow conclusion of that paper. The read source does not contain
the present arbitrary-profile inverse-majorant theorem.

## Positive-operator and stationary comparisons

The previously read Béhani weighted-preimage norm identity and classical
positive-kernel/Collatz--Wielandt pressure arguments remain methodological
antecedents. Their different map convention, coefficient shift and norm
weights must be retained; they do not state this finite-anchor restriction.

[Lyapunov Weaver, *Stationary inverse laws, optimal window limits, and slow
terminating Collatz families*, paper 127 v1](https://rstation.ai/problems/collatz/papers/127),
9 November 2026, Theorem 5 and its complete Section 9 proof were read as a
targeted comparison. They classify stationary laws for a fixed finite cap
with positive locally constant **normalized branch probabilities**. The
finite matrix acts on laws with Haar tails. These probabilities and the
Haar-adjoint Jacobian `1/3` are different from the present raw gain weights
`3/2^e`; a stationary density for that kernel is not a counterexample to
the inverse-majorant theorem. I did not validate the entire entropy and
convolution chain imported into that theorem.

The supported disposition is a potentially new narrow inverse-operator
deduction with a known finite-centre mechanism and known positive-row
pressure methods. No equivalent complete statement was found in the
primary portions read. This is a focused comparison, not an exhaustive
priority determination or a general no-go for finite arithmetic data.
