# Exact replay for the comparable-band model

24 November 2026. The retained finite calculation gives
\[
 0.096018994928\ \le K(2)\ \le 0.110371627413 .
\]
The lower inequality uses the independently derived
provisional sink coefficient at backward shortcut
horizon \(26\), forward shortcut horizon \(384\),
and the explicit martingale tail. The upper uses
the backward charge coefficient at horizon \(26\).
The decimal bounds here are outward rational roundings.
The result concerns the universal limiting coefficient.
It does not give a finite-size error for an actual scanned
band at a given target.
[True-sink proof](../TRUE_SINK_BAND_MODEL_EN.md) ·
[Backward-charge proof](../../BACKWARD_CHARGE_EN.md)

The optimized inverse computation used \(8{,}781{,}698\)
potential candidate words, \(14{,}791{,}146\) ternary trie
cells, and \(18\) ternary digits at the largest horizon.
The forward recurrence and logarithm enclosures used
Python's standard-library integers and fractions.

Independent finite validations passed.

- The sparse inverse optimum and charge both matched dense
  ternary enumeration exactly at 235 rational interval probes.
  The four ratios were \(5/4,3/2,2,5/2\) through horizon ten,
  with the octave extended through horizon fourteen.
- The original sink-based finite CRT computation and the
  compressed local-increment model matched as rational
  coefficients of prime logarithms on 17 parameter cases
  and 141 atomic height intervals. This comparison verifies
  the integrated coefficients. The two methods distribute
  charges differently within the height band.
- The provisional sink dynamic program matched direct raw
  CRT and exact actual shortcut parity on 80 rational
  interval probes over the same four band ratios.
- The backward-safe certificate replayed actual first odd
  arrivals at one for all 32,768 odd integers at most 65,536.
  Its exact tail certificate is stated separately.
  [Strict band monotonicity](../STRICT_BAND_MONOTONICITY_EN.md)

The largest-horizon lower and upper runs agreed in their
normal and optimized Python executions. The retained
C++ sources compiled with warnings as errors on Apple
clang 21.0.0. The Python version was 3.14.4.
The retained stdout and input hashes are recorded together.
[Replay output](REPLAY_OUTPUT.txt) · [SHA-256 manifest](SHA256SUMS)

## Reproduce from this folder

~~~sh
build_dir=$(mktemp -d)
clang++ -std=c++17 -O2 -Wall -Wextra -Werror sparse_inverse_model.cc \
  -o "$build_dir/sparse_inverse_model"
clang++ -std=c++17 -O2 -Wall -Wextra -Werror raw_crt_forest.cc \
  -o "$build_dir/raw_crt_forest"
PYTHONDONTWRITEBYTECODE=1 python3 -O check_sparse_inverse.py \
  --solver "$build_dir/sparse_inverse_model"
PYTHONDONTWRITEBYTECODE=1 python3 -O check_raw_crt_forest.py \
  --solver "$build_dir/raw_crt_forest"
PYTHONDONTWRITEBYTECODE=1 python3 -O check_true_sink_model.py
PYTHONDONTWRITEBYTECODE=1 python3 -O check_backward_safe_class.py
PYTHONDONTWRITEBYTECODE=1 python3 -O true_sink_band_model.py \
  --first 26 --last 26 --forward 384 \
  --inverse "$build_dir/sparse_inverse_model"
PYTHONDONTWRITEBYTECODE=1 python3 -O sparse_upper_bracket.py \
  --first 26 --last 26 --inverse "$build_dir/sparse_inverse_model"
shasum -a 256 -c SHA256SUMS
~~~

The scripts check finite arithmetic. The transfer from
the symbolic model to actual marked integer bands remains
a paper deduction from named external density and
late-height results.
