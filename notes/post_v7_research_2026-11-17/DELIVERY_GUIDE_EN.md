# Reading and replaying the local research package

The quickest entry point is the three-page `Collatz_post_v7_research_note_EN.pdf`
at the archive root. The long synthesis is in
`notes/post_v7_research_2026-11-17/RESEARCH_SYNTHESIS_EN.md`.
`README_EN.md` indexes all proofs and verification boundaries;
`FINAL_PRECISION_REFINEMENT_EN.md` contains the final stronger constants;
`FINAL_AUDIT_EN.md` explains which older counts/constants are historical.

## What the archive contains

The authored notes, new standalone Lean source files, exact finite Python
checks, successful compiler logs, acceptance receipts, source/cache hash
manifest, English TeX note and final rendered PDF are included. The member
manifest records SHA256 for every other file; the packaging script also
checks every member and the ZIP CRC. The output folder's `SHA256SUMS` and
`DELIVERY_RECEIPT.json` bind the PDF, synthesis copy, ZIP, local revision and
actual session timing. They are delivery metadata, not mathematical evidence.

Downloaded third-party full texts, external repository clones, toolchains,
Mathlib and canonical cached objects are excluded. The archive is not a
standalone distribution of Lean or of the base Collatz project. Absolute
local paths in historical receipts identify the actual check environment;
they are not promised to exist on another machine.

## Formal replay on the existing project checkout

The main checkout is on `codex/post-v7-research-2026-11-17`; frozen canonical
sources remain at their original baseline. In that checkout run:

```sh
python3 notes/post_v7_research_2026-11-17/verification/A_replay_post_v7_formal.py
```

By default this only validates source, historical log/receipt, toolchain,
Mathlib and cached canonical/Mathlib fingerprints. It launches no compiler.
`agents/A_FORMAL_REPLAY_EN.md` describes the explicit sequential `--run`
option and the fresh task-owned work overlay. Replaying elsewhere requires
the same base checkout and pinned cached imports, or a separately audited
rebuild. Do not interpret a missing original cache on another machine as a
mathematical counterexample, or replace it silently while claiming the same
historical check. The completed checks reuse pinned Lean4.29.1/Mathlib;
no cold rebuild or independent current-kernel replay is claimed.

The final accepted set has eleven standalone files and45 selected audited
roots. The later runner smoke experiment compiled only the four-module
deep-mass closure with18 selected roots. The eleventh refined theorem has
its own successful source-bound acceptance, with three roots. The complete
one-ball operator theorem, refined periodic-piece encoder/clock application,
shallow composition and radial arithmetic/CRT bridges remain paper arguments.

## Source and external-input scope

`sources/C_sources.json` has37 individually scoped primary-source records.
It distinguishes metadata/abstract reading, statement reading and selected
proof checks. It is not a list of37 fully audited papers. The external
atom-floor attempt stopped at57/323 modules before its target and axiom
roots; its saved source and partial build receipts do not establish that
the external theorem is correct. The new conclusions do not import it.

The session produced no actual admissible off-spine lower allocation with
nonsummable relative mass, no global exit coverage and no general theorem
composing all companion changes. Those remain the arithmetic obligations.
