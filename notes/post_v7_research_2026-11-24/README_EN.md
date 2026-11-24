# Collatz post-v7 research continuation

24 November 2026. This packet starts from `3f97b65` on
the local branch `codex/post-v7-research-2026-11-24`.
Its main subject is the greatest homogeneous gain of an
antichain of actual odd unit sources in one comparable
height band. The target is a fixed observed odd state and
one can exclude its specified last odd parent. The
ordinary trajectory may have a physical peak ceiling.
[Session log](SESSION_LOG_EN.md) · [Restart state](RESUME_STATE.json)

## Actual finite certificates

- The exact forest recursion and the uncompressed ordinary
  replay certify the same 33 capped or uncapped optima at
  three marked pairs. The bottom census records exact
  suffix moments and peak tails. [Integer replays](EXACT_REPLAY_EN.md)
- A finite union of observed paths brackets the full optimum
  and the actual first-exit cut without completing all
  trajectories. At scale \(2^{17}\), a budget of eight odd
  steps per start proves a strict advantage over the cut
  at all three pairs. With cap \(6X\), sixteen steps close
  all three brackets. [Partial-prefix certificate](FINITE_PREFIX_BRACKETS_EN.md)
- A contiguous twelve-edge marked segment from 27 tests
  the same certificate at two additional source scales.
  Sixteen odd steps close all 24 intervals. The optimum
  strictly beats the first-exit cut in 23 cases and ties
  it in one. At a held-out scale, twelve steps close the
  intervals for all 37 edges through the first odd descent
  from 27. A single shared scan gives every optimum
  and their exact transported gain at the terminal target.
  The 51-edge excursion from 703 independently tests
  the same certificate at two different peak caps.
  [Supplied-segment pilot and full replay](SUPPLIED_SEGMENT_PILOT_EN.md)
- First-landing atoms give actual simultaneous lower bounds
  along a supplied finite segment. An upper-clock variant
  of the previous amplification gives a cap \(6X\) and
  gain \(\gg y/M\) in each dyadic octave past polynomial
  onset, using the stated extra-precision atom input. The
  nominal-radius rotation extends the construction to
  prescribed thin bands. [Moving marked targets](FINITE_MOVING_MARK_LOWER_EN.md) ·
  [Thin actual catalogues](THIN_MOVING_MARK_CATALOGUES_EN.md)

## Limiting coefficients

- The backward charge gives a monotone upper, and a true
  terminal forest and closed capped branches give monotone
  lower certificates. For an octave the resulting uncapped
  enclosure is \([0.100361351639,0.110371627413]\).
  The cap \(6X\) coefficient is in
  \([0.055941283786,0.055941296638]\).
  These are limiting, normalized quantities.
  [Backward charge](BACKWARD_CHARGE_EN.md) · [Capped model](CAPPED_CHARGE_EN.md) ·
  [Outward numerical bounds](NUMERICAL_CERTIFICATES_EN.md)
- The large-ratio limit is \(\ln(4/3)/(2\alpha_*)\), where
  \(\alpha_*\) is the full-Haar stationary unit density
  floor. The same limit holds with ordinary cap \(3RX\).
  The exact finite stationary row supplies the lower
  bound \(3.260720115336\) for this limit.
  [Saturation proof](adversarial/ASYMPTOTIC_BAND_SATURATION_EN.md) ·
  [Finite stopping certificates](SATURATION_CERTIFICATES_EN.md)
- At a thin width the deficit is governed by near-equalities
  of powers of two and three. The log-width optimum has
  upward corners and fails concavity. The high peak loss
  separates incoming and outgoing paths at the true sink.
  [Thin-band bounds](THIN_BAND_RESONANCES_EN.md) ·
  [Nonconcavity](adversarial/LOG_BAND_OPTIMUM_NONCONCAVITY_EN.md) ·
  [Peak overshoots](PEAK_OVERSHOOT_CONSTANT_EN.md)
