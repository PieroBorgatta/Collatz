# Finite descriptions of two branches before a first meeting

24 November 2026. Use the shortcut map, cap convention, and clocks
from the [R4 note](../post_v7_research_2026-11-24_r4/README_EN.md).
Put \(h=\log_2 X\), \(L=\lceil h\rceil^2\), and
\(\xi=1.828033181604\ldots\), the level-20 conditional lower
exponent. The exclusions below hold over all exits together and
include low meetings. They count ordered pairs of starts after
specifying an upper bound on the description of one path. The
common suffix after the meeting plays no role.

## Close parity words with asynchronous arrivals

For a branch of \(d\) steps write its departure parity word in
forward order. Align two words at their right ends, and let \(B\)
be the Hamming distance on the overlap. Fix the longer source,
the two lengths, and the set of differing positions. This gives
every bit of the shorter word. The endpoint is determined by
the longer source and its clock. On a fixed parity word the
map to its endpoint is affine of strictly positive slope, so
there is at most one shorter source.

For a finite source set \(S\) with both clocks at most \(L\), the
resulting ordered count is at most
\[
2|S|(L+1)^2\sum_{j=0}^{B}\binom Lj.
\]
The factor two includes either orientation. This bound allows
every terminal coincidence. It therefore also applies to first
meetings and at unequal clocks, including the clock-zero case
before additional filters. The finite codebook and the injectivity
of a parity word at a given endpoint are checked in
[Lean](verification/R4Mismatch.lean).

For \(B=\lfloor\beta h/\log_2 h\rfloor\) with fixed \(\beta>0\),
the codebook size satisfies
\[
\log_2\sum_{j\le B}\binom Lj \le (\beta+o(1))h,
\]
by \(\binom{L}{B}\le(eL/B)^B\). For actual seeds
\(|S|\le X\), every fixed \(\beta<\xi-1\) is removable at cost
\(o(X^\xi)\). In particular \(\beta=0.82\) suffices. The bound
also holds with \(|S|\) the population in a given exit.

A separate exclusion uses the number of consecutive runs of
different positions rather than their total length. A set of
\(r\) nonempty runs in a word of length \(e\) is determined by its
\(2r\) distinct boundaries in \(\{0,\ldots,e\}\). Replace the
binomial sum by \(\sum_{r\le R}\binom{L+1}{2r}\), and the same proof
removes \(R\le\lfloor\beta h/(2\log_2 h)\rfloor\). This allows long
runs in which every position differs.

The same exponent applies to ordinary edit distance between the
two complete words. For a fixed source and clock, encode the
\(j\) edits by their ordered types and the lengths of the \(j+1\)
common stretches. A deletion, a substitution and either inserted
bit give four types. The sum of the common lengths is fixed by
the source word and the types. Thus the number of codes is at
most \(4^j\binom{L+j}{j}\). Each code specifies the whole other word,
whose endpoint already determines its source. The ordered count
is at most \(|S|(L+1)\sum_{j\le B}4^j\binom{L+j}{j}\), with the
same \(X^{1+\beta+o(1)}\) bound for seed pairs and no prescribed
alignment. This edit variant and the run variant are paper results.

