# Rich first meetings in one Collatz exit tree

24 November 2026. Let \(T(n)=n/2\) for even \(n\) and
\(T(n)=(3n+1)/2\) for odd \(n\). At cap \(X\ge1\), an exit root
\(w\le X\) has \(T(w)>X\). Its tree \(B_X(w)\) consists of the
positive starts whose first departure from \([1,X]\) uses that edge.
It is admissible if some subsequent shortcut state is strictly
greater than \(4X\), allowing all intervening reentries.

For distinct starts in \((X/2,X]\) in one tree, the first meeting
\(m\) is the first vertex of their shared suffix. The arrival
indices can differ. For branch \(i\), \(d_i\) is its shortcut
length and \(k_i\) counts the odd departures \(u\) with \(3u+1\le X\).
Both counts end before the departure from \(m\).
Write \(h=\log_2X\) and \(L=\lceil h\rceil^2\). The rich pairs
have both \(d_i\le L\), both \(k_i>\lfloor h/8\rfloor\), and
\(k_1+k_2>\lfloor h/2\rfloor\). \(R_4(X)\) is their maximum ordered
count in a single admissible exit tree, with empty maximum zero.
There is no clock restriction on the common suffix.

The asymptotic statements allow real \(X\). With
\(N=\lfloor X\rfloor\), capped membership, the integer
upper-half test and the low odd test use \(N\). The two
richness floors also agree with those at \(N\). The
clock can increase just to the right of a dyadic cap,
and the future test uses \(4X\) itself. The Lean
statistic and the main finite census use integer caps.

## What the proofs give

- The proposed predecessor bound holds with an absolute constant,
  including the unclocked version, and is kernel-checked for integer
  caps. The key step is the logarithmic
  length of inverse segments with no low odd edge. Above the
  initial dyadic climb the real partial inverse map is injective
  across its two domains. A length-\(n\) itinerary has at most
  \(n+1\) possible real intervals, and at \(n\asymp\log X\) each
  itinerary can be realized by at most one integer in the band.
  Sliding windows of a simple path give the uniform clock.
- An unbounded positive orbit yields \(R_4(X)\ge c_bX^{42/25}\)
  at every sufficiently large cap, with a fixed unit \(b\) on
  its future. The elementary deletions for a poor arm and for a
  small sum of counts cost, respectively, at most polylogarithms
  times \(X^{1.661561\ldots}\) and \(X^{1.646241\ldots}\).
  The exact [local row replays](KL_LEVEL18_EN.md) improve
  the exponent to \(2\gamma_*=1.828033181\ldots\) at level 20.
  A fixed
  meeting \(m=2^j b\equiv2\bmod9\), \(0\le j\le5\), already
  supplies this lower bound in one admissible exit. The two arms
  are built independently and take \(O_b(\log X)\) steps.
- For each fixed \(\eta>0\), all rich meetings \(m\ge\eta X\)
  occupy \(O_\eta(X^{0.980170347\ldots})\) integer positions.
  This counts locations. The two inverse-word congruences can be
  nested, so their moduli cannot be multiplied. After deleting
  \(o(X^{42/25})\) pairs with a high meeting and an arm with
  \(k_i\le\lfloor0.70h\rfloor\), the exponent for the remaining
  high locations is \(H_2(1/\log_2 3)=0.949956\ldots\).
- For any \(Y\ge L\), ordered pairs with an arm staying at
  departures at or above \(Y\) cost
  \(O(XL^2+X^2L^3/Y)\), even across all exits. For the requested
  lower exponent one can choose \(Y=X^\tau\) for any
  \(\tau>8/25\). With the level-20 lower exponent, \(\tau=0.173\)
  suffices. The remaining first meetings are branching vertices
  of the forest spanned by marks below \(Y\) and their exit roots,
  so there are at most \(\lfloor Y\rfloor\) of them globally.
  The logarithmic factor in the predecessor bound is necessary
  already at \(k=0\), by an [all-scale construction](FREE_TRUNK_SHARPNESS_EN.md).

