# The capped narrow-band deficit at a resonant valuation total

24 November 2026. A bank of valuation words with one near-identity
multiplier gives a lower bound on the capped narrow-band deficit.
Its exponential rate is the optimal geometric tilt, with a
subexponential loss of order \(\exp(-C m^{1/3})\) at odd depth
\(m\). The proof keeps the range of each centered bridge small
before rotating it to obey the physical cap.
[Capped band strictness](CAPPED_BAND_STRICTNESS_EN.md) ·
[Earlier narrow-band deficit](../../post_v7_research_2026-11-22_continuation/literature/NARROW_BAND_DEFICIT_EN.md)

Fix \(b>1\), the ordinary cap \(3bX\), and a comparable band
\([X,RX)\) with effective width \(L=\ln(\min(R,b))\in(0,1/4]\).
The marked target and weighted normalization \(y\Lambda>0\)
are fixed as in the capped band theorem. Let \(\mathcal D_b(L)\)
be total eligible mass minus optimum, in units of \(y\Lambda\),
after taking \(X\to\infty\). Put
\[
 a=\log_2 3,\qquad
 \rho_*=\frac{a^a}{3(a-1)^{a-1}}.
\]
For any integers \(D\ge m\ge1\) with
\(0<|T|<L\), \(T=m\ln3-D\ln2\), there is an absolute
constant \(C\) such that
\[
 \mathcal D_b(L)\ \ge\
 (L-|T|)\rho_*^m\exp(-C m^{1/3}).                           \tag{1}
\]
This expression uses the actual overlap margin of the named
resonance. It does not require that this resonance have the
smallest possible depth.

## Count words in a centered strip with their exact total

Write \(A_i\) for the independent geometric valuations under
the original law \(2^{-e}\). Tilt each log increment
\(\xi_i=\ln3-A_i\ln2\) by the positive minimizing exponent
\(\vartheta\) of \(\mathbb E e^{\vartheta\xi_i}\).
The new valuation law is still geometric and the \(\xi_i\)
are centered, with variance bounded by an absolute constant.
On the prescribed total \(D\), the original probability
of any set of words is its tilted probability times
\(\rho_*^m e^{-\vartheta T}\).

Take \(s=\lceil m^{2/3}\rceil\). Divide the word into blocks
of lengths between \(s/2\) and \(3s\), and into
\(O(m/s)\) blocks in total, for large \(m\).
At every intermediate block end require the accumulated
log gain to be in \([-\sqrt s,\sqrt s]\). Also require
every local partial increment in that block to have
absolute value at most \(K\sqrt s\), for a fixed
sufficiently large \(K\).

Starting from any allowed block endpoint, the next
centered geometric sum lies in the desired shifted
interval of width \(2\sqrt s\) with probability bounded
below by a fixed constant. Indeed that interval lies
within \(2\sqrt s\) of zero, has a constant times
\(\sqrt s\) lattice points, and Stirling gives probability
at least \(c/\sqrt s\) at each of these points. Its
possible values form the block's fixed translate of the
lattice of spacing \(\ln2\). For all sufficiently large
blocks these central points are in the support. The
centered maximum bound from its square-integrable
martingale is \(O(K^{-2})\) for exceeding \(K\sqrt s\).
Taking \(K\) sufficiently large leaves a uniform positive
probability for the two requirements together.

