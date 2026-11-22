# A finite phase criterion for exact clock synchronization on narrow bands

22 November 2026. This paper deduction gives sufficient phase
overlap for exact clock synchronization on any fixed comparable
band, including a dyadic octave. It uses finite verified actual
entrances, with the same bounded-real atom floor as the broad
band construction. A high-state reciprocal estimate supplies
the converse support guard for those first-entry labels.
[Finite synchronized anchors](FINITE_SYNCHRONIZED_ANCHORS_EN.md) ·
[Width obstruction and uniform correction tail](SHARP_COMMON_CLOCK_HEIGHT_RATIO_EN.md)

## The anchor arcs

Fix \(1<W<6\), let \(\ell=\ln6\), and view all arcs on the
circle \(\mathbb R/\ell\mathbb Z\). Keep the notation of the
finite anchor certificate. At target \(j\), the cutoff is
\(B_j\ge\max(y_j,p_j,2)\), the anchor set is
\(\mathcal A_j\subset[1,B_j]\), and the verified ordinary
suffix clock from \(a\in\mathcal A_j\) is \(h_{j,a}\).
Let \(d_j\in\mathbb Z\) be any fixed additional clock
shift desired at target \(j\). Define
\[
 \vartheta_{j,a}=\ln a+(d_j-h_{j,a})\ln2,\qquad
 u_X(t)=t\ln2-\ln X\pmod\ell .
\]
For a fixed margin \(0<\delta<\frac12\ln W\), the
admissible inner arc for anchor \(a\) is
\[
 I_{j,a}^{\mathrm{in}}
  =[\delta-\vartheta_{j,a},\,\ln W-\delta-\vartheta_{j,a}]
       \pmod\ell .
\]

Suppose \(|t-c_0\ln X|\le w\sqrt{\ln X}\), with \(w>0\)
an absolute small constant, and \(X\) exceeds the
certificate cutoff, also absorbing the fixed shifts.
If \(u_X(t)\in I_{j,a}^{\mathrm{in}}\), there are
at least
\[
 c_\delta\,\frac{X}{B_j\sqrt{\ln X}}
\]
distinct odd unit starts in \([X,WX)\) having first
odd entry at \(a\) and off-parent first arrival at \(y_j\)
at exact ordinary clock \(t+d_j\). They have the same
prefix and mask interfaces as in the preceding construction.
The constants can depend on \(W,\delta\) and the written
atom input, while the onset also depends on the finite
certificate.

To verify the lower bound, choose the integer row \(n\)
whose ideal radius
\[
 H_n=\frac{a\,2^{t+d_j-h_{j,a}}}{6^{n+1}}
\]
satisfies \(e^\delta X\le H_n\le W e^{-\delta}X\).
The phase condition guarantees its existence. The fixed
bridge \(r=(2^E a-1)/3\) can be taken as large as a chosen
constant times \(B_j\), with the same unit congruence.
The affine source height is
\[
 v=H_n\left(1-\frac1{3r+1}\right)
          \left(1-\frac{\beta}{r}\right)
          -\frac{C_w}{3^m}.
\]
Choose the bridge constant so the first two relative losses
sum to at most \((1-e^{-\delta})/2\). Enlarge \(X\) so the
relative intercept loss is at most the same quantity. The
source is then in \([X,WX)\). The base total
\(D=t+d_j-E-1-h_{j,a}-K-n\) differs from the ordinary
central-row value by the same controlled error as in the
ratio-six construction. The change in the bridge height
and the ideal-radius interval changes its row estimates
only by constants. Using the central prefix test and
the same atom residue selection gives the count.
The first-entry guard uses \(r>3FB_j+F\) as before.

