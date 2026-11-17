# Post-v7 research continuation — 17 November 2026

This local session ran from 13:22:53 UTC to 16:22:54 UTC: 180 minutes and 1 seconds of measured wall time. Four actual agents, including the coordinator, worked on construction, adversarial and primary-literature fronts. The requested 180 actual minutes were fulfilled.

The frozen v1–v7 publication files and separate CollatzShadowing export are
unchanged. No push, publication, visibility change, external message, GPU or
paid compute service has been performed.

`DELIVERY_GUIDE_EN.md` explains the archive layout, reproduction prerequisites and historical-snapshot boundaries.

## Read first

`RESEARCH_SYNTHESIS_EN.md` gives the coherent mathematical argument, its
verification boundaries, attribution and remaining obligations. It is the final synthesis for this local session. `SESSION_LOG_EN.md` and
`RESUME_STATE.json` record progress and the real deadline.

The final quantitative refinement is in `FINAL_PRECISION_REFINEMENT_EN.md`: source precision p=d, deep constant (d+4)/2, and growing piece coefficient4/9. Its standalone Lean status is recorded separately.

`FRONT_STATUS_EN.md` maps the five requested research fronts to results, verification scope and remaining obligations.

## Principal proof package

- `agents/B_CODE_LENGTH_MASS_BARRIER_EN.md`: the general unconditional
  binary-code obstruction; its full finite deep relative-mass core is now
  checked in `verification/A_CodedDeepGammaBudget.lean`. It counts actual
  word/source incidences and needs no alternative first-arrival or
  different-parent premise. The observed segment is a true first arrival.
- `agents/C_RATIONAL_BALL_PROFILE_BARRIER_EN.md`: one two-sided bounded
  ternary unit ball forces `q>=3/2` for an arbitrary positive inverse
  majorant. A fixed-affine height extension excludes inverse-superharmonic
  weights for every real index. This is a paper theorem with classical
  pressure/negative-anchor precedents identified.
- `FINITE_TERNARY_ANCHOR_BARRIER_EN.md`: explicit finite-anchor case and
  an anchor-dependent uniform gap; any full unit basin is permitted.
- `MONOTONE_VALUATION_ROW_SUPREMA_EN.md`: exact analytical row reduction
  for bounded monotone profiles and an independent complete54-row upper
  certificate below1.564982.
- `HITTING_DEPTH_POSITIVE_CONTROLS_EN.md`: arbitrary positive functions
  escape the restricted classes, with an exact explanation of the lost
  floor and cancellation when converting weighted bounds back to mass.


- `agents/B_STRUCTURED_CORRIDORS_EN.md`: arbitrary-depth relative-mass
  summability for actual moving-target first arrivals described by a fixed
  finite periodic dictionary and a bounded piece count. Finite simple
  observed paths have source multiplicity at most two; the infinite
  injective case has multiplicity one.
- `agents/A_VARIABLE_TEMPLATE_BUDGET_EN.md`: the growing piece-budget
  extension through `(4/9)*sqrt(log2(source))` with the new depth13 interface in
  `DEPTH13_AND_GROWING_BUDGET_EN.md`; the earlier note establishes
  `sqrt(log2(source))/3`, using the attributed depth14
  packing input. The weaker coefficient `1/4` uses the explicit depth23
  estimate. The exceptional source cutoff is fixed before the catalogue.
- `SHALLOW_CATALOGUE_THEOREM_EN.md`: shallow relative-mass summability,
  explicit `/23` constants, paper `/20` refinement, and an attributed
  `/14` refinement in `agents/B_RECURSIVE_PACKING_DEPTH14_EN.md`.
- `agents/A_SIMPLE_CYCLE_AUTOMATA_EN.md`: application of the classical
  simple-cycle automaton decomposition to the mass obstruction. Productive
  recurrent branching remains outside this result.
- `agents/A_VALUATION_WEIGHT_RIGIDITY_EN.md`: every strictly positive
  valuation-only inverse majorant requires `q>=131/84`; the edge bootstrap
  removes assumed uniform bounds. The claim holds even inside one supplied
  nonperiodic predecessor basin. `VALUATION_WEIGHT_CERTIFICATE_EN.md`
  supplies a small exact rational upper certificate, without optimality.
  `VALUATION_WEIGHT_SHARPENING_EN.md` proves the stronger quadratic
  lower barrier `1.56498055274852...`.
- `agents/B_HEIGHT_WEIGHT_PHASE_BARRIER_EN.md`: no inverse-superharmonic
  weight factors into a regularly scaling height weight and an arbitrary
  positive function of `nu_3(n+1)`, with explicit affine-limit hypotheses.
- `AFFINE_BLOCK_RIGIDITY_EN.md`, `agents/A_AFFINE_MENU_AFTER_REPAYMENT_EN.md`,
  and `agents/A_MANY_SMALL_EXITS_EN.md`: exact paired-path constructions and
  obstructions to uniform net-height debits or a fixed inherited affine
  menu. They do not refute arbitrary source-dependent cost allowances.
