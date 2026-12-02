# Corrections of evidence labels and of two version-3 statements

2 December 2026. Versions 1–7 and the historical research notes keep
their original text (repository rule). This file is the authoritative
correction; version 8, Sections 4.5 and 5, states the same content.
File and line references for every item are in section (D) of
[EXTERNAL_INPUTS_FULL_EN.md](EXTERNAL_INPUTS_FULL_EN.md).

## Labels

Each external result used as a premise carries one label:

- **verified here** — re-proved on paper with a check, or its Lean
  artifact replayed in full, with a receipt;
- **read** — statement and proof outline checked against the text;
- **cited** — attribution only; no local theorem depends on it.

A local theorem inherits the weakest label among its premises.

## Nine wording corrections (none is a mathematical error)

| # | Where | Printed wording | Correct label |
|---|---|---|---|
| 1 | v7 paper, lines 160 and 343 of the TeX source; `lean/STATUS.md` | "is available", "already solved in the literature" (Weaver Paper 48 Thm 8, Paper 81) | external analytic input from preprints, **read** |
| 2 | v7 paper; `lean/STATUS.md` line 41 | "already available" (ancestor decay, non-atomicity, linear routing) | external, **read** |
| 3 | four notes of 24 November, e.g. `post_v7_research_2026-11-24/adversarial/ASYMPTOTIC_BAND_SATURATION_EN.md` | atom floor stated without a conditional | external theorem (El Jaouhari, Thm A), Lean proof replayed locally: **verified here**, still external |
| 4 | one note of 24 November; rStation paper 220 v2 | Wren's uniform floor "already proved" | external, conditional on the joint-atom hypothesis (J) of its source |
| 5 | November notes | Mazur's Lean artifact described as not compiled | it was replayed in full in September 2026: **verified here** |
| 6 | `post_v7_research_2026-11-24_r4/README_EN.md`, lines 103 and 119 | "unconditionally" | "without assuming an unbounded orbit"; the proof imports Weaver Papers 12 and 37 |
| 7 | November notes | Leen's absorption lemma, Valbuena's packing lemma labelled external | re-proved locally: **verified here** |
| 8 | several notes | differing version numbers for Paper 9, Paper 200, Shaik, Leen | the v8 bibliography fixes the versions read |
| 9 | `post_v7_research_2026-11-17/sources/C_sources.json` | no entries for rStation papers 9, 10, 21, 81, 152 | cited with full data in the v7 and v8 bibliographies |

## Two corrections to version 3

1. `lean/CollatzShadowing/Generated/T10CriticalSymbolic.lean` certifies
   row-substochasticity of a matrix with 100 of the 148 nonzero entries.
   The complete matrix is certified in
   `verification/lean/T10CriticalSymbolicComplete.lean`
   (row-substochastic, spectral radius at most 7/250).
2. Table of core actions, `T = 16`, `j = 16`: the entry should be
   `0.0209`; the printed `0.0169` is the spectral radius of the core.

The bound `97/2000` of the v3 package is for a complete matrix and is
unaffected.
