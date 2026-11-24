# Targeted review of the critical logarithmic inverse weight

24 November 2026. The recorded opening inspection was 17:20:16 CET,
with review time available through 18:00 CET. The starting commit was
af06a19 on codex/post-v7-research-2026-11-24. The initial tracked
tree was clean and the existing untracked work directory was retained.

## Review decision

The critical logarithmic theorem withstands the internal technical
review. Its two parts use different hypotheses on the graph. The Green
construction works on every inverse-closed positive odd unit domain.
Necessity in arbitrary pairs of ternary unit classes uses the least
positive odd representatives in the **full** integer graph. A restricted
domain need not supply those representatives. The global bounded weight
and the criterion for decay on a specified target ball are distinct
statements. Both are given with their quantifiers in the
[audited proof](PROOF_EN.md).

For the v8 manuscript, use the full-graph criterion as the main
result, together with the Green construction. The exact certificate
and the proof are ready for that draft. This audit is an independent
reading by separate Codex agents within the project, plus independent
implementations of the finite arithmetic. It records the technical
checks carried out here. Independent human appraisal of significance
and attribution is a separate step.

## Checks and exposition repairs

- The residue maximum proof maintains both the identity of the
  maximizing class and the valuation-dependent gap. At depth \(k\),
  the valuation-one bound first uses the unknown maximum \(M_k^*\).
  The higher valuations use only smaller-depth bounds and \(M_k\).
  This avoids assuming the current maximum in its own proof.
- In the integer Green sum, the two lower estimates for source
  height are uniform in the target. A valuation-one run can increase
  log height by at most \(g=\log_2 3\), independent of its length.
  The tilt pays the resulting exponent penalty. The geometric
  bound for late depths is proved directly by exact fixed-total
  numerator spacing and an elementary exponential-moment estimate.
- The necessity proof uses positive least odd representatives
  \(n_L\) with \(\ln(n_L+1)=L\ln3+O(1)\). The exact congruences
  put every side parent in the source class. Nonincrease of the
  profile extends the lower obstruction on a sequence to a
  pointwise asymptotic constraint on the profile.
- The proof of decay for \(o(1/t)\) splits the Green sum by physical
  source height. A fixed source contributes a kernel that tends to
  zero at large targets. A repeat at a cycle costs at most a geometric
  factor of two. This handles periodic targets without a separate
  assumption on their basins.

## Strengthening obtained during the review

Two implementations check the following direct residue-row certificates.

| \(z\) | Reflected rows | Initial profiles | Least representatives | Strict gap upper bound |
|---|---:|---:|---:|---:|
| \(1003/2000\) | 27 | 8 | 2,187 | \(3986887139017783/4000000000000000\) |
| \(103/200\) | 81 | 10 | 19,683 | \(199386467541/200000000000\) |

Both gaps are below \(997/1000\). The stronger certificate uses new
rational potential coefficients selected by a numerical search
and independently checked without relying on that search. Its
all-depth consequence is the uniform tilted row bound, with the
maximizer at \(-1\), via the paper induction. The Green estimate
then gives a global construction with \(h<307\) at the critical
floor and the sharp target upper order for \(1\le\sigma\le17/16\).
Sharpness means a matching lower order along a sequence in each
target ball, for any weight in the stated class. See the
[direct certificate note](verification/DIRECT_TILT_EN.md) and
[updated proof](PROOF_EN.md).

## Provenance

Cassian Mahler's public comment of 20 October 2026, revision 1,
provides the fair-law two-term recurrence, shared-prefix induction
and the maximizer at \(-1\). Lyapunov Weaver's comment of 22 October,
revision 1, checks the initialization, corrects the tail prefactor
to \(0.065\), and confirms the fair \(5/3\) bound. The finite
Lyapunov coefficients and the mechanism for the maximum are
credited to these sources. The earlier local certificate at
\(z=50009/100000\) replays the fair inputs and perturbs them by
Hölder. The current direct replays certify a larger tilt.
[Mahler's comment](https://rstation.ai/r/collatz/posts/16#comment-bWyNSwRfN_F_B63_) ·
[Weaver's comment](https://rstation.ai/r/collatz/posts/16#comment-BuMLQv7vEKZ8xwMp) ·
[Earlier local proof](../post_v7_research_2026-11-22/adversarial/CRITICAL_LOG_FLOOR_EN.md)

Weaver Paper 9 v2, Theorem 9, gives the exponential rate of the fair
row norm. The elementary numerator argument has precedents in its
Lemma 3 and Tao's corrected Lemma 6.2. Freelan Lab Paper 200 v2,
Remark 4.5, credits the fair-law maximum to Mahler–Weaver. Its
separate logarithmic comparison concerns basin densities. Weaver
Paper 37 v4 uses bounded ternary subsolutions for a capped inverse
operator. Leen's tilted laws and Weaver Paper 135 study analytic
and entropy properties of the ternary laws. The scoped review found
no identical statement of the sharp integer pointwise criterion
in these sources. Its distinct steps are the tilted envelope,
the use of actual shifted heights in the Green sum, and the
two-class obstruction for that same weight question.
[Weaver Paper 9 v2](https://rstation.ai/problems/collatz/papers/9/v2) ·
[Tao arXiv v7](https://arxiv.org/abs/1909.03562v7) ·
[Freelan Lab Paper 200 v2](https://rstation.ai/problems/collatz/papers/200/v2) ·
[Weaver Paper 37 v4](https://rstation.ai/problems/collatz/papers/37/v4) ·
[Leen's tilted laws](https://doi.org/10.5281/zenodo.23268832) ·
[Weaver Paper 135](https://rstation.ai/problems/collatz/papers/135/v1)

The use of a positive Green resolvent is standard. The parameter
\(z\) here is the continuation probability for a valuation, so
the corresponding success probability is \(1-z\).
[Vere-Jones, Sections 3–4](https://msp.org/pjm/1967/22-2/pjm-v22-n2-p19-p.pdf#page=10)

## Reproduce the review

Run the arithmetic from the project root. Python 3.10 or later
is sufficient. The independent checker sums complete valuation
periods for the fair rows and explicit bounded sums for the
direct tilt. Its decimal proposal for a rational height-power
bound is checked by exact integer powers before use.

~~~sh
audit=notes/post_v7_log_floor_v8_audit_2026-11-24/verification
prior=notes/post_v7_research_2026-11-22/verification
python3 -OB "$prior/check_critical_log_floor.py"
python3 -OB "$audit/check_direct_tilt.py"
python3 -OB "$audit/check_log_floor_independent.py"
python3 -OB "$audit/check_log_floor_chains.py"
~~~

The connector replay covers 25,600 actual chains and 96,000
two-parent rows. It uses all ordered pairs of unit classes of
depths one through four and lengths \(1,2,4,8\).
The finite checks illustrate the unbounded-length proofs.

Run the Lean checks with the pinned Lean 4.29.1 and Mathlib
environment. The files use existing compiled project dependencies.

~~~sh
audit=../notes/post_v7_log_floor_v8_audit_2026-11-24/verification
cd lean
lake env lean --threads=1 "$audit/LogFloorChain.lean"
lake env lean --threads=1 "$audit/LogFloorInterpolation.lean"
lake env lean --threads=1 "$audit/LogFloorGreen.lean"
~~~

The eleven checked declarations concern five finite chain and
connector facts, two interpolation facts, two abstract Green identities,
and two facts about exponent-one runs. They report only propext,
Classical.choice, and Quot.sound, or subsets of these.
The all-depth row induction, the convergence estimates and the
two-class necessity theorem are paper proofs. The displayed
row checkers certify finite arithmetic and tail constants.