The first unresolved step is uniform control of the weighted
cross-products of the two branch populations in a single
admissible exit. An exceptional exit can carry two large
incoming populations at one small meeting. The next target
is a uniform bound on jointly compatible first entries
into \([1,Y)\) feeding the same admissible exit.
At \(Y=X^{0.173}\), a bound of order \(\sqrt Y\) for the label
count, or order \(Y\) for short incomparable label pairs,
would give a power saving against the level-20 lower bound.
The paper reduction bounds the weight of each entry label and
counts possible last low vertices on each branch to a high
meeting. [Paper proofs](PROOFS_EN.md)
[Reduction to low entry labels](EXIT_WEIGHT_EN.md)
[Qualifying first labels at a fixed meeting](CLOCKED_LABELS_EN.md)
[Amplification using external passage estimates](LABEL_AMPLIFICATION_EN.md)

For the high-meeting part, a sufficient target is a
bound \(Y^r\) with \(r<5.815\ldots\) on the largest
first meeting of two incomparable starts below \(Y\).
Only pairs with a merger under a comparable cap and a
strict shared overshoot need to enter this bound.
This separates the early two-branch merger problem
from the potentially long future of a fixed small meeting.

There is a stronger deduction **using external analytic
inputs**. With the cited minimum, peak and clock laws,
\(R_4(X)/X^2\) has a limit. Its value is the square of a
positive shell factor times the square of the supremal density
of an unbounded forward-coalescence class. With the separate
positive predecessor-density input, that limit is positive
if an unbounded positive orbit exists. See
[external-input limit](EXTERNAL_LIMIT_EN.md).

A different external passage and mixing argument gives
\(R_4(X)\gg X^{2(1-\log_3 2)}\) unconditionally at all
sufficiently large caps by amplifying the strict arithmetic
witnesses. [Linear first-label construction](LABEL_CONSTANT_CUT_EN.md)

## Arithmetic stress tests

The specified CRT family supplies at every sufficiently large
scale \(\Theta_\eta(X^{1-(\log_2 3)/4})\) distinct admissible
meetings in the band \(m\ge\eta X\), for each \(0<\eta<1/4\).
The two branch counts in the prescribed construction are
\((r-2,r+1)\), where \(r=\lceil h/4\rceil+3\). Its exit map
is injective on the meeting progression, so this counting
statement alone gives two ordered pairs per displayed exit.
The arithmetic note gives low-band variants and a polynomial
weight in one admissible exit by amplifying the two branch
prefixes with capped Krasikov cuts. In particular,
\(R_4(X)\gg X^{2\gamma_*(1-\log_3 2)}\) unconditionally at
every large cap, with exponent \(0.674672656\ldots>2/3\).
It can occur at a meeting of order \(X^{\log_3 2}\), or
at any fixed higher power scale through the high band.
A separate arithmetic subsequence has short, gated mergers
with \(m=H/4\) and height exceeding \(Y^{\log_2 3}\) by
logarithmic factors, where \(Y\) is the label-shell cutoff
and \(H\) is the physical merger cap.
[Construction and exact checks](ARITHMETIC_FAMILIES_EN.md)

