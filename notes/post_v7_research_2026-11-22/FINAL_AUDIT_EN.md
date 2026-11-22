# Final proof and evidence audit

22 November 2026. This audit records checks of the main results
obtained during the timed session. The reviews cited below are
independent readings by session collaborators. The arguments remain
available for human review.

| Result | Mathematical and verification scope | Evidence |
|---|---|---|
| Actual source-prefix mass | Paper upper theorem. Named Lean steps include the exact dyadic band bijection, guarded full departure word, finite weighted tag bound and actual stream decoding. The shallow sum uses the attributed orbit packing estimate and a paper quadratic row argument. The run cap is sharp in the fair-prefix model. | [Main proof](PARITY_PREFIX_MASS_EN.md), [independent audit](adversarial/MAIN_MASS_PROOF_AUDIT_EN.md), [Lean receipt](verification/LEAN_RECEIPT.json) |
| Actual off-parent antichains | Paper deduction from exact modified Krasikov rows. The level-11 certificate covers 59,049 rows, the level-14 independent replay 1,594,323 rows. True shortcut first-exit cuts have capacity and a logarithmic clock. Grafting and depth and mask deletion give the uniform window \(y\le X^{1/18}\) at exponent \(109/125\). | [Physical cut](KRASIKOV_EXIT_CUT_EN.md), [guarded graft](KRASIKOV_ANTICHAIN_EN.md), [coefficient replays](literature/EXACT_KL_CERTIFICATES_EN.md) |
| Critical pointwise floor | Paper upper and lower arguments on actual unit states at \(q=3/2\). Exact replay checks the 27 reflected Lyapunov rows, eight initial profiles, 2,187 reflected initial representatives and the rational tilt. The reflection and maximum induction then prove the finite inputs for interpolation. | [Logarithmic floor proof](adversarial/CRITICAL_LOG_FLOOR_EN.md), [integer checker](verification/check_critical_log_floor.py), [two-ball obstruction](literature/ONE_BALL_ENDPOINT_EN.md) |
| Matched-clock exits | Four critical blocks return to the synchronized state from the original \(b-2\), preserving both clocks. The new infinite language follows by paper induction. The local affine identities, odd counts and release characterization have separate Lean checks. | [Renewal](exits/RENEWING_CRITICAL_BLOCKS_EN.md), [exit receipts](exits/verification/) |
| Realized density increments | Conditional paper construction from Leen's arithmetic-progression and terminal-label laws and Shaik's quantitative path bounds. It gives peak-bounded, prefix-free, different-parent arrivals realizing a fixed fraction of \(b\) times a supplied finite segment's predecessor-density increment. The independent audit checked the limit order, unit selection by CRT, comparison rank and cross-target disjointness. | [Density-marked catalogues](literature/OFF_PARENT_DENSITY_CATALOGUES_EN.md), [finite onset test](QUANTITATIVE_MARKED_ONSET_EN.md) |

The row transfer, stream budget, and Green proof are deductions
using stated mathematical inputs and exact finite computation as
indicated. The ordinary limit laws for the density-marked
construction remain external written results. The earlier external
formalization stopped after 57 of 323 modules, before its target.
The present local checks reused pinned compiled dependencies
and audited 50 named declarations in 21 modules. The counts
are 29 in the main verification lane, 12 in exits, and nine
in adversarial arithmetic. Their axiom reports collectively
use only the three standard Lean axioms recorded in the
receipts.
[Main receipt](verification/LEAN_RECEIPT.json) ·
[Exit receipts](exits/verification/) ·
[Adversarial receipt](adversarial/verification/LEAN_RECEIPT.json)

## A finite gain test and its limits

The first-exit replay checks 988 cutoff leaves and their rational
capacity exactly. A separate bounded-tree dynamic program studies
the actual **weight** objective. At every allowable source of a
bounded inverse tree, compare the singleton weight one with the
sum of optimum descendant weights, multiplied by their incoming
homogeneous factors. For an inadmissible node only the latter can
contribute. Cutting at a node and taking a descendant are mutually
exclusive by inverse-prefix freedom. The recurrence is exact by
induction from the finite tree's leaves.