- `agents/A_CRITICAL_11_F3_F4_EN.md`,
  `agents/A_POSITIVE_TERMINAL_GATES_EN.md`, and
  `agents/B_CRITICAL_EXIT_TOWER_BRIDGE_EN.md`: complete critical first-exit
  algebra, guarded merger gates, negative-anchor expansion families and
  the exact connection to the old tower boundary, excluding parameter one.

These results supply no lower mass, global exit coverage, general cost
composition, divergence exclusion or cycle exclusion. Summability excludes
an unbounded-total objective in the stated class; it does not exclude every
individual finite certificate against an unrelated numerical threshold.

## Verification boundary

The eleven completed new standalone project files use pinned Lean 4.29.1
and cached Mathlib, with strict selected-root transitive-axiom receipts:

- `verification/DiscountedOrbitBudget.lean`: finite discounted shortcut
  occupation estimates, including the finite state sum.
- `verification/A_ValuationWeightCore.lean`: three real-sequence declarations
  covering bootstrap, infimum, supremum and exact scalar algebra for the
  valuation-only barrier, from explicit edge and row premises.
- `verification/B_FirstArrivalMultiplicity.lean`: the complete generic
  deterministic first-arrival target-index multiplicity theorem.
- `verification/A_PeriodicPieceClock.lean`: nine semantic repeated-word
  clock declarations, including a repeated window before a global first
  arrival and the natural binary-logarithm bound.
- `verification/A_ValuationWeightRefinedCore.lean`: three strengthened
  real-sequence roots for the exact quadratic and strict rational bound.
- `verification/A_BinaryCodeHarmonicBudget.lean`: finite floor tails and
  actual Mathlib binary Kraft, including the rounding contribution.
- `verification/B_ExactCylinderBand.lean`: actual matched-word cylinders,
  full final odd bit, progression cardinality/reciprocal bound, and true
  endpoint depth implying source precision.
- `verification/A_ActualCodedCylinderBudget.lean`: the complete finite
  actual deep coded word/source harmonic theorem, including literal pairs.
- `verification/A_CodedDeepGammaBudget.lean`: the complete deep relative
  mass theorem, including the actual observed exp27 and Gamma bridge.
- `verification/A_RefinedCodedDeepGamma.lean`: improved actual precision M<dA, the full coded-incidence bound with p=d, and the complete refined deep Gamma theorem.
- `verification/B_OneBallConnector.lean`: actual valuations and endpoint
  from the integer odd affine certificate for the one-ball return word.
  This checks legality; the full local operator theorem remains paper.

The shallow inverse-tree application, explicit encoder parsing and the
new local operator/anchor arguments remain paper proofs. The actual deep
coded mass theorem is fully checked under its stated code-image and
observed-first-arrival hypotheses. None is
a cold dependency rebuild, independent kernel implementation, or current
checker replay. The permitted standard axioms are `propext`,
`Classical.choice`, `Quot.sound`.

Exact Python scripts certify finite arithmetic only, except where a separate
periodicity proof explicitly reduces all cases to the complete finite rows.
Collaborating AI cross-review is not independent human refereeing.

## Primary sources and external input

Individual source comparisons, proof-scope reviews and candidate novelty
analyses are in `agents/C_*` and `sources/C_sources.json`. Each candidate is
compared separately. No worldwide priority guarantee is asserted.

The atom-floor-to-logarithmic-density implication was read at primary-text
level, separately from the claimed external atom-floor theorem. A fresh,
isolated pinned closure of the external atom-floor target is resource-limited
and incomplete. Source hashes and the modules actually accepted are recorded;
this is neither completed target acceptance nor full analytic endorsement.
`INTERVAL_INPUT_READING_EN.md` records the separate adaptive-word input review.

## Replaying the standalone verification

`agents/A_FORMAL_REPLAY_EN.md` and
`verification/A_formal_replay_manifest.json` describe the isolated source
order, exact cache/pin fingerprints and selected axiom roots. The Python
runner `verification/A_replay_post_v7_formal.py` validates read-only by
default; only explicit `--run` compiles sequentially into a new task-owned
work overlay. The eleven source checks have 45 selected audited roots. The new runner's four-module deep-mass closure also passed one
end-to-end fresh-overlay replay (18 selected roots), recorded separately
from the ten original acceptances. Cached canonical imports were reused.
This replay facility does not rebuild or independently authenticate the
cached canonical imports.

## Short technical note

`paper/POST_V7_RESEARCH_NOTE_EN.tex` gives a three-page English note with
the two headline statements, the proof mechanisms, verification boundaries
and primary comparisons. The rendered PDF was checked visually on every
page; `verification/R_pdf_receipt.json` binds its source and output hashes.
It is a local post-v7 note, not a new published release.
