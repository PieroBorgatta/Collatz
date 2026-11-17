# Literature comparisons for the post-v7 candidates

17 November 2026. This is a focused primary-source search and mathematical
comparison, not an exhaustive priority search. Source receipts are in
`../sources/C_sources.json`. Published v7's attribution audit remains the
starting point; no frozen release is edited.

## Paired exits and an anchored contraction formula

Marcus Elia and Amanda Tucker, *Consecutive integers and the Collatz
conjecture*, Integers 15 (2015), A54, published 30 December 2015,
<https://math.colgate.edu/~integers/p54/p54.pdf>, Definitions 1–2 and
Sections 3–5, explicitly define paired stems and difference-preserving
blocks and explain their concatenation. Their Theorem 4.1 disproves a
specific proposed classification by an infinite family. It does not show
that every finite companion automaton, or every possible enlarged grammar,
must fail. These definitions were read in the official journal PDF.

Mark D. LaDue, *Clusters of integers with equal total stopping times in the
3x+1 problem*, arXiv:1709.02979v3, 15 November 2017,
<https://arxiv.org/html/1709.02979v3>, Lemma 3.1 and Theorem 4.1, give
explicit valuation-run formulas and a necessary-and-sufficient criterion
for a specified consecutive even/odd cluster family. The input pair and
prescribed clock differ from the project's odd pair `(x,x−2)`. I found no
matching complete `{12,212}` exit classification in the portions read.

For the construction agent's anchored lemma, an exact finite word
`W:c→1` is preserved by inputs `c+2^t u` when the exposed binary
precision suffices. Its endpoint perturbation is the homogeneous word
slope times `2^t u`, after which v7's forced-two run applies. Thus the
proof mechanism is already supplied by classical exact cylinders and the
existing local shadowing formula. The specific logarithmic debit bound
may be a useful new project deduction. It should not be sold as a new
general shadowing principle. Its substantive limitation is that the
cancellation anchor must have a known tail to 1; a general uncontrolled
anchor does not supply the required contraction.

## The critical f=6 exit and modular universality

The local `11` exit classification has a critical branch
`f=6`, `u=(3x−5)/64`, and `z=oddpart(9u+1)`. Integrality and the unit
guard require `u≡1 or 7 (mod 9)`.

The generic modular mechanism behind endpoint universality has a direct
precedent. El Jaouhari's October 2026 atom manuscript, subsection *From
one positive cylinder to all units*, lemma *A bounded inverse step*,
connects every unit target to any prescribed ancestor residue modulo
`3^q` using an exponent at most `2·3^q`. The proof is that 2 generates
the units modulo `3^(q+1)`. The prescribed ancestor residue need not be a
unit in that lemma. Consequently, the f=6 universality proof is a specific
affine realization of known modular access. It is valuable as an exact
negative control on a proposed finite exit classification, rather than a
new generic routing theorem.

In particular, choosing `t` so that `2^t z≡10 or 64 (mod 81)` gives
`u=(2^t z−1)/9` in the required unit classes and then
`x=(64u+5)/3`. This selects the source after the target. It does not
control the critical branch of one already specified integer orbit.

## Shallow inverse catalogues versus the existing critical-clock papers

Weaver's *Critical barriers and memory costs in Collatz inverse dynamics*,
paper 150, v2, 15 November 2026,
<https://rstation.ai/problems/collatz/papers/150/v2>, Theorem 3 controls
Haar measure of sources with unusually low minimum inverse cost. Its
Corollary 4 imposes rare-source visits and a singular component on any
hypothetical divergent integer orbit. These conclusions use a different
measure and cost from the coordinator's moving-target, prefix-free raw
gain bound. I read the original-source cover and Sections 6–7. I found
no matching deterministic shallow-catalogue summability statement there.
Its Haar conclusions cannot simply be applied to a supplied exceptional
forward orbit.

The root candidate combines three established ingredients: an exact
positive-operator majorant on true unit inverse edges, a finite-depth
prefix-free tree inequality, and orbit-set sparsity. None of those
methods is claimed as a new general technique. The potentially new local
interface is a quantitative depth obstruction for supplying nonsummable
relative off-path mass along an actual injective spine. No equivalent
statement was found in the sources consulted so far. Any claim should
retain the precise depth restriction; failure of a shallow architecture
does not exclude deeper or root-dependent constructions.

