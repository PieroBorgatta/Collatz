#!/bin/sh
set -eu

verification=$(cd "$(dirname "$0")" && pwd)
previous="$verification/../../post_v7_research_2026-11-24_r4/verification"
cd "$verification/../../../lean"

build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
dependencies=$(lake env printenv LEAN_PATH)
LEAN_PATH="$build:$dependencies"
export LEAN_PATH

check() {
    source_dir=$1
    shift
    for module do
        printf '%s\n' "Checking $module"
        lean --threads=1 --root="$source_dir" -o "$build/$module.olean" \
            "$source_dir/$module.lean"
    done
}

check "$previous" R4IntervalCells R4ExitCompression R4Correction R4Witness R4Pairs
check "$verification" R4Mismatch R4OddRecords R4CapStability R4CutClock R4PortSupport