On the first six observed odd targets from each of 27 and 47, the
probe removes the observed parent branch at its actual odd edge.
Source heights are in \([2^{M-2},2^M)\) and path peaks are strictly
below \(2^M\), for \(M=14,16,18\). It keeps only deep arrivals.
The two-stream comparison uses \(1^\infty\), \(10^\infty\) and
\(\lfloor \lfloor\log_2 v\rfloor/6\rfloor\) pieces. The realized
paths, final parents, distinct sources across target budgets and
total exact weights were checked after recovering the optimum.
An independent forward census recreated the eligible source
poset and computed the exact same 72 target optima. It used
an explicit segmentation dynamic program for the mask in
place of the backward replay's direct stream parser.
The table gives rounded gain divided by the initial seed.

| Seed | Peak exponent | All deep | Outside the two-stream mask |
|---:|---:|---:|---:|
| 27 | 14 | 0.015620 | 0.015620 |
| 27 | 16 | 0.016710 | 0.016710 |
| 27 | 18 | 0.015675 | 0.015675 |
| 47 | 14 | 0.006141 | 0.006141 |
| 47 | 16 | 0.007973 | 0.007973 |
| 47 | 18 | 0.008859 | 0.008850 |

These finite maxima do not constrain the infinite orbit problem.
The general cardinality-to-gain approach still fails to give a
useful accumulated lower estimate. Its guaranteed mass at
target \(y\) is proportional, up to the programming loss, to
\(b y^{-\gamma}X^{\gamma-1}\le b/y\). Reciprocal heights are
summable along the observed injective segment, uniformly in its
length. Under the reciprocal-cut result, pushing a full
conserved power capacity close to exponent one forces the
capacity prefactor to grow at least as \(1/(1-\gamma)\).
Optimizing the resulting count-to-reciprocal proxy at height
\(X\) gives at best \(O(1/\ln X)\). The density-marked
approach can produce positive relative gain on a fixed
supplied segment with positive density increment,
but gives a telescoping quantity bounded in total. The protected
one-target construction uses varying seeds and is subject to its
separate count and clock guards.
[Reciprocal-cut and prefactor argument](adversarial/ACCELERATED_RECIPROCAL_CUTS_EN.md)

| Work-only artifact | SHA-256 |
|---|---|
| [weighted_segment_probe.py](../../work/post_v7_research_2026-11-22/weighted_segment_probe.py) | 73fc8e7d2d59bd2f256872c642ff9a9c6edc224e9199dbee419b84097b0d31b2 |
| [weighted_segment_probe.log](../../work/post_v7_research_2026-11-22/weighted_segment_probe.log) | e8c04255fd5f8e98f6aeaa28e1fd684791d0d4c6b788e04b358617345a952467 |
| [replay_weighted_segment_forward.py](../../work/post_v7_research_2026-11-22/replay_weighted_segment_forward.py) | 0e23a1dec3f4fb95345a9c09a854efcdf891787750e2d64a816414e945d7db6b |
| [weighted_segment_forward.log](../../work/post_v7_research_2026-11-22/weighted_segment_forward.log) | 4e8dc2d411a4ec71af5a2f4c9485cf36b0d20775008e73654337d9c7c3aa3f5d |

## Literature and next comparison

The review covers the earlier index and newly dated primary
updates. Weaver's paper 202/v1 challenges the exact archived H
under its analytic inputs. Its examples have vanishing absolute
density, and the positive-density version has the separate
bounded-orbit equivalence. Sultanow's v4j translational
decorrelation assertion has an explicit counterexample, while
the distinct exact-total energy question remains open. The
prior row bounds, first-hit theory, inverse flow framework and
renewal precedents are credited in the individual notes.
[Primary survey](literature/RECENT_PRIMARY_RESULTS_EN.md) ·
[Thresholded H](DENSITY_THRESHOLDED_SIBLINGS_EN.md) ·
[Correlation counterexample](literature/SULTANOW_CORRELATION_EN.md) ·
[Inverse count precedents](adversarial/KRASIKOV_PRECEDENTS_EN.md)

The next comparison is at a common finite peak along one
supplied segment. Quantify the scalar marked clock count
and the finite coalescence error in terms of its off-parent
increment, then compare with the exact weighted optimum. A uniform
quantitative entrance estimate must address all targets of the
same observed path. The sublinear power certificate alone
cannot supply such a mass bound. If the canonical trace and
uniform floor are assumed, the total cut supremum is already
bounded by a multiple of \(b\).
[Canonical trace comparison](CANONICAL_TRACE_SATURATION_EN.md) ·
[Finite onset test](QUANTITATIVE_MARKED_ONSET_EN.md)