The entropy balance underlying a one-shot parity-count split is also
classical. The root of `H2(theta)=theta log2(3)` is approximately
`0.6090897679`; its saving `1−H2(theta)` is approximately `0.03461556`.
The existing v7 rational envelope uses the weaker explicit saving
`log2(3456/3125)/5`. Retaining that self-contained certified input is
legitimate, but it should not be described as the best orbit-sparsity
exponent available in the literature. In particular, Valbuena's
`ct-packing` lemma in the source pinned at commit `a7275d5a` proves every
exponent `b>H2(log_3(2))`, where `H2(log_3(2))` is approximately
`0.9499555`. This is stronger than the one-shot exponent approximately
`0.9653844`. The relevant primary source is
<https://raw.githubusercontent.com/x1xhlol/collatz-two-coordinate-obstruction/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex>.
I read the lemma and proof: the low-parity images are recursively
controlled through `A(3X^c)`, where `c<1`, rather than bounded once by
their ambient interval. Its finite-path uniformity therefore supplies
the same kind of spine input needed by the catalogue argument. Any
improved catalogue-depth corollary obtained from this input must be
attributed as an application of prior orbit packing, not new packing.

## A sharper reciprocal/product claim that needs a separate audit

Behzad Nikzad, Karl Frinkle, and Fatemeh Bagherzadeh, *On bounds for
reciprocal sums and residues in Collatz orbits, and their consequences*,
hexagon:2611.00033v1, front matter dated 22 September 2026 and revised
26 October 2026, <https://hexagonmath.org/pdf/2611.00033>, claims in
Theorem 2.22 and Corollary 2.24 that every finite nonrepeating shortcut
path with input states greater than 1 has odd reciprocal sum `<1` and
correction product `<4/3`. These constants are much sharper than v7's.
The manuscript explicitly imports finite height-delay and residue records
and a lengthy gap-count proof. I read its statement, canonical endpoint
count, and dependency boundary; I did not verify the records or the full
127-page argument. This is a relevant quantitative predecessor claim,
not an admissible new premise merely because the manuscript states it.
V7's particular elementary rational proof and local Lean implementation
remain distinct verification contributions.

## An averaged matrix cannot replace pointwise inverse control

Chunping Zeng, *Three axes of Collatz dynamics: 2-adic measures, the
dimension spectrum of inverse trees, and critical exponents of density
propagation*, hexagon:2610.00681v1, October 2026,
<https://hexagonmath.org/pdf/2610.00681v1>, Sections 7.2–7.3 derive a
rank-one two-type transfer expression by averaging ancestor classes.
The distribution is uniform when the target ranges over a complete
appropriate residue class. It is not uniform conditional on a fixed
target's finer ternary digits. Therefore this expression is not a
pointwise bound for the operator used in this session.

Here is a direct arithmetic distinction, independent of that paper's
numerical measurements. At target `n=11`, legal unit parents have
exponents `e≡1 or 3 (mod 6)`; `e≡5 (mod 6)` produces multiples of 3.
Their total homogeneous weight is exactly

`sum_{k>=0} [3/2^(6k+1)+3/2^(6k+3)] = 40/21`.

Thus the pointwise unit-parent mass is not the averaged value `4/3`
obtained by taking two thirds of the unrestricted mod-3=2 mass 2.
This rejects that particular substitution; it does not purport to
refute every averaged assertion in Zeng's manuscript.

## General lower limit on bounded residue-weight certificates

One can also state a simple bound on the coordinator's optimization
without numerical searches. Suppose `0<m<=h(n)<=M` on positive odd
units and the true inverse operator satisfies `Kh<=q h` everywhere.
For each length `L`, choose `n=2*3^(L+1)*a−1`, with integer `a>=1`.
The `L` consecutive inverse exponent-one edges are positive odd units,
since

`I_1^r(n)=2^(r+1)*3^(L+1−r)*a−1` for `0<=r<=L`.

Their one contribution gives
`(3/2)^L m <= K^L h(n) <= q^L M`. Letting `L` grow forces `q>=3/2`.
This is the familiar lower-pressure obstruction from one legal branch,
not a new spectral principle. It explains why increasingly fine bounded
residue weights can improve a constant toward 3/2 but cannot cross it.

There is a strict finite-resolution version. Suppose `h` depends only on
the unit residue modulo `3^d`, where `d>=1`. Choose a positive odd target
`n≡−1 (mod 3^(d+1))`. For every `k>=0`, the exponent
`e=1+2*k*3^d` gives a positive odd unit parent in the same residue
`−1 (mod 3^d)`: 2 has order `2*3^d` modulo `3^(d+1)`, so
`2^e n≡−2 (mod 3^(d+1))`. Thus `h(I_e(n))=h(n)`. Positivity of all
other contributions yields the necessary bound

`q >= (3/2)/(1−2^(−2*3^d)) > 3/2`.

The infinite progression is an ordinary convergent geometric series.
This is an exact obstruction for finite ternary residue potentials,
not a bound on all unbounded state-dependent potentials. It provides
a principled stopping boundary for numerical refinement, while making
no claim of priority for the elementary pressure argument.

These comparisons distinguish generic mathematical precedents, specific
local applications, quantitative candidates, and unchecked external
claims. Agreement among the collaborating agents supplies neither
global priority nor independent human review.
