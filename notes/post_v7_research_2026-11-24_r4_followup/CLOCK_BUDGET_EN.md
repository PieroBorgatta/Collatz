# Joint clock budget at a high meeting

This paper proof removes all high-meeting pairs whose four clock segments,
from each seed to its first low label and from that label to its first rebound,
total at most \(5.353\log_2X\). The exponent is below the fixed-target
conditional lower exponent \(\xi=1.828033181604\ldots\).

Use \(h=\log_2X\), \(L=\lceil h\rceil^2\), \(Y=X^{173/1000}\), and
\(p=827/1000\). Fix \(0<\eta<1/4\). Consider a qualifying pair with
first meeting \(m\ge\eta X\) after both arms have a first vertex below
\(Y\). Each first label \(a\) is in \([Y/2,Y)\), because only an even
step decreases a positive state. On one arm let \(d\) be the time from
seed to \(a\), and \(t\) the time from \(a\) to the first vertex
strictly above \(\eta X/2\). The rebound occurs by \(m\) for all sufficiently
large \(X\). All these segments have length at most \(L\).

## A bound from the dip

Write \(\sigma=\log_2 3\). The affine shortcut identity and the
nonnegative additive terms give
\(a\ge n3^j/2^d\) if the dip from seed \(n\) contains \(j\) odd steps.
Thus \(\sigma j\le d-ph+1\). A parity word of length \(d\) fixes
one source residue modulo \(2^d\). For example, this follows by
induction since the slopes of the affine map for a common parity
prefix are \(3^j/2^d\), with odd numerator. For \(d\ge h\), each
word therefore has at most one seed in the band. Tilting the
binomial sum by \(1/4\) bounds the number of seeds at given \(d\) by
\[
O\bigl(2^{Ad-Bh}\bigr),\qquad
A=\frac{161}{500}+\frac{24}{19},\qquad B=\frac{24p}{19}.
\]
The inequalities used are \(\log_2(5/4)<161/500\) and
\(2/\sigma<24/19\). The latter multiplies \(d-ph\ge0\) in this range.
For \(d<h\), each word has at most \(1+X/2^d=O(X/2^d)\)
seeds. Using the same estimate, \(d-ph\ge-1\) for any possible
dip, and \(A>1\), the number of such seeds is
\(O((L+1)X^{A-B})\), where \(A-B<0.541\). Pairing with any band
seed costs \(o(X^\xi)\), so it suffices to treat \(d\ge h\)
on both arms.

## A bound from the rebound

A capped path in a first-exit tree has no repetitions.
The uniform correction estimate in the
[previous R4 note](../post_v7_research_2026-11-24_r4/EXIT_WEIGHT_EN.md)
gives \(T^t(a)\le e^{27}a3^{t-e}/2^t\) when there are \(e\)
even steps. Consequently
\[
e\le (1-1/\sigma)t-ph/\sigma+O_\eta(1).
\]
In particular \(t\ge ph/(\sigma-1)-O_\eta(1)>\log_2Y\) for
large \(X\), so a word of length \(t\) fixes at most one first label.
Tilting by \(1/128\), and using
\(\log_2(129/128)<1/88\) and \(1/\sigma>200/317\), bounds the number
of first labels for a given \(t\) by
\[
O_\eta\bigl(2^{Ct-(1400/317)ph}\bigr),\qquad
C=\frac1{88}+\frac{819}{317}.
\]
The first-label weight bound of the same note is
\(O((L+1)^2X/Y)\) per label, uniformly in the cap and the exit.
This bounds eligible seeds with given \(t\) by
\(O_\eta((L+1)^2 2^{Ct-Dh})\), where \(D=(1400/317)p-p\).

## Balancing the two bounds

For fixed \(d,t\) and a fixed exit, the smaller of the dip and
rebound bounds controls the number of seeds. A weighted geometric
mean with weight \(C/(A+C)\) on the dip bound controls it by
\[
O_\eta\bigl((L+1)^2 2^{s(d+t)-bh}\bigr),\qquad
s=\frac{AC}{A+C},\quad b=\frac{CB+AD}{A+C}.
\]
Multiply across the arms and sum over at most \((L+1)^4\) clock
quadruples. If the four-clock sum is at most \(5.353h\), the
exponent before the polylogarithmic factor is
\[
\frac{5353}{1000}s-2b=
\frac{2024767707559}{1107781364000}
=1.827768\ldots<1.828<\xi .
\]
The saving is uniform over admissible exits. The same restriction
follows when the sum of the full two premeeting clocks is at most
\(5.353h\). This argument leaves larger total clocks, and applies to
high meetings so that each rebound is guaranteed.

There is a separate individual restriction. For the rebound bound
tilt by \(1/16384\), and use
\(\log_2(16385/16384)<1/11000\).
Replace \(C,D\) by \(C'=1/11000+1638/317\) and
\(D'=(2800/317)p-p\). At \(d+t\le2.595h\) the same balancing
gives a seed exponent
\[
\frac{519}{200}\frac{AC'}{A+C'}
-\frac{C'B+AD'}{A+C'}
=\frac{5290213072351}{6390992700000}
=0.827760\ldots<\xi-1.
\]
Pairing with any other band seed and summing its first seed's clocks
costs \(o(X^\xi)\) if either arm passes this individual short-clock
test. This also applies with that arm's full premeeting clock.

Run the [exact scalar check](verification/check_clock_constants.py)
with Python 3. The asymptotic argument is a paper proof.

## The smaller wall with the external row input

At \(Y=X^{1/8}\), replace \(p\) by \(7/8\), and replace
the dip constants by
\[
A=\frac{161}{500}+\frac{20000}{15849},\qquad
B=\frac{17500}{15849}.
\]
Here \(3^{10000}>2^{15849}\) gives the reciprocal bound.
Again the short dips \(d<h\) cost \(o(X^{1.8751})\) even with
an arbitrary partner. For the rebound, use
\(\log_2(1+2^{-k})<3/2^{k+1}\) for \(k\ge1\).
This follows from \(\ln(1+x)<x\) and
\(\ln 2>2/3\) by strict convexity of \(1/x\) integrated on
\([1,2]\).

For the total four-clock test, tilt by \(1/256\), giving
\(C=3/512+936/317\), \(D=1400/317-7/8\).
At total clock \(5.605h\), the pair exponent is
\(2189943204186127/1168479902991200
=1.8741813\ldots\).
For the individual two-clock test tilt by \(1/2^{18}\), giving
\(C'=3/524288+2106/317\), \(D'=3150/317-7/8\).
At individual clock \(2.745h\), the exponent including
an arbitrary other seed is
\(4062716662304663019/2167186054149288800=1.8746506\ldots\).
Both exclusions are \(o(X^{1.8751})\). The estimates themselves
are paper deductions. Their use against a lower bound at
\(X^{1.8751}\) relies on the
[external level-25 rows](CLOCKED_KL_EN.md).
