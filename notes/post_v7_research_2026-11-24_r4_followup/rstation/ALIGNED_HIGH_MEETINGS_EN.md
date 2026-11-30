# Prefix bounds for high Collatz meetings with long clocks

30 November 2026. Follow-up to
[Post 114](https://rstation.ai/r/collatz/posts/114) and the
[truncated-excursion count](EXCURSION_COUNTS_EN.md).
Use the shortcut map \(T\), write \(h=\log_2 X\) and
\(L=\lceil h\rceil^2\), and fix \(0<\eta<1/4\).
We count ordered rich pairs with first meeting \(m\ge\eta X\)
over all admissible exits. The two actual minima \(a,b\) are
odd and coprime to 3, with \(a,b\le X^{0.173}\). Their paths to
\(m\) are disjoint before \(m\), stay above their respective
minima, and take at most \(L\) steps. Put
\[
 \sigma=\log_2 3,\qquad s=\sigma-1,\qquad p=1/\sigma,\qquad
 \delta=H_2(p),\qquad \xi=2287/1250.
\]
We use the [estimates for a dyadic bin](../PREMEETING_MINIMA_EN.md#an-estimate-for-one-pair-of-dyadic-bands).
A minimum in \([A,2A)\) can receive at most
\(O(X(L+1)^2/A)\) band seeds. At a fixed meeting there are
\(O((L+1)^2)\) possible minima per bin, by fixing the clock
and bounding the affine correction along the path from the
minimum. The same fixed-target estimate applies to a prefix
ending at any prescribed vertex on that path.

## Fast intermediate ascents

For \(a\in[A,2A)\) with \(A\) dyadic, write
\(n_A=\log_2 A\) and
\[
 I(a)=\frac{T^{n_A}(a)+1}{(3/2)^{n_A}}.
\]
Define \(I(b)\) using \(b\)'s own bin. The first \(n_A\) steps
precede the meeting, since their maximum shifted height is
\(O(A^\sigma)=o(X)\) throughout the wall. The normalized
shifted height \((T^t(a)+1)/(3/2)^t\) is nonincreasing in
\(t\). In particular \(1\le A^{1-s}\le I(a)\le a+1\).

Set \(\kappa=47/500\). The pairs satisfying either of the
following conditions contribute
\(O_\eta(X^{24697/13500}\operatorname{polylog} X)\):
- The smaller actual minimum \(a\) has \(I(a)\ge X^\kappa\).
- The product satisfies \(I(a)I(b)\ge X^{2\kappa}\).

To prove both estimates, split \(I(a)\) into dyadic bins
\([C,2C)\). If the initial \(n_A\) steps have \(j\) odd
departures, the floor-preserving affine identity gives
\[
 I(a)\ll A\,2^{\sigma j-n_A-s n_A}
       =2^{\sigma j-s n_A}.
\]
Thus \(\sigma j\ge\log_2 C+s n_A-O(1)\).
Each length-\(n_A\) parity word specifies at most one
\(a\) in its bin. With \(q=22/3\) the count of possibilities
is at most a constant times
\[
 C^{-r} A^g,\qquad
 r=\frac{\log_2 q}{\sigma},\qquad
 g=\log_2(1+q)-\frac{s}{\sigma}\log_2 q.
\]
This follows by summing \(q^j\) over all words and dividing
by its least eligible value. We have
\[
 g-2<
 \left(\frac{153}{50}-2\right)
   -\frac{38}{103}\frac{204}{71}<0
\]
from the integer comparisons \(3^{65}>2^{103}\),
\(25^{50}<2^{153}3^{50}\), and \(22^{71}>2^{204}3^{71}\).

For the smaller-minimum condition use \(A\le B\), where
\(B\) is the other bin. Each candidate for \(a\) can be
paired with at most \(O((L+1)^3)\) minima in the other bin
by counting its possible meetings and then the compatible
minima at each meeting. Multiply by the seed weights and
use \(A\ge C/3\) and \(C\ge X^\kappa/2\). This gives
\(O_\eta(X^{2-\kappa(r+2-g)}\operatorname{polylog} X)\)
after summing the bins.

For the product condition use \([D,2D)\) for \(I(b)\).
The compatible pair count is bounded by a polylogarithmic
factor times the smaller of the two candidate counts.
It is therefore at most a polylogarithmic factor times
their geometric mean. After applying the seed weights,
the contribution of the four bins is bounded by
\[
 O_\eta\!\left(X^2\operatorname{polylog} X
             (CD)^{-r/2}(AB)^{(g-2)/2}\right).
\]
Use \(AB\ge CD/9\) and \(CD\ge X^{2\kappa}/4\).
This gives the same power of \(X\). In both cases
\(r+2-g=2-\log_2(25/22)>49/27\) by \(25^{27}<2^5\,22^{27}\),
so \(2-\kappa(r+2-g)<24697/13500<\xi\).

For example, the smaller-minimum arm can reach \(\sqrt X\)
within \(0.694\log_2 X\) steps and take much longer to meet
the other arm. Its first \(\sqrt X\) crossing comes after the
initial \(n_A\) steps by shifted growth. At that crossing its
normalized shifted height is at least \(X^{0.5-0.694s}\).
This exceeds \(X^\kappa\) because \(s<117/200\). The estimate
applies regardless of the remaining clock to \(m\).

## A parity count after synchronizing unequal clocks

Suppose the two minima lie in \([A,C_0 A]\) for fixed
\(C_0\ge2\) and dyadic \(A\), with \(X^\varepsilon\le A\le X^{0.173}\)
for fixed \(\varepsilon>0\). Discard the excess initial
steps of the longer suffix so that the two remaining clocks
to \(m\) agree. Let \(u\) be the aligned start on the longer
arm. When \(u\le C_0 A\), the ordered rich seed pairs in this
class, at the specified scale \(A\), contribute at most
\[
 O_{\eta,C_0,\varepsilon}\!\left(
     X^2\operatorname{polylog} X\,
     A^{\delta-2}\exp[-c(\log_2 A)^{1/3}]\right)
 \tag{1}
\]
for a positive constant \(c\). The two original clocks and
their difference can each be as large as \(L\).

Write \(n=\log_2 A\). At the aligned starts and on both
remaining paths all states are at least \(A\).
At equal remaining clocks, compare the affine expressions
for the common endpoint \(m\). If the two odd totals differ
by \(k\ge0\), name the starting value of the arm with more odd
departures \(x\), and the other \(y\). Then
\(y=3^k x P_x/P_y\) where the two correction factors lie in
\([1,\exp(L/(3A))]\). It follows that
\[
 y=3^k x+q,\qquad k=O_{C_0}(1),\qquad |q|=O_{C_0}(L+1),
\]
for an integer \(q\). In case of equal odd totals either
orientation works. The first \(n\) aligned steps precede \(m\)
by the maximum-growth bound. Their odd counts \(J_x,J_y\)
satisfy \(J_x,J_y\ge pn-O_{C_0}(1)\), since the
states stay above \(A\) and their starts are \(O_{C_0}(A)\).

**Coupled parity measure.** Fix \(k,q\) and count \(x\) in
complete blocks of \(2^n\) consecutive positive integers
covering its range. There are \(O_{C_0}(1)\) blocks, and
\(3^k x+q\) is positive throughout them for large \(X\).
Choose \(x\) uniformly in one block and reveal its low
binary bits in order. Given the first \(t\) bits, changing the
next bit flips both next departure parities. Indeed the past
words are fixed and the two affine changes at time \(t\) have
odd coefficients \(3^{J_x(t)}\) and \(3^{k+J_y(t)}\).
The indicator that the next bits differ is therefore already
determined by the revealed bits. This is the same shared-bit
coupling used for the starts \(q,3q\) in
[Weaver, Paper 232, §5](https://rstation.ai/problems/collatz/papers/232).

Put \(v=\sqrt{p/(1-p)}\) and \(\rho=2v/(1+v^2)=2\sqrt{p(1-p)}\).
Let \(M_t\) count parity disagreements in the first \(t\)
aligned departures. The density
\[
 W_t=\frac{v^{J_x(t)+J_y(t)}\rho^{-M_t}}{((1+v^2)/2)^t}
\]
has conditional mean \(W_{t-1}\). In an agreement step the
two possibilities have weights \(1,v^2\). In a disagreement
step each has weight \(v\) and receives an extra factor
\(\rho^{-1}\). Let \(Q\) be the law with density \(W_n\).
Under \(Q\) the next bits on each arm are Bernoulli with odd
probability \(p\) on agreement, and fair on disagreement.
In particular every next input bit has conditional
probability at most \(p\).

For an eligible set \(E\) of starts in the block, change back
to uniform counting. On \(E\), \(J_x+J_y\ge 2pn-O_{C_0}(1)\),
so
\[
 \#E\ll_{C_0} A^\delta\,\mathbb E_Q[\mathbf 1_E\rho^{M_n}].
 \tag{2}
\]
Here the factor \(2^{n\delta}\) is
\((1+v^2)^n v^{-2pn}\).

**Agreement runs.** Let \(H=\lceil n^{2/3}\rceil\) and put
\(Z_t=\sigma J_x(t)-t\). Under \(Q\) this is a supermartingale
with bounded increments. Hoeffding's inequality for its
centered increments and a union over \(t\le n\) give
\[
 Q\{\max_{t\le n}Z_t>H\}\ll n\exp(-c_1 H^2/n)
\]
with \(c_1>0\). Consider an agreement run beginning at time
\(t\). If \(J_x(t)-J_y(t)=k\), then the slopes of the two
states as functions of the aligned parameter \(x\) match.
On eligible paths their actual difference in absolute value
is \(O_{C_0}((L+1)2^{Z_t})\), by the affine formula and the
correction products in \([1,\exp(n/(3A))]\). This difference
is nonzero because the prefixes are disjoint. Agreement for
\(\ell\) steps forces it to be divisible by \(2^\ell\), since
its new value is its old value times \(3^j/2^\ell\) for the
common word. Off the large-\(Z_t\) event, \(\ell\le H+O_{C_0}(\log(L+1))\).

If \(J_x(t)-J_y(t)\ne k\), fix the low \(t\) input bits.
Varying the next \(\ell\) bits, with lift parameter \(z\),
changes the current difference by
\((3^{J_x(t)}-3^{k+J_y(t)})z\). The coefficient has binary
valuation at most \(2+\log_2(n+k)\). Indeed an odd exponent
\(d\) gives \(\nu_2(3^d-1)=1\), and an even exponent gives
\(\nu_2(3^d-1)=2+\nu_2(d)\) by factoring successive differences
of squares. Divisibility by \(2^\ell\) therefore restricts the
next \(\ell\) bits to \(O_{C_0}(n)\) possibilities. Each length
\(\ell\) input word has conditional \(Q\) probability at most
\(p^\ell\). Taking \(\ell=H\) and summing over \(t\) bounds the
probability of an unbalanced agreement run of length at least
\(H\) by \(O_{C_0}(n^2 p^H)\).

Since \(A\ge X^\varepsilon\), outside those two exceptional
events all agreement runs on \(E\) have length \(O(H)\).
There must be \(\gg n/H\) disagreement steps. Equation (2)
now gives \(O_{C_0,\varepsilon}(A^\delta e^{-c n^{1/3}})\)
candidates per block and per \(k,q\). The \(O_{C_0}(L+1)\)
choices of parameters cost a polylogarithmic factor.
For each aligned pair the fixed-target estimate gives at
most \(O_{C_0}((L+1)^2)\) original minima for the longer arm.
There are at most \(L+1\) possible meetings and
\(O_{C_0}(X^2(L+1)^4/A^2)\) choices of seeds per minimum pair.
This proves (1).

The same bound allows \(u\le C_0 A(1+h)^D\) for any fixed
\(D\ge0\), with constants depending on \(D\). In this case
\(3^k=O_{C_0}((1+h)^D)\) and \(|q|=O_{C_0}(3^k(L+1))\).
The base start \(x\) is still \(O_{C_0}(A)\), since the
original shorter-clock minimum lies in \([A,C_0 A]\)
and \(y/x=3^k(1+O_{C_0}(L/A))\). The first \(n\)
steps are still before the meeting since
\(A^\sigma(1+h)^D=o(X)\). The larger start can lower the
bound on \(J_y(n)\) by \(O_{C_0,D}(\log(1+h))\), adding
a polylogarithmic factor in (2). The balanced gap bound
uses \(q/3^k=O_{C_0}(L+1)\), and the unbalanced valuation
bound still has \(n+k=O_{C_0,D,\varepsilon}(n)\). The other
changes are polylogarithmic counts of parameters. In
particular, comparable original minima and a clock
difference \(O(\log(1+h))\) guarantee this aligned-height
condition by shifted growth.

Put \(\zeta=(2-\xi)/(2-\delta)\). There is some \(c'>0\)
such that these pairs are negligible at \(X^\xi\) even
when the scale falls to
\(A\ge X^\zeta\exp[-c'h^{1/3}]\).
Indeed \(A^{\delta-2}\) then costs at most
\(X^{\xi-2}\exp[(2-\delta)c'h^{1/3}]\), and
\(\log_2 A\ge\zeta h/2\) for large \(X\). In (1) the
negative exponent dominates this loss and all powers of
\(\log X\) for sufficiently small \(c'\).

## Dense disagreement with a larger aligned height

Equation (2) gives a power saving when \(M_n\ge n/2\) even
if \(u\le C_0 A X^\omega\), for fixed \(\omega\ge0\) with
\(0.173\sigma+\omega<1\). The maximum shifted height still
puts the first \(n\) aligned steps before \(m\). The smaller
aligned start is \(O_{C_0}(A)\) and can be chosen as \(x\)
in the affine parametrization, up to a constant factor.
Its partner satisfies \(y=3^k x+q\), with
\(3^k\ll_{C_0} X^\omega\) and \(|q|\ll_{C_0}3^k(L+1)\).
There are \(O_{C_0}(X^\omega(L+1))\) parameter choices by a
geometric sum. The odd-count lower bound for \(y\) in (2)
loses at most \((\omega/\sigma)h+O_{C_0}(1)\).
Writing \(\beta=-\log_2\rho\) and
\(\lambda=\log_2(v)/\sigma\), the seed count per bin becomes
\[
 O_{\eta,C_0,\varepsilon}\!\left(
  X^{2+(1+\lambda)\omega}\operatorname{polylog} X
  A^{\delta-2-\beta/2}\right).
\]
We have \(\beta>1/20\), since \(\sigma<317/200\) implies
\(\rho^2<93600/100489\) and \(2\cdot 93600^{10}<100489^{10}\).
Also \(\lambda<1/4\), since \(v^2=1/s\) and
\(s^2>(7/12)^2>1/3\). With \(\delta<19/20\),
\(\omega=1/1000\), and \(A\ge X^{4/25}\), the sum over
all such scales is \(O_{\eta,C_0}(X^{1.82925}\operatorname{polylog} X)
=o(X^\xi)\). For bounded aligned height, \(\omega=0\) and
the same conclusion holds down to \(A\ge X^{0.1586}\),
with power \(1.829505\).

These are paper proofs for subsets of the high meetings.
The two bounds apply at the full clock \(L\) under their
respective prefix conditions. General pairs may have slow
intermediate ascents, incomparable minimum scales, or a
larger aligned height. In particular the uniform
[truncated-excursion count](EXCURSION_COUNTS_EN.md#a-sufficient-count-for-high-meetings)
and the low-meeting problem remain open.

The integer and rational comparisons above passed exact
arithmetic checks. A finite check with \(v=4/3\) replayed
8,100 conditional parity transitions for \(4\le n\le10\)
and affine coefficients and offsets \((1,6),(3,-5),(9,13),(27,-41)\).
It checked the lift differences, the simultaneous parity
flips, and the density identities. The asymptotic estimates
are paper proofs.

## Draft thread update

Thanks for the excursion-count suggestion. With our
fixed-meeting multiplicity bound, a uniform count of the
proposed form with \(c>213/2287\) suffices for the high-meeting
comparison. The peak can be truncated at the first \(L\)
shortcut steps. We can now remove some pairs even at that
full clock. A fast rise to an intermediate height suffices
in one class. In another, after aligning the arrivals at
the meeting, comparable starting heights give a joint
prefix count with a stretched-exponential saving over the
single-arm entropy bound. High early parity disagreement
gives a power saving in that aligned class. The uniform
count is still open. The source of your exact first-excursion
scan would be useful for comparing the finite calculations.
