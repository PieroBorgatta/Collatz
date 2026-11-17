# External-input audit after v7

17 November 2026. Primary-source reading and a limited static signature audit
by the literature agent. The initial pass was static. A later targeted
closure build at the original external pin is in progress; its result is
not yet claimed. No independent checker replay, large certificate
verification, or human refereeing was performed.

## The exact premise used by this project

For nonperiodic positive odd units `v`, v7 assumes a common positive `alpha`
with

`liminf (2/log X) sum_{u<=X, odd u reaches v} 1/u >= alpha/(4v)`.

This is weaker than uniform lower bounds for every finite-depth Syracuse
atom. Natural-density existence, a central-limit theorem, the canonical
inverse trace, and a quantitative first-landing theorem are unnecessary for
v7's finite antichain budget. The premise remains external here.

Weaver, *First-landing bounds and canonical inverse laws for Collatz*,
paper 12, v1, 21 October 2026, Section 2,
<https://rstation.ai/problems/collatz/papers/12/v1>, gives this implication
from its Input D. The inverse reconstruction is positive and exact. At a
nonperiodic target, a source has a unique hitting depth. The proof splits
sources at `exp(8K)` and bounds the tail with the geometric exponent moment
`E[(4/3)^e]=2`; it then uses `K=floor(log X/8)`. Its separate natural-density
Input C is used only after the logarithmic conclusion. I checked these
steps directly. This is an attribution and implication check, not a fresh
verification of Input D.

## What was read in the atom-floor proof

Naoufal El Jaouhari, *Uniform Syracuse atoms and exact density regularity
with quantitative Collatz predecessor counts*, v1, 14 October 2026,
<https://doi.org/10.5281/zenodo.23377671>, is a preprint. I read the written
proof route through fixed-total injectivity, weighted residue counting,
selected blocks, summable uniform increments, positive-cylinder extraction,
and bounded inverse spreading. In particular, the conversion of mean
error to supremum error is an arithmetic fiber estimate, rather than an
unjustified replacement of averaged mixing by pointwise mixing. Constants
depend on the fixed initial block scale, not on the target. The positive
cylinder is fixed before the test depth tends to infinity; no moving-depth
mean-error inference is used. Its final inverse exponent bound depends on
that cylinder depth, uniformly in finer targets.

The source's exact external analytic input is Tao's fine-scale mixing
estimate, Proposition 1.14 of *Almost all orbits of the Collatz map attain
almost bounded values*, Forum of Mathematics, Pi 10 (2022), e12,
<https://doi.org/10.1017/fmp.2022.8>. I compared the original statement with
the source normalization: the estimate is uniform for every `1<=m<=n`
and every fixed polynomial decay order. The source's factor `2/3` follows
from its unit-density normalization. I did not reprove Tao's proposition,
its Fourier/renewal argument, or all supporting analytic lemmas. I checked
the theorem's interface and its use here.

The focused paper reading covers the definitions and the atom-floor
route in Sections 2–4, including the displayed core estimates. It does
not constitute a line-by-line verification of the later Haar-regularity,
integrability, signed-counting, or affine-generalization sections. The
static Lean reading covers selected endpoint, law-identification,
transport and construction files, not all 323 local modules. This
limited scope must accompany any report that no error was identified.

## Paper and formal-artifact boundary

The official Zenodo TeX has SHA-256
`93b001f062794cbec6efe142bb382c983f64a7a1d0db10e72b44003dc9966521`.
It matches the public proof repository README at tag
`paper-draft-2026-10-14h`, commit
`17e43a340f22ccc0cbd7063a0862a93f72373979`:
<https://github.com/neljaouh/uniform-syracuse-atoms-lean/tree/17e43a340f22ccc0cbd7063a0862a93f72373979>.

I inspected `SyracuseLaw.lean`, `MainStatements.lean`,
`AtomFloorBridge.lean`, and the main-contract audit interface. The finite
law is actually built from geometric PMF letters and affine recursion;
the main atom contract quantifies over all depths and all unit residues.
That observation checks a possible semantic mismatch, not the full proof
closure. The imported mixing implementation, all proof bodies, all
transitive imports, and kernel behavior were not independently audited.
The repository's own audit and successful-build descriptions are author
reports. At the time of this initial pass no build or axiom audit had
been executed. The later check described below is in progress.

## Targeted formal acceptance check in progress

The isolated checkout is exactly the commit above, with original Lean
`4.30.0-rc2` and Mathlib
`5450b53e5ddc75d46418fabb605edbf36bd0beb6`. The declarative Lake
configuration and all source-origin entries were inspected before running
the official Mathlib cache utility. The 273 supplied origin hashes match;
four adapted source files are explicitly distinguished in the upstream
manifest. No applicable nested `AGENTS.md` was found.

The 83 direct Mathlib imports required 3391 transitive cache objects, all
fetched successfully. These dependencies are reused from the exact pinned
official cache rather than recompiled. The local theorem closure contains
323 modules, built freshly in dependency order with one compiler at a
time and a 3 GiB per-module memory cap. Commands, source hashes, resulting
object hashes, individual logs, return codes, and timing are recorded in
`../verification/C_external_atom_build/receipt.json`. The driver stops at
the first failure or timeout and performs no retries.

After this closure succeeds, `C_ExternalAtomAudit.lean` is intended to check
the explicit actual-geometric-law atom statement and six transitive axiom
closures. Until that file succeeds, the build does not establish the
requested formal acceptance boundary. Even a successful result would be
acceptance by the pinned checker with cached Mathlib, not independent
kernel replay, a migration to the project's checker, or human analytic
refereeing.

## First passage and sum-limit issues

The atom-floor argument itself is about finite random affine laws. It
does not need a deterministic first-passage theorem. Its sums over
positive word contributions use nonnegativity; selected fixed-total
families are finite. Positive-cylinder extraction fixes the cylinder and
test level before sending the approximation index to infinity. Those
are the specific exchanges checked in the written proof.

In the project, first arrival has a different role: it gives an injective
integer segment, hence the local correction-product bound. Nonperiodicity
gives uniqueness across inverse depths. Prefix freedom is imposed on
finite inverse catalogues before summing their masses. None of these
guards follows just from the atom theorem. Likewise, a first-landing
lower bound in an annulus uses additional selected joint-atom and
barrier inputs in Weaver's later sections; it must not be credited to
Tao's fine-scale mixing alone.

## Conclusion of this audit

No specific local error was identified in the portions just listed. This
means only that these interfaces survived the stated reading. It is not
an endorsement of the full external theorem, a complete analytic reproof,
or a formal replay. For the current research decision, retain v7's
explicit lower logarithmic premise and keep any consequence conditional
on it. The new arithmetic candidates should be proved independently of
that premise whenever possible.
