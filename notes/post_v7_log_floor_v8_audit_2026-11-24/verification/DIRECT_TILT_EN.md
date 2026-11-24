# Direct rational tilt in the logarithmic-floor proof

The fixed tilts \(z=1003/2000\) and \(z=103/200\) give the uniform row bound
\[
  R_{k,z}(y)<5/3
\]

as in the [logarithmic-floor note](../../post_v7_research_2026-11-22/adversarial/CRITICAL_LOG_FLOOR_EN.md).
The bound here follows from direct rational checks at this tilt. The reflected
potential and maximum induction come from the Mahler–Weaver approach credited
in that note. The direct tilted rows and their initial enclosures are checked
in [check_direct_tilt.py](check_direct_tilt.py).

## Finite rows at \(z=1003/2000\)

We use the unnormalized sum of \(z^{D-k}\) at depth \(k\), denoted \(R_{k,z}\).
For \(n\ge4\) with \(n\equiv1\pmod3\), reflect the input at \(-n\).
An odd exponent \(e\) contributes the reflected child
\(m=(2^en+1)/3\) with weight \(z^{e-1}\). If \(m\) is divisible by three,
the positive-depth child row vanishes. If \(m\equiv2\pmod3\), replace \(m\)
by \(2m\) and multiply the weight by \(z\), using the type-one identity at
\(-m\). The reflected operator obtained this way advances \(R_{k,z}\) to
\(R_{k+1,z}\) for \(k\ge1\).

For \(V(n)=c(n\bmod27)(n-1)^{3/10}\), use the nine rational coefficients
from the earlier checker. In each class modulo 81 the corresponding
height ratios decrease with \(n\). The maximum of each occurs at its least
representative \(n\ge4\). The checker evaluates the 27 resulting rows,
rounding each \(3/10\) power upward by comparison of tenth powers. For
the omitted odd \(e\ge81\), the height ratio is at most \(2^e\),
\(2^{3/10}<5/4\), and the coefficient ratio is at most \(1/\min c\).
Summing over all integers \(e\ge81\) gives the upper remainder
\[
  \frac{(5z/4)^{81}}{z(1-5z/4)\min c}.
\]
The checks give the uniform row factor \(r=119/125\). They also bound
\((431/2500)\mathcal T_z V(4)\) by \(19/500\).

For the initial rows write
\[
  R_{k,z}(y)=A_k(y)+zR_{k,z}(2y),\qquad
  A_k(y)=\mathbf1_{y\equiv2\pmod3}R_{k-1,z}((2y-1)/3).
\]
The sum of weights over all words gives the initial pointwise upper bound
\((1-z)^{-k}\), and zero is an initial lower bound. At each depth use
the preceding depth's enclosures in \(A_k\). Iterating the recurrence with
integer ceilings for the upper grid and integer floors for the lower grid
preserves the two bounds at every sweep. Both checks use 64 sweeps
on a grid of scale \(10^{12}\). As a normalization check, doubling permutes residues
modulo \(3^k\), and the map \(3j+2\mapsto2j+1\) permutes the child residues
modulo \(3^{k-1}\). Summing the recurrence therefore gives
\(\sum_yR_{k,z}(y)=(1-z)^{-k}\), between the two computed grid totals.

The initial enclosures give \(R_{8,z}(-n)\le(431/2500)V(n)\) on the
2,187 least representatives at depth eight. The potential increases
within each of these classes. They also give
\(\sum_{k=2}^8 R_{k,z}(-4)<503/1000\). Applying the reflected rows then
gives \(R_{k,z}(-4)\le(19/500)r^{k-9}\) for \(k\ge9\). The same maximum
induction as in the original note applies because the new cumulative
upper bound is exactly
\[
  z+z^2+z^2(1-z^2)\left(\frac{503}{1000}+\frac{19/500}{1-r}\right)
  =\frac{3986887139017783}{4000000000000000}<\frac{997}{1000}.
\]

## Consequences for the Green bound

