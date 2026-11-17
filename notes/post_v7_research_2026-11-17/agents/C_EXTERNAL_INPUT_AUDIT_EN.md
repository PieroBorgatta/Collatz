# External-input audit after v7

17 November 2026. Primary-source reading and a limited static signature audit
by the literature agent. The initial pass was static. A later targeted
closure build at the original external pin was stopped incomplete because
its projected cost exceeded the research session. No target-root acceptance
or transitive axiom audit was obtained. No independent checker replay, large certificate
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
been executed. The later check described below stopped incomplete.

## Targeted formal acceptance check: incomplete, resource limited

The isolated checkout is exactly the commit above, with original Lean
`4.30.0-rc2` and Mathlib
`5450b53e5ddc75d46418fabb605edbf36bd0beb6`. The declarative Lake
configuration and all source-origin entries were inspected before running
the official Mathlib cache utility. The 273 current source-file hashes
match the repository's supplied manifest;
four adapted source files are explicitly distinguished in the upstream
manifest. The historical archive extraction and the four adaptation
provenances were not independently reconstructed. No applicable nested
`AGENTS.md` was found.

The 83 direct Mathlib imports required 3391 transitive cache objects, all
fetched successfully. These dependencies are reused from the exact pinned
official cache rather than recompiled. The local theorem closure contains
323 modules, scheduled freshly in dependency order with one compiler at a
time and a 3 GiB per-module memory cap. Commands, source hashes, resulting
object hashes, individual logs, return codes, and timing are recorded in
`../verification/C_external_atom_build/receipt.json`. The driver stops at
the first failure or timeout and performs no proof retries.

The coordinator stopped the run at a clean accepted-module boundary after
57 successful modules, ending at `Erdos1135.Tao.Section6.ModulusProjection`.
No compiler child remained at that boundary. All 57 source, object and log
hashes were independently re-read and matched the receipt (171 files).
`main_theorem_A`, the explicit-law contract and their transitive axioms were
not checked. The status is `INCOMPLETE_RESOURCE_LIMITED`, not a source-proof
failure and not a formal acceptance result. At the observed import/module
rate, the remaining 266 modules could not finish within this session.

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

Startup execution note: an accidental duplicate closure driver was detected
and stopped with its child. The retained run had one driver and compiler;
the accepted artifact hashes were matched against its receipt at shutdown.

## Storage experiment and reproducible continuation

With explicit coordinator authorization, eight byte-identical compiled
dependency-cache trees (2,699,663,566 bytes) were staged in a task-named
internal `/private/tmp` directory. Every file was checked by source and
destination SHA256; the old external trees remain recoverable backups.
Between modules, the dependency-cache paths were redirected to those
internal copies. The same original driver and checker continued; no source,
pin, canonical toolchain or compiler binary changed. The receipt
`C_external_cache_relocation.json` records paths, hashes and new module times.

A separate byte-identical toolchain copy (2,635,061,737 bytes, 13,881 files
and links) was also staged and fully verified. With the closure driver
paused, one harmless import-only command took 91.462 seconds using the
original toolchain and 47.283 seconds using the copy; both outputs and
compiler binary digests matched. Other local work and cache warmth limit
causal interpretation. The closure itself resumed with its original
checker path, without activating this toolchain copy or engineering a new
run segment. Even the faster measured rate was insufficient. This experiment
did not compile or check a theorem root.

The driver now supports a future `--resume` operation which validates the
exact checkout/checker/Mathlib pins and every successful prefix source,
object and log hash before skipping those modules. No such resumed proof
run was launched. From the Collatz repository root the command is:

```sh
python3 notes/post_v7_research_2026-11-17/verification/C_build_external_atom_closure.py \
  work/post_v7_research_2026-11-17/C_external_atoms \
  notes/post_v7_research_2026-11-17/verification/C_external_atom_build \
  --resume --total-seconds 7200 --module-seconds 600
```

The dependency-cache symlinks must still resolve, or the original verified
external backups must be restored between compiler runs. Resume requires
the same original checker version and sufficient resources; it is not an
approval to substitute unchecked cached local objects. Only after all local
modules succeed should `C_ExternalAtomAudit.lean` be run. Its six-root actual
law/axiom audit, and any independent current-kernel replay, remain separate
unperformed steps.

## Independent narrow mixing-interface review

The adversarial agent separately read the actual PMF identification and
mixing assembly interfaces, without launching a compiler. Its findings
are in `B_EXTERNAL_MIXING_INTERFACE_AUDIT_EN.md`. In particular, the
positive geometric laws agree by definitional letter/affine identities
and exchange of independent PMF draws, not commutation of affine maps.
The final mixing statement chooses one constant before both scales
`1<=m<=n`. Visible wrappers retain an extra high-regime inverse power,
telescope adjacent scales, and pay finitely many small scales by the
universal L1 bound. The normalization is the all-residue mean times
`2/3`, as in the paper. No atom floor remains as a visible theorem
argument of that wrapper. This is an independent narrow AI source review,
not a full Fourier-proof audit, human refereeing, or a replacement for
the uncompleted target-root build/axiom check.


## Weaker premises and an alternate source route

The subsequent audit `C_D_CESARO_DEPENDENCIES_EN.md` identifies a sufficient
common lower Cesàro average in place of an every-level atom floor, and a
uniform inverse-linear lower natural count that implies v7 directly.
It also traces the already published alternate weighted-path/coalescence
route in Weaver12 and the pinned Valbuena manuscript. The Mazur and Said
Duran source signatures and wrapper normalizations are coherent in the
precise portions read. Their primitive analytic proofs and full formal
closures were not accepted by a new local check here. This is a dependency
alternative, not a conversion of v7's premise into a local unconditional
result, and it does not change the 57/323 stopped atom-check status.
