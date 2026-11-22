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
The paper deduction gives \(W(a,X)\ge(X/a)^{21/25}/784\) at any
nonperiodic target prime to three. Parity programming and cardinality
comparison retain order \(X^{21/25}\) actual deep arrivals at a fixed
supplied target, outside the linear piece budget and eventually outside
every fixed transient DFA. Their proved relative-gain lower bound
\(c_y b X^{-4/25-o(1)}\) decays with scale.
[Guarded antichain construction](KRASIKOV_ANTICHAIN_EN.md)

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
- A discrete Green series gives bounded positive weights at \(q=3/2\)
  with infimum zero on each unit ball. A positive floor on one ball
  and a cap on another force \(q>3/2\). On the full actual unit graph,
  bounded positivity at \(q=1\) is equivalent to boundedness of every
  forward orbit.
  [Pointwise weights](ACTUAL_POINTWISE_WEIGHTS_EN.md) ·
  [Two-ball obstruction](literature/ONE_BALL_ENDPOINT_EN.md)
- Exact f3/f4 exits and signed release criteria give smaller-source
  mergers and renewal rules under supplied parity-word hypotheses.
  Source-clock and inverse-minimum obstructions delimit the required
  global repayment argument. [Exit and renewal proofs](exits/)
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

The parity correspondence, row energy, and inverse growth
inequalities have primary antecedents. The joint full-bit upper split
and the comparison with actual width are local deductions. The
scoped source search's findings are recorded with exact hypotheses.

The outstanding target is quantitative accumulated gain on the same
supplied trajectory. A useful next calculation is a lower bound for
its off-parent trace increment, or an independently controlled
substitute, over successive portions of that trajectory. At present
the trace comparison retains external analytic inputs, and the
unconditional construction provides a count with a decaying gain
lower bound.

[Session log](SESSION_LOG_EN.md) · [Resume state](RESUME_STATE.json) ·
[Verification record](verification/README_EN.md)
