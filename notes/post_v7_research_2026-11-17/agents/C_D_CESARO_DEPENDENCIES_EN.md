# The weaker density interface and its alternate external dependencies

17 November 2026. Primary-source and static-signature audit. This is a
bounded-scope coherence check, not acceptance of every external analytic
theorem or a fresh formal replay. No compiler or supplied archive script
was run for this audit.

## What v7 actually needs

For a nonperiodic positive odd unit `v`, let `B(v)` contain the odd positive
sources reaching `v`, allowing time zero. V7 needs one `alpha>0` such that
`liminf_X 2/log(X) * sum_(u<=X,u in B(v)) 1/u >= alpha/(4v)` for every
eligible target. Target-dependent cutoffs are harmless; a common positive
coefficient across the target family is essential. The finite antichain
argument takes a finite sum of lower limits, not an infinite interchange.

### A Cesàro level premise suffices

Write `a_n(v)=3^n Pr(Y_n=v mod3^n)` for the actual positive geometric
Syracuse law. The proof in `C_ATOM_TO_LOG_DENSITY_EN.md` gives at depth `n`
the lower reciprocal contribution

`a_n(v)/v - (6^n/v)*(X/v)^(-beta)`, `beta=log2(4/3)`.

Depth sets are disjoint at a nonperiodic target. Sum through
`K=floor(log(X)/8)`. The error is `o(1)` for each fixed target because
`log(6)/8<beta`. Therefore the weaker premise

`liminf_N (1/N) sum_(n=1..N) a_n(v) >= alpha`

implies exactly the v7 lower bound. No every-level floor is needed, no
pointwise level limit is assumed, and the limiting argument does not
require bounded `a_n`. Per-target positive lower averages give per-target
density coefficients; they do not give a uniform v7 budget as catalogues
vary.

This weakening is visible directly in Weaver12 Section2: its quantity
`F_K` is the accumulated level mass, and the tail argument consumes only
a linear lower bound on `F_K`. Section8 also attributes a canonical
Cesàro limit to Valbuena. No new analytic estimate is established here.

### A uniform natural count is sufficient even without Cesàro identification

Suppose, for every odd unit `v`, the ordinary predecessor set `A(v)` has
`#(A(v) intersect[1,X]) >= c*X/v` eventually, with one `c>0` and a cutoff
allowed to depend on `v`. Since `v` is odd, the odd part of `A(v)` is
exactly `B(v)`, and `u in A(v)` iff `2u in A(v)`. With harmonic sums `H`,

`H_B(X)=H_A(X)-(1/2)H_A(X/2) >= (1/2)H_A(X)`.

Partial summation gives `H_A(X)>=(c/v)log(X)-O_v(1)`, hence the relative
odd lower logarithmic density is at least `c/v`. Taking `alpha=4c`, or any
smaller positive constant, gives v7. Neither existence of a natural-density
limit nor a canonical trace is required for this implication.

Counts without a hitting-depth bound do not by themselves yield the
finite-depth Cesàro premise: their sources could first arrive much later
than a prescribed multiple of logarithmic source height. A one-sided
depth-distribution theorem could fill that separate bridge. V7 can bypass
it entirely by the preceding direct harmonic argument.

## The precise alternate external route already claimed

