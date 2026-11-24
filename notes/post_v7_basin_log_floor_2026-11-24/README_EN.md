# Critical inverse weights, basin routing and observed gain

24 November 2026. Local continuation on `codex/post-v7-research-2026-11-24` from `e0f4c19`. The opening inspection was at 17:49:48 CET and the session deadline was 18:30 CET. The tracked working tree was clean at the opening, and `work/` already contained untracked material.

## Results and scope

| Result | Evidence |
| --- | --- |
| The critical floor is exactly \(O(1/t)\) for bounded weights and \(o(1/t)\) for decaying weights on any nonempty inverse-closed odd-unit domain. This includes the basin of \(5\). The sharp lower order of the power floors occurs at \(\gg X^{1-\varepsilon}\) points in each sufficiently large factor-four band. | [Paper proof](BASIN_LOG_FLOOR_EN.md). Uses the prior local Green-sum bound and Weaver–Wren Theorem 8, plus Lemma 7 for abundance. [Independent fixed-root route](INDEPENDENT_HEIGHT_EN.md) uses different external results. |
| The reciprocal mass of fork sides in one dyadic interval is at most \(16\,3^{-k}2^{-L}\). Along an observed segment the fork contribution is summable with linear connector odd depth, or with a length lower bound slightly above \(\log_2\log_2 z\) at the source. | [Paper progression and mass proofs](FORK_MASS_EN.md) and [connector-depth extension](DEPTH_EXTENSION_EN.md). Six finite steps are checked by [Lean](verification/ForkMass.lean). |
| The bounded-depth order \(L2^{-L}\) is attained at a fixed mark by actual off-parent antichains, with the two classes fixed. Achieving constant gain for one length needs depth and a number of occupied dyadic bands of order \(2^L\). The source-binade summability condition \(\sum_M2^{-\lambda_M}<\infty\) is sharp when comparable sources are allowed. | [Sharpness](SHARPNESS_EN.md) uses the analytic offset floor. [Unrestricted cuts](UNRESTRICTED_CUTS_EN.md) use the older raw exit-residue law. [Quantitative cuts](QUANTITATIVE_CUTS_EN.md) give the matching bounds and counterexamples using the suffix-guarded packets. |
| One supplied moving root has many actual first arrivals at explicit relative height and clock. A suffix restriction gives a common inverse first-exit antichain with controlled physical peak and comparable counts at every allowed ternary precision. The same construction gives a new derivation of \(R_4(X)\gg X^2\) under unboundedness. | [Routing packets](ROUTING_PACKETS_EN.md) use Lemma 7 of Weaver–Wren. [Suffix-guarded packets](SUFFIX_GUARDED_PACKETS_EN.md) use that paper's separate transport and joint mixing estimates. |
| The packet count recovers a pointwise lower predecessor bound and therefore excludes nonsummable relative gain for the full v7 guarded antichain class. | [Gain deduction](OBSERVED_GAIN_EN.md). Both the predecessor bound and the antichain obstruction have earlier proofs. The clock-free conclusion uses the external offset floor. |
| A bounded number of exponents larger than one cannot achieve linear valuation cost at arbitrarily high ternary precision near the anchor \(-1\) from a fixed root. | [Paper obstruction](SPARSE_ROUTE_OBSTRUCTION_EN.md) uses the \(S\)-adic Subspace Theorem and \(S\)-unit equation finiteness. |
| The basin of \(5\) contains explicit routed forks. Separate searches check valuation minima and height minima at finite precision. | [Executable results and commands](FINITE_CHECKS_EN.md). |

Here \(k\) is the precision of the chosen side-source class, \(L\) the number of exponent-one layers, and \(t=\ln(x+1)\) in the floor question. Bounded-depth mass estimates concern the actual homogeneous gain, whereas the critical floor is a positive-operator problem with normalization \(q=3/2\).

## Reproduce the local evidence

Run the numerical commands in [Finite checks](FINITE_CHECKS_EN.md) from the repository root. Run the standalone Lean source in the repository's pinned Lean 4.29.1 environment, with Mathlib at `5e932f97dd25535344f80f9dd8da3aab83df0fe6`.

```sh
cd lean
lake env lean --threads=1 ../notes/post_v7_basin_log_floor_2026-11-24/verification/ForkMass.lean
```

