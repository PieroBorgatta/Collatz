# Finite marked catalogues in a prescribed thin physical band

24 November 2026. The nominal radii in the earlier
finite-entry amplification follow an irrational rotation.
Keeping the rows whose radii fall inside the desired band
gives an actual first-exit antichain at a prescribed ratio
below two. The argument permits a slowly decreasing relative
width. It uses the same bounded-real fixed-total atom
lower bound with additional ternary precision.
[Previous finite-entry amplification](../post_v7_research_2026-11-22_continuation/FINITE_ENTRY_AMPLIFICATION_EN.md) ·
[Near-scale actual entrances](FINITE_MOVING_MARK_LOWER_EN.md)

Fix a positive odd nonperiodic unit target \(y\) with
specified odd parent \(p\), and let \(M\ge\max(y,p,2)\).
Put \(\ell=\ln R\in(0,\ln2]\), \(M'=\max(M,\ell^{-1})\),
and take dyadic \(Y\). Write \(\kappa=4.116201\) for
the irrationality exponent used below. There are constants
\(c,C,P>0\), uniform in \(y,p,M,R\), such that
\[
 Y\ge C(M')^P,\qquad
 \ln(Y/M')\ge C\ell^{-2\kappa}                                          \tag{1}
\]
give an actual marked first-exit antichain in \([Y,RY)\)
with ordinary peak at most \(3RY\) and gain at least
\(c y\ell/M\). The constants depend on the written
atom input and the published irrationality estimate.
For fixed \(R>1\) the onset is polynomial in the target
cutoff and the gain is \(\gg_R y/M\).

The atom input follows from Paper 48 v2, Lemma 7 and
the spreading argument in the proof of Theorem 8.
For clarity, the needed spreading also covers each
total \(D\) with \(|D-2k|\le\sqrt k\), beyond the exact
total \(2k\) displayed in that theorem. Choose the same
bounded initial exponent \(v\) so that the residual
target class lies in the fixed cylinder of Lemma 7.
The remaining length is \(k-1\), total \(D-v\), and
its central deviation is at most \(2\sqrt{k-1}\) for
large \(k\). Shrink the fixed fractional extra depth
if necessary. The negative-binomial mass at this
shifted central total is bounded below by a fixed
multiple of \(k^{-1/2}\). Prepending \(v\) costs its
fixed geometric weight and preserves an absolute
real offset bound by the affine expression
\(\beta=2^{-v}(1+3\beta_{\rm tail})\). Multiplying
probabilities of words at the fixed total \(D\) by
\(2^D\) gives the stated lower count.
[Paper 48 v2, Lemma 7 and proof of Theorem 8](https://rstation.ai/problems/collatz/papers/48/v2)

## Counting rows in the requested physical band

The uniform first-landing input supplies \(\gg M'/M\)
bottom anchors in one octave at scale \(\asymp M'\),
still taking the cutoff to be \(M\) and the first odd
entry to be \(y\). Their upper ordinary suffix clock is
\(\mu\ln(M'/M)+\log_2(M/y)+O(1+\sqrt{\ln(M'/M)})\).
Repair nonunit starts
by \(4a+1\) as before. Every anchor is then an actual
positive odd unit, with scale \(\asymp M'\) and the
same off-parent guard. A common entrance cutoff
\(B\asymp M'\) includes the anchors and both marked
vertices. For each anchor \(a\), choose a legal unit
predecessor \(r_a=(2^{e_a}a-1)/3\) with
\(r_a\asymp M'\). Choose the absolute multiplicative
constant large enough that \(r_a>8FB+F\) and
\(F/r_a<\ell/16\), where \(F\) is the fixed real
offset bound of the atom theorem. This is possible
by the predecessor residue rule in every six
consecutive exponents. Thus \(e_a=O(1)\).

Program the same positive fraction of balanced
initial shortcut words of length \(K\), with initial
odd valuation 12. Use a small fixed multiple of
\(L=\ln(Y/M')\) for \(K\). In a retained prefix
with \(m\) odd bits, write \(n=m+k\) for the total
odd depth before the edge \(r_a\to a\). For each
central row \(n\) choose the same rounded total as
before. Its nominal radius is
\[
 R_n=Y\,2^{\lceil u_n\rceil-u_n},\qquad
 u_n=\log_2(Y/r_a)+n\log_2 3.
\]
The central row interval contains \(c_0\sqrt L\)
consecutive integers and is centered at
\(\ln(Y/r_a)/d\), which differs from \(L/d\) by
a bounded amount. Keep only rows with
\(\ln(R_n/Y)\in[\ell/3,2\ell/3]\).

Let \(q\) be the first continued fraction denominator
of \(\log_2 3\) at least \(C_0/\ell\). The two-logarithm
estimate gives \(q\ll\ell^{-\kappa}\): at the preceding
denominator \(q'\), the strict approximation error is
less than \(1/q\) and at least \(c(q')^{-\kappa}\).
Across any \(q\) consecutive integers, the phases
are within \(1/q\) of an arbitrarily translated exact
grid of mesh \(1/q\), using that convergent numerator.
The retained subinterval therefore contains \(\gg\ell q\)
of those phases uniformly in the initial phase.
Condition (1) permits a union of full such blocks
inside the central rows, giving \(\gg\ell\sqrt L\)
retained rows for every allowed initial word.
[Bondareva, Luchin and Salikhov, Theorem 1](https://www.mathnet.ru/eng/cheb619) ·
[Weaver, Paper 202 v1, octave rounding in §3](https://rstation.ai/problems/collatz/papers/202/v1)

An exact finite replay tests all 16 combinations of four
integer anchors and four row offsets at each of the five
ratios \(1+2^{-j}\), \(j=2,\ldots,6\). At \(R=65/64\),
each tested block of 15,601 rows has at least 116 retained
rows, exceeding the conservative grid lower bound of 112.
The finite check uses cubed integer inequalities for the
buffered radius. The uniform initial-phase assertion in
the proof follows from the translated grid estimate.
[Nominal-radius replay](verification/check_nominal_radius_rows.py)

## Exact paths, upper clocks and the sharp peak

On every retained row the previous balance argument
keeps \(|D-2k|\le\sqrt k\) and the extra ternary precision
within the atom allowance. The actual source is
\[
 v=R_n(1-\beta/r_a)-C_{P_0}/3^m,
 \qquad 0\le\beta\le F,\quad C_{P_0}/3^m\le3^K.
\]
The relative offset and the affine correction are both
less than a fixed small part of \(\ell Y\) in physical
height, by the choice of \(r_a\) and (1). Thus \(v\) lies
in \([Y,RY)\) with an upper margin \(c\ell Y\).
The exact parity lift and final unit bit are unchanged.
Every odd state before the anchor exceeds \(B\), by
the same bounded-real offset guard and the short
initial prefix. Each retained row contributes at
least \(cY/(M'2^K\sqrt L)\) actual starts. Distinct
rows, prefix words or anchors give distinct starts,
since the actual first entrance determines them.
The count per anchor is \(\gg\ell Y/M'\). The
\(\gg M'/M\) anchors give \(\gg\ell Y/M\) starts.

The first-arrival ordinary clock has upper bound
\[
 \tau_y(v)\le\mu\ln(Y/M')+\mu\ln(M'/M)
                       +\log_2(M/y)+O(\sqrt{\ln Y})
          \le\mu\ln v+O(\sqrt{\ln Y}),
 \qquad\mu=3/d.
\]
The programmed bits, exact fair tail on the full
dyadic octave and the power-cutoff argument apply
as before. Their discarded fraction is \(O(Y^{-\xi})\)
for one absolute \(\xi>0\), since (1) ensures
\(K\gg\ln Y\). Since \(\ell/M\ge(M')^{-2}\), this
is smaller than a fixed part of the constructed fraction
after increasing the polynomial exponent.
All surviving paths have every later odd state below
\(Y\) until \(y\). Their first ordinary odd image is
\(3v+1\le3RY\) by the buffered upper margin. The later
ordinary states stay below the same cap because their
odd predecessors are below \(Y\) and \(\ell Y\) is large.
These are actual first-exit sources, hence prefix-free.
The reciprocal correction lower bound on each path
gives the claimed gain after summation.
[Bounded-real extra-precision input, Paper 48 v2](https://rstation.ai/problems/collatz/papers/48/v2) ·
[Power cutoff](../post_v7_research_2026-11-22_continuation/POWER_CUTOFF_PEAK_EN.md)
