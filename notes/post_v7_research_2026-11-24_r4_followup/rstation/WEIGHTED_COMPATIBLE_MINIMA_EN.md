# Compatible minima and their rich-pair weights

30 November 2026. Follow-up to
[Post 114](https://rstation.ai/r/collatz/posts/114).
This note separates two consequences of the bin counts.
The upper weights and the cap-density estimate are paper
deductions from elementary path counts. The lower weight
uses the published analytic inputs listed below.

## Comparison at a slightly longer clock

Fix a real cap \(X\), an admissible first exit \(w\),
and \(0<\eta<1/4\). Put \(L=\lceil\log_2 X\rceil^2\).
For a fixed \(0<\tau<1-\tfrac14\log_2(4/3)\), define
\(\mathcal M(X,w;L,\eta,\tau)\) as follows. Its members
are ordered pairs \((a,b)\) of distinct positive odd
units at most \(X^\tau\). They reach their first common
vertex \(m\ge\eta X\) from disjoint prefixes, each in at
most \(L\) shortcut steps and each staying at or above
its own start. They are in the same first-exit tree
of \(w\), so their pre-exit states stay at most \(X\).
Write
\[
 S(X,w;L,\eta,\tau)
 =\sum_{(a,b)\in\mathcal M(X,w;L,\eta,\tau)}\frac{1}{ab}.
\]
The first meeting of a pair is unique because the
prefixes lie in a first-exit tree.

Let \(R_{\mathrm{hi}}(X,w;D,\eta,\tau)\) count rich ordered
band-seed pairs with clock at most \(D\), meeting at or
above \(\eta X\), and both actual minima odd units at
most \(X^\tau\). Then
\[
 R_{\mathrm{hi}}(X,w;L,\eta,\tau)
 \ll X^2(L+1)^4 S(X,w;L,\eta,\tau).
 \tag{1}
\]
Use the [per-minimum seed bound](../PREMEETING_MINIMA_EN.md#an-estimate-for-one-pair-of-dyadic-bands)
on each arm. The same bound applies with a dyadic bin
endpoint comparable to the given minimum, and it retains
the upper-half band. Sum over the actual minima of the
seed pair.

Conversely, for a sufficiently large absolute constant
\(C\) and \(L_+=L+\lceil C\log_2 X\rceil\), the earlier
[linear capped first-landing deduction](../../post_v7_research_2026-11-24_r4/LABEL_CONSTANT_CUT_EN.md)
gives
\[
 R_{\mathrm{hi}}(X,w;L_+,\eta,\tau)
 \gg_\tau X^2 S(X,w;L,\eta,\tau).
 \tag{2}
\]
That deduction uses Weaver's first-landing estimates
and extra-depth mixing in
[Paper 12 v1](https://rstation.ai/problems/collatz/papers/12/v1)
and [Paper 37 v4](https://rstation.ai/problems/collatz/papers/37/v4).

For every member \((a,b)\), graft shell starts having
first label exactly \(a\) at wall \(a+1\), and similarly
for \(b\). There are \(\gg X/a\) and \(\gg X/b\) starts.
Their prefixes through the labelled states stay within
the cap and take at most \(C\log_2 X\) steps by increasing
\(C\) once. The other vertices of each graft are strictly
above its label up through first arrival.
Since the original paths stay at or above their starts,
the actual minima of the grafted seed pair are \(a,b\).

The grafts give more than \(\tfrac14\log_2 X\) low odd
departures on each arm for large \(X\). Indeed the
first-landing bound is
\[
 \frac{\ln(X/(a+1))}{\ln(4/3)}
       -O\bigl(\sqrt{\ln(X/(a+1))}+1\bigr),
\]
which clears this threshold uniformly at the stated
\(\tau\). Thus they pass both individual richness tests
and the sum test. The first meeting remains \(m\).
If the grafted paths intersected at an earlier vertex,
their common suffix from that vertex would contain
both original labelled paths after each label is reached.
If both labels had already been reached, the original
paths would already intersect there. Otherwise the
label reached later on the common suffix belongs to both
original prefixes. Both situations contradict disjointness
before \(m\). Distinct ordered minimum pairs give
disjoint sets of seed pairs because the actual minima
are intrinsic. This proves (2).

The clock can also be kept in its prescribed squared-log
form at a larger cap if the future has room. Choose a
fixed power of two \(\kappa=2^D\) with integer \(D\)
and \(2D>C+1\).
If the forward path from \(w\) has a state above
\(4\kappa X\), extend the common exit to the first exit
\(w'\) at \(\kappa X\). All the original branches then
lie in that same admissible exit tree. Use the grafts
at cap \(\kappa X\) with high threshold \(\eta/\kappa\).
Since
\[
 \lceil\log_2(\kappa X)\rceil^2-L
 =2D\lceil\log_2 X\rceil+D^2,
\]
there is room for the graft clocks for all large \(X\).
This gives
\[
 R_{\mathrm{hi}}\bigl(\kappa X,w';
        \lceil\log_2(\kappa X)\rceil^2,\eta/\kappa,\tau\bigr)
 \gg_{\kappa,\tau} X^2 S(X,w;L,\eta,\tau).
\]
The same transformation works along any shared unbounded
future. It can fail for bounded futures whose peaks
are close to the original strict gate.

At the comparison \(\xi=1.8296\), even a single member
with \(ab=O(X^{2-\xi})\) yields at least a constant
times \(X^\xi\) rich pairs in (2). Thus, at clocks stable
under the stated padding, a uniform upper bound of
smaller order requires a bound on actual very deep
compatible minima. A sparse set of high meeting
vertices alone does not bound their weights.

## A longer two-arm clock deletion

The [four-clock estimate](../CLOCK_BUDGET_EN.md) can
use the two actual minimum bins and the number of
partners at a specified meeting. For every fixed
\(0<\eta<1/4\), the rich ordered pairs meeting at or
above \(\eta X\) whose **two full seed-to-meeting clocks
sum to at most \(5.56\log_2 X\)** have total weight
\[
 O_\eta(X^{1.82954}\operatorname{polylog}X)
\]
over all admissible exits.

First remove high minima above \(X^{0.173}\) and
nonunit minima by the [standard deletions](../PREMEETING_MINIMA_EN.md).
Their costs are below the displayed power. In the
two remaining bins let \(\alpha=\log_X A\),
\(\beta=\log_X B\), and \(u=\alpha+\beta\).
Write \(x_i,y_i\) for the dip and rise clocks of arm
\(i\), divided by \(h=\log_2 X\). Keep both clocks
and both bins fixed in the counting argument.

Here are bounds on the eligible one-arm seed exponent
\(s_1\) for the \(A\)-bin. A dip of \(x_1 h\) steps from
a seed above \(X/2\) to a minimum below \(2A\) with \(j\)
odds satisfies
\(\sigma j\le (x_1-1+\alpha)h+O(1)\).
Count its parity words with weight \(4^{-j}\).
For \(x_1\ge1\) each word has at most a constant
number of band seeds. This gives
\[
 s_1\le a x_1-b(1-\alpha),\qquad
 a=\frac{161}{500}+\frac{20000}{15849},
 \quad b=\frac{400}{317}.
\]
If \(x_1<1\), include the additional factor
\(X^{1-x_1}\) for the lifts. Since \(a>1\),
\(\alpha\le0.173\) gives \(s_1<0.55+o(1)\)
there, and pairing with any other band seed is negligible.
Handle the other arm symmetrically.

The rise of \(y_1 h\) steps from that minimum to
\(m\ge\eta X\) has
\(\sigma j\ge (y_1+1-\alpha)h-O_\eta(1)\).
This uses the
[finite reciprocal budget](../../post_v7_research_2026-11-24_r4/EXIT_WEIGHT_EN.md)
for simple paths, which bounds the affine correction
by an absolute constant even for tiny minima.
Shifted growth ensures \(y_1 h>\log_2 A\) for large
\(X\). Each rise word therefore gives at most one
candidate minimum in its bin. Tilt by \(64^j\) and
multiply by \(O(X(L+1)^2/A)\) seed choices per minimum.
This gives
\[
 s_1\le c y_1-d(1-\alpha),\qquad
 c=\frac{3764}{625}-\frac{1200}{317},
 \quad d=\frac{1200}{317}-1 .
\]
The constants use
\(3^{10000}>2^{15849}\), \(3^{200}<2^{317}\),
\(5^{500}<2^{1161}\), and \(65^{625}<2^{3764}\).
These are upper exponents and absorb only constants
and polylogarithmic factors.

Put \(K=1/a+1/c\) and \(G=b/a+d/c\). If
\(T=x_1+y_1+x_2+y_2\), the two bounds on each
\(s_i\) give
\[
 s_1+s_2\le (T-G(2-u))/K.
\]
Given the first seed, it has at most \(L+1\) possible
meetings and only \(\operatorname{polylog}X\) other
minima in bin \(B\) at each meeting. Their seed weights
sum to \(X^{1-\beta}\operatorname{polylog}X\).
The same argument starting with the other seed gives
a second estimate. Their smaller exponent is at most
\[
 f(u)=1-u/2+\frac{T-G(2-u)}{2K}.
\]
The separate entropy estimate per pair of bins is
\(2-\max(\alpha,\beta)-(1-\delta)\min(\alpha,\beta)\).
Using \(\delta<19/20\), this is at most \(2-21u/40\).

For \(T\le139/25\), the function \(f\) is increasing
in \(u\), since \(G>K\). If \(u\le3247/10000\) use
\(f(3247/10000)\). For larger \(u\) use the
decreasing entropy bound. Both quantities are below
\(1.82954\), as can be checked with rational numbers.
The number of bin and clock choices is polylogarithmic.
This proves the joint clock deletion without changing
the individual-clock restrictions elsewhere in the
research notes.

## Caps near the future-peak boundary

There is a density-one statement for finite futures
with little room at the gate. Put
\(\delta=H_2(1/\log_2 3)\) and \(\tau_0=2-1.8296\).
For \(0\le\theta<1-\delta\tau_0/(2-\delta)\)
(numerically about \(0.8458423\)), look at high rich pairs
for which the supremum \(P\)
of the shared future is finite and
\(0<P-4X\le X^\theta\). The number of such pairs summed
over exits is \(o(X^{1.8296})\) outside a density-zero
set of integer caps. The same conclusion holds with
Lebesgue density for real caps.

Here is the uniform support argument. Work on
\(N\le X\le2N\), with \(N\) dyadic. Use the previous
[high-arm and minimum deletions](../PREMEETING_MINIMA_EN.md)
to remove all pairs with an arm minimum at least
\(X^{0.173}\) and all nonunit minima at that cutoff.
Choose a fixed \(z\) with \(\tau_0/(2-\delta)<z<0.173\)
and \(\delta z+\theta<1\).
The two-bin entropy bound deletes pairs with both
minima at least \(X^z\), at cost
\(O(X^{2-(2-\delta)z}\operatorname{polylog}X)
=o(X^{1.8296})\). This leaves at least one minimum
below \(X^z\) on every pair. Set \(Z=(2N)^z\). On at least one remaining
arm the last crossing of \(Z\) occurs before the
meeting. The
[sparse crossing estimate at a fixed wall](../PORT_WEIGHTS_EN.md#sparse-last-crossings-and-high-meeting-locations)
gives one collection of
\(O(N^{\delta z}\operatorname{polylog}N)\) high meeting
vertices for the entire block, since every such \(m\)
is at least \(\eta N\). Each \(m\) determines its
future supremum \(P\), independent of \(X\).
The surviving pairs near the gate occur only in
\([P/4-(2N)^\theta/4,P/4)\) for one of these
finite peak values. The total count of exceptional
integer caps is therefore
\[
 O\bigl(N^{\delta z}(1+N^\theta)
             \operatorname{polylog}N\bigr)=o(N).
\]
The total length of the exceptional real intervals
has the same power bound. A dyadic summation gives
the density statement. This complements the earlier
[near-\(X/4\) meeting statement](../CAP_INTERVALS_EN.md)
by using the future-peak end of each cap interval.

The same argument applies near the **lower** admissible
cap of the two minima, defined as the maximum height
\(H(a,b)\) on their two prefixes through the meeting.
Require \(0\le X-H(a,b)\le X^\theta\).
At each supported \(m\), the two fixed-target counts
and the number of dyadic bins give at most
\(\operatorname{polylog}N\) pairs of minima for all caps
in the block. For this count allow the common fixed
clock \(L(2N)\) and caps bounded by \(2N\). Each pair
determines \(H(a,b)\), so the same support argument
applies to intervals starting at \(H(a,b)\).
This assertion uses the original minimum arms, which
give a fixed starting endpoint as the cap changes.
