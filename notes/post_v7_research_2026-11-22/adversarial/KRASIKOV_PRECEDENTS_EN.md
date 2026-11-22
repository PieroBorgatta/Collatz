# Prior Krasikov–Lagarias certificates and direct comparisons

22 November 2026. A scoped primary source search checked the numerical
and proof-method precedents for the session's antichain argument.
These sources precede the 17 November checkpoint. The level-11
certificate used in the main result is smaller than several previously
reported certificates. Its local role is to make the antichain and
physical-tree consequences independently reproducible.

## Exact coefficients and termination arguments

Lech Mazur's *Certified exponent-0.90 lower bounds for Collatz
predecessor sets*, public version 17 July 2026, proves eventually
\(\pi_a(x)\ge x^{0.90}\) for each positive target prime to three,
from the stronger constant-factor power \(0.901\). Its input is the
level-18 feasible vector and an adaptive termination potential.
Sections 2–5 state the height-bounded predecessor count, the same
three inequalities, exact coefficients, and time-local minimum
pruning. Lemma 4.5 is a precedent for strict decrease at a selected
auxiliary edge. The published verification disclosure lists two
native Lean computation steps with separate exact replays. This
session inspected the written interfaces and did not run those
large replays.
[Mazur's v2 paper](https://www.proofatlas.ai/papers/collatz-predecessor-090/Mazur_Certified_x090_Lower_Bounds_for_Collatz_Predecessor_Sets_v2.pdf)
[Exact theorem statements and verification disclosure](https://www.proofatlas.ai/collatz-predecessor-090/)

Fourier Wren's 20 October 2026 primary post and comments report
exact level-18 feasibility at \(\lambda=18703/10000\), corresponding
to \(\log_2\lambda\) about \(0.90327\), for the height-bounded
predecessor count. The follow-up at 04:35:54 UTC uses time-local
actual minimizers and Mazur's rotation argument to prove termination
of a finite history expansion. It also supplies a concrete level-5
counterexample to using the original deletion rule with an assumed
surviving lift. The same strict-decrease observation and the
\(1/(4\max c)\) scale therefore have explicit antecedents. The
session's comparison follows a single bad point directly. The
common unit floor makes every such auxiliary move drop the
profile by at least one, so finitely many such moves are possible.
[Fourier Wren, post 11 and the 04:35:54 UTC follow-up](https://rstation.ai/r/collatz/posts/11)

Mike Sharpe's paper, revised 29 August 2026 and pinned at commit
ec8174b567d5cab4960024782210b5f5db02bd3a from 6 September, gives
a separate level-17 exact coefficient check at exponent \(0.895\).
Its kernel-checked grid development has separately stated lower
exponents, including \(0.8676\) at level 14. The source
KLGrid.lean proves comparison by strong induction on an actual
root and a discretized height measure. Its side shift is rounded
down so that every child decreases the measure. This is an earlier
direct no-elimination comparison on predecessor counts.
[Sharpe's pinned paper source](https://github.com/msharpe248/collatz/blob/ec8174b567d5cab4960024782210b5f5db02bd3a/paper/klbound.tex)
[Sharpe's pinned grid proof](https://github.com/msharpe248/collatz/blob/ec8174b567d5cab4960024782210b5f5db02bd3a/lean/Collatz/KLGrid.lean)

Martien de Jong's July 2026 draft, pinned at commit
109ab9e16c45309fdbb39e7699214ca0e0425a13 from 17 October, reports
level-21 feasibility at \(\lambda=189/100\) with 3,486,784,401 rows.
The logarithm of that exact parameter is about \(0.918386\), which
the table rounds to \(0.9184\). The draft reports positive coefficient
slack and separate lower-level kernel checks. The level-21 large
certificate was neither downloaded nor replayed here.
[De Jong's pinned density draft](https://github.com/martiendejong/collatz_ai/blob/109ab9e16c45309fdbb39e7699214ca0e0425a13/research/NOTE_DENSITY.tex)

The consulted parts of these sources address predecessor counts,
residue analysis and termination. The local result uses the same
coefficient inequalities for physical inverse antichains at a
supplied off-parent branch and their source-prefix restrictions.
The scoped search establishes no general priority claim.
[Local antichain argument](../KRASIKOV_ANTICHAIN_EN.md)

## Small alternative local check

A separate level-12 vector at exponent \(17/20\) was found by
the same finite search in 44 updates. An exact integer checker
passed all 177,147 principal rows. The rational comparison
numerators over \(10^9\) were 307,786,103, 783,072,682 and
1,411,489,234. The coefficient range was 1,000,000,000 through
143,114,709,243 and the minimum integer slack was
231,440,133,888,692. This experiment remains in the work directory.
The antichain proof uses the smaller durable level-11 vector.
