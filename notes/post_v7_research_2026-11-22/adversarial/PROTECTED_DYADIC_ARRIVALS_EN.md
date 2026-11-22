# Simultaneous protected first arrivals with dyadic gains

22 November 2026. Paper deduction using David Leen's quantitative
counted synchronization. For most positive lifts of a repeated
\(12\) shadow, a growing family of prescribed smaller unit sources
gives actual first arrivals of large relative gain on the high
observed segment.

## Statement

Let \(T\) be the shortcut Collatz map, and let \(J_j(x)\) be the
number of odd departures in its first \(j\) steps. Put
\[
 \alpha=9/8,\quad N=3K+1,\quad
 b=2^N m-5,\quad b_r=2^{N-r}m-5,\qquad m\in3\mathbb Z_{>0}.
\]
Fix \(0<\theta<3\log_2\alpha/(3+\log_2\alpha)\), for example
\(\theta=1/10\), and put
\[
 h=\lfloor\theta K\rfloor,\qquad
 q=\lceil2\log_2(h+1)\rceil,\qquad H=h+q .
\]
Take \(K\) sufficiently large and \(1\le R=o(K)\).
In each block of \(2^H\) consecutive positive multiples \(m\)
of three, all but a fraction
\[
 O\big((R+1)^2/\sqrt K+1/K\big)
\]
have the following property for every \(1\le r\le R\).
The smaller odd unit \(b_r\) reaches an observed odd
state of \(b\) for the first time, at a shortcut clock
exactly \(r\) shorter than the observed clock. The odd counts
agree, and the last odd parents differ. All observed states
after time zero through \(N+H\) exceed \(b\). The observed
segment and each supplied alternative segment are injective
through those arrivals. No chosen alternative source lies
on a different chosen source's arrival path.

On the positive lifts with this property the resulting
unit catalogue has homogeneous relative gains \(2^r\).
Its total relative gain is \(2^{R+1}-2\).
For example \(R=\lfloor K^{1/5}\rfloor\) gives a failure
fraction \(O(K^{-1/10})\). The count is relative to the
chosen shadow cylinders.

## Exact synchronization on complete cofactor blocks

The anchor \(-5\to-7\to-10\to-5\) has departure bits \(110\)
repeatedly. The sources are its positive dyadic lifts and
share these bits through times \(N\) and \(N-r\), respectively.
Both sources are odd units congruent to one modulo three.
Let \(a_i=T^i(-5)\in\{-5,-7,-10\}\) and \(p_i=J_i(-5)\).
The exact lifted endpoints at the comparison clocks are
\[
 Y=3^{p_N}m+a_N,\qquad X_r=3^{p_{N-r}}m+a_{N-r}.
\]
Set \(s_r=p_N-p_{N-r}\) and \(D_r=a_N-3^{s_r}a_{N-r}\).
Then \(Y=3^{s_r}X_r+D_r\), \(1\le s_r\le r\), and
\(|D_r|/3^{s_r}\le17\). To see \(s_r\ge1\), note that
the final departure of the observed prefix of length
\(N=3K+1\) is odd, and is omitted from every shorter prefix.

