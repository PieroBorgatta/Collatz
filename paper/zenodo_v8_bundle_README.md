# Version 8 supplementary source archive

This archive accompanies **A Critical Logarithmic Criterion for Syracuse
Inverse Weights, with a Lean Formalization, and a Renewal Formula for the
Critical Return Operator**, version 8, dated 2 December 2026. The paper
PDF is supplied separately on the same Zenodo record; its checksum is in
`paper/zenodo_v8_manifest.json`.

The concept record is <https://doi.org/10.5281/zenodo.20021537>.
The previous published version is v7,
<https://doi.org/10.5281/zenodo.24284425>. The version-specific DOI, reserved before publication, is
<https://doi.org/10.5281/zenodo.24752680>. The
manifest identifies the release bytes; a branch name does not.

## Contents and mathematical status

- All **119 canonical Lean source files**: the umbrella module and
  `lean/CollatzShadowing/**/*.lean`, with the Lake and toolchain pins.
  The 29 modules in `lean/CollatzShadowing/LogFloor/` are new. They are
  not imported by the umbrella module; build them with
  `lake build CollatzShadowing.LogFloor.Complements`.
- The v8 paper source, its three section files and the publication
  metadata. `paper/v8_sections/log_floor.tex` is generated from the
  audited Markdown proof by `scripts/md_proof_to_tex.py`.
- The audited proof and its audit
  (`notes/post_v7_log_floor_v8_audit_2026-11-24/`), with three
  exact-arithmetic check scripts.
- For the return operator: exact replays and the generator and source of
  the complete `T = 10` Lean certificate
  (`notes/post_v7_verification_2026-12-01/verification/`).
- Receipts of the local replay of the external atom-floor Lean artifact.
- The corrections file, the inventory of external inputs, and the
  literature-search record with its limits.
- The log of a build of this project's library from an empty build
  directory, the axiom audit source and its output, the LaTeX build log,
  and the release receipt.

**Lean-checked:** the two criteria `critical_log_floor_iff` and
`critical_log_floor_decay_iff`, the certificate `critical_gap`, the
complements in `Complements.lean`, and the finite matrix bounds.
**Paper proof only:** the renewal theorem for the return operator.
**External:** the atom floor (replayed, not a result of this project) and
the results credited to Mahler and Weaver.

The four data tables read by the return-operator replays are included
at their repository paths, so these commands run from the extracted
archive root:

```sh
V=notes/post_v7_verification_2026-12-01/verification
python3 -B $V/renewal_series.py 400
python3 -B $V/renewal_structure_check.py --T 16,18,20 --rule pure
python3 -B $V/exact_phase_matrices.py --out /tmp/t10_edges_complete.csv
python3 -B $V/check_markov_A2.py
```

The two arithmetic checks of the certificate at the tilt 103/200 also run
from the archive root:

```sh
A=notes/post_v7_log_floor_v8_audit_2026-11-24/verification
python3 -B $A/check_direct_tilt.py
python3 -B $A/check_log_floor_independent.py
python3 -B notes/v8_release_2026-12-02/verification/check_perturbed_tilt.py
```

The last command reruns the certificate at the slightly larger tilt
515001/1000000 (Remark 2.1 of the paper).

The standalone certificate for the complete `T = 10` matrix is not part
of the library build. After building the library, check it from `lean/`:

```sh
lake env lean --threads=1 ../notes/post_v7_verification_2026-12-01/verification/lean/T10CriticalSymbolicComplete.lean
```
 The
archive contains no dependency cache, no downloaded external paper, no
Italian historical note and no earlier paper PDF.

## Verify the distributed files

Python 3.10 or later, from the extracted archive root:

```sh
python3 scripts/build_zenodo_v8_bundle.py --verify-only
```

This checks every manifest path, role, byte count and SHA-256. It
verifies integrity, not mathematics.

## Rebuild the Lean development

With `elan` installed, from `lean/`:

```sh
lake exe cache get
lake build CollatzShadowing CollatzShadowing.LogFloor.Complements
```

The numerical grid module takes several minutes. Then check axioms with
`lake env lean ../notes/v8_release_2026-12-02/verification/LogFloorAxiomAudit.lean`.

## Limits

Mathlib is taken from its compiled cache. No independent kernel was run.
Lean and Mathlib are pinned to v4.29.1, which predates later documented
kernel soundness fixes. Agreement between the Lean statements and the
paper statement was checked by reading. The release proves neither the
Collatz conjecture nor any bound for an individual orbit, and claims no
priority.
