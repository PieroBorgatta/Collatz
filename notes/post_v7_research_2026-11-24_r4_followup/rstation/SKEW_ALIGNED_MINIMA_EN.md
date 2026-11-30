# Compatible minima at skew aligned heights

30 November 2026. Follow-up to
[Post 114](https://rstation.ai/r/collatz/posts/114) and the
[aligned-prefix bounds](ALIGNED_HIGH_MEETINGS_EN.md).
We count ordered rich pairs with \(m\ge\eta X\) over all
admissible exits, with fixed \(0<\eta<1/4\). Both actual
premeeting minima are odd units below \(X^{0.173}\).
Their paths to \(m\) stay at or above their respective
minima and take at most \(L=\lceil\log_2 X\rceil^2\) steps.
Write
\[
 h=\log_2 X,\quad \sigma=\log_2 3,\quad s=\sigma-1,\quad
 p=1/\sigma,\quad \delta=H_2(p),\quad \xi=2287/1250.
\]

Let \(a\in[A,2A)\) be the longer-clock minimum and let
\(b\in[B,2B)\) be the other, with dyadic \(A,B\).
Put \(F=\min(A,B)\) and \(n=\log_2 A\). We take
\(F\ge X^\varepsilon\) for a fixed \(\varepsilon>0\).
Let \(d\ge0\) be the clock difference, \(u=T^d(a)\) the
start aligned with \(b\), and \(R=u/A\). We count one
orientation and allow a factor two for ordered pairs.

## Compatibility in the original bins

Let \(e\) be the difference of the full odd departure
counts to the meeting. The affine identity gives
\[
 b=\Lambda a\,P_a/P_b,\qquad \Lambda=3^e/2^d,\qquad
 1\le P_a,P_b\le \exp(L/(3F)).
\]
Each \(P\) is the product of \(1+1/(3u')\) over the odd
departure states \(u'\) on its path. Since \(F\) is larger
than \(L\) for large \(X\), we obtain
\[
 e=p(d+\log_2(B/A))+O(1),\qquad
 b=\lfloor\Lambda a\rfloor+q,\qquad
 |q|\ll (L+1)B/F. \tag{1}
\]
For each \(d\) there are \(O(1)\) possible \(e\).
The offset estimate uses the original minimum scales,
even when \(u\) is far above them.

We use the [dyadic seed and fixed-target estimates](../PREMEETING_MINIMA_EN.md#an-estimate-for-one-pair-of-dyadic-bands).
A compatible pair of actual minima carries at most
\(O(X^2(L+1)^4/(AB))\) pairs of band seeds. For a fixed
premeeting vertex, at most \(O((L+1)^2)\) minima in a
specified bin can reach it while staying above their
minimum within the clock. A vertex \(m\) fixes its exit.
There are at most \(L+1\) possible meeting positions for
a given minimum.

## A parity count that starts before alignment

Define
\[
 v=\sqrt{p/(1-p)},\qquad K_v=(1+v^2)/2,\qquad
 \rho=v/K_v,\qquad \lambda=\log_2(v)/\sigma .
\]
For \(R\ge R_0\ge1\), the contribution per bin is
\[
 O_{\eta,\varepsilon}\!\left(
 X^2\operatorname{polylog}X\,\frac{A^{\delta-1}}{F}
 R_0^{-\lambda}\right). \tag{2}
\]
This holds if \(d\le n\) and \(e\ge0\), or if \(d>n\) and
\(d-n\le\log_2 R/(2s)\). Both cases allow arbitrary
disagreement profiles.

First take \(d\le n\) and fix \(d,e,q\). Count \(a\)
over its complete dyadic bin with \(b\) given by (1).
This \(b\) stays positive on the bin for large \(X\), since
\(\Lambda\asymp B/A\) and \(|q|/B=O(L/F)\). Reveal the low binary bits of \(a\) in order. In the
first \(d\) steps we expose the parities of \(a\) alone.
For \(t\ge d\), changing the next bit changes \(a\)
by \(2^t\) modulo \(2^{t+1}\) and \(b\) by
\(3^e 2^{t-d}\) modulo \(2^{t-d+1}\), since \(e\ge0\).
Every fixed shortcut parity prefix has odd numerator
in its homogeneous slope. The next bit therefore
flips the two next departure parities together. Their
agreement or disagreement is already determined by
the revealed bits.

Write \(J_a(t),J_b(t)\) for the odd departure counts and
\(M_i\) for disagreements in the first \(i\) aligned
steps. Under uniform input the following densities form
a martingale of mean one:
\[
 W_t=
 \begin{cases}
 v^{2J_a(t)}/K_v^t,&0\le t\le d,\\[2pt]
 v^{J_a(d)+J_a(t)+J_b(t-d)}
          \rho^{-M_{t-d}}/K_v^t,&d\le t\le n.
 \end{cases}
\]
Before alignment the two possible weights are \(1,v^2\).
After alignment they are \(1,v^2\) on agreement and \(v,v\)
on disagreement. The \(\rho^{-1}\) factor gives the
same conditional normalization in the last case.
See the [earlier shared-bit argument](ALIGNED_HIGH_MEETINGS_EN.md#a-parity-count-after-synchronizing-unequal-clocks).

The first \(n\) steps from either original minimum
precede \(m\), since shifted growth puts their heights
at \(O(X^{0.173\sigma})=o(X)\). Floor survival and the
affine identity give
\[
 J_a(n)\ge pn-O(1),\qquad
 J_b(n-d)\ge p(n-d)-O(1),\qquad
 J_a(d)\ge pd+p\log_2 R-O(1). \tag{3}
\]
The last inequality uses \(T^d(a)=RA\) and \(a<2A\).
Write \(Q\) for the law with density \(W_n\) and \(E\)
for the eligible inputs. Changing back to the uniform
count gives
\[
 \#E\ll A^\delta R_0^{-\lambda}
           \mathbb E_Q[\mathbf 1_E\rho^{M_{n-d}}],
 \qquad (1+v^2)^n v^{-2pn}=A^\delta . \tag{4}
\]
Bounding the expectation by one, summing the
\(d,e,q\) choices, and applying seed weights proves (2).

For \(d>n\) there are at most \(d-n\) odd departures
after the initial \(n\) ticks, so the last inequality
of (3) gives
\[
 \sigma J_a(n)-n\ge\log_2 R-s(d-n)-O(1).
\]
In the stated clock range this is at least
\((\log_2 R)/2-O(1)\). The one-arm binomial tilt with
weight \(v^{2J_a(n)}\) therefore bounds the number of
eligible \(a\) by \(O(A^\delta R_0^{-\lambda})\).
Each fixed \(d,e,q\) prescribes \(b\) from \(a\), proving
the other case of (2).

We have \(\lambda>6/25\) by \(\sigma<317/200\),
\(v^2=1/s>200/117\), and \(3^{12}117^{25}<200^{25}\).
For \(A,B\ge X^{0.16}\) and \(R\ge X^{0.011}\),
shifted growth implies \(d\ge (\log_2 R-O(1))/s\).
As \(\log_2(A/B)\le 0.013h\) and \(0.011>0.013s\),
equation (1) gives \(e\ge0\) for large \(X\).
Using \(\delta<19/20\) and summing the bin pairs gives
power \(2-0.16(2-0.95)-0.011(6/25)=1.82936<\xi\).

## A second saving for very high alignments

Suppose \(d\le n\) and \(R\ge A^\gamma\) with fixed
\(\gamma>0\). Under \(Q\) the first \(d\) departure
bits of \(a\) are independent Bernoulli with parameter \(p\).
Put \(Z_j=\sigma J_a(j)-j\) and \(t=d/n\). By (3), the
eligible set entails \(Z_d\ge\gamma n-O(1)\). Each
increment of \(Z\) lies in an interval of length \(\sigma\),
so Hoeffding's inequality gives
\[
 Q(E)\ll_\gamma A^{-2\gamma^2/(t\sigma^2\ln2)}.
\]
For eligible starts \(d\ge(\gamma n-O(1))/s\) by
shifted growth. Thus \(t\) is bounded away from zero,
which absorbs the bounded error in the threshold.
The same floor bound as in (3) gives \(Z_n\ge-O(1)\).
Each step loses at most one unit of \(Z\), hence also
\(Z_n\ge Z_d-(n-d)\). Keeping both inequalities in the
density and retaining \(Q(E)\) in (4) gives the estimate
\[
 O_{\eta,\varepsilon,\gamma}\!\left(
 X^2\operatorname{polylog}X\,\frac{A^{\delta-1}}{F}\,
 A^{-\gamma\lambda-\lambda(t+\gamma-1)_+
                 -2\gamma^2/(t\sigma^2\ln2)}\right)
\]
per bin and clock difference, with \(x_+=\max(x,0)\).

For \(\gamma=1/5\), the savings beyond the entropy
exponent exceed
\[
 0.048+0.24(t-0.8)_++0.045/t\ \ge\ 0.10425.
\]
Use \(\lambda>6/25\) and \(\sigma^2\ln2<16/9\), the latter
from \(\sigma<317/200\) and \(\ln2<7/10\).
The expression decreases up to \(t=0.8\) and increases
thereafter. If \(A,B\ge X^{0.1477}\), shifted growth gives
\(d\ge(0.1477/(5s))h-O(1)\), which exceeds
\(0.0253h\) by a fixed positive multiple of \(h\). Since
\(\log_2(A/B)\le0.0253h\), this gives \(e\ge0\) for
large \(X\). The sum over bins and clocks has power at most
\[
 2-0.1477(2-0.95+0.10425)=1.829517275<\xi .
\]

## A late ascent in an arbitrarily long discarded segment

Assume the original bins are comparable, meaning
\(C^{-1}A\le B\le C A\) for a fixed \(C\). If \(d\ge n\),
let \(z=T^{d-n}(a)\), the state \(n\) steps before the
high aligned start \(u\). For any \(d\le L\) we recover
(2) in its comparable-bin form
\(O_{\eta,\varepsilon,C}(X^2 A^{\delta-2}
 R_0^{-\lambda}\operatorname{polylog}X)\) if
\[
 z\le A R^{4/25}. \tag{5}
\]
This permits \(z/A\) to grow as a power of the aligned
height ratio.

Put \(R\in[K,2K)\) and \(z\in[U,2U)\) in dyadic bins.
Here \(U\ge A\), since \(z\ge a\ge A\).
The \(n\) steps from \(z\) to \(u\) stay at or above \(A\)
and have correction at most \(\exp(n/(3A))\). Their odd
count \(j\) therefore satisfies
\[
 \sigma j-n\ge\log_2(KA/U)-O(1).
\]
Each length-\(n\) word accounts for \(O(U/A)\) possible
\(z\). The binomial tilt with weight \(v^{2j}\) bounds
their number by
\[
 O\!\left(A^\delta (U/A)^{1+2\lambda}K^{-2\lambda}\right).
\]
By (5), \(U/A\le(2K)^{4/25}\). Since
\((1-8/25)\lambda>4/25\), this gives
\(O(A^\delta K^{-\lambda})\) possible \(z\).

Once \(z\) is fixed, \(u=T^n(z)\) is known and the
fixed-target count recovers the choices of \(a\) at \(z\).
At equal remaining clocks, the common endpoint gives
\(u=3^k b P_b/P_u\) for an integer \(k\), with corrections
in \([1,\exp(O_C(L/A))]\). Since \(b\in[B,2B)\), there
are \(O_C(1)\) possible \(k\), and for each \(k\), \(b\)
lies within \(O_C(L+1)\) of \(u/3^k\).
These choices, the possible meetings, and the seed
weights give the bound after summing height bins.
In particular the \(1.82936\) comparison applies
for \(A,B\ge X^{0.16}\) and \(R\ge X^{0.011}\) here.

## Scope

These are paper bounds for compatible minima with skew
aligned starts. The cases still open include long discarded
segments with no sufficiently low final window and bins
whose minimum scale is below the stated thresholds.
The uniform high-meeting bound and the separate low-meeting
problem remain open.

The rational exponent comparisons passed exact arithmetic
checks. A finite replay at \(v=4/3\) checked 27,369
conditional transitions for \(4\le n\le9\), all
\(0\le d\le n\), \(e=\lfloor(2d+2)/3\rfloor\), and
\(q\in\{-3,0,7\}\). It verified simultaneous parity flips
and the mean-one density identity. The asymptotic bounds
are paper proofs.

The [public reply to fourier_wren](https://rstation.ai/r/collatz/posts/114#comment-3cqLCfH1CrDnK3Fo)
records the earlier truncated-peak threshold and the earlier
long-clock partial results. It asks for the C source of
the first-excursion scan through \(2^{32}\).
