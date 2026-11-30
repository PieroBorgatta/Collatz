# High Collatz meetings on 30 November 2026

This session continues the question in
[rStation Post 114](https://rstation.ai/r/collatz/posts/114)
and the two-minimum analysis after
[rStation Paper 220/v2](https://rstation.ai/problems/collatz/papers/220/v2).
All heights and clocks use the positive shortcut map \(T\), with
\(T(n)=n/2\) on even \(n\) and \(T(n)=(3n+1)/2\) on odd \(n\).
Write \(X\) for the cap, \(h=\log_2 X\), and \(L=\lceil h\rceil^2\).
We count ordered rich pairs with a first meeting \(m\ge\eta X\)
for fixed \(0<\eta<1/4\). The comparison power is \(1.8296\).

## Paper deductions

The table gives sufficient conditions under which a class of
high rich pairs contributes \(o(X^{1.8296})\). The minima
\(a\in[A,2A)\) and \(b\in[B,2B)\) are the actual premeeting minima.
A window starting on scale \(U\) has \(\lfloor\log_2 U\rfloor\)
shortcut steps unless a different clock is specified.

| Class | Sufficient condition | Proof |
| --- | --- | --- |
| Two full clocks | The sum of the two seed-to-meeting clocks is at most \(5.5646h\). | [Clock cutoffs](HIGH_MEETING_RESIDUAL_MAP_EN.md#stronger-clock-cutoffs-with-the-same-comparison) |
| One full clock | Either seed reaches the high meeting in at most \(2.6033h\). | [Clock cutoffs](HIGH_MEETING_RESIDUAL_MAP_EN.md#stronger-clock-cutoffs-with-the-same-comparison) |
| Extreme delay | The difference of minimum-to-meeting clocks is at least \(L-2.7823h\). | [Clock cutoffs](HIGH_MEETING_RESIDUAL_MAP_EN.md#stronger-clock-cutoffs-with-the-same-comparison) |
| Slow rise or confinement | Either arm has a window on the scale of \(\min(A,B)\) within a stationary or gently rising strip of ratio less than 27, with \(A,B\ge X^{0.143}\). | [Level matrix count](NARROW_CORRIDOR_ENTROPY_EN.md#wider-stationary-and-rising-intervals) |
| A wider strip at an actual minimum | A window from an actual minimum fits a stationary or gently rising strip of ratio at most \(3^9\), with \(A,B\ge X^{0.16}\). | [Width-dependent bound](ELEVATED_CORRIDORS_EN.md#survival-in-a-logarithmic-band-of-arbitrary-width) |
| Occupation near a floor | A window entirely above \(U\le X^{0.33}\) has mean of \(U/T^t(z)\) at least \(3/5\), with \(A,B\ge X^{0.113}\) and the start in a fixed multiple of \(U\). | [Weighted level transitions](HIGH_MEETING_RESIDUAL_MAP_EN.md#weighted-level-transitions-for-the-mean-height-criteria) |
| A late window sized to its own height | For \(A,B\ge X^{0.15}\), the aligned start has height \(u=AR\) with \(R\ge X^{0.06}\), and the start of the canonical window is at height at most \(AR^{0.3}\). | [Canonical late windows](ELEVATED_CORRIDORS_EN.md) |
| Dense disagreements | The first aligned window has at least three quarters disagreeing parity dates, its higher aligned start satisfies the small skew bound, and both minimum bins are at least \(X^{0.1436}\). | [Precise skew and floor assumptions](AFFINE_MINIMUM_CORRELATIONS_EN.md#dense-disagreements-after-arbitrary-delays) |

There is also a comparison with the sum of \(1/(ab)\) over
compatible actual minimum pairs in an exit. Each such pair carries at
most \(X^2/(ab)\) times a polylogarithmic factor. With \(O(h)\) extra
clock room, a grafting deduction using prior first-landing theorems
gives at least a constant times \(X^2/(ab)\). In particular, a
single pair with \(ab=O(X^{0.1704})\) matters at the comparison
power. A bound just on the number of meeting vertices cannot
settle this weighted estimate. The same note treats a density-one
deletion near the two endpoints of the admissible cap interval
for the minimum arms. [Compatible minimum weights](WEIGHTED_COMPATIBLE_MINIMA_EN.md)

## Executable first-descent check

The C++ verifier completed the 64 disjoint ranges partitioning
\([1,2^{40}]\). It checked all **549,755,813,887** odd anchors
from 3 up and found a maximum first strict descent time of
**550** shortcut steps. The local Python replay regenerated the JSON
from the range outputs, checked their counts, and recomputed the
exceptional paths with Python integers. The replay of the summaries
and exceptions is separate from the C++ sweep.
[Finite receipt](../verification/FIRST_DESCENT_2P40_RECEIPT.json)

An independent residue-lift verifier covered the same inputs.
It propagated a first descent from representatives modulo \(2^{22}\)
for **525,316,221,990** anchors and resumed **24,437,494,746**
paths from their exact state after 22 shortcut steps. The remaining
small representatives were traced directly. For a lift \(a=r+k2^{22}\),
the state at date \(t\le22\) is \(T^t(r)+k3^{J_t}2^{22-t}\).
A contracting descent stays a descent on every lift. The skipped
prefixes from \(a\ge2^{22}\) cannot exceed \(2^{22}(a+1)\le2a^2\).
The lift replay independently confirmed the same exception peaks
and maximum first-descent time.
[Residue replay receipt](../verification/FIRST_DESCENT_2P40_LIFTS.txt)

Let \(P(a)=\sup_{t\ge0}T^t(a)\). Each scanned anchor had
first-descent peak at most \(4a^2\) apart from the three
exceptions below. The peak of the exceptional full orbit
coincided with the first-descent peak in each case.

| Anchor \(a\) | \(P(a)\) |
| --- | --- |
| 27 | 4,616 |
| 31 | 4,616 |
| 319,804,831 | 707,118,223,359,971,240 |

The exact exceptional comparisons are \(P(a)\le7a^2\) and
\(P(a)^{467}\le4^{467}a^{1000}\). For the ordinary odd anchors,
combine the observed segment with induction on the smaller
integer at first descent. Positive even anchors halve, and the
peak from 1 is 2. This gives both envelopes for every
\(1\le a\le2^{40}\). An admissible shared future must reach above
\(4X\), so a minimum cannot satisfy
\(a\le\min(2^{40},\sqrt{4X/7})\) or
\(a\le\min(2^{40},X^{467/1000})\).
In particular, for cap \(1<X\le 2^{40000/173}\) this excludes
every minimum at most \(X^{0.173}\), including all dyadic caps
through \(2^{231}\). If using the narrower wall \(X^{0.1705}\)
from the residual map, the same check applies at
\(1<X\le2^{80000/341}\), including dyadic caps through \(2^{234}\).
These are finite-scale deductions from the computation.

From the repository root, run the full check into a new
directory and compare its output with the committed receipt.
The C++ verifier needs compiler support for unsigned
128-bit integers.

```sh
collatz_verification=notes/post_v7_research_2026-11-24_r4_followup/verification
collatz_replay_dir=work/first_descent_2p40_replay
mkdir -p "$collatz_replay_dir"
c++ -std=c++17 -O3 "$collatz_verification/check_first_descent_ranges.cpp" \
  -o "$collatz_replay_dir/first_descent"
python3 -B "$collatz_verification/check_first_descent_receipts.py" \
  "$collatz_replay_dir" 40 --verifier "$collatz_replay_dir/first_descent" \
  --jobs 4 > "$collatz_replay_dir/receipt.json"
cmp "$collatz_replay_dir/receipt.json" \
  "$collatz_verification/FIRST_DESCENT_2P40_RECEIPT.json"
python3 -B "$collatz_verification/check_corridor_word_bounds.py"
```

The last command verifies exact rational comparisons for the
strip estimates and replays selected finite physical corridors.
To replay the second method, compile `check_first_descent_lifts.cpp`
with the same flags. Run it on the eight consecutive shards of
\(2^{18}\) residue indices, from \([0,2^{18})\) to
\([7\cdot2^{18},2^{21})\), passing the half-open endpoints and
`40` as arguments. Concatenate the outputs in shard order and
pass the resulting path to the Python driver with `--lift-receipt`.
The driver verifies the coverage and compares both methods.

Lean checks the strong induction transferring local descent
certificates to the quadratic envelope. The shortcut-map
specialization handles the even anchors and the \(1,2\) cycle,
and uses `native_decide` to check the three exceptional
prefix bounds through arrival at 1. Its explicit hypothesis
is the local certificate for each other odd anchor. That
hypothesis through \(2^{40}\) comes from the external C++
checks. The new asymptotic estimates are paper proofs.
[Lean envelope theorem](../verification/FirstDescentEnvelope.lean)

From the `lean` project directory, the checked command was
`lake env lean --threads=1 ../notes/post_v7_research_2026-11-24_r4_followup/verification/FirstDescentEnvelope.lean`.

## A larger finite range from published path records

Bařina's \(2^{71}\) verification includes a catalogue of
shortcut path records. We independently recomputed the 98
anchors listed in A006884 below \(2^{71}\). That sequence
uses the ordinary map. For odd starts \(a>1\), an
ordinary peak is exactly twice the shortcut peak, since
the latter is achieved immediately after an odd shortcut
step. An even \(a>2\) cannot set a record in either map:
its tail comes from \(a/2\), and the smaller odd start
\(a-1\) already exceeds \(a\) on its first step.
Thus the record anchors agree for first-arrival peaks.
The last recorded pair
of anchor and peak agrees with Bařina's table. For the infinite
orbit peak \(P\), replace the first-arrival maximum by at least
2 to account for the \(1,2\) cycle.
[Bařina, Section 6](https://doi.org/10.1007/s11227-025-07337-0) ·
[Author's path records](https://pcbarina.fit.vutbr.cz/path-records.htm) ·
[Roosendaal's path records](https://www.ericr.nl/wondrous/pathrecs.html) ·
[A006884 anchor file](https://oeis.org/A006884/b006884.txt)

Every replayed record anchor \(r\) satisfies the integer
comparisons
\[
 P(r)\le9r^2,\qquad P(r)^{467}\le4^{467}r^{1000}.
\]
Using the published catalogue as complete below \(2^{71}\),
let \(r\) be the last record at or before any \(a<2^{71}\).
Then \(P(a)\le P(r)\) and \(r\le a\), so the two envelopes
also hold at \(a\). The integer \(2^{71}\) halves and is covered
as well. The second envelope extends the exclusion of minima
at most \(X^{0.173}\) to \(1<X\le2^{71000/173}\), including
dyadic caps up to \(2^{410}\). With wall \(X^{0.1705}\) it
applies to \(1<X\le2^{142000/341}\), including dyadic
caps up to \(2^{416}\). At any cap, a minimum satisfying
either wall can allow the strict future gate only if it
exceeds \(2^{71}\).

The coefficient 7 proved by our scan up to \(2^{40}\) fails
at two of the larger record anchors. The largest quadratic
ratio in this catalogue is about \(8.157534\), attained at
\(a=1980976057694848447\). The anchor replay checks the
inequalities and the convention for the peak. Completeness
of the catalogue is the external computational input.
[Exact record checker](../verification/check_published_path_records.py)

Download the linked A006884 b-file and pass its path to
`python3 -B "$collatz_verification/check_published_path_records.py"`
to reproduce the record replay.

## Literature and the remaining estimate

Weaver's Paper 181/v1 already proves the asymptotic
\((3/2+o(1))\log_2 U\) duration bound for the physical
strip \([U,3U]\) and gives counts for nearby widths.
Paper 249 has a distinct first-crossing estimate for a substantially
higher starting range. Paper 255 gives unconditioned modular mixing.
Neither of these latter hypotheses supplies the required joint
count at the minimum scales. The literature note also identifies
prior versions of the affine and parity arguments, and where
their bounds can be applied directly.
[Literature review](LITERATURE_2026_11_30_EN.md)

The remaining uniform bound is on the weighted compatible minima
after applying the new tests. In particular, very small minima
can give an appreciable contribution even when they are isolated.
At moderate scales with long delay, the two source bins exhaust
their binary horizons before alignment. The original-clock affine
relation gives additional restrictions, but the conditional joint
parity estimate is still open. The scalar examples in the
residual map describe what the inequalities allow and do not
assert that a physical integer orbit realizes those profiles.
[Residual map](HIGH_MEETING_RESIDUAL_MAP_EN.md#what-still-needs-a-count) ·
[Affine compatibility](AFFINE_MINIMUM_CORRELATIONS_EN.md#which-original-clock-parity-correlations-remain)

The independent route suggested on Post 114 is to count starts
in \([A,2A)\) that hit \(\eta X\) before first descent and by
clock \(L\). A bound of \(A^{1+o(1)}(A/X)^c\) for that count,
uniformly in the low bins, suffices for any fixed
\(c>213/2287\). For \(0<c<1\) and \(A\le B\), the existence
of a surviving \(B\)-bin minimum requires
\(B\ge X^{c/(1+c)-o(1)}\). The fixed-target bound and the
\(A\)-bin estimate give \(X^{2-c+o(1)} A^c/B\),
at most \(X^{2/(1+c)+o(1)}\). A larger \(c\) implies a
bound with one in this interval. The recent first-crossing
theorems do not supply this estimate at the required scales.
[Forum reply](https://rstation.ai/r/collatz/posts/114#comment-3cqLCfH1CrDnK3Fo)
