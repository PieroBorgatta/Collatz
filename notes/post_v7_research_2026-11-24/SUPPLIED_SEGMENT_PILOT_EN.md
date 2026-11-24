# Partial-prefix certificates along the excursion from 27

24 November 2026. The fixture is the first twelve successive
odd edges from the positive start 27:
\[
 27\to41\to31\to47\to71\to107\to161\to121\to91\to137
      \to103\to155\to233.
\]
For each edge \(p\to y\), exclude the displayed last odd
parent \(p\) at first arrival to \(y\). The same full
segment was selected for both source scales before the
first run. The targets all have checked finite paths to
one, and the partial verifier checks the prescribed edge
and nonperiodicity of each target.
[Partial-prefix method](FINITE_PREFIX_BRACKETS_EN.md)

## Exact optimum versus the first-exit cut

Use source band \([X,2X)\), odd unit starts, raw gain
\(3^j/2^D\) at first arrival, and ordinary cap \(6X\).
The prefix-only calculation uses all shared edges
observed with the given budget per starting vertex.
It records lower and upper bounds separately for
the optimum and the actual high first-exit cut.

| \(X\) | Budget in odd steps | Closed optimum intervals | Strict optimum advantages certified |
| --- | ---: | ---: | ---: |
| \(2^{14}\) | 8 | 0/12 | 0/12 |
| \(2^{14}\) | 16 | 12/12 | 12/12 |
| \(2^{16}\) | 8 | 0/12 | 0/12 |
| \(2^{16}\) | 16 | 12/12 | 11/12 |

Thirty-two steps give the same exact intervals as
sixteen. The sixteen-step run observes 966,686 odd
edges counted separately by edge and scale. It
leaves no unresolved eligible source in any case.
The completed ordinary-map reference agrees in
all 24 cases. The uncompressed dual cover and
the primal antichain also agree on these cases.

Across the strict cases the relative advantage over
the known first-exit cut ranges from approximately
3.88% to 29.72%. The exceptional equality is
\((p,y,X)=(161,121,2^{16})\), at value
\(34695/4194304\). The exact candidate forest has
six first-exit roots and four proper candidates,
each lying singly in one separate root's branch.
Every proper candidate has less weight than its
root. The first-exit cut is therefore the
unique optimal antichain. At \(X=2^{14}\), the
same marked edge has a 20% strict advantage.
This illustrates why a uniform strict gain
cannot be inferred from one finite scale.

## Verified low entrances

At cutoffs \(B=2^{12},2^{14}\), the complete bottom
census verifies the marked entrance, exact odd
and ordinary clocks, and suffix weight. It
classifies respectively 24,960 and 99,840
odd starts across the twelve edges. The smallest
positive sample counts are one at \(B=2^{12}\)
and ten at \(B=2^{14}\). At these scales all
24 measured bottom square-height peak tails
are zero. These are finite calibration data.
Effective transfer to unspecified high scales
still needs values for the analytic constants.
[Effective lower and upper calibration](EFFECTIVE_BAND_OPTIMUM_EN.md)

## Replay

From the main repository root, run this in a subshell
to reuse precisely the same list of marked edges:

~~~sh
(
  n=notes/post_v7_research_2026-11-24/verification
  set -- --pair 27 41 --pair 41 31 --pair 31 47 --pair 47 71 \
    --pair 71 107 --pair 107 161 --pair 161 121 --pair 121 91 \
    --pair 91 137 --pair 137 103 --pair 103 155 --pair 155 233
  python3 "$n/check_partial_optima.py" --bits 14 16 --horizons 8 16 32 --cap 6 "$@" --prefix-only
  python3 -O "$n/check_partial_optima.py" --bits 14 16 --horizons 8 16 32 --cap 6 "$@"
  python3 "$n/check_antichain_optima.py" --bits 14 16 --horizons 4 12 --cap 6 "$@"
  python3 "$n/check_bottom_calibration.py" --bits 12 14 "$@"
)
~~~

## The complete excursion as a held-out scale

After the twelve-edge run, fix the entire first-descent
excursion from 27 and a single additional scale \(X=2^{17}\).
The first odd state below 27 is 23, after 37 odd steps.
All 37 marks, including weak ones, are used at this scale.
The peak cap remains \(6X\).

| Budget in odd steps | Closed optimum intervals | Strict optimum advantages certified |
| ---: | ---: | ---: |
| 4 | 0/37 | 0/37 |
| 8 | 0/37 | 2/37 |
| 12 | 37/37 | 33/37 |
| 16, 24 or 32 | 37/37 | 33/37 |

