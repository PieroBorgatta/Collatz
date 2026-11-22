# A deep branching antichain with prescribed parity factors

22 November 2026. Paper proof extending the
[one-target mass construction](ONE_TARGET_BRANCHING_MASS_EN.md).
The new cofactor selection forces the constructed catalogue into
the deep half of the shallow/deep split. It keeps the first-arrival
and last-parent guards.

There are arbitrarily large odd unit sources \(b\) with a supplied
actual observed segment above \(b\) ending at an odd unit \(y\).
To this target there is an inverse-prefix-free catalogue of distinct
odd unit sources \(v_i<b\), all with actual first-arrival clocks
exactly two shorter than the observed clock and the same odd depth.
All last odd parents differ from the observed parent. Their total
relative gain exceeds \(b^{1/11000}\) along the chosen sequence.
Every arrival is deep, and every full source parity prefix contains
all binary factors through a common length tending to infinity and
a zero run longer than its logarithmic gap cap. These prefixes
eventually fail each fixed transient binary prefix automaton.
The scale-normalized gain tends to zero.

## A programmed negative bucket rooted at \(-1\)

Use the shortcut map \(T\) also on signed integers. The odd negative
anchor \(-1\) is fixed, with one odd departure per shortcut step.
Starting at the magnitude one, take the exact inverse exponent five,
giving the off-cycle unit eleven by \(u_e=(2^e u+1)/3\).
At each of the next \(k-1\) levels take both unit exponents
among \(3,\ldots,8\), as in the one-target note.

Insert the signed source bridge from Section 7 of that note
into each of these \(2^{k-1}\) paths. Use the same programmed
prefix \(u\) and its odd depth \(j=o(\log k)\) for all leaves.
The bridge exponents are at least
\(9+2\lceil\log_2(k+1)\rceil\) and cost \(o(k)\) shortcut
steps uniformly. They prescribe the new magnitude roots to be
one modulo three. Bucket the new words by their total shortcut
length \(A\), keeping at least \(2^{k-1}/(6k+1)\) of them.
For sufficiently large \(k\) this has
\[
 3k\le A\le9k,\qquad d=k+j+1,\qquad
 c_i\le2^{9k},\qquad c_i\equiv1\bmod3 .
\]
Here \(d\) is the common odd depth and \(-c_i\) are the
distinct negative roots reaching \(-1\) at clock \(A\).
All selected words begin with \(u\) and the long bridge gap.

Fix the clock difference \(r=2\). For a positive cofactor \(m\)
and a large integer \(N\) set
\[
 b=2^N m-1,\qquad v_i=2^{N-2}m-c_i.
\]
All are positive odd, and all have the same residues modulo
three as \(b\), because \(4\equiv1\bmod3\) and \(c_i\equiv1\).
The observed path shadows \(-1\) for \(N\) steps,
and each alternative shadows its \(-c_i\) for \(N-2\) steps.
At clock \(A\) the alternatives meet at
\(3^d2^{N-2-A}m-1\), with equal odd counts.
Thereafter their shadow is the all-one word at \(-1\).

At clocks \(N,N-2\), the compared states are
\[
 Y=3^N m-1,\qquad X=3^{N-s}m-1,\qquad s=A+2-d.
\]
The observed odd count leads by \(s\), and
\(Y=3^sX+(3^s-1)\). For large \(k\),
\(4\le s\le8k+2\). This state is independent of \(N\),
which permits the cofactor selection below.

## Small cofactors with unit sources and a short terminal halving

