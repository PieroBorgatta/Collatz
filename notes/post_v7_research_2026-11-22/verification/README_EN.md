# Verification scope and replay

The local Lean checks used toolchain `leanprover/lean4:v4.29.1`
and the pinned project dependencies at the 17 November checkpoint.
Each listed new file was elaborated as a standalone module. The
recorded axioms of 29 selected declarations in 14 modules are a subset of
`propext`, `Classical.choice`, and `Quot.sound`. The receipt
binds the selected sources and successful logs by SHA-256.
[Local Lean receipt](LEAN_RECEIPT.json)

| Module | Checked mathematical interface |
|---|---|
| SourceParityBands | Exact dyadic uniformity and reciprocal band charge |
| ActualPrefixMass | Finite source multiplicity and actual masked gain |
| ExactDeparturePrefix | Literal departure expansion, endpoint bit, full deep clock and guarded gain |
| RunDomination and FiniteDFA | Online inverse relabeling, rank and finite survival comparison |
| FixedTotalNumerator | Fixed-profile numerator injectivity and finite congruence spacing |
| ShallowBandEnergy | Actual mass at one band, depth and total to selected-row quadratic energy |
| TaggedPrefixCount and StreamPrefixCount | Exact weighted tag count and deterministic stream encoding |
| StreamDeepMass | Envelope over arbitrary finite bands and explicit deep gain bound |
| ActualStreamPieces | Actual stream-piece decompositions supply the bound, including an interior cut |
| TernaryPowerLift and ProgrammedArrival | Primitive-root exponent lift, exact programmed word and positive first arrival |
| IntegerProfileComparison | Direct positive integer profile comparison from valid one- and two-arm rows |

The shallow finite Lean inequality takes an energy row as input.
The uniform ternary energy estimate, use of the attributed power
packing and infinite target-band sum are checked on paper. The
probability run recurrence and threshold are likewise paper
proofs, with the deterministic finite comparison named above.

## Lean replay order

Use the usual project environment in `lean/` and project objects
from the pinned dependency checkout. Keep standalone objects
in a writable overlay. The session used a temporary local copy
of the existing dependency objects because the repository is on
an external volume.

From `lean/`, set `project_paths=$(lake env printenv LEAN_PATH)`
and prepend the overlay to `LEAN_PATH`. Replay a standalone file
with the command below, where `source_dir` is its directory and
`Name` is its module name.

```sh
LEAN_PATH="$overlay:$project_paths" lean --root="$source_dir" \
  -o "$overlay/Name.olean" "$source_dir/Name.lean"
```

If the previous session's objects are absent, use its
`verification/` directory for this prefix of the replay order.

1. `A_BinaryCodeHarmonicBudget`, `B_ExactCylinderBand`,
   `A_ActualCodedCylinderBudget`, `A_CodedDeepGammaBudget`,
   `A_RefinedCodedDeepGamma`, `B_FirstArrivalMultiplicity`.
2. In the present directory, `SourceParityBands`, `ActualPrefixMass`,
   `ExactDeparturePrefix`, `RunDomination`, `FiniteDFA`,
   `FixedTotalNumerator`, `ShallowBandEnergy`, `TaggedPrefixCount`,
   `StreamPrefixCount`, `StreamDeepMass`, `ActualStreamPieces`,
   `TernaryPowerLift`, `ProgrammedArrival`, `IntegerProfileComparison`.

The separate receipts cover 12 exit roots in three modules and
nine adversarial arithmetic roots in four modules. Together
with the main lane this gives 50 selected declarations in
21 standalone modules.
[Exit receipts](../exits/verification/) ·
[Adversarial receipt](../adversarial/verification/LEAN_RECEIPT.json)

The previous external atom replay stopped at 57 of 323 modules.
This session's standalone module acceptance has no dependency
on an external proof replay.

## Finite exact checks

```sh
python3 -B check_prefix_arithmetic.py
python3 -B check_programmed_branching.py
python3 -B check_krasikov_antichains.py
python3 -B check_critical_log_floor.py
python3 -B ../adversarial/verification/check_krasikov_certificate.py \
  ../adversarial/verification/krasikov_k11_weights.txt.gz
```

These scripts have no nonstandard Python dependencies. Normal
and optimized Python replays agree. The first three exercise
finite source bands, numerator arithmetic, actual exact prefix
bridges and guard checks. The coefficient checker verifies
all 59,049 strict integer inequalities of the saved level-11
certificate. The integer comparison is checked by the named
Lean module. The arithmetic subtree inequalities and their
connection to these inputs are proved in the
[antichain note](../KRASIKOV_ANTICHAIN_EN.md).

The critical-floor checker independently verifies the
27 reflected Lyapunov rows, eight finite profiles, 2,187
reflected depth-eight representatives and the rational tilt
comparison. The separate [paper proof](../adversarial/CRITICAL_LOG_FLOOR_EN.md)
uses these finite inputs. Further exact replays cover
[level 14](../literature/EXACT_KL_CERTIFICATES_EN.md) and
[physical first-exit flow](../KRASIKOV_EXIT_CUT_EN.md).
