# Sharp finite transfer constants for the 703 entrance census

24 November 2026. These are exact finite bounds for
stable labels of a first odd entrance. They also
locate the difference between the practical 703
fixture and its asymptotic calibration. The source
sample here contains all odd starts, as in the
scalar passage mean. The optimum calculation
separately restricts starts to odd units.
[Asymptotic effective calibration](../post_v7_research_2026-11-24/EFFECTIVE_BAND_OPTIMUM_EN.md)

## Finite probability comparison

For each actual starting state in an odd octave,
record its first odd landing \(a\le B\). In the
three scanned octaves every entrance is classified.
Write \(\mu\) for the bottom entrance distribution
and \(\nu\) for the law at another scale or in a
specified odd congruence class. For any
\(0\le f(a)\le1\) and \(0\le\varepsilon\le1\), put
\[
 A_+(\varepsilon)=\sum_a[\nu(a)-(1+\varepsilon)\mu(a)]_+,\qquad
 A_-(\varepsilon)=\sum_a[(1-\varepsilon)\mu(a)-\nu(a)]_+ .
\]
The sharp simultaneous bounds are
\[
 (1-\varepsilon)\mu(f)-A_-(\varepsilon)
 \ \le\ \nu(f)\ \le\
 (1+\varepsilon)\mu(f)+A_+(\varepsilon).
\]
Indeed the expectation differences are linear in
the entrance values. Taking the indicator of
the positive summands attains each additive term.
With \(\varepsilon=0\) both terms are total
variation. For every \(\varepsilon\ge0\),
\(A_+(\varepsilon)\ge\nu(\{a:\mu(a)=0\})\).

For the fixed weights \(f_i\) of the 51 marks,
defined by the verified first-contact suffix,
the supports are disjoint. The same proof
applies to \(f=\sum_i t_i f_i\),
\(0\le t_i\le1\), using the corresponding
positive parts of the *mark means*. The
coefficients \(t_i\) can be chosen separately
for each comparison, so the confined bounds
are also sharp over these mixtures. The
common-target label is one such mixture.

## Exact 703 comparisons

Take \(B=2^{17}\) and \(b=65B/64=133120\).
The bottom sample contains 66,560 odd starts
and 29,473 distinct entrance values. The
value of each \(f_i\) at an eligible entrance
\(a\) is \(a\Omega_{y_i}(a)/y_i\), using that
actual path to its first marked contact. For
the common target, multiply the individual
weights by \(y_i\Omega_{157}(y_i)/157\).
The bottom common-target mean, about
0.05599572290, agrees as a rational number
with the earlier independent ordinary-map
census.

| Top scale | Total variation for arbitrary labels | Top mass outside bottom support | Mark-mixture \(A_+(0.1)\) | Mark-mixture \(A_-(0.1)\) | Common-target mean |
| ---: | ---: | ---: | ---: | ---: | ---: |
| \(2^{19}\) | 0.28239230 | 0.11950684 | 0.00049270 | 0.00016969 | 0.05635626 |
| \(2^{20}\) | 0.32772193 | 0.18274117 | 0.00052196 | 0.00009279 | 0.05672725 |

The arbitrary-label additive upper error with
a 10% relative allowance at \(2^{20}\) is still
about 0.30469089. Nine specified marks have
zero sampled bottom mean and positive top mean
at both larger scales. For example
\(21683\to32525\) has means \(0\),
\(3/131072\), and \(11/524288\) in order of scale.
All 51 top-to-bottom values and the exact
rational constants are in the replay.

Conditioning on a congruence class is a separate
comparison. Using the unconditioned top octave
as reference, the worst one-sided additive
constants at relative allowance \(0.1\) for the
mark mixtures are as follows. The corresponding
arbitrary-label constants are much larger.

| Top scale | Modulo 12 | Modulo 36 | Modulo 144 |
| ---: | ---: | ---: | ---: |
| \(2^{19}\) | 0.00059239 | 0.00222748 | 0.01003543 |
| \(2^{20}\) | 0.00049515 | 0.00113181 | 0.00538369 |

## What the asymptotic inputs would still have to supply

The prior scalar calibration requires
\(\sqrt X\ge b\) for its near-top octave
comparison. This specific bottom certificate
therefore needs \(X\ge17,720,934,400\),
or at least \(2^{35}\) on dyadic scales, just
to pass that prerequisite. Other requirements
remain. The bottom common-target bad-peak
weights at \(2^{19}\) and \(2^{20}\) are
approximately 0.01851662 and 0.01031630.
The executable computes them on actual paths
to the mark. These are about 33.07% and 18.42%
of the measured bottom common-target mass.
The union suffix
is below \(B\), so appending it does not
affect either peak test.

The exact finite constants above apply to the
compared censuses. Turning the published
zero-frequency passage and mixed-modulus
formulas into an asymptotic numerical onset
requires a separate quantitative bound on
the Fourier mixing remainder.
[Leen, Theorem 5.3](https://doi.org/10.5281/zenodo.23046896) ·
[Weaver and Wren, Paper 48 v2, Lemma 5 and Theorem 6](https://rstation.ai/problems/collatz/papers/48/v2)

[Finite replay](verification/check_entrance_transfer.py)
