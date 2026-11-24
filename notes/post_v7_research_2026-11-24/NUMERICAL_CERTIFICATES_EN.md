# Numerical enclosures for the octave coefficient

24 November 2026. The values here concern the limiting
normalized optimum, not the empirical estimate obtained
by dividing a scanned optimum by an empirical basin
mean. Raw finite scans and partial-prefix certificates
have their own actual-integer replays.
[Exact actual optima](EXACT_REPLAY_EN.md) ·
[Actual partial-prefix certificates](FINITE_PREFIX_BRACKETS_EN.md)

| Ordinary cap | Odd inverse depth | Upper/lower coefficient enclosure |
|---:|---:|:---|
| \(6X\) | 24 | [0.055941283786, 0.055941296638] |
| \(12X\) | 16 | [0.080481810000, 0.080486262788] |
| \(24X\) | 16 | [0.095490474101, 0.095548780363] |
| \(48X\) | 14 | [0.100361351639, 0.102758019295] |
| \(96X\) | 16 | [0.099082186740, 0.106322272208] |
| Uncapped | Uncapped charge at 26 shortcut ticks | [0.100361351639, 0.110371627413] |

The capped computations enclose the actual stationary
coefficient by retaining two finite controls. For the
backward part, the upper charge stops the inverse tree
at the specified depth. A closed branch supplies the
corresponding lower charge. For the forward part,
the fair workload distribution is enclosed at a
finite shortcut horizon of 256 or 320. All height
cells are exact rational cuts, and the final logarithm
integrals use rational enclosures with outward rounding.

The Python inverse recursion and the C++ fixed-denominator
recursion reproduce the same 17 cells for cap \(6X\)
at depth 16. For cap \(48X\) at depth 14 they also give
the same final outward-rounded interval. The C++ scan
uses integer shifts, exact ternary residues and bounded
memory per height cell. The cap \(96X\) row used nearly
195 million explored ternary cells and a fixed horizon.
Its weaker lower bound reflects the shorter effective
backward exploration for that cap. Combining it with
monotonicity preserves the lower bound in the previous
row. For the unrestricted lower bound use the cap
\(48X\) certificate and monotonicity. The upper is the
independently replayed uncapped shortcut-charge bound.
[Capped mathematical certificate](CAPPED_CHARGE_EN.md) ·
[Adaptive Python replay](verification/capped_charge_model.py) ·
[C++ cell recursion](verification/capped_charge_cells.cpp) ·
[Outward integration](verification/integrate_capped_cells.py) ·
[Independent uncapped replay](adversarial/verification/NUMERICAL_REPLAY_EN.md)

The thin-band replay also isolates exact first-comparison
coefficients. At \(R=65/64\), the first resonant word
family has depth 12 and total gap 19. Its 31,824
words generate a maximum of five inverse candidates
per endpoint. The separate full forward residue scan
uses period 3,145,728 and gives exactly the same
ternary multiplicities. The certified unrestricted
deficit from the total raw marked mass is in
[0.000035630473, 0.000059527844]. The first depth
at relative width \(2^{-10}\) is 665 with total gap
1054, checked independently by exact powers. The
corresponding depth for width \(2^{-40}\) is
137528045312, certified by the continued-fraction
recurrence with rational logarithm bounds.
[Thin-band proof](THIN_BAND_RESONANCES_EN.md) ·
[Exact single-resonance replay](verification/check_single_resonance.py) ·
[Continued-fraction replay](verification/check_thin_band_resonances.py)