One can apply the codebook to the two first labels below \(Y\)
instead. If they are strictly before the meeting, their clocks
are at most \(L\). For \(Y=X^{0.173}\), using the previous weight
ceiling \(O(L^2X/Y)\) per label gives the bound
\(X^{2-0.173+\beta+o(1)}\). Thus \(\beta=0.001\) is removable
for the label words. This statement uses the actual label
suffixes. Replacing their mismatch counts by those of the full
seed branches can change the selected population substantially.
[First-label weight ceiling](../post_v7_research_2026-11-24_r4/EXIT_WEIGHT_EN.md#first-low-labels)

## Blocks starting at their odd floor

Let \(u>0\) begin a block of \(d\) steps ending at \(v\). Write
\(j\) for its odd departure count. Assume every odd departure of
the block is at least \(u\). Even departures may go below \(u\).
Write \(P_i\) for the partial forward affine correction to time
\(i\), so \(P_0=1\), the \(P_i\) are nondecreasing, and
\(uP_d=2^d v/3^j\). At an odd departure from \(n_i\),
\[
 u(P_{i+1}-P_i)=\frac{uP_i}{3n_i}\le\frac{P_d}{3}.
\]
Even ticks have zero correction. Summing gives
\(u(P_d-1)\le jP_d/3\). If \(u\ge j\), this also gives
\(P_d\le3/2\) and \(u(P_d-1)\le j/2\). Hence for fixed
\((d,j,v)\) those sources lie within \(j/2\) of the homogeneous
value. There are at most \(j\) positive sources with \(u<j\).
Consequently a uniform bound is \(2j+1\) sources, including
\(j=0\), for which the affine equation has at most one source.
This argument uses the floor only on odd departures. It has no
minimum height or simplicity assumption. The bounded displacement
and the integer fiber bound are checked in
[Lean](verification/R4OddRecords.lean).

For a complete arm, count the strict running minima among its
odd departures, with the first odd departure counted as a record.
Cut the arm at each such record. The initial piece, if present,
is all even. Every later piece begins at its odd floor. For a
piece of length \(\ell\), the upper number of possible starts at
its specified endpoint after summing the odd count is
\(\sum_{j=0}^{\ell}(2j+1)=(\ell+1)^2\). Decode the pieces backwards
from the meeting. The choices multiply. For \(s\) positive lengths
of sum at most \(L\), there are \(\binom Ls\) length lists, and
\(\prod_i (1+\ell_i)^2\le(1+L/s)^{2s}\).

Fix one seed and its clock to the meeting, then encode the other
arm. If at least one arm has at most \(K\) odd records, the ordered
count is at most
\[
2|S|(L+1)\left[1+\sum_{s=1}^{\min(L,K+1)}
\binom Ls(1+L/s)^{2s}\right].
\]
The initial 1 accounts for an empty arm. For
\(K=\lfloor\rho h/\log_2 h\rfloor\), the bracket is at most
\(2^{(3\rho+o(1))h}\). Indeed each summand is at most
\([C(1+L/s)^3]^s\), whose bound is increasing over the relevant
range, and \(\log_2(L/(K+1))=\log_2 h+O(\log_2\log_2 h)\).
Thus every fixed \(\rho<(\xi-1)/3\) is removable at cost
\(o(X^\xi)\). The value \(\rho=0.275\) gives exponent
\(1.825+o(1)\). This holds even for an arm that goes much lower
than \(Y\) before a high meeting. A large purely even drop has
no correction cost.

## A mixed description on a fixed upper corridor

The Hamming description can also leave selected intervals of the
second word unspecified. Suppose that the shorter branch has at
most \(K\) intervals of departures at or above \(cX\), \(c>0\)
fixed, with at most \(B\) mismatches on its other departures.
Encode both clocks, the interval boundaries, and the mismatch
set outside them. Decode backwards. On an interval of length
\(\ell\) at or above \(cX\), for a fixed odd count and endpoint,
the affine correction gives \(O_c(1+\ell)\) candidate starts.
Indeed its correction logarithm is at most \(\ell/(3cX)\),
and the homogeneous source is \(O(X)\). Enumerate the odd count
as well. A fully specified word on any complementary interval
has at most one start. This gives the paper bound
\[
O_c\left(|S|(L+1)^2 (C_c(L+1)^4)^K
             \sum_{j\le B}\binom Lj\right).
\]
For a slowly growing ratio \(X/Z\) in place of fixed \(1/c\),
the per-interval factor gains a term of order \(X/Z\). The
fixed corridor allows arbitrarily many mismatches within a
bounded number of its intervals. The short-code deletions and
the odd-record deletion apply separately.

The remaining possibility at the level-20 exponent requires a
large parity description and many odd records on both branches.
The codebook arguments give no upper bound on the mass with all
these properties in the same admissible exit.
