# Verification record

All commands used the pinned Lean 4.29.1 toolchain where
applicable. Compiled modules used the existing pinned
import artifacts. The external 57/323 audit was not
restarted. The named analytic inputs were checked at
their paper interfaces in this session.

| Check | Outcome |
|---|---|
| check_marked_anchor.py | Independent odd-to-odd and ordinary replay agree on 93,600 sampled starts. The normal and optimized Python receipts agree. |
| check_first_exit_mass.py | Forward and inverse calculations agree exactly on all cut counts and dyadic raw gains in three target pairs, five cutoffs each, three bands per cutoff. The forward scans cover 1,833,216 starts with repetitions across experiments. |
| check_lindley_profile.py | Independent exact distributions agree at lengths zero through eight. The 320-step exact recurrence and rational infinite-tail bound bracket the workload moment. |
| MarkedFirstHit.lean | Four named declarations checked. |
| FiniteClockSelection.lean | Three named declarations checked. |
| ShortComparison.lean | Two named declarations checked after resolving an unavailable tactic and correcting an equality orientation. |
| ClockHeightArithmetic.lean | Two arithmetic declarations checked. |
| SignedCompanionBudgets.lean | Four named declarations checked. A separate receipt records its hashes and axioms. |

The executable replays are finite checks. The first-exit
trace law, height-band asymptotic optimum and phase law
have paper proofs using the cited inputs. Their scope
does not follow from the finite scans.

Receipts under the dated local work directory have the
following SHA-256 digests.

| File | SHA-256 |
|---|---|
| marked_anchor_exact.log | a22f1bf7575c06f8d3756acaac78eda92eab0bb848194fefad6f4b36af4a329f |
| first_exit_mass_exact.log | 10fdd37a154416cf76a994170690719af8e601f7a9336df6d98443618d8d2fed |
| lindley_profile_exact.log | 05b066f0763d62d34e37b228d9372ebcd92c396219b2ae49ebb7a93304a9f73a |

The published PDF hash check passed for every version
from v1 through v7. The standalone source checkout
was clean at 8960565 at the opening and closing checks.
