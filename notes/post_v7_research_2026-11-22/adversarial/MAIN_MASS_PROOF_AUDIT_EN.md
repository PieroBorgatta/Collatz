# Audit of the shallow, deep-prefix, and antichain arguments

22 November 2026. Independent review by a collaborating AI agent.
The three paper arguments below pass under their stated hypotheses.
The arithmetic replays and Lean declarations have the finite scopes
identified below.

## Quadratic rows and shallow target packing

At fixed odd depth and exponent total, removing the least binary term
of the numerator leaves a valuation that recovers the next exponent.
Iteration recovers the word. Numerator spacing modulo \(3^k\) therefore
bounds the quadratic count in each class by the linear count plus twice
the sum of its numerators divided by \(3^k\).

Multiplying a tilted gap weight \(3\cdot4^{-e}\) by its suffix factor
\(2^e/3\) gives the fair weight \(2^{-e}\). With the total held fixed,
the telescoping generating function gives the cumulative-probability
difference and the point term \(2g_d-p_d\). The cumulative difference
is at most one and \(g_d\le3/4\). This verifies the unnormalized
second-moment constant \(5/2\) with normalized residue counting.
For the full row, there are \(6k\) bulk totals and the discarded sup
tail is at most \([6(3/4)^7]^k<1\).

An earlier repeated shortcut state would carry forward to an earlier
occurrence of the final odd observed state. Thus finite odd
injectivity suffices for the attributed shortcut occupancy bound.
If \(Q=3^k\le X=2^N\), counting complete ternary residues on
\([X,2X)\) costs at most \(X+Q\). Combining this with the uniform
\(K(2X)^{19/20}\) bound on occupied targets by Cauchy–Schwarz gives a
relative-mass scale \(b e^{27}(k+1)X^{-1/40}\) up to a uniform factor.
The shallow depth count leaves \(O((N+1)^2)2^{-N/40}\), which is
summable. The selected words need only be distinct at each target.
The finite Lean band inequality fixes both depth and total and uses the
finite row from the selected word image. Full-row energy, the attributed
trajectory bound, and the infinite summation are paper steps.
[Quadratic row proof](../TERNARY_DEPTH_AND_FIXED_TOTAL_EN.md)

## Deep departures and stream masks

The strict deep inequality ends with \(2^{M+N}<2^{A+N+1}\), so the
integer clocks satisfy \(M\le A\). When \(M=A\) the prefix consumes
all departure bits and the odd endpoint bit remains a separate
consequence of the actual word. The aligned source band contains one
integer per length-\(M\) parity prefix. For any shorter length \(L\)
it contains exactly \(2^{M-L}\) per prefix.

The earlier deterministic argument implies at most one first-arrival
word per source and target index. For two off-parent hits the order
of the arrival times is the reverse of the target indices. With three hits
the two earlier arrival times would force a repeated state before the
latest first arrival, which is impossible. On an infinite injective
observed orbit, a later arrival at a smaller target index would force a
repeat on the observed continuation. Combined with
\(\Gamma\le b e^{27}/v\), this pays the full union across targets with
factor two for a finite observed segment.

Each nonempty chunk starts at the origin of its fixed stream. A
prefix cut within a gap or periodic piece is encoded by the length of
the truncated chunk. A cut on a seam requires no extra tag. With a
common dictionary across each band's sources and targets, the tagged
mask count and the direct positive-composition count both give the
claimed envelope \(2^{\lfloor L/2\rfloor}(5/8)^L\). The even and odd
terms give ratio \(25/32\), prefactor \(13/8\), and total \(52/7\).
At \(L=0\) the empty prefix has fraction one. The growing gap and
transient DFA criteria bound the same actual prefix union.
[Source-prefix proof](../PARITY_PREFIX_MASS_EN.md)
[Earlier deterministic Lean theorem](../../post_v7_research_2026-11-17/verification/B_FirstArrivalMultiplicity.lean)

## Krasikov–Lagarias antichains

The even arm is rooted at \(4a\). For \(a\equiv2\pmod9\) the odd
arm uses \(2u\), and for \(a\equiv8\pmod9\) it uses \(u\), where
\(u=(2a-1)/3\). In both cases the scaled cutoff on that arm is
\(2^z(a-1/2)\), and its immediate route to \(a\) is disjoint from
the even arm. Division by three leaves exactly the three fine lifts
from the coarser residue. These are the branches of the original
difference inequalities. On a failed comparison step the positive
integer width decreases strictly if the odd arm is chosen. After
finitely many such moves, continued failure would have to follow
even arms until \(z<2\), where the comparison already holds.

An independent integer replay enumerated the fine lifts directly,
with 59,049 inequalities each in classes 2 and 8 modulo 9 and
19,683 in class 5. The respective minimum integer slacks were
1,464,212,632,347,640, 586,065,042,260,180, and 55,884,580,953,580.
The coefficient range was 1,000,000,000 through 97,105,504,960.
The durable checker expresses the same obligations using a minimum
over the three lifts.

Attaching each graft below its original antichain vertex preserves
incomparability, and any premature hit of the supplied target
would make the chosen parent periodic. Removing shallow words at
fixed target costs only polylogarithmically many candidates.
Removing the common piece-prefix masks costs
\(X^{1/2+\log_2(5/4)+o(1)}\) physical sources, strictly below
the width exponent \(21/25\). The dictionary schedule is fixed
before this exclusion, and a fixed finite union has the same power
saving. The resulting lower bound on relative gain is
\(c_y b X^{-4/25-o(1)}\), which decreases with \(X\).
[Primary difference inequalities](https://arxiv.org/pdf/math/0205002)
[Antichain and graft proof](../KRASIKOV_ANTICHAIN_EN.md)
[Coefficient proof and durable checker](DIRECT_KRASIKOV_COMPARISON_EN.md)
