# Residual parameter bounds for high Collatz meetings

30 November 2026. This map concerns the high-meeting part of
[Post 114](https://rstation.ai/r/collatz/posts/114). We use the
positive shortcut map \(T\), \(h=\log_2 X\),
\(L=\lceil h\rceil^2\), and fixed \(0<\eta<1/4\). The
counted pairs are ordered rich seed pairs in admissible exits
with physical first meeting \(m\ge\eta X\). All counts below
allow all exits together. Write
\[
 \xi=\frac{2287}{1250}=1.8296,\qquad
 \tau_0=2-\xi=\frac{213}{1250}=0.1704,\qquad
 \sigma=\log_2 3,\quad s=\sigma-1,\quad p=1/\sigma,\quad
 \delta=H_2(p).
\]
A deletion deficit \(D\) means an upper bound
\(O(X^{2-D}\operatorname{polylog} X)\) on the indicated
class. A fixed margin \(D\ge\tau_0+\epsilon\), for some fixed
\(\epsilon>0\), makes the class negligible at \(X^\xi\).
The margin allows the polynomially many height and clock bins
used below. Equality of exponents requires separate treatment.
The residual inequalities are weighted upper-bound statements.

## Normalized inputs and preliminary filters

Orient the two actual minima as \(a\in[A,2A)\) on the
longer minimum-to-meeting clock and \(b\in[B,2B)\) on the
shorter one, with \(A,B\) dyadic. Put
\[
 \alpha=\log_X A,\quad \beta=\log_X B,\quad
 f=\min(\alpha,\beta),\quad g=\max(\alpha,\beta),\quad
 n=\log_2 A.
\]
Write the two minimum-to-meeting clocks as \(D_a,D_b\), let
\(d=D_a-D_b\ge0\), and let
\[
 \ell=d/h,\qquad u=T^d(a),\qquad R=u/A,\qquad r=\log_X R.
\]
If \(d\ge n\), write \(z=T^{d-n}(a)\),
\(U\le z<2U\) for its dyadic bin, and \(j=\log_X(U/A)\).
In formulas involving \(R\) we can use its dyadic bin at a
cost \(O(1/h)\) in the exponent.

The [high-arm estimate](../../post_v7_research_2026-11-24_r4/PROOFS_EN.md#high-meetings-and-bounds-on-their-pair-weights)
allows either minimum above any fixed wall
\(X^\theta\), \(\theta>\tau_0\), to be removed at cost
\(O(XL^2+X^{2-\theta}L^3)\). For a conservative common wall
one can take \(\theta=341/2000=0.1705\). All estimates
proved with wall \(0.173\) still apply under this narrower
restriction. Below the wall the minimum is odd, because
an even minimum would halve before the high meeting.
A minimum divisible by 3 has only a dyadic lift into the
band, at cost \(O(X^{1+\theta})\) for that class. See the
[premeeting minima reduction](../PREMEETING_MINIMA_EN.md).
We may therefore use positive odd unit minima with
\(0\le\alpha,\beta\le0.1705\) up to this preliminary deletion.

Shifted growth gives
\[
 0\le r\le 1-\alpha,\qquad r\le s\ell+O(1/h).
\]
If \(d\ge n\), then \(0\le j\le1-\alpha\) and
\(-\alpha-O(1/h)\le r-j\le s\alpha+O(1/h)\).
Indeed every step decreases an unshifted value by at most
a factor two and increases its shifted value by at most
\(3/2\). The minimum-to-meeting clocks satisfy
\[
 0\le D_b\le D_a\le L,\qquad
 \frac{D_a}{h}\ge\frac{1-\alpha}{s}-O_\eta(1/h),\qquad
 \frac{D_b}{h}\ge\frac{1-\beta}{s}-O_\eta(1/h).
\]
The equal-endpoint odd-count difference \(e\) is
\(p(d+\log_2(B/A))+O(1)\).
Thus \(e\ge0\) for all sufficiently large \(X\) whenever
\(\ell+\beta-\alpha\) is bounded below by a positive
constant. Near the boundary the integer guard must be used.
[Original-bin affine identity](SKEW_ALIGNED_MINIMA_EN.md#compatibility-in-the-original-bins)

Several earlier tests use extra path data rather than just
\((\alpha,\beta,\ell,r,j)\). They can be applied before the
scalar map:

| Extra hypothesis | Deletion or restriction |
| --- | --- |
| Both paths dip below \(X^{0.173}\) and their seed-to-first-label and first-label-to-rebound clocks total at most \(5.353h\) | Pair exponent \(<1.828\). |
| One arm's corresponding dip plus rebound clock is at most \(2.595h\) | Pair exponent \(<1.828\), including an arbitrary partner. |
| The smaller actual minimum takes at most \(1.547h\) steps to reach \(m\) | Pair exponent \(1.828991\). |
| The smaller actual minimum has normalized height \(I(a)\ge X^{0.094}\), or \(I(a)I(b)\ge X^{0.188}\) | Pair exponent \(24697/13500<\xi\). Here \(I(a)=(T^{\log_2 A}(a)+1)/(3/2)^{\log_2 A}\). |
| At most \(0.00026h/\log_2 h\) odd departures below \(X^{0.1725}\) on either first-low-label suffix | Pair exponent \(1.82802+o(1)\). |
| At most \(0.82h/\log_2 h\) disagreements or edit operations between the full seed-arm words, or at most \(0.41h/\log_2 h\) runs of disagreements | Pair exponent at most \(1.82+o(1)\). Suffix-only words have a separate weight estimate. |
| At most \(0.275h/\log_2 h\) odd records on a full seed arm | Pair exponent \(1.825+o(1)\). |
| \(m>X/16\) and \(X\) large | The rich residue restriction \(m\equiv2\bmod9\). |

[Clock budgets](../CLOCK_BUDGET_EN.md) ·
[Short minimum clocks](EXCURSION_COUNTS_EN.md#an-unconditional-deletion-for-short-arms) ·
[Fast intermediate ascents](ALIGNED_HIGH_MEETINGS_EN.md#fast-intermediate-ascents) ·
[Deep odds](../DEEP_ODDS_EN.md) ·
[Parity and odd-record codebooks](../PAIR_CODEBOOK_EN.md) ·
[Rich residue restriction](../../post_v7_research_2026-11-24_r4/PROOFS_EN.md#high-meetings-and-bounds-on-their-pair-weights)

The smaller-clock and joint-clock tests in the first two rows
use the original first label and first rebound. Minimum clocks
do not identify these quantities. The condition that
\(A/B\) is bounded or polylogarithmic is also finer than
\(\alpha-\beta=o(1)\) and is retained separately below.

## A scalar deletion ledger

The inequalities use the exact bounds
\[
 \delta<19/20,\quad 19/12<\sigma<317/200,\quad
 6/25<\lambda=\frac{\log_2\sqrt{p/(1-p)}}{\sigma}<1/4.
\]
When displayed with a positive gap, the tests are simultaneous.
The best upper bound for a class is the largest justified
deficit in its row guards. The formulas use the orientation
defined above. Their guarantees hold for physical inputs
fulfilling the guards.

| Origin of bound | Guard | Conservative deficit |
| --- | --- | --- |
| One-minimum entropy and seed weights | Any two low bins | \(g+f/20\). |
| Parity tilt before alignment | \(f\ge\varepsilon>0\), \(d\le n\), \(e\ge0\) | \(f+\alpha/20+(6/25)r\). |
| Same tilt with the biased tail retained | Same guard, \(t=d/n>0\), \(r/\alpha\) bounded below by a fixed positive number | \(f+\alpha/20+(6/25)[r+(r+\ell-\alpha)_+]+(9/8)r^2/\ell\). |
| Single-arm tilt with a late alignment | \(f\ge\varepsilon>0\), \(d>n\) | \(g+f/20\) always, and \(f+\alpha/20+(12/25)[r-(117/200)(\ell-\alpha)]_+\). |
| Counting the last window before the high aligned start | \(f\ge\varepsilon>0\), \(d\ge n\), \(r\ge j\) | \(\beta+\alpha/20+(12/25)(r-j)-j\). This follows from the window bound below without comparability of \(A,B\). |
| Dense synchronized disagreements | A common minimum scale within fixed factors, \(u\le CAX^\omega\) and at least half of the first \(n\) aligned parities disagree, with \(0.173\sigma+\omega<1\) | \((43/40)\alpha-(5/4)\omega\). |
| Almost comparable aligned starts | A common minimum scale within fixed factors and \(u\le CA\operatorname{polylog}X\) | The exact deficit \((2-\delta)\alpha\) plus a factor \(\exp(-c(\log_2 A)^{1/3})\). |

[Bin weights and baseline entropy](../PREMEETING_MINIMA_EN.md#an-estimate-for-one-pair-of-dyadic-bands) ·
[Delayed parity and skew estimates](SKEW_ALIGNED_MINIMA_EN.md#a-parity-count-that-starts-before-alignment) ·
[Synchronized disagreement estimates](ALIGNED_HIGH_MEETINGS_EN.md#dense-disagreement-with-a-larger-aligned-height)

For the third row, condition on a normalized \(R\)-bin
and use \(R\ge A^{r/\alpha}\) up to a constant.
The delayed proof keeps the factors
\(A^{-\gamma\lambda-\lambda(t+\gamma-1)_+
     -2\gamma^2/(t\sigma^2\ln2)}\)
for \(\gamma=r/\alpha\). Since \(\sigma^2\ln2<16/9\),
the corresponding exponent in \(X\) is strictly stronger
than the stated conservative one. The assumption that
\(\gamma\) is bounded away from zero makes the rounding
constants uniform, since \(t\ge\gamma/s-O(1/n)\).
The single-arm late-alignment row retains the full gain
\(\sigma J_a(n)-n\ge \log_2 R-s(d-n)-O(1)\).
Its positive part is legitimate by the original minimum
floor when this gain would be negative.

At \(f\ge0.16\) and \(r\ge0.011\), the second row
has deficit at least \(0.17064\); its \(e\) guard follows
from shifted growth. The third row, with
\(r\ge\alpha/5\) and \(f\ge0.1477\), has deficit at least
\(0.170482725\); here the \(e\) guard again follows from
shifted growth. The almost comparable aligned result
has a non-power saving and must use the true \(\delta\)
at its borderline, as in its source proof.

## Bounds from a window anywhere on either arm

The following count extends the final-window estimate to
unequal minimum bins and earlier windows. On the arm from
\(a\), consider a window of \(w\) steps from a position
\(x\in[U,2U)\) to \(T^w(x)\in[V,2V)\), between the minimum
and the meeting. Take \(F=\min(A,B)\ge X^\varepsilon\)
and \(w\le L\). There is no restriction on the relative
positions of the window and the aligned start. Write
\[
 c=w/h,\qquad j_0=\log_X(U/A),\qquad
 G=\log_X(V/U).
\]
For an ascending window \(G\ge0\), the following
bound holds for any fixed tilt \(q\ge1\):
\[
 \frac{X^2\operatorname{polylog}X}{AB}
 (1+U2^{-w})(1+q)^w q^{-p(w+\log_2(V/U))}.
 \tag{W}
\]
It suffices to fix \(A,B,U,V,w\) and sum over the
\(O(L(1+h)^4)\) choices. The same formula on the arm
from \(b\) interchanges \(A,B\).

To prove (W), note that every departure in the window
is at least \(A\). Its affine correction is at most
\(\exp(L/(3A))\), so its number of odd steps is at least
\(p(w+\log_2(V/U))-O(1)\). The sum of \(q^{\#\mathrm{odd}}\)
over all length-\(w\) words is \((1+q)^w\). A word
accounts for at most \(1+U2^{-w}\) possible \(x\)'s.
Once \(x\) is known, the fixed-target estimate gives
\(O((L+1)^2)\) choices for the original minimum \(a\) in
its bin. The orbit from \(x\) gives at most \(L+1\)
possible meetings. For each prescribed meeting the
fixed-target estimate gives \(O((L+1)^2)\) choices of
\(b\). Finally use the seed weights \(O(X^2(L+1)^4/(AB))\).
This also works if the window ends at \(m\). The other arm
need not have any comparable intermediate heights.

The entropy tilt \(q=p/(1-p)=v^2\) gives
\[
 O\!\left(\frac{X^2\operatorname{polylog} X}{AB}
       (1+U2^{-w})\,2^{\delta w}(V/U)^{-2\lambda}\right).
\]
A conservative scalar deficit is consequently
\[
 D_{\rm win}
 =\alpha+\beta-\max(\alpha+j_0-c,0)
        -\frac{19}{20}c+\frac{12}{25}G. \tag{7}
\]
Take \(w=n\), \(x=z\) and \(T^w(x)=u\) for the
last-window row in the ledger. Its exact deficit is
\(\beta+(1-\delta)\alpha+2\lambda(r-j)-j\), up to the
\(O(1/h)\) bin errors. For comparison, estimating the
other minimum from its aligned relation to \(u\) would
cost \(O((L+1)B/F)\) instead of the fixed-target count at
the eventual meeting. The simpler use of the meeting keeps
\(\beta\) in the deficit even when \(B>A\).

The finite choice of tilts in the following table makes
another exact rational version of (W). Put \(q=2^k\),
\(p_0=200/317\), and let \(L_k\) be the upper bound on
\(\log_2(1+2^k)\).

| \(k\) | \(L_k\) |
| --- | --- |
| \(0\) | \(1\) |
| \(1\) | \(317/200\) |
| \(2\) | \(1161/500\) |
| \(3\) | \(317/100\) |
| \(4\) | \(4088/1000\) |
| \(5\) | \(5045/1000\) |
| \(6\) | \(6023/1000\) |

Each row gives the deletion deficit
\[
 D_k=\alpha+\beta-\max(\alpha+j_0-c,0)
                 -L_k c+p_0 k(c+G). \tag{8}
\]
Take the maximum of (7) and (8) and the other guarded
bounds. These rational tests can be applied with measured
window times at any physical \(X\). If the window is
specified only by a lower-endpoint bin for \(V\) and an
upper-endpoint bin for \(U\), use the implied lower bound
for \(G\). The dyadic endpoint errors change the exponents
by \(O(1/h)\) for each fixed tilt. A fixed finite
collection of successive windows on one arm can also be
used. The single residue factor for their initial state is
\(1+U_0 2^{-\sum_i w_i}\). The word count is the product
of their tilted counts. This follows by prescribing the
concatenated parity word and still enumerating meetings
from its first state.

One consequence is a local constraint on the residual
slow-ascent class. Write \(x_i=\log_X(T^i(a)/A)\).
For every fixed \(\epsilon>0\), outside a weighted class
of \(o(X^\xi)\), each complete \(n\)-step window on this
arm with nondecreasing endpoints satisfies
\[
 x_{i+n}\le \frac{37}{12}x_i+
      \frac{25}{12}\bigl(\tau_0-\beta-\alpha/20+\epsilon\bigr)
      +O(1/h). \tag{9}
\]
Indeed (7) gives
\(\beta+\alpha/20+(12/25)x_{i+n}-(37/25)x_i\)
when expressed in actual heights up to the bin errors.
Any descending window satisfies the same upper bound if
the constant term is nonnegative. The analogous constraint
on the other arm swaps \(\alpha,\beta\).
This removes some paths that make a profitable ascent
many windows before alignment. A long path with small
growth in every individual window can remain.

There is an analogous first-prefix bound derived from the
fast-ascent proof. If \(\iota_a=\log_X I(a)\), the
one-sided contribution is bounded with deficit at least
\[
 \beta-\alpha+\frac{40800}{22507}\iota_a
\]
and the other orientation gives the switched formula.
Indeed in the notation of that proof the exact deficit is
\(\beta+(1-g_{\rm tilt})\alpha+r_{\rm tilt}\iota_a\);
\(g_{\rm tilt}<2\) and
\(r_{\rm tilt}>(204/71)/(317/200)=40800/22507\).
For a conservative test directly from the alignment data
one may use
\[
 \iota_a\ge \max\{(83/200)\alpha,\,
       \alpha+r-(117/200)\max(\ell,\alpha)-(\alpha-\ell)_+\}
       -O(1/h).
\]
The first term uses floor survival. The second follows
from normalized shifted height monotonicity when \(d\ge n\).
When \(d<n\), use \(T^n(a)+1\ge
2^{-(n-d)}(T^d(a)+1)\). The same rule applies to any
marked time on either arm, in particular the time of the
high meeting. This test uses actual \(I\)-values when
available. No lower bound on \(I\) is inferred only from
the size of \(r\) at a very late time.

The same window count applies on a descending segment,
including a window before the actual minimum. Use a fixed
\(0<q<1\). The affine correction is at least one, so
\(j\le p(w+\log_2(V/U))+O(1)\), and summing the decreasing
weights \(q^j\) gives (W). If the initial state of the
window precedes the actual minimum, the latter is one of
its next \(L+1\) states. Otherwise use the same
fixed-target estimate as above. For a rational guard take
\(q=2^{-k}\), replace \(\log_2(1+q)\) by \(L_k-k\), and
use \(p<12/19\) for the positive quantity \(c+G\).
An eligible descending window has \(c+G\ge-O(1/h)\)
by the maximum halving rate, so the positive part can be
used with the same bin error.

For the special window from a band seed to its actual
minimum in the \(A\)-bin, let its clock be \(t_a h\).
The eligible seed count has conservative exponent
\[
 S_a=(1-t_a)_+ +(L_k-k)t_a+
                    (12k/19)(t_a-1+\alpha)_+.
\]
A given seed has at most a polylogarithmic factor times
\(X/B\) partners with the other minimum in the \(B\)-bin,
because it supplies \(O(L+1)\) possible meetings and
the other minimum has a fixed-target count. Thus this
seed restriction gives deficit \(1+\beta-S_a\). Bound
the two seed counts independently to obtain deficit
\(2-S_a-S_b\) when both clock restrictions apply.
These are extra tests if the actual dip clocks are supplied.

## Stronger clock cutoffs with the same comparison

Here all full clocks run from the band seeds to their
first meeting. Let \(x_i\) be the clock from a seed to
its actual minimum, divided by \(h\), and \(y_i\) the
remaining clock to the meeting, divided by \(h\).
The sum \(x_i+y_i\) is the full clock in these units.
The following choices refine the constants in the
[two-arm clock proof](WEIGHTED_COMPATIBLE_MINIMA_EN.md#a-longer-two-arm-clock-deletion)
and the [near-deadline proof](ELEVATED_CORRIDORS_EN.md#a-long-clock-difference-close-to-the-cap).

For the dip tilt \(q=2/7\), rise tilt \(q=72\), and
\(x_i\ge1\), the exponents of eligible seeds in an
\(X^\alpha\)-scale minimum bin obey
\[
 s_i\le ax_i-b(1-\alpha),\qquad
 s_i\le cy_i-d_0(1-\alpha),
\]
where we may use
\[
 \begin{aligned}
 a&=0.36258+1.80736/1.58496,\qquad b=1.80735/1.58497,\\
 c&=6.18983-6.16992/1.58497,\qquad d_0=6.16992/1.58497-1.
 \end{aligned}
\]
For the second arm replace \(\alpha\) by \(\beta\).
Use \(1.58496<\sigma<1.58497\) and the usual tilted
bounds on the dip and rise odd counts. The correction
on the rise is bounded uniformly by the established
finite reciprocal budget. Shifted growth puts its clock
past the minimum-bin bit length. For \(x_i<1\) include
the residue-lift factor \(X^{1-x_i}\). At
\(\alpha\le0.1705\) this short dip costs \(O(X^{1.56})\)
up to logarithms with an arbitrary partner.

Set \(K=1/a+1/c\) and \(G=b/a+d_0/c\). The argument in
the two-arm proof gives the exponent bound
\[
 f(u)=1-u/2+\frac{T-G(2-u)}{2K},\qquad
 u=\alpha+\beta,\quad T=x_1+y_1+x_2+y_2.
\]
Indeed the two clock bounds give
\(s_1+s_2\le (T-G(2-u))/K\), and the two fixed-target
partner charges give
\(1-u/2+(s_1+s_2)/2\).
With \(T\le5.5646\), \(f\) increases in \(u\).
For \(u\le0.3246\) evaluate \(f\) at \(0.3246\) to get
\(1.8295623169\ldots\). For larger \(u\) use the
entropy bound \(2-21u/40\le1.829585\).
The sum over the clocks and bins is therefore
\(O(X^{1.829585}\operatorname{polylog}X)\).

The same tilts allow a slightly larger interval near
the maximum clock difference. If \(d\ge L-2.7823h\),
the complete longer seed clock gives \(x_1+y_2\le2.7823\).
Use the dip bound on the longer arm and the rise bound
on the shorter one. The two partner charges give the
exponent at most
\[
 M(\alpha,\beta)=\frac{2.7823+
      (1-\beta-b(1-\alpha))/a+
      (1-\alpha-d_0(1-\beta))/c}{K}.
\]
Each of its coordinate slopes is positive and exceeds
one twentieth of the other. When \(g+f/20\le0.17041\),
the maximum is attained at
\(\alpha=\beta=0.17041/1.05\).
Its value is \(1.8295583483\ldots\).
Outside this wedge the bin entropy bound is at most
\(2-0.17041=1.82959\). Thus this near-deadline range
has total exponent at most \(1.82959\), with logarithms.
The statement concerns the difference of the two
minimum-to-meeting clocks, not the difference of the
full clocks.

A distinct individual test uses the smaller removable
height wall \(X^{0.17041}\) and tilt \(q=7/30\) on the
dip. Put \(a_*=0.30257+2.09954/1.58496\) and
\(b_*=2.09953/1.58497\).
For \(x_i\ge1\) the same counting proof gives
\(s_i\le a_*x_i-b_*(1-\alpha)\). The rise has
\(y_i\ge(1-\alpha)/0.58497-O_\eta(1/h)\)
by shifted growth. If either full clock satisfies
\(x_i+y_i\le2.6033\), its seed count can be charged to
all \(O(X)\) possible partners. The exponent is bounded
by
\[
 1+a_*\bigl(2.6033-(1-0.17041)/0.58497\bigr)
       -b_*(1-0.17041)
 =1.8295595031\ldots .
\]
The short dip \(x_i<1\) and the initial wall deletions
give total exponent at most \(1.82959\), with logarithms.
This improves the earlier full-clock corollary. It uses
the full clock to the meeting. The earlier first-rebound
test can still apply when the full clock is larger.

## Weighted level transitions for the mean-height criteria

The [mean-height proof](NARROW_CORRIDOR_ENTROPY_EN.md#bounds-from-the-mean-height)
writes the shifted homogeneous log height in a length-\(n\)
window above \(U\) as \(x_t+\sigma\ell_t\), with
\(x_t\in[0,\sigma)\) and \(\ell_t\) a nonnegative integer.
Here \(n=\lfloor\log_2 U\rfloor\) and the first state
lies in \([U,C_0 U]\) for fixed \(C_0\).
The phase cells fix the wrap indicators \(r_t\) of the
rotation \(x_{t+1}=x_t-1+\sigma r_t\).
The permitted level steps are \(\ell\to\ell+e-r_t\)
for parity \(e=0,1\) and nonnegative destination level.
The earlier phase estimate gives no successive zeros
and no three successive ones in \(r_t\).
There are \((2/\sigma-1)n+O(1)\) disjoint double-one
runs. In particular their density is at least \(13/50\)
up to \(O(1/n)\).

To count trajectories with a budget on their levels,
assign each level a weight \(w_\ell>0\) and each transition
\(\ell\to k\) its geometric mean \(\sqrt{w_\ell w_k}\).
The matrix \(M_0\) for \(r_t=0\) is upper bidiagonal and
\(M_1=M_0^\top\). One can truncate at level \(n+O_{C_0}(1)\)
because the initial level is bounded and each step changes
it by at most one. The path weight is
\[
 w_{\ell_0}^{1/2}\,
 \left(\prod_{t=1}^{n-1}w_{\ell_t}\right)
 w_{\ell_n}^{1/2}.
\]
If \(\|M_0\|_2^2\le R_1\), \(\|M_0^2\|_2\le R_2<R_1\),
then the sum of path weights is at most a polynomial
times \(R_1^{(1/2-13/50)n}R_2^{13n/50}\).
This uses the Euclidean norm on each double-one block
and on the remaining steps. The phase cells, the bounded
initial levels, and the final vector summing all possible
levels contribute only polynomial factors.

**Mean log height.** Use \(q=1/4\) and \(w_\ell=q^\ell\).
The log-mean condition
\[
 \frac1{n+1}\sum_{t=0}^n\log_2(T^t(z)/U)
       \le \sigma(1/2+1/10)
\]
gives level area at most \((1/10+o(1))(n+1)\), by the
rotation mean in the source proof. With the same geometric
base rounding as there we may use \(51/500\) in place of
\(1/10+o(1)\). Consequently each eligible path has weight
at least \(q^{(51/500)(n+1)}\).

Here \(M_0M_0^\top\) has diagonal \(q^{2i}(1+q)\) and
upper neighbor \(q^{2i+3/2}\). For the positive diagonal
\(D_{ii}=9^{-i}\), the row sums of its conjugate by \(D\)
are at most \(R_1=91/72\) in row zero, and at most
\(q^{2i}R_1+9q^{2i-1/2}\) in row \(i\ge1\).
The latter decreases from a value below \(R_1\).
Therefore \(\|M_0\|_2^2\le R_1\).

The entries of row \(i\) of \(M_0^2\) are
\(q^{2i}(1,5/8,1/16)\) on its three columns.
Put \(m_0=1+25/64+1/256\), \(m_1=85/128\),
\(m_2=1/16\), and \(r=1/32\).
For \(M_0^2(M_0^2)^\top\) use the conjugation whose
diagonal is \(r^i\). Row zero has bound
\(V=m_0+q^2m_1r+q^4m_2r^2\).
Row one has bound \(q^4 V+q^2m_1/r\), and row two
has bound \(q^8 V+q^6m_1/r+q^4m_2/r^2\).
Subsequent bounds are at most the row-two bound times
the corresponding power of \(q^4\). All are below
\((19/16)^2\). Truncating the matrices can only decrease
the entries used in these estimates.

Take \(R_2=19/16\). After dividing by the least kept
weight and using the parity residue bound, the exponent
of \(U\) for the number of starts is below
\[
 \frac{204}{1000}+
 \frac{6}{25}\log_2(91/72)+\frac{13}{50}\log_2(19/16)
 <\frac{7}{20}.
\]
The last comparison is
\(91^{120}19^{130}<2^{73}72^{120}16^{130}\).
Thus \(U\le X^{1/5}\) and \(A,B\ge X^{0.121}\) give
a weighted deletion of power at most
\(2-0.242+(1/5)(7/20)=1.828\).
The clock, floor, and rounding are those of the original
mean-log condition.

**Mean reciprocal height.** For mean \(U/T^t(z)\) at least
\(3/5\), the source proof and its base rounding bound the
number of positive-level dates by \(4(n+1)/125\).
Use \(q=1/16\), \(w_0=1\), and \(w_i=q\) for \(i>0\).
Every eligible word has weight at least
\(q^{4(n+1)/125}\).

Row zero of \(M_0\) starts with \(1,1/4\), and the later
rows have diagonal and upper entry \(q,q\).
For \(M_0M_0^\top\) conjugate by a diagonal with first
entry one and all other entries \(1/32\).
In each similarity the convention is \(D^{-1}BD\) for the indicated symmetric product \(B\).
The row-zero bound is \(R_1=2177/2048\), and every
other row is at most \(\max(32q^{3/2}+3q^2,4q^2)<R_1\).
For \(M_0^2\), row zero starts with \(1,17/64,1/64\);
every other row has the three entries \(q^2,2q^2,q^2\).
Set \(a=17/64\), \(b=1/64\), \(v_0=1+a^2+b^2\),
\(v_1=q^2(a+2b)\) and \(v_2=q^2b\).
Conjugate \(M_0^2(M_0^2)^\top\) by a diagonal with first
entry one and all other entries \(1/128\).
Its first row sum is bounded by \(v_0+(v_1+v_2)/128\).
The next two rows are bounded by \(128v_i+16q^4\)
for \(i=1,2\); all other rows are at most \(16q^4\).
All these bounds are below \((29/28)^2\).

Now take \(R_2=29/28\). Including the occupation penalty
gives a support exponent below
\[
 \frac{16}{125}
 +\frac{6}{25}\log_2(2177/2048)
 +\frac{13}{50}\log_2(29/28)<\frac{163}{1000}.
\]
The strict comparison is
\(2177^{240}29^{260}<2^{35}2048^{240}28^{260}\).
At \(U\le X^{0.33}\) this removes both minimum bins at
least \(X^{0.113}\), with pair power at most \(1.82779\).
Alternatively \(A,B\ge X^{1/8}\) permits \(U\le X^{0.48}\)
with power at most \(1.82824\).
The mean conditions concern an actual window wholly above
\(U\), so neither one is asserted solely from its endpoint
growth.

## Mean heights above a slowly moving floor

The same transfer bound can use a piecewise affine floor
\(U2^{g_t}\), \(0\le t\le n=\lfloor\log_2 U\rfloor\),
with \(g_0=0\). Assume the actual states stay above this
floor, all floor heights are at least \(U^\kappa\) for
some fixed \(\kappa>0\), and the start lies in
\([U,C_0 U]\) for fixed \(C_0\).
Allow a prescribed \(m_n=o(n/\log(n+1))\) affine pieces
on the integer dates, with slope of absolute value at
most \(1/200\) on each piece. The pieces may have
different slopes and can be joined by jumps.

The following conditions give two support bounds,
uniformly in these profiles, including unknown profiles:
\[
 \begin{array}{ll}
 \displaystyle{\text{mean }\log_2(T^t(z)/(U2^{g_t}))
             \le\sigma(1/2+1/10)}&
                  U^{0.401+o(1)},\\
 \displaystyle{\text{mean }U2^{g_t}/T^t(z)\ge31/50}&
                  U^{0.131+o(1)}.
 \end{array} \tag{11}
\]
The means use the whole length-\(n\) window. The model
does not impose a bound on the jump sizes at piece
boundaries beyond the floor requirement and the
physical path. The same support conclusions hold after
rounding the base \(U\) down by at most \(10001/10000\).

For uniformity, first consider rotation steps
\(\omega=(1+\gamma)/\sigma\) on the unit circle as
\(\gamma\) varies over \([-1/200,1/200]\). They lie in
\([199/317,10050/15849]\), a compact interval containing
no rational of denominator at most 18. The empirical
measures of any sequence of rotations with clock
tending to infinity have a subsequence with a limiting
step \(\omega_*\) and a limiting probability measure.
The limiting measure is invariant under the rotation
by \(\omega_*\). For any continuous test function this
follows by telescoping the empirical averages under
the current step and using uniform continuity to pass
to the limiting step. If \(\omega_*\) is irrational,
invariance makes all nonzero Fourier coefficients
zero. If it is rational of denominator \(q\ge19\),
invariance averages every function over the \(q\)
equally spaced points of the corresponding orbit.

Use as tests the representatives \(x\in[0,1)\) and
\(3^{-x}\). The first is lower semicontinuous on the
circle and the second is upper semicontinuous. At
rational denominator \(q\), the least orbit average
of the first is \((q-1)/(2q)\); the greatest orbit
average of the second is \(2/[3q(1-3^{-1/q})]\).
The function \(q(1-e^{-b/q})\) increases in \(q>0\)
for fixed \(b>0\), by \(e^{b/q}>1+b/q\).
The entropy comparison does not require an exact
irrationality condition on the chosen slope. For the
log-height phase in units of \(\sigma\) this proves
a uniform mean at least \(9/19-o(1)\), and the
reciprocal phase has mean at most \(5/8+o(1)\), using
\(3\cdot269^{19}>285^{19}\).
For many pieces, apply these uniform statements on
pieces above a fixed clock cutoff for any prescribed
tolerance. The shorter pieces together have \(o(n)\)
dates, because there are at most \(m_n\) pieces.
Then let the tolerance decrease. No independence of
rotation phases across pieces is required.

To count profiles, round each slope within \(1/(10000n)\)
on a mesh inside the allowed slope interval, and its
intercept at the start of the piece below the actual
one by between \(1/10000\) and \(2/10000\).
This lowers the moving log floor by at most \(3/10000\)
bits at any tested date. The intercept range is
\(O_\kappa(n)\), by the physical step bound and floor.
There are \(O(n^3)\) choices per piece including the
breakpoint, and hence \(2^{o(n)}\) profiles.
Also allow base rounding with the stated ratio and
deletion of its possible last tick. It raises the
log mean by at most \(1/2000+o(1)\) in total,
and multiplies the reciprocal mean by at least
\(2^{-1/2000}-o(1)\). The fixed floor margin ensures
that the homogeneous correction after rounding is
\(o(1)\), uniformly through the window.

For each rounded profile subtract \(g_t\) in the
shifted affine log identity. Within a piece its phase
advances by \(-(1+\gamma)\) modulo \(\sigma\).
The two transfer matrices for changes of the
nonnegative level are the same as above, with wrap
indicators now for this phase. There are no consecutive
zero wraps and no three consecutive one wraps:
\(\sigma<2(1+\gamma)\) and \(2\sigma>3(1+\gamma)\)
on the slope interval. Therefore disjoint double-one
blocks have density \(2\omega-1>1/4\), apart from \(O(1)\)
per piece. Omit the at most \(m_n-1\) transitions across
pieces, charge two choices each, and use arbitrary
endpoint level vectors on each piece. All levels are
\(O_\kappa(n)\), so the endpoint and phase-record factors
are \(2^{o(n)}\). Splitting the weight across adjacent
transitions half-charges the endpoints, and omitting
the cross-piece transitions can only increase the
weight under each of the two penalties on a word.
Thus the individual lower bound on the weight of an
eligible word still holds. The remaining product
has norm at most \(R_1^{n/4}R_2^{n/4}2^{o(n)}\)
for the two matrix bounds above.

For the log mean, subtracting the phase mean puts
the average level below \(0.127\) for large \(U\).
The weighted exponent is at most
\[
 0.254+\tfrac14\log_2((91/72)(19/16))<0.401.
\]
For the reciprocal mean, each positive level still
reduces the phase-only reciprocal by at least \(2/9\).
The phase upper bound \(5/8+o(1)\), the reciprocal
threshold after rounding, and \(\ln2<7/10\) give a
positive-level fraction below \(0.024\).
The weighted exponent is at most
\[
 0.096+\tfrac14\log_2((2177/2048)(29/28))<0.131.
\]
Finally each retained word fixes at most a bounded
number of integers in the initial proportional band.
Substitute the two exponents in (W)'s fixed-target
transfer. For the log case, \(A,B\ge X^{0.126}\) and
\(U\le X^{0.2}\) give pair power at most \(1.8282\).
For the reciprocal case, \(A,B\ge X^{0.12}\) and
\(U\le X^{0.5}\) give power at most \(1.8255\).
These statements require the actual occupation
conditions in (11).

### A small number of dips below the chosen floor

The static and moving mean tests can allow a prescribed
fraction \(\nu\) of exceptional dates below the chosen
floor. Assume at most \(\nu(n+1)\) exceptional dates
in at most \(b_n=o(n/\log(n+1))\) contiguous runs.
Keep the physical floor \(U^\kappa\) on the entire
tested trajectory, and the same lower bound on the
chosen floor in the moving case.
Use the clipped observables
\(\max\{0,\log_2(T^t(z)/\text{floor}_t)\}\) and
\(\min\{1,\text{floor}_t/T^t(z)\}\).
Under the earlier mean thresholds for these observables,
the static exponents become \(0.35+3\nu\) and
\(0.163+13\nu\); the moving exponents become
\(0.401+3\nu\) and \(0.131+13\nu\), respectively.

Indeed the exceptional run endpoints have \(2^{o(n)}\)
choices. Omitting all transitions that touch an
exceptional date removes at most
\(\nu(n+1)+b_n\) steps. Pay that many free parity bits
and use the same transfer estimate on the remaining
pieces, also omitting the original moving-profile
boundaries. There are still \(o(n/\log(n+1))\) such
pieces, with polynomial endpoint costs per piece.
The original exceptional mask can be kept after the
floor is rounded down. All the originally good dates
are still above the rounded floor.

The unconditional phase averages apply on the whole
profile, because the phase rotation does not use the
level. After removing exceptional dates, the lower
log-phase sum can lose at most \(\sigma\nu(n+1)\).
The area budget therefore increases by at most
\(\nu(n+1)\). The static or moving area penalty is
\(4^\text{area}\), and the omitted bits add the third
factor of \(2^{\nu n}\).
For reciprocal heights, clipping credits at most one
on each discarded date. Subtracting its phase term
charges at most \(1-2^{-x_t}\le2/3\).
Compared with the full-floor proof, the positive-level
budget on retained dates thus rises by at most
\(3\nu(n+1)\), since positive levels lose at least
\(2/9\). The penalty is \(16^\text{occupation}\);
the omitted bits give the extra thirteenth factor.
All rounding losses are absorbed by the same strict
margins as in the full-floor bounds.

### Duration in a narrow interval with recurring drift

There is a separate limit on the duration of a narrow
oscillatory corridor. Consider a simple physical segment
starting at \(z\), lasting \(M\le L\), all of whose states
are at least \(X^\varepsilon\) for fixed \(\varepsilon>0\).
Suppose the log heights satisfy
\[
 g_t\le\log_2 T^t(z)\le g_t+W
 \qquad (0\le t\le M),\qquad W<\sigma
\]
with a fixed width gap. Suppose an integer \(P\ge1\),
an integer \(k\), and a fixed \(\Delta<\sigma-W\)
satisfy
\[
 |P+g_{t+P}-g_t-k\sigma|\le\Delta
 \qquad(0\le t\le M-P).
\]
Then, for sufficiently large \(X\),
\[
 M\le\log_2(z+1)+(\sigma+1)P.
 \tag{12}
\]
This is an interval-duration assertion. Simplicity holds
for the premeeting segments of the first-exit paths.

Let \(J_t\) be the odd total of the first \(t\) steps.
The affine correction in log height is nonnegative and
at most \(\epsilon=O(L/X^\varepsilon)\).
Thus
\[
 H_t=\log_2 z+\epsilon-t+\sigma J_t-g_t
 \ \in[0,W+\epsilon].
\]
The difference of two such values at separation \(P\)
gives
\[
 |\sigma(J_{t+P}-J_t-k)|\le W+\epsilon+\Delta<\sigma.
\]
The integer in parentheses must vanish. Taking successive
differences shows that the departure word repeats every
\(P\) steps wherever both dates exist.

Let \(j\) be the number of odd departures in one period
and write its affine map as \((3^j x+C)/2^P\).
The integral offset \(C\) is at most \(3^P\), by comparing
with the all-odd word. Iterating this period \(r\) times
gives
\[
 2^{rP}\bigl((3^j-2^P)T^{rP}(z)+C\bigr)
    =3^{rj}\bigl((3^j-2^P)z+C\bigr).
\]
The expression \((3^j-2^P)z+C\) is nonzero if a whole
period occurs, since otherwise \(T^P(z)=z\), violating
simplicity. The displayed identity forces divisibility
by \(2^{rP}\). As its absolute value is at most
\(3^P(z+1)\), taking \(r=\lfloor M/P\rfloor\) proves
(12). The case \(M<P\) already satisfies (12).

For example, let \(g_t=\gamma t+f(t\bmod P_0)\) with a
periodic modulation \(f\) and any fixed slope \(\gamma\).
By pigeonholing the fractional parts of multiples of
\(P_0(1+\gamma)/\sigma\), there is
\(1\le j\le Q\) with
\(\|jP_0(1+\gamma)/\sigma\|\le1/Q\).
Taking \(Q\) fixed with \(\sigma/Q<(\sigma-W)/2\),
the choice \(P=jP_0\) gives (12).
In particular an affine center has \(P_0=1\).
These duration bounds do not impose the constant-strip
condition on a general physical arm. The available lower
example with moving width greater than \(\sigma\) and
the abstract two-scale oscillation example have their
scopes in the companion notes.
[Moving strip example](AFFINE_MINIMUM_CORRELATIONS_EN.md#a-lower-example-for-moving-logarithmic-intervals) ·
[Oscillation example](ELEVATED_CORRIDORS_EN.md#a-limitation-of-the-size-constraints)

## What still needs a count

For fixed \(A,B\), let \(N_{A,B}\) count compatible
ordered actual minimum pairs in the residual class.
There are at most \(O(L+1)\) candidate meeting times
per pair, and the original two seed weights are
\(O(X^2(L+1)^4/(AB))\). A sufficient new uniform bound
would be
\[
 N_{A,B}\ll_{\eta,\epsilon} AB\,X^{-\tau_0-\epsilon}
 \tag{10}
\]
for some fixed \(\epsilon>0\) on the remaining classes,
or a weighted aggregate with the same total saving.
A bound of the form (10) is a pointwise exclusion when
its right side tends to zero on a choice of bins.
The [adaptive-cut reduction](../ADAPTIVE_CUT_EN.md#many-small-labels-on-each-side-of-the-same-meeting)
offers a related sufficient target in one exit, by
testing two large cohorts meeting at the same vertex.

The largest remaining exponents in the baseline upper
bound occur for very small minimum scales. The refinements
near \(A,B\asymp X^{0.16}\) leave that part largely
unconstrained. There is a distinct residual class at
moderate scales when \(d>\log_2 A\), the aligned start
is high and no profitable window from (W) occurs. In
this class the original affine relation (1) remains
available. All low bits of the \(A\)-bin are already
spent before the common clock starts, so the delayed
bit argument by itself supplies no more independent
bits.

Here is an abstract scalar profile illustrating the gap.
Let \(\alpha=0.145,\ \beta=0.155\) and take normalized
minimum clocks \(D_a/h=14,\ D_b/h=10\). On the two
segments let the normalized log heights grow linearly
from \(\alpha,\beta\) to \(1\), with rates
\[
 \mu_a=\frac{1-\alpha}{14},\qquad
 \mu_b=\frac{1-\beta}{10}.
\]
A high meeting at a fixed fraction of \(X\) has limiting
normalized log height \(1\). The inequalities are strict
enough that replacing the endpoint by
\(1+\log_X\eta\) has no effect for large \(X\).
This profile is only a check on the scalar implications.

The baseline deficit is \(0.155+0.145/20=0.16225\).
The delay is \(\ell=4\) and the normalized aligned
gain is \(r=4\mu_a\). The late-alignment residual
\(r-s(\ell-\alpha)\) is negative. The final window
starts at \(j=(4-\alpha)\mu_a\) and does not attain
the required gain. Both nominal \(I\)-exponents are
\((1-s+\mu_i)\log_X A_i\), below the fast tests.
The unequal minima here differ by a factor
\(X^{0.010}\), so the comparable-bin tests do not apply.

Even the best choice \(q\ge1\) in (W) does not delete
this limiting profile. For a linear growth rate \(\mu\),
a normalized window length \(c\) contributes the word
exponent
\(cH_2(p(1+\mu))\) after optimizing the tilt.
The initial height of the window is smallest at the
original minimum, so the residue term
\(\max(\log_X U-c,0)\) is minimized by taking the
window at that minimum. Maximizing the deficit over
\(c\ge0\) then gives
\[
 \log_X B_i+\log_X A_i
       \bigl(1-H_2(p(1+\mu_i))\bigr).
\]
Here \(A_i\) is the bin of the tested arm and \(B_i\)
that of its partner. For the first arm,
\(p(1+\mu_a)<17/25\) and \(H_2(17/25)>0.90\).
Its maximal deficit is below \(0.1695\).
For the second arm,
\(p(1+\mu_b)<7/10\) and \(H_2(7/10)>0.87\).
Its maximal deficit is below \(0.16515\).
The same check works for a fixed subdivision into
successive windows with the same growth rate, since
the optimized word exponents add.
These scalar choices assert no realizable parity sequence,
no Collatz orbit and no contribution of that order.
They indicate where additional information on the two
arms or their common endpoint is needed.

## Exact arithmetic check

The clock cutoffs in [the joint budget](../CLOCK_BUDGET_EN.md)
can also be evaluated at the present comparison. In the first
two rows of the preliminary table the same rational proofs
give \(5.3548h\) and \(2.5965h\), respectively, with exponents
\(1.8295396223\ldots\) and \(1.8295803306\ldots\).
The figures refer to the same first-label and first-rebound
clocks as in that proof. Neither choice assumes that the
actual minimum occurs at the first label.

This Python 3 check verifies the scalar constants that
matter to the map. It checks rational inequalities and
does not enumerate orbits.

    from fractions import Fraction as F

    xi = F(2287, 1250)
    tau0 = 2 - xi
    assert tau0 == F(213, 1250) < F(341, 2000)
    assert 3**12 > 2**19 and 3**200 < 2**317
    assert 2/F(317,200)-1 > F(13,50)
    assert 3**12 * 117**25 < 200**25
    assert (1 - F(8, 25))*F(6, 25) > F(4, 25)
    assert F(317, 200)**2*F(7, 10) < F(16, 9)
    assert F(40800, 22507)*F(47, 500) > tau0

    for k, upper in ((1, F(317, 200)), (2, F(1161, 500)),
                     (3, F(317, 100)), (4, F(4088, 1000)),
                     (5, F(5045, 1000)), (6, F(6023, 1000))):
        assert (1+2**k)**upper.denominator < 2**upper.numerator

    a = F(161, 500) + F(24, 19)
    p_gap = F(827, 1000)
    b = F(24, 19)*p_gap
    for c, d, arms, seed_exp, budget in (
        (F(1, 88)+F(819, 317), F(1400, 317)*p_gap-p_gap,
         2, 0, F('5.3548')),
        (F(1, 11000)+F(1638, 317), F(2800, 317)*p_gap-p_gap,
         1, 1, F('2.5965')),
    ):
        slope = a*c/(a+c)
        offset = (c*b+a*d)/(a+c)
        assert seed_exp + budget*slope - arms*offset < xi

    A, B = F(145, 1000), F(155, 1000)
    ma, mb = (1-A)/14, (1-B)/10
    assert F(12, 19)*(1+ma) < F(17, 25)
    assert F(12, 19)*(1+mb) < F(7, 10)
    assert 25**250 > 2**225 * 17**170 * 8**80
    assert 10**1000 > 2**870 * 7**700 * 3**300
    assert B+A/10 < tau0 and A+F(13, 100)*B < tau0
    assert 4*ma < F(7, 12)*(4-A)
    assert B+A/20+F(12, 25)*A*ma-(4-A)*ma < tau0

    # The three full-clock comparisons.
    power = 10**5
    assert 2**158496 < 3**power < 2**158497
    assert 2**280735 < 7**power < 2**280736
    assert 9**power < 2**36258 * 7**power
    assert 2**616992 < 72**power and 73**power < 2**618983
    lower, upper = F('1.58496'), F('1.58497')
    a = F('0.36258') + F('1.80736')/lower
    b = F('1.80735')/upper
    c = F('6.18983') - F('6.16992')/upper
    d0 = F('6.16992')/upper - 1
    K, G = 1/a+1/c, b/a+d0/c
    assert G > K and 1+a-b*(1-F('0.1705')) < F('1.56')
    u = F('0.3246')
    assert 1-u/2+(F('5.5646')-G*(2-u))/(2*K) < F('1.829585')
    assert 2-F(21,40)*u == F('1.829585') < xi
    slope_a = (b/a-1/c)/K
    slope_b = (d0/c-1/a)/K
    assert min(slope_a,slope_b) > max(slope_a,slope_b)/20 > 0
    wall = F('0.17041')
    v = wall/F('1.05')
    mixed = (F('2.7823')+(1-v-b*(1-v))/a+(1-v-d0*(1-v))/c)/K
    assert mixed < 2-wall == F('1.82959') < xi
    assert 2**209953 * 7**power < 30**power < 2**209954 * 7**power
    assert 37**power < 2**30257 * 30**power
    astar = F('0.30257') + F('2.09954')/lower
    bstar = F('2.09953')/upper
    assert 1+astar-bstar*(1-wall) < F('1.55')
    one = 1+astar*(F('2.6033')-(1-wall)/(upper-1))-bstar*(1-wall)
    assert one < 2-wall < xi

    # The weighted level transfer matrices.
    q = F(1,4)
    R = 1+q+F(1,8)/9
    assert R == F(91,72) and q*q*R+F(9,8) < R
    m0 = 1+F(25,64)+F(1,256)
    m1, m2, r = F(85,128), F(1,16), F(1,32)
    V = m0+q**2*m1*r+q**4*m2*r*r
    rows = (V, q**4*V+q**2*m1/r,
            q**8*V+q**6*m1/r+q**4*m2/(r*r))
    assert max(rows) < F(19,16)**2 and F(19,16) < R
    assert 91**120 * 19**130 < 2**73 * 72**120 * 16**130
    q = F(1,16)
    R = 1+q+F(1,2048)
    assert R == F(2177,2048) and max(F(1,2)+3*q*q,4*q*q) < R
    a, b = F(17,64), F(1,64)
    v0, v1, v2 = 1+a*a+b*b, q*q*(a+2*b), q*q*b
    rows = (v0+(v1+v2)/128,128*v1+16*q**4,
            128*v2+16*q**4,16*q**4)
    assert max(rows) < F(29,28)**2 and F(29,28) < R
    assert 2177**240*29**260 < 2**35 * 2048**240 * 28**260
    assert 2-F('0.242')+F(1,5)*F(7,20) == F('1.828') < xi
    assert 2-F('0.226')+F('0.33')*F('0.163') == F('1.82779') < xi
    assert 2-F(1,4)+F('0.48')*F('0.163') == F('1.82824') < xi

    # Uniform moving-floor slopes and the two moving means.
    rotation_low, rotation_high = F(199,317), F(10050,15849)
    assert all(not rotation_low <= F(j,k) <= rotation_high
               for k in range(1,19) for j in range(k+1))
    assert 2*rotation_low-1 > F(1,4)
    assert F(317,200) < 2*F(199,200)
    assert 2*F(15849,10000) > 3*F(201,200)
    assert 3*269**19 > 285**19
    assert 10001**5000 < 2*10000**5000
    assert F(1,10)+F(1,38)+F(1,2000)/F(19,12) < F('0.127')
    assert F(9,2)*(F(5,8)-F(31,50)*(1-F(7,20000))) < F('0.024')
    assert 1729**250 < 2**147 * 1152**250
    assert 63133**50 < 2**7 * 57344**50
    assert 2-F('0.252')+F('0.2')*F('0.401') == F('1.8282') < xi
    assert 2-F('0.24')+F('0.5')*F('0.131') == F('1.8255') < xi

The paper proof of (W) uses the fixed-target estimate and
the parity residue bijection. The earlier finite checks and
Lean declarations have the scopes given in their source notes.
The high-meeting weighted bound remains open, and a uniform
bound on high meetings would leave the low-meeting part separate.
