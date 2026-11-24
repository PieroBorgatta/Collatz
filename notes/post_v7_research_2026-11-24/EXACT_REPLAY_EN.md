# Exact finite optima at the three marked replay targets

24 November 2026. The graph uses the actual first arrival
at the nonperiodic target, including the specified distinct
last odd parent. Candidates are odd units in \([X,2X)\);
the optional cap is an actual ordinary peak of at most
\(6X\). The calculations compare with the same first-exit
layer as in the previous replay.

The accelerated forward calculation finds the nearest
later band vertex for every candidate and applies the
finite weighted forest recursion. Its output includes an
attaining antichain and nonnegative dual charges. A
separate ordinary-map scan checks the entire candidate
set and gain weights, the first odd exit layer, the
witness's incomparability, and the coverage inequality
for the charges on the uncompressed orbit closure. This
proves exact finite optimality. The costs are summed as
dyadic rationals. The modular denominator argument shows
the positive raw optimizer is unique.
[Charge certificate](BACKWARD_CHARGE_EN.md) ·
[Checked finite summation lemma](verification/AntichainCharges.lean) ·
[Replay source](verification/check_antichain_optima.py) ·
[Uniqueness and stability](adversarial/RAW_OPTIMIZER_TRACE_RIGIDITY_EN.md)

Eighteen uncapped cases use \(X=2^M\),
\(M=9,11,13,15,17,19\), for three supplied
\((p,y)\) pairs. Fifteen capped cases use the same pairs
through \(M=17\). The rows together cover 1,310,208
odd-source positions before the unit restriction, with
some repeated positions across configurations. The table
reports rounded ratios for the largest tested scales.
The receipt retains exact numerators and denominators.

| Excluded \(p\) | Target \(y\) | Uncapped optimum / first exit at \(2^{19}\) | Peak \(6X\) optimum / first exit at \(2^{17}\) |
|---:|---:|---:|---:|
| 3 | 5 | 2.269863 | 1.164232 |
| 13 | 5 | 2.278245 | 1.157921 |
| 31 | 47 | 2.374872 | 1.177982 |

The same calculation checks the earlier medium-clock
forest across the selected horizons. It checks the
short links by direct shortcut replay and verifies the
loss inequality using the observed weighted late-high
set. The medium-clock optima can lie on either side of
the target optimum when the peak filter is truncated.
For \((p,y)=(3,5)\), \(X=2^{17}\) and cap \(6X\), four
shortcut steps give an excess of about 9.73 percent and
twelve give a deficit of about 1.92 percent.
This motivated the separate monotone backward upper
and true-terminal lower constructions.

The pure backwards model independently computes finite
ternary sums. Its first five horizons were cross-checked
against direct actual integer reverse paths on 308
residue/height probes. At \(J=14\) the exact log
enclosure gives \(K(2)\le0.112447157696\).
The arbitrary-band model and the exact integer scans
answer distinct finite questions. Dividing an empirical
optimum by an empirical weighted density does not
certify a limit coefficient.
[Backward model replay](verification/backward_charge_model.py)

## Exact bottom input

For each target pair and \(B=2^{12},2^{14},2^{16}\),
the bottom calibration scan uses \(b=65B/64\).
It classifies every odd source in \([b,2b)\) and all
odd entrances at or below \(B\). The nine scans include
131,040 odd-source positions and do not leave an
unresolved bottom source. For each row it records the
three exact sums for the suffix weight and its first
and second odd-clock moments. The actual full gain and
clock are checked against the recorded entrance and
suffix. Separate ordinary-map replay checks all nine
source classifications, weights' clock inputs and odd
peaks. The verifier reports weighted peak tails at six
dyadic multiples of the bottom endpoint and at \(b^2\).
All nine measured tails vanish at \(b^2\). At \(B=2^{16}\)
the three actual maximum marked odd peaks are
827370449, 827370449, and 46157525, respectively.
This supplies the finite input used by the effective
theorem, whose imported constants still need
numerical values for a practical top-scale guarantee.
[Bottom replay](verification/check_bottom_calibration.py) ·
[Finite calibration theorem](EFFECTIVE_BAND_OPTIMUM_EN.md)

The same exact reference is used by the partial-prefix
certificates, including a separate upper bound on the
first-exit cut even when some starts remain unresolved.
[Partial-prefix certificates](FINITE_PREFIX_BRACKETS_EN.md)

## Broad finite bands under a common peak ceiling

An exhaustive capped state-space graph allows a separate
broad-band calculation. For upper band endpoint \(Y\) and
ordinary cap \(3Y\), a path whose target lies below \(Y\)
cannot continue after encountering an odd state at least
\(Y\) without breaking the cap. All allowed odd outgoing
edges are thus known in a finite interval. A path either
hits a fixed marked or rejected state, exits the cap, or
repeats a state and is rejected. No unresolved orbit
above the cap is extended.

The retained marked candidates enter the optimization
as the ceiling increases past their observed peak. In an
antichain forest, activating a vertex changes the local
best by the corresponding change of a maximum. Propagate
this nonnegative increment only along its unique parent
chain. Inactive vertices have zero own gain and can
still transmit increments from active descendants.
The independent ordinary-map optimum agrees at the
four smaller ceilings for every marked target.

For example, with lower endpoint \(2^{11}\), ceiling
\(2^{19}\) and common cap three times that ceiling,
the exact optimum-to-cut ratios for the three pairs
are approximately \(5.72130,15.58443,4.19796\),
with 97117, 47627 and 9420 eligible vertices.
The cut denominator is the actual first exit above
\(2^{11}\) in the same capped region. These ratios
concern a fixed, much wider finite band.
[Exact nested capped replay](verification/check_broad_capped_optima.py)

## Exact residue calibration of the high first exit

The first-exit cut in a dyadic octave automatically
satisfies the ordinary cap \(6X\). Its first odd image
is at most \(6X-2\), and every later odd predecessor
is below \(X\). Independent capped and uncapped ordinary
replays give identical cut members and weights for all
15 tested rows. This identity concerns the first-exit
baseline, while later comparisons can change the
optimal antichain under the cap.

At \(X=2^{19}\), the exact reciprocal-weighted cut
histograms have total variation distance from uniform
unit residues modulo 81 of approximately 0.006450,
0.017045 and 0.050384 for the three marked pairs.
On the same data the exact stationary row test
\(v\mapsto\rho_4(v)\) has means 1.500360, 1.513841,
and 1.538042, compared with the unit-Haar mean 1.5.
These are exact finite observations before decimal
rounding. The program evaluates the finite stationary
row rather than estimating the integer canonical trace.
[Exact cut residue calibration](verification/check_cut_residue_calibration.py)
