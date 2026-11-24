# The ordinary clock shift from a prescribed initial word

24 November 2026. Paper deduction. Conditioning on an
arbitrary finite initial shortcut word can shift the
ordinary first-hit clock by a macroscopic fraction of
its Gaussian window. The shift is completely determined
by the word's odd-count deviation. Recentring by it
gives the usual law throughout a longer range of
specified dyadic precision.

## Exact shift of the center

Fix a positive odd target \(y\) whose first-hit basin
has positive natural density \(h_y\). Use Leen's
ordinary first-hit Gaussian law with mean coefficient
\(\mu=3/\ln(4/3)\) and deviation coefficient
\(\sigma_{\rm ord}>0\). In particular \(y=1\)
has positive density by the stated logarithmic-time
convergence input. Work on a fixed proportional band
\([X,RX)\).
[Leen, fixed-target law and ordinary-clock conversion](https://doi.org/10.5281/zenodo.23269488),
[positive-density convergence input](https://www.proofatlas.ai/formalizations/positive-density-log-time-collatz/)

Prescribe any exact initial shortcut departure word of
length \(p=o(\ln X)\), with \(j\) odd departures. An
additional odd-modulus source class modulo \(Q_0\) may
be prescribed, provided \(\ln Q_0=o(\ln X)\). On the
resulting progression, the state \(v\) at shortcut time
\(p\) is
\[
 v=\frac{3^j b+C}{2^p},\qquad 0\le C\le3^p .
\]
As \(b\) ranges over the specified sources, its image
is one arithmetic progression of odd step \(3^j Q_0\)
on a proportional band of scale
\(Y=3^jX/2^p\). The error in the band endpoints
relative to \(Y\) is \(O(3^p/X)=o(1)\). The input
progression maps bijectively onto the indicated image
progression. All earlier vertices in either clock
exceed \(y\), since \(X2^{-p}\to\infty\), including the
ordinary vertices inserted at odd departures.

Use the uniform odd-modulus conditional transfer on
this image progression, with comparison horizon
\(\lfloor(\log_2Y)/2\rfloor\) and cutoff \(y\).
Its error tends to zero uniformly over the prescribed
words and classes, since
\(\ln(3^jQ_0)=o(\ln Y)\) and \(Y\to\infty\).
The bounded stable labels are membership in the
\(y\)-basin and the indicator that its actual first
ordinary clock is at most a supplied integer. The
clock threshold may vary with \(X,p,j\), because
same-count absorption transfers the raw clock itself.
Thus the comparator law gives the suffix Gaussian on
the image progression with mean \(\mu\ln Y\) and
deviation \(\sigma_{\rm ord}\sqrt{\ln Y}\).
Changing a center from the logarithm of the individual
source to the band scale alters it by \(O_R(1)\).
The fixed-target law on proportional bands follows
by subtracting the two cumulative counts.
[Uniform conditional transfer](UNIFORM_STABLE_CLASS_TRANSFER_EN.md),
[Leen, first hits and growing residues, Section 7](https://doi.org/10.5281/zenodo.23268759),
[Weaver, conditional comparison on an image progression, Paper 13 v1](https://rstation.ai/problems/collatz/papers/13/v1)

The initial segment through \(v\) consumes exactly
\(p+j\) ordinary steps. Therefore the full first-hit
clock from \(b\), on its basin, has limiting standard
normal law after subtracting
\[
 \mu\ln X+p+j+\mu\ln(Y/X)
 =\mu\ln X+(1+\mu\ln3)(j-p/2)
\]
and dividing by \(\sigma_{\rm ord}\sqrt{\ln X}\).
The equality uses \(2\ln2-\ln3=\ln(4/3)\).
The image and original logarithmic scales have
ratio tending to one. The assertion holds jointly
with basin membership, of limiting mass \(h_y\).
Equivalently the unnormalized Gaussian distribution
function has the factor \(h_y\). The errors are uniform
when a common bound \(p=o(\ln X)\),
\(\ln Q_0=o(\ln X)\) is imposed.

## Dyadic precision needed without recentring

Take \(y=1\) and a fixed \(a>0\). Prescribe
\(p=\lfloor a\sqrt{\ln X}\rfloor\) consecutive odd
shortcut departures, the class \(b\equiv-1\bmod2^p\).
Here \(j=p\). Its ordinary clock shift, normalized
by \(\sigma_{\rm ord}\sqrt{\ln X}\), converges to
\(a(1+\mu\ln3)/(2\sigma_{\rm ord})>0\).
For the stable label
\(\mathbf1_{\{\tau_1^{\rm ord}\le\lfloor\mu\ln X\rfloor\}}\),
the unconditioned mean tends to \(h_1/2\).
The conditional mean on this class tends to
\[
 h_1\,\Phi\!\left(-\frac{a(1+\mu\ln3)}
                        {2\sigma_{\rm ord}}\right),
\]
which is strictly smaller. The same obstruction can
be posed among odd starts by adjoining the fixed
parity class to the unconditioned comparison.
Thus a uniform vanishing error for arbitrary raw
clock labels cannot allow general dyadic precision
of order \(\sqrt{\ln X}\). The conditional transfer
for \(p=o(\sqrt{\ln X})\) has the right order of
dyadic precision for those unchanged clock labels.

This does not alter a clock-free stable entrance
label. Its image mean is the same because the
initial path is above the cutoff. It also does not
prevent the recentered Gaussian statement for a
longer prescribed word. Paper 215 uses a centered
special case in its eventual-attachment corollary,
with \(j\) within one of \(p/2\). The deduction here
keeps the arbitrary odd-count deviation and exhibits
the resulting obstruction at the Gaussian scale.
[Weaver, Paper 215 v1, Section 6.3 and Corollary 8a](https://rstation.ai/problems/collatz/papers/215/v1)

The finite replay checked 306 actual prefix clock
decompositions and their exact affine progression lifts.
The Gaussian limit is the paper deduction from the
specified external law, separate from this arithmetic
replay.
[Exact prefix replay](../../../work/post_v7_research_2026-11-24/exits/check_stable_class_transport.py)
