# Shift-averaged finite mixing for marked first arrivals

22 November 2026. Paper deduction for actual ordinary first
arrival at a supplied positive odd unit target. Averaging
translations replaces the factor \(Q\) in the earlier adjacent
variation bound by a square root of a logarithm of \(Q\). A common odd state after
counted fusion preserves the last-parent mark with a height guard
that depends only on the target. The scalar marked mass remains
an input to the quantitative cutoff.
[Earlier finite onset test](../../post_v7_research_2026-11-22/QUANTITATIVE_MARKED_ONSET_EN.md)
[Weaver, synchronization of growing blocks, paper 124/v1, Lemma 2](https://rstation.ai/problems/collatz/papers/124/v1)

## Finite shifted test

Use \(T_0\) for the shortcut map and \(C\) for the ordinary map.
Let \(y\) be a nonperiodic positive odd unit, with actual observed
odd parent \(p\). The mark is \(A=P(y)\setminus P(p)\), where
the predecessor sets include time zero. An actual first arrival
at \(y\) from a source greater than \(y\) lies in \(A\) exactly
when its last odd parent differs from \(p\), provided it has an
odd step before the arrival. A later visit to \(p\) would give a
positive return of \(y\).

Write \(d=\ln(4/3)\), \(c_0=3/d\),
\(\sigma_6^2=2(\ln6)^2/d^3\), and use the same smooth
\(0\le\phi\le1\) supported on \([-1,1]\). The finite weight
\(H(v)\) is zero outside \(A\). On \(A\), it is
\[
 H(v)=\phi\!\left(
       \frac{\tau_y(v)-c_0\ln v}{\sigma_6\sqrt{\ln v}}\right),
\]
where \(\tau_y\) is the actual first ordinary arrival time.
Let \(T=2^{M+1}\), \(S=[T/2,T)\cap\mathbb N\), and
\(F_T=|S|^{-1}\sum_{v\in S}H(v)\).

For \(j\ge0\), let \(\epsilon_t(j)\) denote the fair fraction
of \(v\bmod2^t\) for which \(v,v+j\) have not fused by
shortcut time \(t\) with equal odd counts. This property is
periodic in the starting value \(v\). Under a lift of \(v\)
by \(2^t\), both parity words remain fixed. Their shortcut
outputs shift by \(3^J\), where \(J\) is their respective
odd count, so a matching pair of counts and outputs is
unchanged by the lift. Write
\(\bar\epsilon_t(Q)=Q^{-1}\sum_{0\le j<Q}\epsilon_t(j)\).

For \(\theta>0\) put
\[
 a_\theta=\tfrac12\big(2^\theta+(2/3)^\theta\big).
\]
For every modulus \(Q\ge1\), any union \(E\) of its residue
classes, and integers \(t,h\ge1\) with \(t+h\le M\),
\[
\begin{split}
 \left|\frac1{|S|}\sum_{v\in S}H(v)\mathbf 1_E(v)
       -\frac{|E|}{Q}F_T\right|
 \le{}&\bar\epsilon_t(Q)
     +2a_\theta^{t+h}(2y/T)^\theta\\
 &+2^{-h}+C_\phi Q/T .
\end{split}
\tag{1}
\]
Here \(|E|\) counts residue classes. The estimate is uniform in
the observed parent \(p\).

To prove (1), use the centered \(Q\)-periodic sequence
\(b(v)=\mathbf1_E(v)-|E|/Q\). Average the translated sums
\(\sum_{v\in S}b(v)H(v+j)\) over \(0\le j<Q\).
Their overlap interior vanishes, since at each interior
point \(u=v+j\) the average of \(b(u-j)\) over all \(Q\)
consecutive shifts is zero. There are at most \(2(Q-1)\)
boundary points, each contributing at most one in absolute
value after averaging. Thus the desired left side is paid by
that boundary cost divided by \(|S|\) and the mean
\[
 \frac1{Q|S|}\sum_{j=0}^{Q-1}\sum_{v\in S}
             |H(v)-H(v+j)|.
\]

For each particular \(j\), the fusion failure fraction on \(S\)
is exactly \(\epsilon_t(j)\), since \(S\) is a complete
union of periods. A good pair has the same ordinary clock
\(t+J\) at the fused shortcut state. Require both paths
to stay strictly above \(y\) through shortcut time \(t+h\),
and require some odd departure in positions \(t,\ldots,t+h-1\)
of \(v\). The two paths then share an odd state before any visit
to \(y\), at the same ordinary clock. The inserted ordinary
states before the endpoint of an odd shortcut step have value
\(2T_0(x)\), so the same guard covers the ordinary paths.
Any first hit of \(y\) occurs later, through the same last odd
parent, and has the same clock on both paths. If there is
no hit, both weights are zero. This comparison imposes no
pre-fusion height condition involving \(p\).

For a common first-hit clock \(\tau\), the derivative of the
weight as a function of the real argument \(v\) is
\(O_\phi(1/(v\sqrt{\ln v}))\) on the support of
\(\phi'\). Indeed the derivative of its normalized argument
\(z\) equals
\(-c_0/(\sigma_6 v\sqrt{\ln v})-z/(2v\ln v)\), and
\(|z|\le1\) when \(\phi'\ne0\). A good pair therefore costs
\(O_\phi(j/(T\sqrt{\ln T}))\).

The absence of an odd departure in the specified range has
fraction exactly \(2^{-h}\), by exact dyadic parity coding.
For either marginal of a shifted pair, all first \(t+h\)
departure bits are fair when \(v\) ranges over \(S\). A
start \(u\ge T/2\) satisfies
\(T_0^s(u)\ge uF_s\), where \(F_s=3^{J_s}/2^s\).
The event of a shortcut value at most \(y\) by \(t+h\)
implies \(\min_{s\le t+h}F_s\le2y/T\).
In the fair ensemble \(F_s^{-\theta}\) is a positive
submartingale with expectation \(a_\theta^s\). At the
first crossing of \((T/(2y))^\theta\), its conditional
expectation at the terminal time is at least its current
value, since \(a_\theta>1\). This gives a failure fraction
at most \(a_\theta^{t+h}(2y/T)^\theta\) for either marginal.
Summing the exceptional and good costs proves (1).

If a deterministic guard is preferred, use
\(B=\max(y,p)\) and \(T/2>2^tB\). Each shortcut step
retains at least half its starting height, and its inserted
ordinary state exceeds its shortcut endpoint. Both targets
are then avoided until fusion, with no need for the
post-fusion odd departure or the two probabilistic height terms.

## Quantitative use with arbitrary residue unions

Leen's uniform pair theorem starts the canonical process
at count gap zero and offset \(D=j\). Its bound is
\[
 \min\left\{1,A\sqrt{\frac{1+\ln(1+j)}{t}}\right\}.
\]
The exact cylinder realization identifies that Haar
failure probability with \(\epsilon_t(j)\). Thus the
shift average is \(O(\sqrt{(1+\ln Q)/t})\).
Weaver's more general Lemma 2 gives the same bound here,
and allows arbitrary initial count gap \(k\) by replacing
the numerator by \(1+k^2+\ln(2+U)\) with normalized offset
\(U\). Its deterministic burn-in has length
\(O(1+\ln(2+U))\). The expected fractional offset
contracts to a bounded moment, and the expected squared
count gap after burn-in is at most \(k^2\) plus the
burn-in duration. The translation argument uses the
pair estimate individually, without requiring simultaneous
fusion of the whole \(Q\)-member block.
[Leen, Uniform pair absorption](https://doi.org/10.5281/zenodo.23268755)
[Weaver, paper 124/v1, Lemma 2](https://rstation.ai/problems/collatz/papers/124/v1)

Fix \(\beta<\frac12\log_2 3\) and suppose \(y\le T^\beta\).
Choose a small fixed \(\theta>0\) such that
\(\log_2 a_\theta<\theta(1-\beta)\), possible since
\(\theta^{-1}\log_2a_\theta\to1-\frac12\log_2 3\).
For \(t+h=M\) the height error is \(O_\beta(T^{-c_\beta})\)
for some \(c_\beta>0\), independently of \(p\).
This admits \(h\) logarithmic in the desired reciprocal
error and \(t=M-h\).

The same target window makes the shallow-word deletion
uniform. At an actual first arrival from \(v\in S\) of
odd depth \(k\) and shortcut clock \(A_0\), the shallow
condition \(3^k\le2^{\lfloor\log_2y\rfloor}\) gives
\(k\le \beta(M+1)/\log_23\). Its affine identity and the
first-arrival correction bound give
\[
 2^{A_0}y=3^k vP_v\le yv e^{27},\qquad A_0\le M+C .
\]
For a fixed target, each word determines at most one source.
The number of positive gap compositions of length \(k\)
and total at most \(\lfloor M+C\rfloor\) is
\(\binom{\lfloor M+C\rfloor}{k}\).
The sum over the displayed \(k\) is exponentially sparse
relative to \(2^M\), by the fair binomial lower-tail bound
with a fixed margin below \(k/M=1/2\). No peak hypothesis
is needed for this deletion.
[Exact depth split and correction scope](../../post_v7_research_2026-11-22/TERNARY_DEPTH_AND_FIXED_TOTAL_EN.md)

In the finite onset application, suppose a scalar lower
bound \(F_T\ge f>0\) is available. Take the geometric
tail prefix length \(K=O(1+\ln(1/f))\) and
\(Q=3\cdot2^K\) as in the earlier residue test. Take
\(h=O(1+\ln(1/f))\) so the odd-state exception is a small
multiple of \(f\). The source size condition
\[
 M\gg f^{-2}(1+\ln(1/f))
\]
then pays the shift-averaged coalescence term. Its
implicit constant depends on the cited pair bound.
The target-window height and shallow errors decay
exponentially in \(M\), and the boundary cost \(Q/T\)
also does so after fixing \(K\). The remaining finite
requirements are the stated mask fraction, the Shaik
passage exception and geometric estimates, and a scalar
lower bound for \(F_T\) on the same source band. In
particular the argument does not identify a target-dependent
size where that scalar lower bound first holds.

## Matching lower bound for the averaged pair failure

The dependence on the modulus in the pair input is sharp
even after shift averaging. For every integer \(Q\ge2\)
and \(t\ge1\),
\[
 \bar\epsilon_t(Q)\asymp
 \min\left\{1,\sqrt{\frac{1+\ln Q}{t+1}}\right\}
\]
with absolute constants. The upper bound is the uniform
pair estimate above. The lower bound follows from the
exact cylinder law and the positive-level embedded walk.

First take \(Q=2^K\), \(K\ge1\). Choose the shift \(D\)
uniformly in \([0,2^K)\) and the original source \(V\)
independently Haar. The residues of \(V,V+D\) modulo
\(2^K\) are independent uniform. Their first \(K\)
parity words are therefore independent and fair, even
though the infinite trajectories are coupled. The
canonical level at time \(K\) is
\[
 s=\left|\sum_{i=1}^K U_i\right|,
\]
where the \(U_i\) are independent with probabilities
\(1/4,1/2,1/4\) on \(-1,0,1\). The second moment is
\(K/2\) and the fourth moment is
\((3K^2-K)/4\). By Cauchy–Schwarz,
\[
 \Pr(s\ge\sqrt K/2)\ge 1/12,
\]
since the expectation of \(s^2\) on this event is at
least \(K/4\).

If \(s>0\), counted absorption has not occurred at
time \(K\). Condition on the fixed value of \(D\) and
the actual prefix of the canonical process. The future
labels are still fair. Until the first return to zero,
the positive-level embedded walk is a symmetric nearest-
neighbor walk. Its number of moves is at most the
number of elapsed shortcut steps, since holding steps
only consume additional time. If \(W_n\) is the ordinary
symmetric walk from zero, reflection gives the identity
\[
 \Pr_s(\text{no return to zero in the first }n\text{ moves})
    =\Pr(1-s\le W_n\le s).
\]
Summing the central binomial masses in that interval
gives a lower bound \(c\min(1,s/\sqrt{n+1})\) with an
absolute \(c>0\). In detail, each compatible-parity
integer of size at most a sufficiently small fixed
multiple of \(\sqrt{n+1}\) has probability at least
a constant times \(1/\sqrt{n+1}\), by the central
binomial estimate. For \(s\ge1\), the displayed interval
contains order \(\min(s,\sqrt{n+1})\) such integers,
up to absolute changes for bounded \(n\).

For \(t\ge K\), apply this with \(n=t-K\), and average
the positive fraction of states with \(s\ge\sqrt K/2\).
This gives \(c'\min(1,\sqrt{K/(t+1)})\).
For \(t<K\) the same independence of the first \(t\)
parity words already gives nonzero level with probability
at least \(1/12\). For arbitrary \(Q\ge2\), retain only
the first \(2^{\lfloor\log_2 Q\rfloor}\) shifts in its
average, a fraction at least one half, and apply the
dyadic result. Exact finite residue realization transfers
every fixed \(t\) statement to any aligned source octave
with at least \(t\) free bits. The lower bound concerns
counted fusion. A particular marked-label difference
may be small on some nonabsorbed pairs.
[Leen, canonical cylinders and the embedded level walk, Sections 2–3](https://doi.org/10.5281/zenodo.23268755)