Twelve steps observe 4,665,183 odd edges counted
separately by mark. No possibly eligible candidate
is unresolved. The exact ordinary reference and
the primal/dual audit agree through all horizons.
The four exact ties are \(719\to1079\),
\(1079\to1619\), \(1619\to2429\) and
\(2051\to3077\). All first-exit cuts are nonempty.
The strict relative margins range from about
4.36% to 98.92%. The paired bottom census at
\(B=2^{15}\) covers 615,680 odd starts across
the marks. Positive labelled counts range from
one to 1,532, and all 37 measured square-height
peak tails vanish.

## Combining the marked optima at the last target

Let \(v_0,\ldots,v_m\) be a successive supplied odd
segment with nonperiodic \(v_m\). Suppose the entire
odd segment is below \(X\) and the supplied ordinary
segment fits the common cap. Write \(P(v_i)\) for
the odd predecessor set of \(v_i\), including
time zero. Its nested sets decompose
\[
 P(v_m)\setminus P(v_0)
   =\bigsqcup_{i=1}^m\bigl(P(v_i)\setminus P(v_{i-1})\bigr).
\]
Before first contact with the segment, every vertex
on a marked path remains in its own layer. After
first contact, all odd vertices through \(v_m\)
are below the band. Consequently no two band
sources in different layers are comparable before
their first arrival at \(v_m\). Capping and the
first-exit condition are unchanged by extending
each layer's paths along the supplied segment.
Raw gain is multiplicative. If \(F_i\) and \(C_i\)
are the exact layer optimum and first-exit mass,
the corresponding quantities for the union are
\[
 F=\sum_i\Omega_{v_m}(v_i)F_i,\qquad
 C=\sum_i\Omega_{v_m}(v_i)C_i .
\]
This is the finite optimization use of the
successive predecessor differences.
[Earlier harmonic trace telescoping](../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md)

The independent union replay checks a single direct
primal/dual computation at target 23 with the whole
predecessor subtree of 27 excluded. It reproduces
both transported exact sums. Of its 7,558 eligible
sources, the optimum uses 4,157 and the first-exit
cut uses 3,816. The respective raw gains are about
0.54055456 and 0.46575648, a strict advantage of
16.06% for the supplied excursion.

Positive transport factors also add the layerwise
lower and upper bounds. At budget eight the
transported lower gain is about 0.53816. Adding
the separate upper bounds for the cut is too loose
to certify strictness. The direct union bracket
has the same lower gain but an upper cut below
0.47574, so it certifies the combined advantage
already at eight odd steps. At twelve, both
routes close both intervals. The early separate
upper bounds can charge the same unknown future
fate under multiple layers. The direct calculation
uses a common unresolved terminal graph.

The bottom calibration also composes. Its first
landing below the common cutoff \(B\) is unchanged,
provided \(B\) contains the supplied segment. In
layer \(i\) its correction weight is multiplied by
\[
 \gamma_i=\frac{v_i}{v_m}\Omega_{v_m}(v_i).
\]
The odd clock increases by \(m-i\). If \(M_{i,j}\)
is the \(j\)th local weighted clock moment, the
composite moment at order \(j\) is
\[
 \sum_{i=1}^m\gamma_i\sum_{\ell=0}^j
        \binom j\ell (m-i)^{j-\ell}M_{i,\ell}.
\]
Thresholds for the measured odd peaks all exceed
the supplied segment, so these weighted tails
also add with factors \(\gamma_i\). The direct
cutoff-\(2^{15}\) census verifies the sums at
orders zero, one and two, the true correction
mean, and each of the seven peak thresholds.
It finds 7,096 marked starts among 16,640 odd
inputs and a suffix-weight mean of about 0.40649846.
These directly verified entrances can be used as
one certified set \(E\) for the clock-free finite
calibration at the common target. The proof uses
the verified entrance set and its suffixes, so the
earliest excluded vertex need only lie below the
common cutoff. Numerical error thresholds still
require the constants of the relative passage input.
[Finite calibration for certified entrance sets](EFFECTIVE_BAND_OPTIMUM_EN.md)

## Full excursion replay

From the repository root, select all marks by actual
odd iteration, and keep the resulting exact output
under the session's work directory.

~~~sh
python3 - <<'PY'
from pathlib import Path
import subprocess
import sys

notes = Path("notes/post_v7_research_2026-11-24/verification")
work = Path("work/post_v7_research_2026-11-24")
work.mkdir(parents=True, exist_ok=True)
pairs = []
parent = 27
while True:
    even = 3 * parent + 1
    target = even // (even & -even)
    pairs.extend(["--pair", str(parent), str(target)])
    if target < 27:
        break
    parent = target