For the last block require the exact remaining increment
\(d\) that brings the total to \(T\). It is a point of
its shifted lattice, since the preceding valuation total
and \(D\) are integers. Its absolute value is at most
\(2\sqrt s\), so the local mass at \(d\) is at least
\(c/\sqrt s\). To retain the same maximum bound under
this terminal constraint, first consider the event of
crossing \(\pm K\sqrt s\) in the first half of the
block. Stop at its first such time. The unexamined part
has length at least half the block and maximum atom
\(O(s^{-1/2})\) by the same negative-binomial estimate.
Thus the probability of this first-half failure jointly
with hitting \(d\) is \(O(K^{-2}s^{-1/2})\). In the
second half reverse the block from its stated endpoint.
A failure forces an absolute partial sum larger than
\((K-2)\sqrt s\) in its first reversed half. The
same argument pays \(O((K-2)^{-2}s^{-1/2})\).
Enlarge \(K\) so these two probabilities use at most
half the local mass lower bound. This proves a
conditional probability of at least \(c' s^{-1/2}\)
for the full last-block requirement, uniformly in the
earlier block history satisfying the guard.

Multiplying the block probabilities gives a tilted mass
at least \(c s^{-1/2}\exp(-C m/s)\) of words with the
exact total \(D\) and all partial log gains bounded
by \(C\sqrt s\) in absolute value. After undoing the
tilt their original probability is at least
\(\rho_*^m\exp(-C_1 m^{1/3})\).

## Rotate for the cap, then bound collisions

Rotate each word immediately after a maximum of its
forward log prefix sums at indices \(0,\ldots,m-1\).
Every new log prefix is at most \(\max(0,T)\), and its
minimum is at least \(-C\sqrt s-|T|\). This rotation
therefore ensures the upper height guard and retains
a lower bound on the heights along the connecting
fragment. At most \(m\) input words can give any
rotated output. All words of this depth and total have
the same original probability, so the loss is at
most a factor \(m\).

For each rotated word the outward affine offset
\(\beta\) is one third of the sum of its outward
partial homogeneous gains. Those partial gains are
the forward suffix gains \(e^T/F_i\), where \(F_i\)
are the rotated forward prefix gains. In particular
\[
 0\le\beta\le C m\exp(C\sqrt s).
\]
Here the range bound is essential. Rotation at the
forward maximum alone gives the cap guard, with
no useful upper bound for these outward gains.

Use the rotated words to connect actual marked sources
and later endpoints in the narrow band. Their overlap
in log initial height has length \(L-|T|\). At an
interior point of this overlap, the prescribed finite
connecting fragment fits below \(bX\) in odd height
as \(X\to\infty\). The finite affine errors are harmless
since \(m,D\) are fixed before this limit. Retain
the paths whose suffix from the later endpoint is
cap-safe. The fair suffix probability is at least
\(1/4\) uniformly under that cap, as in the strictness
proof. All initial words have the same total \(D\),
and distinct words determine disjoint source cylinders.
The weighted parity and residue laws then give an
initial endpoint mass at least
\[
 \frac{y\Lambda}{12}(L-|T|)
 \,\rho_*^m\exp(-C_2 m^{1/3})
\]
in the limit. The factor \(1/12\) includes the fair
suffix, odd start and ternary unit restrictions.

Each start has at most one of these outgoing edges.
At a fixed later endpoint \(u\), the inverse word must
have integer affine numerator \(2^D\beta\) in one class
modulo \(3^m\). The numerators are distinct at fixed
depth and total, as their successive powers of two
recover the word. Their positive range therefore gives
an indegree at most
\(1+C m\exp(C\sqrt s)2^D/3^m=\exp(O(m^{1/3}))\).
Greedy edge coloring partitions the pair graph into at
most twice its maximum degree many matchings. Charge
each edge the smaller raw gain of its endpoints,
at least the initial gain divided by \(e^L\).
The heaviest matching gives a loss of the indicated
size in every antichain. Since \(e^L\) is bounded,
this proves (1), after increasing \(C\) to absorb
the polynomial factors and the finitely many small
depths handled by one word.

As an upper comparison, \(|m\ln3-D\ln2|<L\) specifies
at most one integer \(D\) per \(m\) in this range.
The same tilted local upper bound gives
\(\Pr(\sum A_i=D)\ll \rho_*^m/\sqrt m\).
Summing over returns, weighted by their overlap lengths,
therefore gives the upper bound
\[
 \mathcal D_b(L)\ll
 \sum_{\substack{m\ge1,\ D\ge m\\|m\ln3-D\ln2|<L}}
 \frac{\rho_*^m}{\sqrt m}(L-|m\ln3-D\ln2|).
\]
This comparison counts all returns. It allows the
effective controlling resonance to change when the
width lies very close to a smaller divisor.
