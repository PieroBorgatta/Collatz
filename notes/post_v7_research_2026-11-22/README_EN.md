# Post-v7 research, 22 November 2026

This local session continues the 17 November checkpoint at e8c902f.
It studies relative gain in actual inverse catalogues on a supplied
odd Collatz segment. The lower constructions check positivity, odd
unit status, the exact endpoint, first arrival including time zero,
and the specified different final parent where required.

## Main results

**A linear piece bound.** Write \(M=\lfloor\log_2 v\rfloor\) for the
source-band index, \(N=\lfloor\log_2 y\rfloor\) for the observed
target-band index, and \(\ell\) for odd depth. Words with
\(3^\ell\le2^N\) are paid by quadratic ternary row energy and finite
orbit packing. On the complement the actual affine identity exposes
all \(M\) source departure bits. Each full parity word appears once in
its aligned band. A common family of allowed prefixes across all
targets controls band mass, using at most two incidences per source.
For \(K_M\) deterministic streams and
\(P_M=\lceil\log_2(4K_M)\rceil\), at most
\(\lfloor M/(2P_M)\rfloor\) pieces gives a deep bound
\((104/7)b\exp(27)\). Periodic dictionary pieces and free exponents
are examples. The deep finite inequality is checked in Lean.
The row-energy analysis and full shallow sum are paper proofs.
[Prefix theorem](PARITY_PREFIX_MASS_EN.md) ·
[Quadratic row and depth split](TERNARY_DEPTH_AND_FIXED_TOTAL_EN.md)

**Growing automata and gap caps.** Surviving prefixes of a transient
binary DFA inject into words avoiding a run as long as its number of
live states. For the full \(M\)-bit prefix, the sharp worst-case
summability threshold for cap \(\lfloor\log_2(M/(A\ln M))\rfloor\)
is \(A>2\). The note gives the exact rounded boundary refinement.
[DFA and run-rate proof](adversarial/PREFIX_DFA_AND_RUN_THRESHOLD_EN.md)

**Actual antichains outside the counted classes.** The
Krasikov–Lagarias inequalities apply to maximum antichain width in the
height-bounded shortcut inverse tree. The exact level-11 coefficient
certificate checks 59,049 inequalities at exponent \(21/25\).
Normalized rational rows give an explicit flow with first-exit leaves
in \((X,2X]\). Strict slack guarantees at least half the mass exits
by \(O(\log X)\) shortcut departures. A separate exact level-14 replay
checks 1,594,323 rows at exponent \(109/125\). After parity programming
and counting the excluded masks, this gives order \((X/y)^{109/125}\)
actual deep arrivals uniformly at supplied targets \(y\le X^{1/18}\).
They lie outside the linear piece budget and eventually outside every
fixed transient DFA. Their proved normalized lower gain
\(c y^{-109/125}X^{-16/125-o(1)}\) decreases with scale.
[First-exit cut and clock](KRASIKOV_EXIT_CUT_EN.md) ·
[Guarded antichain construction](KRASIKOV_ANTICHAIN_EN.md) ·
[Exact level-14 evidence](literature/EXACT_KL_CERTIFICATES_EN.md)

The related counted-pair construction gives gain greater than
\(b^{1/11000}\) at one target of each selected positive observed segment.
It uses Weaver's linear absorption theorem. Its words are within the
linear piece budget and its gain divided by \(b\) tends to zero.
[Protected deep construction](adversarial/DEEP_PROGRAMMED_BRANCHING_EN.md)

## Other deductions

- Under the external canonical trace and uniform unit floor, the
  supremum of guarded gain lies between half the normalized trace
  increment and a fixed multiple of it. The lower bound chooses
  finite sets with a fixed inverse depth for each actual last parent.
  [Trace comparison](CANONICAL_TRACE_SATURATION_EN.md)