The same pinned [Lucas Valbuena manuscript](https://raw.githubusercontent.com/x1xhlol/collatz-two-coordinate-obstruction/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex) used for recursive packing,
commit `a7275d5a73814d3d9a400c6fe6577de9542b03a3`, states the uniform
inverse-linear basin theorem `ct-inverse-linear-basin-floor` and derives
`ct-uniform-canonical-floor`. I read their complete proof blocks and the
canonical-identification proof. Their upstream obligations are stronger
than elementary orbit packing. The named formal roots and replay scope in
that manuscript remain author-reported here.

The core lower-count route uses these two external inputs:

1. **Mazur's weighted exact-path input.** [*Positive Lower Density of Collatz
   Predecessors*](https://www.proofatlas.ai/papers/positive-lower-density-collatz-predecessors/paper-v1.pdf), manuscript v1.0, 6 September2026, Proposition3.1 and
   AppendixA: one fixed seed residue and threshold precede the choice of
   eligible seed `r` and accuracy level `m`. For every sufficiently large
   source scale, selected exact words have sources in `[X,32X)`, weights
   at most their true homogeneous gain, fine modulus `3^k<=X`, and a
   weighted fan lower bound. Reference densities have full-group mean
   `2/3` and full-group L1 error `C/m^2`, uniformly over `k>=m`.

2. **Said Duran's balanced finite-residue coalescence.** The [27September2026
   v1 paper](https://doi.org/10.5281/zenodo.23003524), CorollaryC, states that the fraction of residues modulo `2^H`
   whose shortcut paths meet at time `H` with equal odd counts tends to1.
   Its proof uses `MartasGao.martas` and exact residue transport. This is
   stronger information than merely natural density one of the union of
   finite-time meeting events.

The resulting elementary wrappers are coherent under these inputs:

- Balanced meeting makes each fixed basin's adjacent membership variation
  `o(X)`. A finite-time exclusion below `2^H*v` pays possible early visits.
- Summation by parts removes every fixed centered periodic weight with
  error `o(X)`. The modulus is fixed while the source scale tends to
  infinity; no fine-modulus basin equidistribution is asserted.
- A bounded two-sibling inverse construction supplies a nonreturning seed
  in the one required ternary class, `r<=constant*v`. It is selected before
  `m`. Nonreturn makes the selected physical sources distinct.
- The fine-modulus census includes its `+1` term. Replacing the reference
  density by the fixed coarse density costs at most `44rC/m^2`. One first
  sends `X` to infinity at fixed `r,m`, then sends `m` to infinity while
  retaining that same seed. This yields a target-independent inverse-linear
  coefficient, although the onset may depend on the target.

[Weaver12 Sections3–5](https://rstation.ai/problems/collatz/papers/12/v1) already present the version requiring only lower
natural counts: its finite annular theorem and bounded seed transfer use
InputsA andB, before its separate use of InputC for a density limit and
sharper asymptotic coefficient. Thus natural-density transport, full
canonical identification and the uniform atom floor can all be omitted
from this alternate *conditional implication*. Mazur's public qualitative
theorem by itself gives only a positive target-dependent constant; it
cannot replace the additional weighted-path input and coalescence step.

## Static signatures and normalization actually inspected

The Mazur supplement archive v1.1 has SHA256
`55ceb4df0cca17ae728dc65b30bf5077000e1b47f2dc322454eea9f637ac75b3`.
Its pinned slim baseline v2.1 has SHA256
`23f5cac4d66e696401144658752cf180a13ce70373a122f00693e1e1fe969c1f`.
Both were downloaded and hash-checked; only static source was read.
The public interface has a target-dependent density constant. The inspected
frozen-mark and terminal-census support shows the seed is selected before
all later scales, and actual source weights—not an averaged substitute—
feed the integer census. The manuscript's Proposition3.1 is an expository
combination, not one public formal declaration with exactly that signature.

The baseline definition is
`ndSyracuseUnitReferenceDensity(q,x)=(2/3)*3^q*syracPMF(q,x).toReal`.
Its full-group mean is `2/3`, while the actual `a_q` above has full-group
mean1. The full-group L1 difference is `(2/3)` times Tao's counting-mass
oscillation. The fan mean is `8/9`, and adding the odd-source indicator
gives ordinary mean `4/9`. These factors agree in the read wrappers.

Said Duran's source archive1.0.0 has SHA256
`a3c20737f2da4fc57a1dfcc9adbe7645d652a1668050b1f5fc6c37a905ebf9da`.
I inspected the actual `canon`, `transporte`, `canon_modulo` and `martas`
signatures: fusion means equality of both values and odd counts; the
probability is the uniform finite-bit average from state `(0,1)`; `martas`
has no convergence-to1 hypothesis. The original archive pins Lean4.32.2;
Valbuena reports a compatible4.30 port changing two import names. Neither
archive nor that port was compiled or independently kernel-replayed here.

## Unchecked links and research decision

The full Tao Fourier/renewal proofs and Mazur's complete selected-path
construction and all-scale source coverage have not been independently
re-proved or formally replayed in this audit. A later, deeper manual read
of Duran's actual absorption argument, including its drift, excursion
clock, controlled exit, absorbing word, repeated-trial protocol, few-entry
potential and parameter closure, is recorded in
`C_DURAN_ABSORPTION_READ_EN.md`. It found a coherent selected proof chain,
but did not compile Duran's root or inspect a fresh transitive axiom
closure. The pinned Valbuena extension's reported checker
receipts were not independently authenticated/replayed. These are material
boundaries, not a claim that an error exists.

No concrete interface mismatch was found in this bounded chain. It offers
a more precise external research target and a dependency alternative to
every-level atoms. It does not turn the pending lower logarithmic premise
into an unconditional local theorem. The stopped57/323 atom-floor closure
remains a different incomplete formal check.