jobs = [
    ("check_partial_optima.py", "excursion_27_cap6_prefix.json",
     ["--bits", "17", "--cap", "6", "--horizons", "4", "8", "12", "16", "24", "32", "--prefix-only"]),
    ("check_antichain_optima.py", "excursion_27_cap6_primal_dual.json",
     ["--bits", "17", "--cap", "6", "--horizons", "4", "12"]),
    ("check_bottom_calibration.py", "excursion_27_bottom.json", ["--bits", "15"]),
]
for script, name, arguments in jobs:
    with (work / name).open("w") as output:
        subprocess.run([sys.executable, str(notes / script), *arguments, *pairs],
                       stdout=output, check=True)
with (work / "excursion_27_union_shared.json").open("w") as output:
    subprocess.run([sys.executable, str(notes / "check_segment_union.py"),
                    str(work / "excursion_27_cap6_primal_dual.json"),
                    "--prefix", str(work / "excursion_27_cap6_prefix.json"),
                    "--bottom", str(work / "excursion_27_bottom.json")],
                   stdout=output, check=True)
PY
~~~

## One prefix graph for every mark

The earlier per-mark replays each stop at their own
target and excluded parent. Instead, stop all sources
at their first contact with any supplied odd vertex.
Contact at \(v_0\) rejects the source. Contact at
\(v_i\), \(i>0\), gives its exact layer. Until a
recorded path makes contact, every start in the
same unresolved terminal group will have the same
future contact. The finite certificate therefore
charges that group's unknown gain at most once to
the common target, regardless of the number of
marked vertices. For any individual layer the
terminal inequality still gives its upper bound,
and the confirmed first contacts give the lower
bound. The path and cap assumptions are the same
as for the exact composition above.

At \(X=2^{17}\), the shared replay from 27 closes
all 37 intervals at twelve odd steps with 126,051
distinct observed edges. The separate replays
observe 4,665,183 edges when counting repetitions
across marks. The pooled and single-target bounds
agree at every tested horizon.

## Tighter caps on the excursion from 703

Use all 51 odd edges through the first odd
descent from 703 to 157. The largest odd state is
83,501. At \(X=2^{17}\), the shared scan closes all
51 intervals at twelve odd steps under both caps.
It observes 126,036 distinct edges. A second
calculation uses the ordinary map and checks the
uncompressed primal and dual. The gains in the
last columns refer to the common target 157 with
the subtree of 703 excluded.

| Ordinary cap | Positive layer optima | Strict layer advantages | Common optimum | Common first-exit cut | Relative advantage |
| --- | ---: | ---: | ---: | ---: | ---: |
| \(5X\) | 27 | 5 | 0.35570744 | 0.31885060 | 11.56% |
| \(6X\) | 32 | 12 | 0.47477386 | 0.39435005 | 20.39% |

At the tighter cap some starts are ineligible
immediately because \(3v+1>5X\), in addition
to any later cap violations. The bottom census
at \(B=2^{17}\) for the complete mark at 157
finds 3,743 marked starts among 66,560 odd
inputs, with suffix-weight mean about 0.05599572.

A third exact check builds the pairwise comparability
graph by stepping the ordinary map. It searches
compatible subsets at the three common-terminal
fixtures, using the sum of the weights of the
remaining candidates as its branch upper bound.
The graph components contain up to 46 candidates.
Across the three fixtures it checks 101,268 search
nodes and reproduces each exact optimum and cut.
[Independent compatible-subset search](../../work/post_v7_research_2026-11-24/check_excursion_subsets.py)

From the repository root, the shared prefix
checks run without a completed reference:

~~~sh
n=notes/post_v7_research_2026-11-24/verification
python3 "$n/check_partial_optima.py" --segment 27 --bits 17 --cap 6 --horizons 4 8 12 16 24 32
python3 "$n/check_partial_optima.py" --segment 703 --bits 17 --cap 5 --horizons 4 8 12 16 24
python3 "$n/check_partial_optima.py" --segment 703 --bits 17 --cap 6 --horizons 4 8 12 16 24
~~~

The next exercise is to retain this second fixture
and both caps at higher scales \(X=2^{19},2^{20}\).
Reuse the bottom cutoff \(2^{17}\) and track the
weak marks. The shared verifier can report any
remaining intervals at a prespecified short budget.
[Exact output hashes](verification/REPLAY_RECEIPTS.json)