Use Leen's *Uniform remaining-time estimate* at
\(\lambda=1/h\) and *Fresh labels and exact cylinders*.
For a counted state \((s,D)\) with Haar initial base, the
fraction of bases modulo \(2^h\) that fail to reach \((0,0)\)
by \(h\) simultaneous shortcut steps is at most
\[
 C_\eta(1+s+|D/3^s|^\eta)/\sqrt h
\]
for fixed \(0<\eta<1\). The probability estimate follows
since \(1-e^{-\tau/h}\ge1-e^{-1}\) on \(\tau>h\).
The exact-cylinder lemma transfers this fraction directly
to a complete base residue block, without a modelling
assumption about the positive trajectories.
[Leen, Quantitative synchronization of Collatz trajectories, Sections 2–3](https://zenodo.org/records/23268755)

The coefficient of the cofactor \(m\) in \(X_r\) is odd.
On the stated blocks of positive multiples of three,
each \(X_r\) runs equally through all classes modulo \(2^h\).
The union bound over \(1\le r\le R\) pays at most
\(O((R+1)^2/\sqrt h)\) for failure of any counted absorption.
No independence between the comparisons is used.

The post-prefix observed base \(Y\) also has odd cofactor
coefficient, so its length-\(H\) parity itinerary is
uniform over a complete block. For each start index
\(j\in\{0,\ldots,h\}\), a run of \(q\) zeros starting at \(j\)
has fraction \(2^{-q}\). Excluding all these runs costs at
most \((h+1)2^{-q}\le1/(h+1)\). After any successful
absorption at delay \(j\le h\), both paths are equal.
If the shared state is even, at most \(q-1\) common halvings
reach an odd state. This gives the actual odd arrival
within the protected window, with no change in odd count.

## First arrival and source incomparability

The initial parity sequence of each trajectory is a prefix
of \(110110\cdots\). Its nonempty homogeneous prefix gains
exceed one. Its state at the end of this prefix is at least
\(\alpha^{K-O(r)}b_r\), with \(r=0\) denoting the observed
source. From that point there are at most \(H\) further steps,
each retaining at least half the current value. Since
\(b_r/b\) is bounded below by \(2^{-r-1}\) for large \(K\),
and \(\theta<\log_2\alpha\), every state in this final
window exceeds the original \(b\) for large \(K\), uniformly
for \(r\le R=o(K)\). The whole observed nonempty prefix stays
above \(b\). The minimum of a companion's full window is at
least \(b_r\ge2^{N-r-1}\).

If any of these windows had a repeated state, it would
contain a positive shortcut cycle of length \(a\) and
positive odd count \(p\). Let \(x_{\min}\) be the minimum
state of its full trajectory window. Then
\[
 1\le 2^a-3^p
 =2^a(1-P^{-1})
 \le 2^a\ln P
 \le \frac{2^a a}{3x_{\min}},
\]
where \(P\) is the product of \(1+1/(3x)\) over its odd
departures. This gives \(a\ge N-r-O(\log K)\), because
\(a\le N+H=O(K)\). The cycle segment has at most \(H\)
unprotected steps. In its periodic portion every full
triple contributes homogeneous gain \(9/8\), starting
at any phase. Its gain is at least
\[
 (9/8)^{\lfloor(a-H)/3\rfloor}2^{-H-2}.
\]
The base-two logarithm has leading lower bound
\(\big((3-\theta)\log_2(9/8)/3-\theta\big)K-o(K)>0\).
This contradicts the cycle's gain \(3^p/2^a<1\).
Thus all states of each individual protected path are
distinct, including its source. This proves first arrival
at the selected equal odd endpoint on both paths.

Choose the first counted absorption for each \(r\).
There was no earlier aligned meeting with equal counts,
even before the comparison clocks \(N,N-r\), because
such a meeting persists and \(s_r\ge1\) at those clocks.
If both trajectories had the same last odd parent of the
chosen endpoint, they would spend precisely the same
number of shortcut steps from this parent to the endpoint.
The parent's two visits would then have clock offset \(r\)
and equal odd counts. This is an earlier aligned counted
meeting, since the optional common continuation after
absorption uses only even departures. So the last odd
parents differ.

Finally consider one companion \(b_r\) and a different
root \(b_s\). During \(b_r\)'s anchor prefix each state
has form \(a_j+3^{p_j}2^{N-r-j}m\), for \(0\le j\le N-r\).
For equality with \(b_s\) the anchor difference
\(-5-a_j\in\{0,2,5\}\) would have to be divisible by
\(m\in3\mathbb Z_{>0}\). Thus \(a_j=-5\). The remaining
equality \(3^{p_j}2^{N-r-j}=2^{N-s}\) requires \(p_j=0\),
so \(j=0\) because the very first bit is odd. It then
requires \(r=s\). After the anchor prefix all states are
above \(b\), so no other chosen source appears there either.
In particular the arrival words at any shared target
are inverse-prefix-free. This remains true after extending
each path along the protected observed segment to one
common endpoint, since the observed segment has no
companion source. A statement about eventual returns outside
the protected window would need its own guard.

The actual Syracuse exponent sums are the actual shortcut
clocks from their respective odd sources to the odd target.
The equal odd counts and exact clock difference \(r\)
give the gain ratio \(2^r\), and summing gives the total.

## Precedent and scope

The counted-pair process and the quantitative estimate are
external inputs. Weaver's paper 1/v3, Lemma 12 and Theorems
13 and 15, already applies the same input to negative
rational shadows and proves pre-descent coalescence with a
prescribed potentially growing dyadic reduction. The present
application uses the integer anchor \(-5\), treats a
simultaneous collection, and proves the exact first-arrival,
last-parent and inverse-prefix guards on the protected
windows. The proof's new arithmetic is the cycle exclusion
and companion incomparability in this setting. The cofactor
proportion does not select exits for individual exceptional
inputs or for arbitrary supplied observed futures.
[Weaver, Inverse minima and escape to smaller Collatz sources](https://rstation.ai/problems/collatz/papers/1)

The Leen interface was read from the author-deposited TeX
with SHA-256
2dd65fc17137f55d49d6cc9dc283660b524368a43182dc4a52901d12cd5056bd.
The new guarded deductions are paper proofs. No independent
compiler replay of the external probabilistic input is asserted.

The exact integer replay selects twelve successful cofactor
values in each of the ranges \((K,R)=(80,1),(160,2),(320,3),
(640,4),(1280,5)\). It then follows both paths directly
from their positive sources through the full protected
window. The sixty original sources yield 180 guarded
first arrivals. It checks injectivity, distinct last odd
parents, source incomparability, and the exact horizon
and counts. The largest source has 3,852 bits. This replay
checks witnesses and does not estimate the failure fraction.
[Replay](../../../work/post_v7_research_2026-11-22/adversarial/replay_dyadic_clocks_and_arrivals.py)
