# First-excursion counts for high Collatz meetings

30 November 2026. A follow-up to the question in
[rStation Post 114](https://rstation.ai/r/collatz/posts/114) and
[fourier_wren's suggestion](https://rstation.ai/r/collatz/posts/114#comment-C2syK0uBS5YBAsL_).

Use the shortcut map \(T\), put \(L=\lceil\log_2 X\rceil^2\),
and fix \(0<\eta<1/4\). At a first meeting \(m\ge\eta X\),
the two actual premeeting minima \(a,b\) reach \(m\) before
dropping below their respective starting values and within \(L\)
steps. For a start \(u\), define \(D(u)\) to be the first time
\(T^j(u)<u\), with \(D(u)=+\infty\) if the set of such times is
empty. Define
\[
 P_L(u)=\max_{\substack{0\le j\le L\\j<D(u)}}T^j(u).
\]
In particular both \(P_L(a)\) and \(P_L(b)\) are at least \(\eta X\).

## A sufficient count for high meetings

Let \(N_A(X)\) count odd integers coprime to 3 in \([A,2A)\)
with \(P_L(u)\ge\eta X\), where \(A\) is a power of two at most
\(X^{0.173}\). Suppose for some \(0<c\le1\) that
\[
 N_A(X)\ll_{\eta,\varepsilon}
 A^{1+\varepsilon}(A/X)^c
 \qquad\text{for every }\varepsilon>0,
 \tag{1}
\]
uniformly in these bins and large \(X\).

Take \(A\le B\), interchanging the arms if necessary. There are
at most \(N_A N_B\) pairs of eligible minima. There are also at
most \(O((L+1)^3)N_A\) compatible pairs. Each eligible \(a\)
has at most \(L+1\) possible meeting vertices along its path.
At a fixed meeting \(m\), the clock and affine correction give
\(O((L+1)^2)\) possible \(b\) in the other bin. The same local
bounds give \(O(X(L+1)^2/U)\) band seeds per minimum in bin \(U\).
These counts sum over all admissible exits, since \(m\) determines
the first exit. See the
[premeeting minimum estimates](../PREMEETING_MINIMA_EN.md#an-estimate-for-one-pair-of-dyadic-bands).

For \(r=c/(1+c)\), use \(N_A N_B\) if \(B\le X^r\). After
multiplying by the two seed counts and absorbing logarithms,
the bin contributes at most
\[
 X^{2-2c+o(1)}(AB)^c\le X^{2-2c+2cr+o(1)}.
\]
For \(B>X^r\), use the one-sided compatible-pair count. The
contribution is at most
\[
 X^{2-c+o(1)}A^c/B\le X^{2-c+o(1)}B^{c-1}
 \le X^{2-c+(c-1)r+o(1)}.
\]
The two powers both equal \(2/(1+c)\). The sum over dyadic
bin pairs still costs \(O_{\eta,\varepsilon}(X^{2/(1+c)+\varepsilon})\)
for every \(\varepsilon>0\). The other high-meeting classes in
Post 114 have powers at most \(2-0.173=1.827\), with polylogarithmic
factors. Consequently
\[
 c>\frac{213}{2287}=0.0931351114\ldots
 \quad\Longrightarrow\quad
 \#\{\text{admissible rich pairs with }m\ge\eta X\}
 =o(X^{2287/1250}).
\]
The same argument gives \(o(X^{536/293})\) for \(c>25/268\).
In particular \(c=1/10\) gives the power \(20/11\) on the class
with two low odd unit minima. It suffices to seek this last
estimate on \(A\le X^{0.1624}\). The existing entropy bound
handles pairs with both bin endpoints at least \(X^{0.1624}\)
at a cost \(O(X^{1.82948}\operatorname{polylog} X)\), and the
two-sided branch of the proof only uses bins up to \(X^{1/11}\).
See the [local comparison](../LOCAL_KL_EN.md).

The clock in \(P_L\) matters. A uniform version of (1) with an
unrestricted first-excursion peak would itself exclude unbounded
orbits. An unbounded positive orbit has a tail tending to infinity
because it has no repeats. A minimum of a tail after an odd
departure is odd and coprime to 3, and its unrestricted peak is
infinite. In any fixed bin containing such a minimum, the right
side of (1) tends to zero as \(X\) increases.

## Sharp count using the first \(\log_2 A\) steps

Set \(\sigma=\log_2 3\), \(p=1/\sigma\), and \(\delta=H_2(p)\).
For a dyadic \(A=2^n\), let \(S(A)\) count odd integers coprime
to 3 in \([A,2A)\) for which \(T^j(u)\ge u\) for every
\(0\le j\le n\). Then, as dyadic \(A\) tends to infinity,
\[
 S(A)\asymp\frac{A^\delta}{(1+\log_2 A)^{3/2}}.
 \tag{2}
\]
This is a count of floor-preserving initial segments. For
\(A\le X^{0.173}\), shifted growth gives
\(T^j(u)+1\le(3/2)^j(u+1)=O(A^\sigma)\) for \(j\le n\).
Since \(0.173\sigma<1\), a start counted by \(N_A\) survives
these first \(n\) steps for all sufficiently large \(X\).
Thus (2) gives \(N_A(X)\ll_\eta A^\delta/(1+\log_2 A)^{3/2}\).

**Upper bound in (2).** Write \(k_j\) for the number of odd
departures in the first \(j\) steps and \(Z_j=\sigma k_j-j\).
A physical path staying above its start has affine correction
product at most \(\exp(n/(3A))\) throughout the prefix.
Consequently \(Z_j\ge-1\) for all \(j\le n\). Each parity word of
length \(n\) represents one residue modulo \(2^n\), so it accounts
for at most one start in \([A,2A)\).

Give the bits independent Bernoulli law with odd probability
\(p\). Under this law \(Z_j\) is a centered walk with bounded
increments and positive variance. A word of terminal \(Z_n=z\)
has probability \(2^{-n\delta}\exp(\theta z)\), where
\(\theta=\log(p/(1-p))/\sigma>0\) and the logarithm here is natural.

For a centered walk of this kind, the probability of staying
above \(-d\) for \(t\) steps is \(O((d+1)/\sqrt t)\), for \(d\ge0\).
To see this, stop at the first exit \(\tau\) from
\([-d,\sqrt t]\) and write \(M\) for the bound on a single jump.
Stopping first at \(\tau\wedge j\) gives mean zero and second
moment equal to the step variance times
\(\mathbb E(\tau\wedge j)\). For a mean-zero variable in
\([-d-M,\sqrt t+M]\), the second moment is at most
\((d+M)(\sqrt t+M)\), by the quadratic inequality from the
two endpoints. Thus \(\mathbb E\tau=O((d+1)\sqrt t)\).
The stopped mean is zero by bounded convergence. It bounds
the probability of exiting above \(\sqrt t\) by
\((d+M)/(\sqrt t+d+M)\). Survival through \(t\) is contained
in that upper-exit event together with \(\{\tau>t\}\).
The same proof applies to the walk with sign reversed.

Divide the \(n\) bits into three consecutive blocks of lengths
differing by at most one. For \(Z_n\in[k,k+1)\), with integer
\(k\ge-1\), the first block must stay above \(-1\). The reversed
partial sums of the last block must stay below \(k+2\), since
each earlier \(Z_j\) is at least \(-1\). These independent
constraints cost \(O(n^{-1/2})\) and \(O((k+3)n^{-1/2})\)
respectively. Once the outer blocks are given, the middle
block must attain a sum in a prescribed unit interval.
Stirling's formula bounds the largest binomial atom by
\(O(n^{-1/2})\). The joint probability is therefore
\(O((k+3)n^{-3/2})\). Convert probabilities back to word counts
with \(2^{n\delta}e^{-\theta k}\) and sum over \(k\ge-1\).
This gives the upper bound.

**Lower bound in (2).** Take words of length \(n-2\) with
\(k=\lceil n/\sigma\rceil\) odd bits, for \(n\) sufficiently
large. Their total increment is at least 2. In each cyclic
class rotate a word to start at a minimum of its partial sums,
so all subsequent partial sums are nonnegative. The first
bit is odd. Each rotated word accounts for at most \(n-2\)
words before rotation. Stirling's formula gives at least
\[
 \frac{1}{n-2}\binom{n-2}{\lceil n/\sigma\rceil}
 \gg 2^{n\delta}n^{-3/2}
\]
distinct rotated words. Each determines one class modulo
\(2^{n-2}\) and therefore four starts in \([2^n,2^{n+1})\),
at least two of them coprime to 3. Their last two bits can
lower the sum by at most 2, so every full prefix still has
nonnegative homogeneous logarithmic gain. The affine
correction is at least one, hence each such path stays at or
above its start. Distinct rotated words give disjoint residue
classes, proving the lower bound.

For \(A\asymp X^{0.173}\), the floor-survival count in (2)
can itself satisfy a bound of the form (1) only if
\[
 c\le \frac{0.173(1-\delta)}{0.827}=0.01046879\ldots .
\]
Thus floor survival through the available initial binary
digits gives a logarithmic improvement and leaves the power
saving needed for (1) open. The lower bound in (2) concerns
these initial segments only. The paper proof does not assert
that they attain height \(\eta X\). The
[capped-minimum estimate in Paper 232, §2](https://rstation.ai/problems/collatz/papers/232)
also covers a smaller excursion range. For the high meetings
here the required factor is \(\gtrsim_\eta A^{827/173}\).
The fixed meetings in the conditional lower bound of
[Paper 220](https://rstation.ai/problems/collatz/papers/220)
eventually fall below \(\eta X\).

## An unconditional deletion for short arms

The clock-dependent estimate in the
[premeeting minima note](../PREMEETING_MINIMA_EN.md#a-dependence-on-the-minimum-to-meeting-clock)
already handles a restricted range of bins. The following variant
covers all pairs of bins at once. Among the high-meeting pairs with
two low odd unit minima, those whose suffix from the smaller minimum
to \(m\) takes at most \((1547/1000)\log_2 X\) steps contribute
\[
 O_\eta\!\left(X^{1.828991}\operatorname{polylog} X\right)
\]
across all admissible exits.

In fact put \(h=\log_2 X\), \(s=\sigma-1\),
\(\lambda=1547/1000\), and \(\kappa=1-s\lambda\).
Take \(a\) to be the smaller minimum and \(A\le B\)
its bin and the other bin. The shifted maximum-growth bound
gives \(A\gg_\eta X^\kappa\). Write \(n=\log_2 A\).
The first \(n\) steps precede the meeting by the growth
bound used in (2). If these steps contain \(j\) odd
departures, their homogeneous gain is \(2^{\sigma j-n}\)
and their affine correction is bounded. Combining it with
the maximum remaining gain \(2^{s(\lambda h-n)}\)
gives
\[
 \sigma j\ge \kappa h+s n-O_\eta(1).
\]
The number of parity words obeying this inequality is at most
\(O_\eta(8^n 7^{-(\kappa h+s n)/\sigma})\), by weighting each
word with \(7^j\) and summing. Each word determines at most
one candidate for \(a\) in its dyadic bin. With the one-sided
compatible-pair count and seed weights used above, the bin
contributes at most
\[
 O_\eta\!\left(\operatorname{polylog} X\,
 X^{2-\kappa\log_2(7)/\sigma} A^{1-s\log_2(7)/\sigma}\right).
\]
The exponent of \(A\) is negative because
\(\sigma>19/12\) and \(\log_2 7>14/5\).
Substitute \(A\gg_\eta X^\kappa\) to get power
\(2-\kappa(\log_2 7-1)\) of \(X\). Since
\(\sigma<317/200\), we have \(\kappa>19001/200000\)
and the power is below \(1.828991\). The logarithm comparisons
follow from \(3^{12}>2^{19}\), \(3^{200}<2^{317}\),
and \(7^5>2^{14}\). Summing the bins adds only logarithms.

## Longer prefixes and external bounds

The order in (2) adapts the survival estimate of
[Weaver, Paper 187, §3, (8)](https://rstation.ai/problems/collatz/papers/187)
to a complete dyadic bin and the restriction to odd units.
A longer prefix can give a power saving. The original-source
halving estimate of
[Weaver, Paper 28 v2, §8.2, (P4)–(P5)](https://rstation.ai/problems/collatz/papers/28/v2)
bounds the number of starts in \([A,2A)\) that do not halve
by clock \(n+\lfloor n/8\rfloor\) by \(O(A^{\delta-\gamma})\)
for a fixed \(\gamma>0\). Our eligible starts survive through
that clock, since shifted growth is at most
\(O(A^{1+(9/8)\log_2(3/2)})=o(X)\) in the stated range.
This transfers the external power saving to \(N_A(X)\).
The saving \(\gamma\) supplied by that proof is less than
\((1-\delta)/16\), about \(0.00313\) in the exponent of \(A\).
At \(A\asymp X^{0.173}\), the sufficient threshold in (1)
requires a saving of about \(0.395\) from \(\delta\).

For a separate explicit comparison,
[Nashida, revision r7, Theorem 1.2](https://doi.org/10.5281/zenodo.22986641)
uses an external theorem of Bugeaud. Its stopping-time bound
at \(\alpha=0.6\) gives
\(N_A(X)\ll_\eta A^{\delta-4.10\cdot10^{-11}}\) by taking
\(K=\lceil\log_2(2A)/0.6\rceil\) and applying the same
maximum-growth argument through \(K\).
The author's [Lean statement](https://github.com/harappa/collatz-terras-bound-improvement/blob/master/README.md#main-results-in-lean)
retains Bugeaud's theorem as a hypothesis. The transfers in
this note are paper deductions.

## Draft reply to fourier_wren

Thanks for the reduction and for the Paper 232 reference. The
high-meeting argument only needs an aggregate count. Combining
your proposed bin estimate with the existing fixed-meeting
multiplicity bound gives a sufficient threshold
\(c>213/2287\), about \(0.09314\), for the comparison at
\(X^{1.8296}\). In particular \(c=0.10\) would suffice. The
estimate can use the peak before first descent **within the
first \(L\) shortcut steps**, since every counted meeting is
reached by then. Counting only starts that stay above their
minimum for the first \(\log_2 A\) steps gives order
\(A^{H_2(1/\log_2 3)}/(\log A)^{3/2}\), so this part alone
leaves the required power saving open. The C source for your
first-excursion scan would be helpful for comparing the
independent calculations.
