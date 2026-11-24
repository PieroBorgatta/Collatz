# Growing neighboring exclusion families in each comparable band

24 November 2026. Paper deduction. The growing-window
examples can be selected in every sufficiently large
comparable source band. With ordinary clock at most
\((1+\varepsilon)\log_2 a\) for each start \(a\), the
construction gives a positive power of the scale in
distinct original sources. With a fixed larger clock
coefficient, the source count can be made arbitrarily
close to linear in logarithmic exponent.

## A positive power with the sharp clock factor

Fix \(K,m\), the observed ternary unit class, and
\(0<\varepsilon\le1\). Let \(Y\) be a large physical
source scale. Set
\[
 \theta=\min\{1/40,\varepsilon/32\},\qquad
 D=2\left\lfloor c_\varepsilon\sqrt{\ln Y}/2\right\rfloor
\]
for a sufficiently small fixed \(c_\varepsilon>0\).
Choose the same observed critical and optional later
ordered-return word as before. Its initial precision
fits below the logarithmic neighboring cutoff.
The parallel refinement has precision
\(L=O(D^2)\), with an absolute clock constant.
One may also impose the physical peak tests during
that finite refinement. Write \(k\le L\) for its
common odd count and append the common odd departure
and division block as before, with \(N=k+1\),
constant \(C'\le4\cdot3^L\), and modulus
\(Q=3^{N+m}\).
[Parallel finite refinement](PARALLEL_NEIGHBOR_EXCLUSION_EN.md),
[later ordered return and merger](LATE_ORDERED_RETURN_AFTER_EXCLUSION_EN.md),
[optional physical peak control](PHYSICAL_PEAK_WINDOWS_EN.md)

Take \(X=\lceil Y^\theta\rceil\) for the terminal
scale and keep the fixed comparator ratio \(R\) from
the fast-progressions lemma. Choose the integer \(A\)
so that
\[
 2Y/X \le 2^A/3^N < 4Y/X .
\]
For large \(Y\) this gives a positive extension
exponent \(E=A-L\). The required terminal residue
of \(q\) is fixed modulo \(Q\); it may depend on
\(Y,D\) and the selected prefix. Reduce
\(c_\varepsilon\) so that
\[
 Q2^h<X^{1/2},\qquad 3^L<Y^{1/2},\qquad
 (1+\log_2 3)(L+1)<(\varepsilon/4)\log_2 Y
\]
for all sufficiently large \(Y\), where \(h=O(\ln Q+1)\)
is the comparison horizon in the terminal lemma.
This is possible since \(L=O(c_\varepsilon^2\ln Y)\).
The lemma gives a positive fraction of the class
\(q\bmod Q\) in \([X,RX)\) reaching one within
\(8\log_2(RX)\) ordinary steps and with ordinary
peak at most a constant times \(X^{17}\).
Since \(17\theta<1\), this terminal peak is below
\(Y-2\) for large \(Y\).
[Uniform fast terminal classes](FAST_TERMINAL_PROGRESSIONS_EN.md)

Each such \(q\) gives the distinct source
\(b=(2^Aq-C')/3^N\) in \([Y,4RY)\).
All the isolated affine coincidences are below
\((D+4)3^L<Y\). Thus every nonzero selected
neighbor misses every earlier named odd mark
at all clocks, by the low terminal peak and the
even internal states of the division block.
The ordinary clock from any \(a=b-d\) is at most
\[
 A+N+8\log_2(RX)
 \le (1+7\theta)\log_2 Y
    +(1+\log_2 3)N+O_R(1)
 \le(1+\varepsilon)\log_2 a
\]
for large \(Y\), since \(a\ge Y-D\).
There are \(\gg X/Q\gg Y^{\theta/2}\) such
distinct \(b\). Each has \(\gg_\varepsilon\sqrt{\ln Y}\)
excluded nearby odd starts per side and, in the
growing-run version, \(\gg_\varepsilon\ln\ln Y\)
distinct early marks.

## A nearly linear count with a larger clock bound

Fix \(0<\eta<1\). For the basin of one use the
conditional peak tightness on fixed proportional
bands from Paper 215, Section 8. Its ordinary form
follows from the at-most-two factor between the
ordinary and shortcut peaks. The positive density
of comparators reaching one within \(8\log_2 u\)
comes from the fast input. Choose a sufficiently
large fixed \(K_{\rm peak}\) so the part of the
basin exceeding \(K_{\rm peak}X\) has density less
than half the fast comparator lower bound on
\([X,RX)\). This leaves a positive fraction of
comparators satisfying both tests. No independence
between the two tests is used.
[Conditional peak tightness, Weaver, Paper 215 v1, Section 8](https://rstation.ai/problems/collatz/papers/215/v1),
[positive-density logarithmic-time convergence](https://www.proofatlas.ai/formalizations/positive-density-log-time-collatz/)

Run the same complete-block comparator proof on
this positive fraction. In the progression the
ordinary peak is at most
\(\max\{K_{\rm peak}X,2^{h+1}RX\}\) and the
ordinary clock is unchanged after counted merger.
Now take \(X=\lceil Y^{1-\eta/2}\rceil\) and
\(D\) a sufficiently small fixed multiple of
\(\sqrt{\ln Y}\). Choose \(A\) by the same
twofold scale rule. The multiplier \(2^h\)
and modulus \(Q\) can be made at most
\(Y^{\eta/4}\), uniformly at sufficiently large
\(Y\). This keeps the terminal peak \(o(Y)\)
and gives \(\gg Y^{1-\eta}\) distinct sources
in \([Y,4RY)\). The ordinary clock is at most
\(8\log_2 a\) for every start in the pool:
the above calculation has coefficient
\(8-\tfrac72\eta\) before the \(N\) contribution,
which is made smaller than \(\eta\log_2Y\).
The all-clock exclusion, later positive
returns and nearby width remain as before.

The second count uses the stated external peak
tightness. The first uses only the fast-convergence
density and the elementary peak bound for its
comparators. Neither calculation assumes a rate
of convergence for the peak distribution.