There is a matching support restriction up to a small
boundary error for actual first-entry paths. If an odd
start \(v\in[X,WX)\) first enters the odd range
\([1,B_j]\) at \(a\) and its complete ordinary clock
at \(y_j\) is \(t+d_j\), then necessarily
\[
 u_X(t)\in
  [-\vartheta_{j,a},\,
     \ln W+\varepsilon(B_j)-\vartheta_{j,a}]
       \pmod\ell ,
\]
where \(\varepsilon(B_j)\to0\) is supplied by the uniform
reciprocal tail. Indeed all odd states before entry
exceed \(B_j\), so the first-entry correction product
has logarithm in \([0,\varepsilon(B_j)]\). The exact
identity for the prefix to \(a\) adds this correction
to \(\ln(v/X)\) in the ordinary clock lattice. Consequently
if \(B_j\) is large and only arrivals through this fixed
anchor are admitted, a fraction at least
\(1-(\ln W+\varepsilon(B_j))/\ell-o(1)\) of central
clocks is empty. All these restrictions are on actual
integer first arrivals.

## Simultaneous overlap and pooling

For each target \(j\), let \(s'_j>0\) be a fixed
witnessed fraction, and let \(D\) be the set of circle
points contained in at least \(s'_j B_j\) of the inner
arcs at every target. It is a finite union of arcs and
points. If it has positive length, the central window
contains
\[
 \bigl(|D|/\ell+o(1)\bigr)\,|I_X|
\]
shared clocks whose phase lies in \(D\), where
\(|I_X|\asymp\sqrt{\ln X}\) is the number of candidate
central integers. Indeed, the rotation \(\ln2/\ln6\)
is irrational by unique factorization, and the
equidistribution of its consecutive finite intervals is
uniform in the initial phase. One proof approximates each
arc indicator from above and below by trigonometric
polynomials. Every nonconstant Fourier mode is a
geometric sum with bounded numerator, uniformly in the
initial phase. This applies even though both the interval
start and the phase \(-\ln X\) vary with \(X\).

For every such clock \(t\), sum the lower counts over
the admissible anchors. Different anchors have disjoint
first entries. At each target the count is at least
\(c_\delta s'_jX/\sqrt{\ln X}\), with exact desired
clock \(t+d_j\). The antichain and target-disjointness
guards follow as in the preceding construction. The
same fixed-word prescription produces actual first
height exits if one also has the later-block physical
filter. An arbitrary target-wise parity mask of
vanishing fair fraction removes only \(o(\sqrt{\ln X})\)
clocks by the pooled marked count, since a source
can contribute to only one clock at each target. The
positive-measure phase overlap therefore survives.

Two special cases illustrate the finite criterion.

- When there is one verified anchor at each target,
  the shifts \(d_j\) can be chosen from a fixed finite
  range depending only on \(W,\delta\) to align the
  arcs with common open overlap. This is another use
  of a finite dense set for the rotation by
  \(\ln2/\ln6\). It gives fixed clock shifts independent
  of \(X\).
- Using the observed ordinary suffix clock as \(d_j\)
  can align a given list without choosing shifts
  freely. The relevant phase difference obeys the
  exact affine identity. For example with one anchor
  \(a=y_j\) and \(h_{j,a}=0\), choosing the observed
  clock from \(y_0\) to \(y_j\) gives
  \[
   \vartheta_{j,y_j}-\vartheta_{0,y_0}
    \equiv\ln P(y_0;y_j)\pmod\ell .
  \]
  If these observed corrections all fit inside an
  arc shorter than \(\ln W-2\delta\), the inner arcs
  overlap on positive length. At the high-minimum
  targets of the width obstruction the corrections are
  uniformly small even as the observed clock varies.

The positivity claim is conditional on witnessed arcs.
For a general fixed target the possible unobserved
entrance labels can add clock phases. The outer arcs
bound the supplied first-entry cells themselves. They
do not rule out arrivals through unverified cells.
The exact ordinary lattice and narrow-window empty-bin
precedent comes from Leen's histogram theorem.
[Leen, *Collatz teeth*, Theorem E](https://doi.org/10.5281/zenodo.23252397)
