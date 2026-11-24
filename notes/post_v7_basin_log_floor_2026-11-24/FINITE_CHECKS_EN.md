# Finite checks in the basin of 5

Write \(S(x)=(3x+1)/2^{\nu_2(3x+1)}\) on positive odds and
\(I_a(y)=(2^a y-1)/3\). The total valuation cost of an inverse word
\((a_1,\ldots,a_j)\) is \(E=\sum_i a_i\), and its normalized gain at
the critical factor \(3/2\) is \(2^{j-E}\). A target \(y\) of precision
\(R\) for portal exponent \(e\) satisfies
\(3^R\mid 2^{e-1}y+1\).

## Inverse enumeration and forward replay

The C++ search enumerates all actual positive odd-unit inverse words
from the chosen root with total valuation cost at most the cap. The
quotient \(I_a(y)\) is an integer unit exactly when \(2^a y\) is \(4\)
or \(7\bmod 9\). These exponent classes repeat every six. For each
portal and each precision, the search keeps the least cost and breaks
ties by the least target height. It uses exact fixed-width integer
arithmetic under its enforced input bounds. A cost of `-1` records an
empty result within the cap.

The Python replay checks each saved word by applying \(S\) forward to
its target and recovering the valuations in reverse order. It also
recomputes all minima through cost 24 by trying every exponent and
testing integer division directly.

Run the following from the repository root with Python 3.8 or later
and a C++17 compiler with unsigned 128-bit integer support. Python's
assertions must be enabled.

```sh
replay=notes/post_v7_basin_log_floor_2026-11-24/verification/basin_numeric_replay
check_dir=$(mktemp -d)
c++ -std=c++17 -O3 -Wall -Wextra "$replay.cpp" -o "$check_dir/replay"
"$check_dir/replay" 5 48 18 6 > "$check_dir/root5_E48.csv"
python3 "$replay.py" verify "$check_dir/root5_E48.csv"
python3 "$replay.py" chain "$check_dir/root5_E48.csv"
python3 "$replay.py" scan 5 500 64 10000 > "$check_dir/root5_progression.csv"
awk -F, 'NR > 1 && ($3 != 1 || $6 != 0)' "$check_dir/root5_progression.csv"
awk -F, 'NR > 1 && $4/$2 > max {max=$4/$2; row=$0} END {print row}' \
  "$check_dir/root5_progression.csv"
```

The cost-48 search visits 825,462 inverse word nodes and reports 74
witnesses across all six portal exponents. The \(e=1\) minima for
\(R=1,\ldots,12\) are \(0,5,5,19,21,21,21,29,29,38,38,38\).
An optional cost-72 run visits 822,856,891 word nodes and reports 114
witnesses. It adds the \(e=1\) minima \(50,61,62,64,69,69,71\)
for \(R=13,\ldots,19\). It has no \(e=1\) witness for \(R=20\)
within its cap.

```sh
"$check_dir/replay" 5 72 24 6 > "$check_dir/root5_E72.csv"
python3 "$replay.py" verify "$check_dir/root5_E72.csv"
```

## A portal with ten side parents

For \(e=4\) and \(R=13\), the minimum-cost target is \(y=3{,}786{,}517\).
It satisfies \(8y+1=19\cdot3^{13}\). The least positive odd
representative is \(597{,}871\), and the positive odd representatives
have spacing \(2\cdot3^{13}=3{,}188{,}646\), so \(y\) is the second one.
The inverse word from 5 has nine odd edges and cost \(34\).
The replay follows \(597{,}871\) to 5 in 41 odd steps and cost \(82\).
It is the least-height target in this class.

The portal sends \(y\) backwards to \(y_0=I_4(y)=20{,}194{,}757\).
For \(0\le i<10\), use \(y_{i+1}=I_1(y_i)\) and side parent
\(z_i=I_5(y_i)\). Each \(z_i\) differs from \(y_{i+1}\) and is
\(7\bmod9\). The side heights decrease from \(215{,}410{,}741\)
to \(5{,}603{,}317\), with positive consecutive gaps in ratio \(2/3\).
The final backbone point is \(350{,}207\). The forward replay follows
each side to \(y\) and then to 5 through actual odd-unit edges. Each
side has normalized gain \(2^{-7}\) at \(y\) and \(2^{-32}\) at 5.

## Direct scan by height

For \(e=1\), every positive odd representative has the form
\(2q3^R-1\) for positive integer \(q\). The forward scan considers
increasing \(q\) up to 64, with a cap of 10,000 odd steps per trial.
For all 500 precisions it obtains a witness in the basin of 5.
The least successful \(q\) is one except at \(R=64\), where it is
four, and \(R=65\), where it is two. Every preceding trial reaches 1
without visiting 5, so the selected target is the least positive
odd target in the basin of 5 at each of these precisions. The largest
observed ratio \(E/R\) is \(59/4\), at \(R=4\).

The two exceptions are related by an exact shortcut identity.
Write \(n_R=2\cdot3^R-1\) and let \(R\) be even. Then
\(S(n_R)=(3^{R+1}-1)/2\), and both \(S^2(n_R)\) and \(S(n_{R+1})\)
are the odd part of \(3^{R+2}-1\). At \(R=64\) the two trajectories
therefore have the same subsequent fate. Also,
\(S(4q3^R-1)=2q3^{R+1}-1\) for every \(q\ge1\). This explains why
the two selected larger multipliers both reach \(n_{66}\) and then 5.

The recorded minima and search statistics are finite executable results.
The inverse search gives exact minimum costs when it finds a witness,
and the forward progression gives the exact least heights in its
tested range. The
[basin proof](BASIN_LOG_FLOOR_EN.md) uses a separate external theorem
for an all-precision linear valuation bound. The scan gives no
uniform bound on the least successful multiplier.
