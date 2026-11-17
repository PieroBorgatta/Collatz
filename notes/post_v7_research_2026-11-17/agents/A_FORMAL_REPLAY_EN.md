# Isolated post-v7 formal replay

The replay runner is `../verification/A_replay_post_v7_formal.py` and its
frozen input manifest is `../verification/A_formal_replay_manifest.json`.
Run the Python script from any directory. By default it performs read-only
pin/hash validation and lists the selected topological order; it launches
no Lean compiler check. This default validation was run for the accepted
session artifacts. The successful validation checks eleven sources, 45 historical audit roots,
and 287 pinned source/cache/config files. Its receipt is
`A_formal_replay_validation_receipt.json`. The complete eleven-file replay is supplied for review,
not automatically rerun after the successful individual checks.

The manifest fixes Lean 4.29.1, the Mathlib Git revision, the eleven isolated
sources, their original accepted compiler logs and receipts, the canonical
Collatz sources/cache artifacts, and the direct Mathlib import sources/cache
artifacts. A mismatch stops execution. The unused `CollatzShadowing/Inventory.olean` cache is absent in the
snapshot and explicitly listed; its source is still fingerprinted. No missing
cache is fabricated. These fingerprints identify reused
imports; they do not establish a cold build or independent kernel replay.
The external Lean 4.30 atom audit and incidental import-timing probes use a
separate environment/scope and are deliberately outside this runner.

Use `--run` to request one sequential check of every selected source. The
runner resolves the pinned compiler through Lake, uses one thread and a
4096 MiB compiler limit, compiles the original canonical research source
paths, and writes all new logs, oleans and its replay receipt to a fresh
subdirectory of `work/post_v7_research_2026-11-17/`. Its work overlay is
prepended to the ordinary project import path. It does not copy or edit
canonical source files, alter Lake configuration, or write proof artifacts
to the canonical build tree.

Use repeated `--select MODULE` arguments to request a smaller replay; its
session dependencies are included automatically. For example selecting
`A_CodedDeepGammaBudget` includes the binary-tail, exact-cylinder and actual
coded-cylinder modules. `--output` may name a new absolute directory under
the session's work directory; an existing directory is rejected.

Every replay result records exact commands, source/log/olean hashes, exit
codes and transitive axiom reports. The audited root set must equal the
manifest's expected set and every transitive axiom must belong to
`{propext, Classical.choice, Quot.sound}`. Any compiler error, unexpected
root, `sorryAx`, or extra axiom stops the sequence immediately. There is no
automatic retry. Warnings do not become proof failures.

A fresh overlay checks the session sources again against reused pinned
canonical/Mathlib imports. It is not an aggregate rebuild of the canonical
90-source library, a new independent-checker run, or a formalization of all
the paper statements. Each source's receipt and boundary note retain its
specific mathematical scope.

## Coordinator end-to-end runner check

The new `--run` path was subsequently exercised once with
`--select A_CodedDeepGammaBudget` into a fresh work overlay. Its four-module
dependency closure passed, with18 selected transitive-axiom roots. This
tests the delivered replay runner's import order and fresh session objects;
it is separate from the eleven original accepted checks and the earlier
read-only validation. Cached canonical/Mathlib dependencies were reused.
See `verification/R_runner_smoke_receipt.json` and
`verification/R_runner_smoke/replay_result.json`. The complete eleven-source
replay was not repeated.