- Under the Leen and Shaik inputs, comparable-height, peak-bounded
  catalogues realize a fixed fraction of \(b[d(n_J)-d(b)]\) at the
  actual targets of a supplied finite segment. They can avoid any
  prescribed common source parity masks of vanishing proportions.
  This yields a positive quantitative lower bound for positive
  increments. The increments telescope to a bounded total.
  [Off-parent density catalogues](literature/OFF_PARENT_DENSITY_CATALOGUES_EN.md)
- A bounded pointwise Green weight at \(q=3/2\) has lower floor
  \(1/(1+\ln(x+1))\). The two-ball argument excludes slower
  positive nonincreasing logarithmic floors. The proof combines
  the exact replay of the Mahler–Weaver reflected certificate
  with a tilted row bound and physical one-run growth. On the
  full actual unit graph, bounded positivity at \(q=1\) is
  equivalent to boundedness of every forward orbit.
  [Pointwise weights](ACTUAL_POINTWISE_WEIGHTS_EN.md) ·
  [Critical logarithmic floor](adversarial/CRITICAL_LOG_FLOOR_EN.md) ·
  [Two-ball obstruction](literature/ONE_BALL_ENDPOINT_EN.md)
- Four f3/f4 renewal blocks restore the companion from the original
  seed \(b-2\) with equal shortcut and odd clocks. These blocks
  compose with the earlier grammar. The guarded theorem excludes
  this enlarged infinite language for a least divergent unit.
  [Renewal proof](exits/RENEWING_CRITICAL_BLOCKS_EN.md) ·
  [Other release criteria and limits](exits/)
- The shortcut clock class \(A\le(29/28)M\) is summable under the
  finite trajectory packing, with no source-to-target height premise.
  Shaik's quantitative passage proof gives a larger upper region
  when the actual target is high relative to its source.
  [Short clock](SHORT_CLOCK_MASS_EN.md) ·
  [Polylog passage](POLYLOG_RIVAL_CLOCK_EN.md)

## Literature and the supplied-orbit boundary

All 37 prior source records were revisited. Weaver's paper 202/v1
gives counterfamilies to the archived uniform sibling comparison
conditional on its fixed-total atom and uniform passage inputs.
The \(t=1\) family meets both nonreturn guards and its absolute
densities tend to zero. The sibling comparison restricted to each
fixed positive absolute density threshold is equivalent to excluding
unbounded forward orbits, using individual predecessor density
positivity and Valbuena's finite-seed filter.
[Revision survey](literature/RECENT_PRIMARY_RESULTS_EN.md) ·
[Sibling dependency audit](literature/SIBLING_COMPARISON_DEPENDENCIES_EN.md) ·
[Thresholded comparison](DENSITY_THRESHOLDED_SIBLINGS_EN.md)

Sultanow's author repository revision v4j states a uniform
translational decorrelation conjecture. The exact two-arm carry
identity and persistence of geometric cylinders give a counterexample
at that version. The separate energy conjecture retains an unresolved
exact-total near-resonance count.
[Pinned source and counterexample](literature/SULTANOW_CORRELATION_EN.md)

The parity correspondence, row energy, and inverse growth
inequalities have primary antecedents. The joint full-bit upper split
and the comparison with actual width are local deductions. The
scoped source search's findings are recorded with exact hypotheses.

The next task is to quantify the peak cutoff and error of the
density-marked construction along the same supplied path, then
compare its realized gain with the exact weighted optimum at that
cutoff. A finite inequality reduces the onset to a scalar marked
clock count and an explicit adjacent-coalescence fraction.
Under the canonical trace and floor the total of the off-parent
increments is already bounded, so those inputs also delimit what an
accumulated-gain argument can yield.
[Finite onset test](QUANTITATIVE_MARKED_ONSET_EN.md)

[Session log](SESSION_LOG_EN.md) · [Resume state](RESUME_STATE.json) ·
[Verification record](verification/README_EN.md) ·
[Final audit](FINAL_AUDIT_EN.md)
