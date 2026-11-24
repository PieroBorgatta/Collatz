# Verification and replay guide

24 November 2026. The commands in the first two
sections are relative to the principal repository root.
The short replays are deterministic. Longer model runs
can be selected by depth, and their temporary outputs
belong under `work/`.

## Actual finite certificates

```sh
n=notes/post_v7_research_2026-11-24/verification
python3 "$n/check_antichain_optima.py" --bits 9 11 13 15 17 19 --horizons 4 12 24 48 96
python3 "$n/check_antichain_optima.py" --bits 9 11 13 15 17 --cap 6
python3 "$n/check_bottom_calibration.py"
python3 "$n/check_partial_optima.py" --bits 9 11 13 15 17 --horizons 8 16 32 --cap 6
python3 "$n/check_broad_capped_optima.py"
python3 "$n/check_cut_residue_calibration.py"
```

The first two commands build a matching primal antichain
and a dual cover, reconstructing the whole graph through
ordinary iteration. Their exact JSON gives the number
of candidates, both objective values and the witness
digest. The second route in the partial verifier compares
both bounds to a completed ordinary-map reference. To
use the prefix certificates alone, supply `--prefix-only`.
The `--pair PARENT TARGET` option requires the stated
parent edge and certifies the target's nonperiodicity by
its finite actual path to one. The broad capped verifier
exhausts its finite physical state space.
The twelve-edge pilot gives a second fixture with a
complete set of explicit parent arguments. Its ordinary
reference and uncompressed primal/dual checks agree on
all 24 additional optima.
[Supplied-segment replay](SUPPLIED_SEGMENT_PILOT_EN.md#replay)
The shared `--segment` option yields all first-contact
brackets from one partially observed graph. At the same
budget it also certifies the pooled terminal gain. Run
the two test excursions without a full reference using
the short commands in the [shared replay](SUPPLIED_SEGMENT_PILOT_EN.md#tighter-caps-on-the-excursion-from-703).

The local exit constructions have independent ordinary
path replays. These commands cover the sequential,
dyadic-scale, predescent, target-window and bridge witnesses.

```sh
n=notes/post_v7_research_2026-11-24/exits/verification
python3 "$n/check_sequential_off_parent_gains.py"
python3 "$n/check_dyadic_scale_off_parent_gains.py"
python3 "$n/check_predescent_attachment_catalogues.py"
python3 "$n/check_target_window_exclusion.py"
python3 "$n/check_near_neutral_band_bridges.py"
```

## Stationary model and rigorous numerical enclosures

```sh
n=notes/post_v7_research_2026-11-24/verification
w=work/post_v7_research_2026-11-24
mkdir -p "$w"
clang++ -O3 -std=c++20 "$n/capped_charge_cells.cpp" -o "$w/capped_charge_cells"
"$w/capped_charge_cells" 16 1 > "$w/capped_cells_replay.log"
python3 "$n/integrate_capped_cells.py" "$w/capped_cells_replay.log" --cap 2 --forward 256 --audit-depth 16
clang++ -O3 -std=c++20 "$n/stationary_floor_intervals.cpp" -o "$w/stationary_floor_intervals"
"$w/stationary_floor_intervals" 15 > "$w/stationary_floor_replay.log"
python3 "$n/stationary_ternary_floor.py" 9 --intervals "$w/stationary_floor_replay.log"
python3 "$n/check_saturation_bounds.py" "$w/stationary_floor_replay.log"
python3 "$n/check_ternary_stopping.py" --audit-only
python3 "$n/check_thin_band_resonances.py"
python3 "$n/check_nominal_radius_rows.py"
python3 "$n/check_single_resonance.py"
python3 "$n/check_peak_ladder_constant.py"
python3 notes/post_v7_research_2026-11-24/adversarial/verification/check_mixed_count_tradeoff.py
python3 notes/post_v7_research_2026-11-24/adversarial/verification/check_mixed_narrow_tradeoff.py
python3 notes/post_v7_research_2026-11-24/adversarial/verification/check_mixed_tradeoff_coverage.py
```

The C++ capped charge arguments are odd inverse depth
and base-two logarithm of the odd height cap. For the
narrower \(6X\) enclosure, generate new cells at depth
24 and cap argument one, then integrate at forward
horizon 320. Omit the optional Python cell audit for
this deeper replay. When supplied, its depth must match
the depth used to generate the cells. The command above
compares the two algorithms at depth 16.
The default no-cap search and independent exact bracket
commands are documented in the adversarial numerical
receipt. A separate stationary replay evaluates the
peak constants by a Spitzer series. The finite nominal
radius replay checks the buffered grid for five widths.
It uses exact integer powers, so the narrowest default
width takes longer. Use `--width-exponents 2 3 4 5`
for the four faster cases. The mixed-count replay checks
an exact branching witness and its conditional Haar tail.
[Uncapped numerical replay](adversarial/verification/NUMERICAL_REPLAY_EN.md) ·
[Spitzer verifier](literature/verification/check_spitzer_peak_constant.py)

## Checked local Lean declarations

The toolkit is Lean 4.29.1 and the project-pinned
Mathlib checkout is `5e932f97dd25535344f80f9dd8da3aab83df0fe6`.
From the `lean/` directory, use the existing compiled
dependencies and put new module objects under `work/`.

```sh
n=../notes/post_v7_research_2026-11-24
w=../work/post_v7_research_2026-11-24/lean-replay
mkdir -p "$w"
base_lean_path=$(lake env printenv LEAN_PATH)
export LEAN_PATH="$w:$base_lean_path"
lean --threads=1 "$n/verification/AntichainCharges.lean"
lean --threads=1 "$n/verification/LocalFiniteCertificates.lean"
lean --threads=1 "$n/adversarial/verification/BandMixedIncrement.lean"
for module in FormalShiftGuards FiniteEvenResiduals TargetWindowGuards DyadicScaleGuards; do
  lean --threads=1 --tstack=65536 --root="$n/exits/verification" \
    -o "$w/$module.olean" "$n/exits/verification/$module.lean"
done
```

The replay checks 24 designated declarations in seven
source files, including the rational-band cover,
first-arrival gain scaling, modular no-tie argument,
mixed increments and elementary clock guards, including
the odd-count offset and shifted-clock gain. Their
axiom reports contain at most `propext`,
`Classical.choice`, and `Quot.sound`. These checks
cover the specified finite statements. The analytic
inputs and their applications are documented in the
paper proofs and in the primary-source comparison.

## Published record check

From the repository root run `python3 scripts/check_published_pdfs.py`.
The current session verified all seven published PDF
hashes. The standalone checkout was inspected at its
opening commit `8960565` and stayed clean.
[Exact output and Lean receipt](verification/REPLAY_RECEIPTS.json)