Apply Weaver 81/v2 Theorem 1 to the state
\((s,3^s-1)\). The bit length of \(2\cdot3^s-1\) is at
most \(2s+1\), so a chosen first absorbing word has length
\[
 s\le h\le(35/2)s+10\le200k.
\]
Its exact cylinder is \(X=x_0\bmod2^h\), by the arithmetic
parity-lift property of the counted labels.
[Weaver, linear absorbing words, Theorem 1 and Section 3](https://rstation.ai/problems/collatz/papers/81)

For each \(N\ge4096k\), let \(m_N\) be the least nonnegative
representative of
\[
 3^{N-s}m_N\equiv x_0+1\pmod{2^h}.
\]
In fact \(0<m_N<2^h\). If the residue were zero, positive
lifts divisible by \(2^h\) would make both comparison
states shadow \(-1\) for \(h\) simultaneous steps. Both
odd counts increase equally, so no absorption occurs.
More generally, \(\nu_2(m_N)\le h-s\): a common initial
shadow of length \(t\) preserves the lead \(s\), then each
further simultaneous step changes that lead by at most one.
Thus a valuation greater than \(h-s\) is incompatible with
the selected absorbing cylinder.

There are digits \(j_N\in\{0,1,2\}\) with
\[
 3m_{N+1}=m_N+j_N2^h .
\]
If the positive source \(2^N m_N-1\) is a nonunit, then
\(m_N\equiv2^{-N}\pmod3\). If this happens at every index
of an interval \(N,\ldots,N+2h\), the digits \(j_N\)
alternate between one and two by reducing this recurrence
modulo three. At even offsets, the two-step update is
\[
 m_{i+2}=(m_i+C2^h)/9,\qquad C\in\{5,7\},
\]
with a fixed \(C\) in that interval. Its fixed point
\(m_*=C2^{h-3}\) is an integer. After \(h\) two-step
updates the difference from \(m_*\) has absolute value
less than \(2^h/9^h<1\). Since it is integral, it vanishes,
which also forces \(m_N=m_*\). But \(v_2(m_*)=h-3>h-s\).
This proves that every interval of \(2h+1\) exponents \(N\)
contains a unit source.

Choose one such \(N_1\in[4096k,4096k+2h]\) and another
\(N_2\in[N_1+h+1,N_1+3h+1]\). For each, let \(z_N\) be
the common state at the first counted absorption, at clocks
\(N+h,N-2+h\). The labels fix the actual observed departure
word after the comparison and its affine formula
\[
 z_N=\frac{3^p(3^N m_N-1)+C'}{2^h},
\]
with fixed \(p,C'\). Its difference at the two choices is
\[
 z_{N_2}-z_{N_1}=
 3^{p+N_1}
 \sum_{i=N_1}^{N_2-1}j_i3^{i-N_1}.
\]
The sum is positive. Otherwise all digits vanish and
\(m_{N_2}=m_{N_1}/3^{N_2-N_1}<1\), a contradiction.
It is smaller than \(3^{N_2-N_1}\), so the difference has
dyadic valuation less than \((3h+1)\log_2 3<5h+2\).
At least one of the two positive states \(z_N\) has
valuation no larger than that of their difference.
Use that \(N\), put \(q=\nu_2(z_N)\), and finish with
\(q\) common halvings. The actual common target
\(y=z_N/2^q\) is odd. The total unrestricted window
after comparison has length
\[
 H=h+q\le6h+2\le1200k+2,\qquad
 4096k\le N\le5096k+1 .
\]

## Physical guards and deep classification

The observed all-one prefix gains \((3/2)^N\); it stays
above \(b\) even after \(H\) further steps because
\(\log_2(3/2)>1/2\). The alternatives all start at least
\(2^{N-3}\). During the first \(A\) steps each retains at
least half its input, and the next \(N-2-A\) steps are all
ones. The lower factor
\((3/2)^{N-2-A}2^{-A-H}>1\) shows that the final
unrestricted window stays above its own source.
Every state along any of the full paths is thus at least
\(2^{N-3-A}\ge2^{4087k-3}\).

Any repeated-state segment would have a cycle clock
\(a\le N+H<2^{13}k\). The cycle gap inequality from the
one-target proof gives \(a\ge4070k\) from its minimum state.
There are at most \(A+H\le1209k+2\) unprotected positions.
All other positions are odd departures from the anchor
shadow. Therefore its homogeneous gain is at least
\[
 (3/2)^{2861k-2}2^{-1209k-2}>1 .
\]
This contradicts the positive-cycle gain being less than
one. Hence the entire actual supplied paths are injective.
The common endpoint is the first visit, including time zero.
The last odd parents differ. A shared parent would have
the same final exponent on both paths, so it would occur at
aligned shortcut clocks with offset two and equal odd counts.
If it occurred before the comparison window, determinism
would give equality at the start of that window, contrary to
the strict lead \(s>0\). If it occurred in the window, it would
precede the chosen first counted absorption, since the common
continuation after absorption uses only even departures.
The alternative first-arrival clocks are all equal, so no
alternative source is a proper inverse extension of another.

Let \(P_i\) be the actual affine correction product of the
alternative path. Its at most \(2^{13}k\) steps and the lower
state bound give
\[
 \ln P_i\le \frac{2^{13}k}{3\cdot 2^{4087k-3}}<2^{-h}.
\]
Its total shortcut clock is \(A_i=N-2+H\), and
\[
 \frac{v_i}{2^{A_i}}\le \frac{m_N}{2^h}\le1-2^{-h}.
\]
Hence \(P_i v_i/2^{A_i}<1\), since
\(-\ln(1-2^{-h})>2^{-h}\). With \(\ell\) the common
odd depth, the actual affine equation gives
\(y=3^\ell P_i v_i/2^{A_i}<3^\ell\).
This is precisely sufficient for the deep test
\(3^\ell>2^{\lfloor\log_2y\rfloor}\).
Also \(M_i=\lfloor\log_2 v_i\rfloor<A_i\), so all
\(M_i\) source bits occur in the actual arrival word.

The programmed prefix and gap lie in these first \(M_i\)
bits because their length is \(o(k)\) and \(M_i\ge N-3\).
The prefix contains every factor of the selected length
\(f\), with \(f\to\infty\) as in Section 7 of the one-target note.
The bridge zero run has length larger than \(\log_2 M_i\)
for large \(k\), since \(M_i=O(k)\). This excludes each
fixed transient prefix automaton and the growing
logarithmic gap cap from the mass theorem.

## Mass and scope

Each arrival has relative gain four from the equal odd
counts and exact two-step shortcut difference. Hence
\[
 \sum_i\Gamma(v_i,y)\ge\frac{2^{k+1}}{6k+1}
 \ge 2^{k/2} > b^{1/11000}
\]
for large \(k\), because \(b<2^{N+h}\) and
\(N+h\le5296k+1\). The observed sources are unbounded.
The normalized mass is \(O(2^{-4095k})\), using
\(b\ge2^{4096k}-1\) and at most \(2^{k-1}\) arrivals.
This lower construction is for the selected supplied
sources and targets. Its words still fit the new linear piece
budget with the dictionary consisting of the word \((1)\).
The shadow of \(-1\) provides one repeated piece. The programmed
and initial inverse words have \(k+j+1\) odd steps. The absorbing
suffix and the last exposed one of the shadow contribute at most
\(h+1\) more exponents, while the terminal halvings only affect
the last gap. At most \(201k+o(k)\) single gaps
and one periodic piece suffice, within \(M_i/6\).
The deterministic absorption theorem is an external paper
input. The cofactor recurrence, unit and terminal parity
selection, and deep height test above are paper deductions.

Weaver 21/v3, Proposition 1 and Theorems 5–6, already uses
least binary cofactors and rotations of powers of three in
protected smaller-source constructions. Corollary 7 treats
the \(-1\) shadow \(2^L u-1\) at a fixed cofactor. Those
applications concern one prescribed companion and use
full rotations for the exponent-frequency conclusion.
Here the cofactor may change at every \(N\). The two finite
interval arguments select a unit cofactor and bound the
terminal halving delay in \(O(h)\) consecutive exponents,
without a mixing statement for the modular rotation.
[Weaver, *Smaller Collatz sources before first descent*, v3](https://rstation.ai/problems/collatz/papers/21)

An exact replay used the programmed prefix \(101\) and checked
three selected source sizes at depths \(9,12,16\), with fourteen
full companion path replays. It included an even absorption with
one final common halving, a bucket of 642 sources, a 65,778-bit
observed source, and the direct integer test \(y<3^\ell\).
The finite examples check the clock, depth and arrival identities.
[Replay](../../../work/post_v7_research_2026-11-22/adversarial/replay_deep_programmed_branching.py)

The standalone [CofactorContraction.lean](CofactorContraction.lean)
checks the integer contraction and the consequence that alternating
nonzero digits force divisibility of the initial cofactor by
\(2^{h-3}\). Both declarations passed Lean with only
`propext`, `Classical.choice`, and `Quot.sound`.
The surrounding modular selection and orbit application remain
paper arguments.