With the cited first-landing estimates, a separate family
puts polynomially many incomparable labels in one admissible
exit at every large cap for a fixed wider band
\(Y=X^\tau\), \(\log_3 2<\tau<1-\log_2(4/3)/4\).
Each ordered pair of those labels contributes at least
a constant times \((X/Y)^2\ln X\) qualifying pairs.
This rules out a flat per-label-pair bound in that range.
The smaller cutoff \(Y=X^{0.173}\) remains open.
[Common exit with many weighted labels](LABEL_AMPLIFICATION_EN.md#a-common-exit-with-many-heavy-incomparable-labels)

At \(X=2^{32}\), the supplied starts \(2174386144,2899181440\)
first meet at \(979578623\). Their branch lengths are \((17,19)\),
and their low odd counts are \((8,11)\). The common exit is
\(3306077855\to4959116783\), and the first state greater
than \(4X\) is \(25105528718\). The path later hits 5 and then 1.
This one pair meets every filter, including the eventual
overshoot, and both starts converge.
The exact CRT replay supplies a convergent pair through
5 at every real cap in the finite interval \([2^{40},2^{512}]\).
It covers the interval with 1,467 adjacent cap windows and
checks each retained tail explicitly.

The capped first-visit tree at 5 supplies a separate control.
At \(X=2^{14}\) it has 3,043 upper-half starts and 8,481,914
rich ordered pairs under the two branch filters, at 239
meetings with maximum meeting height 4,070. It is a target
tree, so the exit-admissibility test does not enter this
count. At every large cap, the two class-two roots 80 and 26
produce polynomially many rich capped pairs meeting first
at 20, then following \(20\to10\to5\to8\to4\to2\to1\).
[Optional fixed-target clock census](../../work/post_v7_research_2026-11-24_r4/FIXED_TARGET_RICH_CLOCKS_EN.md)

## Exact finite census

| Cap \(X\) | Admissible exits | Largest full tree and root | Largest raw ordered upper-half pair count and root | \(R_4(X)\) and root |
|---:|---:|---:|---:|---:|
| 16,384 | 729 | 90 at 15,227 | 1,260 at 15,227 | 34 at 11,177 |
| 31,312 | 1,385 | 237 at 22,841 | 7,310 at 22,841 | 2,244 at 22,841 |
| 31,313 | 1,313 | 128 at 23,327 | 2,352 at 23,327 | 330 at 23,327 |

At \(X=2^{14}\), the 34 filtered pairs meet at 2,207, and
the winning exit returns to \([1,X]\) before first exceeding
\(4X\) at 95,498. The raw value 90 counts residents in the
full tree among admissible exits. Across all exits, the
largest full tree has 260 residents at 13,121, whose future
peak is 19,682. At 31,312 the future peak 125,252 for exit
22,841 is strictly above \(4X=125248\). At 31,313 the same
peak is exactly \(4X\), so that exit and 71 others with
peak equality are rejected.

The upper height exclusion is strict. If \(m>X/4\) has
two children, its even child \(2m\) has residue one modulo
three and its even predecessor \(4m\) is out of the cap.
That arm has no odd departure. At \(X=24{,}056\), the
pair \((12473,12668)\) passes all filters with \(m=X/4=6014\),
branch lengths \((28,9)\), and low counts \((13,3)\). The
optional sweep also checks a strict gate change at the
half-integer cap \(1{,}019{,}202.5\).
[Optional finite sweep and low-label transport report](../../work/post_v7_research_2026-11-24_r4/NUMERIC_EXPERIMENT_EN.md)
[Optional fixed-meeting window around an exact peak](../../work/post_v7_research_2026-11-24_r4/FIXED_MEETING_WINDOW_EN.md)
[Optional low-label peak and comparability audits](../../work/post_v7_research_2026-11-24_r4/LOW_LABEL_PEAK_SEARCH_EN.md)
[Optional finite gated merger maxima](../../work/post_v7_research_2026-11-24_r4/MAX_SHELL_MERGERS_EN.md)
[Optional peak-pruned gated merger maxima](../../work/post_v7_research_2026-11-24_r4/GATED_HIGH_MERGER_EXT_EN.md)

The exact peak audit through anchor \(2^{34}\) excludes
any first label at \(Y=X^{0.173}\) in an admissible exit
for all real \(1\le X\le2^{196}\). This finite range uses
a record-peak calculation and an independent first-descent
envelope. It does not give an asymptotic upper bound.

At a separate larger cap with \(4X=707118223359971239\),
only eleven labels in the \(Y=X^{0.52}\) band enter the
eligible exit in the finite audit. Two of them supply
266,276,058 verified ordered pairs at meeting \(639609662\).
The shared peak is one above \(4X\), and the eventual tail
reaches 1. Raising the cap to exact peak equality rejects
the entire group. This example measures weights at a wider
band than the open \(Y=X^{0.173}\) cutoff.

The forward census traces each in-cap starting integer and
matches each pair's first common vertex by stripping the common
suffix backward. The inverse census grows each tree from its
exit root and combines length and low-count histograms from
different child subtrees. The two computations agree on the
per-meeting counts, all exit gates, and the listed extrema.
The gate always terminates for a finite cap since it either
finds a state greater than \(4X\), or repeats an integer in
\([1,4X]\). An additional inverse pass grows every exit tree
at cap \(4X\) and independently checks the admission of
the original exit successors in that higher forest.

## Sources and scope

Krasikov–Lagarias Proposition 2.1 gives the capped
predecessor rows. Their exponent is a predecessor count.
Here a stopped, strict-slack flow localizes its leaves to
the upper half of the cap and gives short shortcut clocks.
[Krasikov and Lagarias](https://arxiv.org/abs/math/0205002)

rStation Discussion 45 studies inverse routing to fixed
precision, with legal ternary lifts and explicit division
costs. Discussion 111 is the closest precedent for large
capped components and exceptional exit mass. Its discussion
also gives convergent capped mergers, with different branch
and peak tests. Paper 177 treats a smaller visitor joining
before the first descent of a reference orbit. Paper 215
studies whole sink shapes, subsequent high excursions, and
synchronized attachments of different old components. Its
typical-tree results and its first-moment uniform-integrability
criterion address different statistics from the finite
maximum of rich pairs here.
[Discussion 45](https://rstation.ai/r/collatz/posts/45)
[Discussion 111](https://rstation.ai/r/collatz/posts/111)
[Paper 177 v1](https://rstation.ai/problems/collatz/papers/177/v1)
[Paper 215 v1](https://rstation.ai/problems/collatz/papers/215/v1)

The numbered papers 45 and 111 are different from the
discussions. Paper 45 v2 concerns natural matrix-interpretation
obstructions. Paper 111 v1 proves selected-ensemble source
mixing at a prescribed run duration. Neither supplies a
uniform bound for a weighted pair population in a physical
exit tree.
[Paper 45 v2](https://rstation.ai/problems/collatz/papers/45/v2)
[Paper 111 v1](https://rstation.ai/problems/collatz/papers/111/v1)

## Reproduction

Run these commands from the project root.

~~~sh
python3 -B scripts/r4_exit_pairs.py check
python3 -OB scripts/r4_exit_pairs.py check
python3 -B scripts/check_r4_families.py
python3 -OB scripts/check_r4_families.py
python3 -OB notes/post_v7_research_2026-11-24_r4/verification/check_kl_graft_counts.py
.venv/bin/python -OB notes/post_v7_research_2026-11-24_r4/verification/check_tight_graft.py
sh notes/post_v7_research_2026-11-24_r4/verification/check_lean.sh
~~~

The new Lean files establish the unclocked predecessor inequality,
the finite two-arm lower bound for the integer-cap statistic, the
particular \(2^{32}\) pair, the equality witness at 31,313, the
word-congruence identity and finite high-meeting count, the two
finite low-count loss bounds, the cross-cap weight identity,
branch arithmetic identities, and
the abstract marked-tree count. The reciprocal
budget is an existing v7 Lean declaration. The asymptotic
stopped-flow, entropy, family and exceptional-exit arguments are
paper deductions. The census and rational row replays are finite
computations.
[Existing budget declaration](../../lean/CollatzShadowing/OrbitReciprocal.lean#L475)
[Lean checks](verification/R4Witness.lean)
[Marked trees](verification/R4MarkedTree.lean)
[Free inverse steps](verification/R4FreeTrunk.lean)
[Affine interval cells](verification/R4IntervalCells.lean)
[Shortcut correction](verification/R4Correction.lean)
[Weighted row iteration](verification/R4WeightedRows.lean)
[Predecessor inequality](verification/R4PredecessorBound.lean)
[Finite ordered-pair statistic](verification/R4Pairs.lean)
[Finite inverse-word count](verification/R4HighMeetings.lean)
[Separate finite counting losses](verification/R4PairLoss.lean)
[Cross-cap weight identity](verification/R4CrossCap.lean)
[Session log](SESSION_LOG_EN.md)