- The general trace payoff has a sharp saturation law.
  The canonical inverse ray visits the stationary trace
  support in the sense of finite subsequential limits.
  An independent count multiplier gives a differentiable
  limit for the joint gain and count objective.
  [Saturation and inverse rays](literature/SATURATED_SINK_LAW_EN.md) ·
  [Gain versus source count](adversarial/MIXED_COUNT_AND_GAIN_EN.md)

## Trace, clocks and effective transfer

- The high first-exit trace has a first-moment law. The
  full marked band has a weak law. Uniform trace tails on
  antichains give trace-payoff limits and actual stability
  of the unique raw optimum. Central Gaussian clock
  windows multiply its asymptotic coefficient by the
  corresponding probability. [Trace law](INTEGER_TRACE_DISTRIBUTION_EN.md) ·
  [Antichain payoffs](TRACE_PAYOFF_ANTICHAINS_EN.md) ·
  [Raw optimum stability](adversarial/RAW_OPTIMIZER_TRACE_RIGIDITY_EN.md) ·
  [Clock windows](exits/CLOCK_WINDOW_BAND_OPTIMUM_EN.md)
- Exact unconditional clock labels can fail in a prescribed
  residue, even though stable labels and central windows
  transfer. Clock-free calibration uses verified low
  entrances, measured peak tails and relative transfer on
  mixed two–three residue classes. Its main constants
  are drawn from written analytic inputs.
  [Exact-label obstruction](exits/UNIFORM_STABLE_CLASS_TRANSFER_EN.md) ·
  [Finite calibration](EFFECTIVE_BAND_OPTIMUM_EN.md) ·
  [Relative residue derivation](literature/RELATIVE_RESIDUE_TRANSFER_EN.md)
- Valuation-one upward crossings isolate the obstacle to
  the full-band first moment. Under the cited positive
  predecessor density and survival law, uniform
  integrability there would exclude divergent components.
  Additional cycles remain possible.
  [Signed flux and trace tails](adversarial/TRACE_FLUX_AND_INTEGRABILITY_EN.md) ·
  [Exact fixed-mark flux](FIXED_MARK_TRACE_FLUX_EN.md)

- Within a fixed finite observed cylinder, positive
  refinements can have distinct smaller original units
  attaching at successive observed odd targets with exact
  off-parent gains. The dyadic variant permits prescribed
  scale exponents and several attachments from one narrow
  source band. [Sequential attachment](exits/SEQUENTIAL_OFF_PARENT_GAINS_EN.md) ·
  [Prescribed dyadic gains](exits/DYADIC_SCALE_OFF_PARENT_GAINS_EN.md) ·
  [Attachments before descent in expanding cylinders](exits/PREDESCENT_ATTACHMENT_CATALOGUES_EN.md) ·
  [Target-window exclusion](exits/TARGET_WINDOW_EXCLUSION_EN.md) ·
  [Later ordered return](exits/LATE_ORDERED_RETURN_AFTER_EXCLUSION_EN.md)

## Evidence and next questions

The new Lean files check finite algebra, cover inequalities
and clock guards under the pinned toolchain. The limiting
transfer, renewal and trace deductions are written proofs
using the cited analytic inputs. Numerical checks use exact
integers and rationals, including outward error bounds where
indicated. The historical external atom-audit replay stopped
at 57 of 323 modules. It has not been restarted in this study.

The immediate reproducible next experiment is to repeat
the segment and low-entrance calibration on the
51-edge excursion from 703 to 157 at higher scales,
including both peak caps and the weak marks. Practical estimates
from the relative finite theorem require numerical bounds
for the imported constants. The open analytic issues include
the full-band trace tail and the exact incoming contribution
to the first-order optimal peak loss.
[Primary-source refresh and precedence](literature/RECENT_PRIMARY_EN.md) ·
[Research audit](AUDIT_EN.md) ·
[Verification guide](VERIFICATION_EN.md)
