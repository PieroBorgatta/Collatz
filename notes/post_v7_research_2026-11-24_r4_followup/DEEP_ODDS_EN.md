# Many deep odd departures on each label suffix

This paper bound refines the first-low-label deletion. It forces
many odd departures at a second, smaller height on **both**
label suffixes, even if one of the paths drops mainly on even
steps. The meeting height may be arbitrary.

Take \(L=\lceil\log_2 X\rceil^2\) and fixed powers
\(Y=X^\tau\), \(Z=X^\zeta\), \(0<\zeta<\tau<1\).
Restrict to the pairs whose two first labels are strictly
below \(Y\) and occur strictly before their first meeting.
Each label lies in \([Y/2,Y)\). Its weight in a prescribed
exit is \(O((L+1)^2 X/Y)\) by the
[first-label lemma](../post_v7_research_2026-11-24_r4/EXIT_WEIGHT_EN.md#first-low-labels).
The label suffix ends at the meeting and excludes the
departure there. Count the odd departures below \(Z\) on
this suffix, even when the label itself is odd.

## A second height constraint in the decoding

Fix the meeting value. Suppose a label suffix has precisely
\(k\) odd departures strictly below \(Z\). Separate each such
odd step from the rest of the path. The remaining \(k+1\)
blocks have lengths \(\ell_0,\ldots,\ell_k\ge0\), with
\(\sum_i\ell_i+k\le L\). Every odd departure in each block
is at least \(Z\), while its even departures can freely go
below \(Z\).

For a block of length \(\ell\) and odd count \(j\) ending
at a specified \(v\), its start \(u\) obeys
\[
uP=\frac{2^\ell v}{3^j},\qquad
1\le P\le \exp\bigl(\ell/(3Z)\bigr).
\]
In particular for \(u\le U\), all possible starts at fixed
\(\ell,j,v\) lie in an interval of length \(O(\ell U/Z)\).
For integer \(Z\), the bound \(Z(P-1)\le j/2\) when \(j\le Z\)
is checked in [Lean](verification/R4OddRecords.lean).
One may use \(U=Y\) in the first block. Every later block
starts immediately after an odd step from \(s<Z\), so starts
at \((3s+1)/2\le 2Z\). Therefore \(U=2Z\) after the first
block, even when the block has a large intermediate peak.

If a later block has any odd departure, its start is at
least \(Z\), because its path before its first odd departure
consists only of halvings. The start is then in \([Z,2Z]\).
The first block's start is already in \([Y/2,Y)\).
In either interval the homogeneous start values \(uP\) span
a multiplicative interval of bounded ratio, while successive
\(j\)'s at fixed \(\ell,v\) give values with ratio 3.
Thus there are \(O(1)\) possible odd counts in a block.
An all-even block has at most one start. The number of starts
after summing the possible counts is \(O(\ell+1)\) for each
later block, with a single extra factor \(Y/Z\) for the first.
Reversing each separating odd step yields at most one
predecessor.

Decode backwards, starting at the known \(m\).
There are \(\binom{L+1}{k+1}\) possible length lists.
By the arithmetic-geometric mean inequality
\[
 \prod_{i=0}^k(1+\ell_i)
 \le (1+L/(k+1))^{k+1}.
\]
The number of possible labels at a fixed endpoint with at most
\(K\) odd departures below \(Z\) is thus at most \(O(Y/Z)\)
times
\[
 S_K(L)=
 \sum_{k=0}^{\min(K,L)}
  C^{k+1}\binom{L+1}{k+1}
          (1+L/(k+1))^{k+1}
\]
for an absolute constant \(C\). This proof controls the
number of blocks at any valid physical clock. It does not
replace a short block by one of bounded height.

Fix the other seed and enumerate at most \(L+1\) possible
first meetings on its arm. Multiply the count above by the
per-label weight in its exit and sum over its seed.
Accounting for either orientation gives the following
global cost, including all exits together.
\[
O\left((L+1)^3 \frac{X^2}{Z} S_K(L)\right).
\]
For \(h=\log_2 X\) and
\(K=\lfloor\rho h/\log_2h\rfloor\), with \(\rho>0\) fixed,
the codebook is at most \(2^{(2\rho+o(1))h}\). This follows by the
same binomial estimate as in the
[odd-record codebook](PAIR_CODEBOOK_EN.md#blocks-starting-at-their-odd-floor).
If the tested suffix is known to have clock at most \(Dh\)
for a fixed \(D\), use that smaller clock in \(S_K\).
For \(K=\lfloor\rho h\rfloor\) and \(0<\rho\ll D\), the
logarithm of the codebook divided by \(h\) is at most
\[
\rho\left(\log_2(eCD/\rho)+\log_2(1+D/\rho)\right)+o(1).
\]
At fixed \(D\) this tends to zero as \(\rho\) decreases.
Thus a sufficiently small linear threshold for the count
of deep odd steps applies to the logarithmic-clock subset.

## Choices at the two comparison exponents

Using the local level-20 comparison
\(\xi=1.828033181604\ldots\), choose
\(\tau=0.173\), \(\zeta=0.1725\), and \(\rho=0.00026\).
Then \(2-\zeta+2\rho=1.82802<\xi\). Apart from
\(o(X^\xi)\) ordered pairs, **each** surviving label suffix
has more than \(\lfloor0.00026h/\log_2h\rfloor\) odd
departures below \(X^{0.1725}\).

Using the external level-25 comparison
\(\xi'=1.8751\) from the
[clocked row transfer](CLOCKED_KL_EN.md), choose
\(\tau=1/8\), \(\zeta=0.12495\), and \(\rho=0.00002\).
The exponent is \(1.87509<\xi'\). Again each surviving
suffix has a growing number of odd departures below the
smaller height. These deductions permit reentries and
arbitrary post-meeting time. The simultaneous large
branch weights with sufficiently many deep odd departures
remain uncontrolled.