Let \(g=\log_2 3\) and \(\theta=\ln(2z)/\ln g\). The rational comparisons
\((2z)^{160}>8/5>g\) give \(\theta>1/160\). The paper proof for the
quantitative weight with lower floor \((1+\ln(x+1))^{-\sigma}\) now gives
\[
  h_\sigma(y)=O_\sigma((1+\ln(y+1))^{1-\sigma}),
  \qquad 1\le\sigma\le161/160.
\]
The two-ball lower estimate has the same order along a sequence in any
target ball of the full positive odd unit graph. The quantitative upper
window is larger than that given by the earlier tilted certificate.
For fixed \(\sigma\ge1+\theta\), the early power sum is at most logarithmic.
The same construction gives
\(h_\sigma(y)=O_\sigma(L^{-\theta}\ln(L+2))\), where \(L=\log_{3/2}(y+1)\).

For the critical floor \(\sigma=1\), the same proof gives \(0<h(y)<3400\)
on every inverse-closed domain. To see this, use \(\ell=\ln(3/2)>2/5\),
\(g<8/5\), and the common constant 4 in the two pointwise bounds for the floor.
The early sum is at most \((20/3)(1+2^\theta/\theta)<1080\), using
\(2^\theta\le1+\theta\). The middle sum is below \((20/3)331\), since its
length is at most \(5\ln(L+2)+1\) and
\(L^{-\theta}\ln(L+2)\le1/(e\theta)+\ln3<66\), for \(L>1\).
For \(m=\lfloor L+(2/\ell)\ln(L+2)\rfloor+1\le6(L+1)\), the late
geometric upper sum is \((3/2)^{-m}[y(18m+42)+3]<41\). These bounds are
paper deductions from the row certificate and elementary inequalities.

## Stronger tilt \(z=103/200\)

The second calculation uses the same reflection and doubling identities.
Its potential is \(V(n)=c(n\bmod81)(n-1)^{1/4}\). The checker contains
the 27 positive coefficients, in increasing residue order \(1\bmod3\),
as integers divided by \(10^7\). They were found by numerical search and
then checked exactly. The Mahler–Weaver row method carries over to this
potential, while the coefficient vector belongs to this calculation.

Modulo 243 both the reflected child residue modulo 81 and the doubling
factor are fixed. The checker bounds all 81 reflected rows at their
least representatives \(n\ge4\). It rounds the retained fourth roots
up to a grid of scale \(10^{10}\) by integer fourth-power comparisons.
Use \(2^{1/4}<6/5\) for the tail and multiply the geometric bound by
\(\max c/\min c\). The reflected row rate is less than \(r=19/20\).
At depth ten the grid enclosures verify \(R_{10,z}(-n)\le V(n)\)
on all 19,683 least representatives. In addition
\[
 \sum_{k=2}^{10}R_{k,z}(-4)<153/250,\qquad
 \mathcal{T}_z V(4)<1/40.
\]
Thus \(R_{k,z}(-4)\le(1/40)r^{k-11}\) for \(k\ge11\). The same
induction bound for the maximum is now
\[
 z+z^2+z^2(1-z^2)\left(\frac{153}{250}
                       +\frac{1/40}{1-19/20}\right)
 =\frac{199386467541}{200000000000}<\frac{997}{1000}.
\]

Since \((2z)^{16}>8/5>g\), this second certificate yields
\(\theta>1/16\), so the same paper construction proves the sharp order
through \(1\le\sigma\le17/16\). With the same long split
at \(L+(2/\ell)\ln(L+2)\), the critical construction satisfies
\(0<h(y)<450\). Indeed the early bound becomes less than 120, the
middle bound less than \((20/3)43\) since \(1/(e\theta)+\ln 3<42/5\),
and the late bound remains less than 41.

Run the finite checks from the project root.

~~~sh
python3 -B notes/post_v7_log_floor_v8_audit_2026-11-24/verification/check_direct_tilt.py
python3 -OB notes/post_v7_log_floor_v8_audit_2026-11-24/verification/check_direct_tilt.py
~~~
