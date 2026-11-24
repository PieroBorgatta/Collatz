#!/bin/sh
set -eu

verification=$(cd "$(dirname "$0")" && pwd)
cd "$verification/../../../lean"
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
dependency_path=$(lake env printenv LEAN_PATH)
LEAN_PATH="$build:$dependency_path"
export LEAN_PATH

for module in R4FreeTrunk R4IntervalCells R4ExitCompression R4DyadicPrefix \
    R4WeightedRows R4BranchPointWeights R4Correction R4PredecessorBound \
    R4Witness R4MarkedTree R4Pairs R4HighMeetings R4PairLoss R4CrossCap
do
    lean --threads=1 --root="$verification" -o "$build/$module.olean" \
        "$verification/$module.lean"
done
