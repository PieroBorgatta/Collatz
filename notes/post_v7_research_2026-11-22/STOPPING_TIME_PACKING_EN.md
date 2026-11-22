# From sparse long coefficient stopping times to trajectory packing

External-input deduction, 22 November 2026. The elementary depth-12
and parity-prefix results do not use this deduction. It records how a
stronger stopping-time census would improve moving-target occupation.

Let `T` be shortcut Collatz and write `r_t(v)` for the odd departure
count through time `t`. Define

`tau(v)=min{t>=1: 3^r_t(v)<2^t}`,

with infinity when the set is empty. This is the classical coefficient
stopping time. In a positive shortcut trajectory the homogeneous gain of
such a block is smaller than one even when the affine image fails to
decrease at the end of that particular block.

## Census-to-packing implication

Fix `0<alpha<1`. Assume an external estimate of the following precise
form: for some `gamma<1`, `C>0`, and all sufficiently large integers
`K`,

`#{v<=2^(alpha K): tau(v)>K} <= C 2^(alpha gamma K)`.

Assume also a real lower bound

`t log 2-r log 3 >= c K^(-kappa)`

whenever `1<=t<=K`, `0<=r<=t`, and the left side is positive, for
fixed `c,kappa>0`. This follows from the classical lower bound
for nonzero linear forms in logarithms of fixed algebraic numbers
2 and 3, with the case `r=0` immediate. No numerical constant is
needed.

For every `beta>max(0,gamma)` with `beta<1`, there is one finite
constant `C_beta` such that every finite injective positive
shortcut trajectory has at most `C_beta X^beta` states at most
`X`. The same constant works across all finite lengths and starts.

**Proof.** Let `A(X)` be the trajectory's state count at height
at most `X`. Set

`K=ceil(log2(exp(27) X)/alpha)`.

From an index with height at most `X`, perform consecutive
coefficient descents of at most `K` steps each, while possible
in the displayed segment. At each block start test, in order,
whether the height is already at most `sqrt(X)`, whether fewer
than `K` steps remain, and whether `tau(v)>K`. Stop at the first
such boundary. Otherwise read its actual coefficient descent.

All block endpoints before stopping have height at most
`exp(27) X`: the factor `exp(27)` pays the correction product
of the entire followed shortcut segment. In fact after `m`
completed coefficient descents, its height is at most

`X exp(27-m c K^(-kappa))`.

Each block contributes log homogeneous gain at most
`-c K^(-kappa)`. For the common additive charge, at each odd
departure from `u` the multiplicative correction is
`1+1/(3u)`, and even departures have no correction. The
project's finite injective shortcut reciprocal sum is below
81 for any such segment. Summing logarithms pays at most 27
across all blocks combined. A single completed block need
not lower the actual state.

Thus the procedure always stops within
`H=K (ceil((27+(1/2)ln X) K^kappa/c)+1)` shortcut steps.
Its terminal index belongs to a set consisting of at most
`A(sqrt(X))` low states, at most `K` tail states, and
`O(X^gamma)` exceptional states by the census. The census
applies because all tested boundaries are at most
`exp(27) X<=2^(alpha K)` and the ceiling costs a fixed factor.
Every destination index can be reached by at most `H+1`
starting indices lying within that backward index interval.
Consequently

`A(X) <= (H+1)[A(sqrt(X))+K+O(X^gamma)]`.

Here `H=O((log X)^(kappa+2))`. For all large integral `X`,
the factor multiplying `C_beta X^(beta/2)` in the recursive
term is negligible relative to `C_beta X^beta`, and the two
remaining terms are `o(X^beta)` since `beta>gamma` and
`beta>0`. Strong induction, increasing `C_beta` to cover
the finite starting range, proves the claim. Taking integer
parts of the recursive threshold preserves the bound. QED.

## Application and imported premises

In *A strict improvement of the Terras-type bound for integers
with long Collatz stopping times*, Hiroyuki Nashida gives the
required census with `gamma=H_2(log_3 2)-epsilon/alpha` for
fixed `1/2<alpha<=0.659`. The online repository reports
`epsilon=2.46e-11` at `alpha=0.6` with the explicitly
transcribed Bugeaud Theorem 1 hypothesis. The qualitative
previous revision is separately available under the Theorem 2
interface. Which Bugeaud transcription is used matters.
The present deduction relies on the cited census as an input
and on a classical real two-log bound. It does not certify
Nashida's analytic argument or the printed-source transcription.

This would improve the Valbuena recursive packing exponent
strictly below `H_2(log_3 2)` under those inputs, with an
explicit demonstrated gain at most on the scale of
`epsilon/alpha` from that witness. Such a small gain does not
by itself reach the next integer shallow cutoff `d=11`.
The transfer uses an entire finite orbit's additive budget
to process repeated coefficients. It does not identify
a new pointwise stopping bound, nor a lower-mass family.

Primary sources

- [Nashida, Zenodo record 22986641](https://doi.org/10.5281/zenodo.22986641)
  and [r7 source and exact conditional declarations](https://github.com/harappa/collatz-terras-bound-improvement).
- [Baker and Wüstholz, Logarithmic forms and group varieties (1993)](https://geodesic.mathdoc.fr/item/JRAM_1993__442_153550/).
- [Valbuena, pinned trajectory packing proof](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex).