The checked declarations in `CollatzShadowing.ForkMass` are `backbone_height`, `side_progression`, `progression_reciprocal_bound`, `reciprocal_spacing_sum`, `odd_exponent_weight_sum`, and `finite_fork_band_budget`. In particular the last theorem checks the constant \(16\) when combining all progression contributions in any finite exponent truncation. The axiom reports contain only `propext`, `Classical.choice`, and `Quot.sound`. The limit or union on physical sources, transfer to the observed spine, optimal order and all routing claims are paper deductions. The previous [Green-sum and nonfair row audit](../post_v7_log_floor_v8_audit_2026-11-24/AUDIT_EN.md) has its own exact finite certificates and Lean statements.

The primary routing input is Weaver and Wren, *Hierarchical Syracuse renewal and linear valuation budgets for modular routing*, rStation Paper 48 v2. The downloaded manuscript body is 54,363 bytes with SHA-256 `1eb8470e4b24bd1977d1f483d451f42c83d5923b513ae5a6e4157d80c4f5e83c` at inspection. The principal dependencies are Theorem 8 for root-uniform linear routing, Lemma 7 for abundance, and Theorem 6 with equations (70)–(75) for the suffix-filtered packets. The analytic proofs of these external statements have no local Lean verification. [Pinned manuscript](https://rstation.ai/api/v1/papers/collatz_48/versions/2/download)

The alternate route uses Wren's Paper 10 v3, Theorem 2, Proposition 3.3 and Remark 3.3′, together with Leen's *Quantitative synchronization of Collatz trajectories*, Theorem 1.5. The inspected source hashes are `9fea83d6e406ff6b50ead98a9151ef520dcaafebcadd233d621ac2e81fc94e89` for Paper 10 and `2dd65fc17137f55d49d6cc9dc283660b524368a43182dc4a52901d12cd5056bd` for Leen's TeX. Leen reports author-side Lean verification of the synchronization input in an unpublished development. The fixed-root consequence is a local paper proof. [Wren source](https://rstation.ai/api/v1/papers/collatz_10/versions/3/download) · [Leen source](https://zenodo.org/api/records/23268755/files/gao-tao-coalescence.tex/content)

## Review record

The verification pass began at 18:05 CET. It reproduced the six new and eleven previous Lean declarations with their axiom reports. It also rebuilt the pinned Lean library successfully in 3,404 jobs and replayed the finite first-arrival multiplicity declaration. The two tilt implementations recomputed the rational margins, including `199386467541/200000000000` for \(z=103/200\). The finite inverse search replayed 74 and 114 witnesses at cost caps 48 and 72, respectively, with independent forward witness checks and a separate exhaustive search through cost 24. Independently, the forward progression scan found the smallest-height witness for each of the 500 tested precisions. The packet and stopping scripts ran 937 offset checks, 24 asynchronous first-meeting checks and the overlapping-stop comparison over 17,496 ternary roots.

The existing \(R_4\) forward and reverse enumerations agree, including tree size 90 and 34 filtered ordered pairs at \(X=2^{14}\). They reproduce the two threshold cases at \(X=31312,31313\), and the first meeting \(979578623\) with low counts \((8,11)\) at \(2^{32}\). The seven published PDF hashes and the 14 arithmetic checks for the published v7 paper also pass. Run the following from the repository root.

```sh
python3 -B notes/post_v7_basin_log_floor_2026-11-24/verification/check_routing_packet_arithmetic.py
python3 -B notes/post_v7_basin_log_floor_2026-11-24/verification/check_overlapping_stop.py
python3 -B scripts/r4_exit_pairs.py check
python3 -B scripts/check_r4_families.py
python3 -B scripts/check_published_pdfs.py
python3 -B scripts/check_v7_paper_certificates.py
```

## Manuscript choice

The audited full-graph floor criterion and the explicit Green-sum construction are the core candidate for v8. The basin extension is a natural separately attributed corollary. The fork gain results explain why the logarithmic construction does not supply a nonsummable guarded v7 allocation. Keeping the current research note as a companion makes its extra dependencies inspectable. A next mathematical step is a proof of the basin height bound using elementary inverse arithmetic or a fully checkable version of a routing estimate. The bounded-non-one obstruction rules out any proof using a fixed number of long exponent-one runs connected by single exponents. Further work on v7 would need a different certificate or a different weighting, since the external predecessor bound already rules out divergence of the stated guarded gain total.
