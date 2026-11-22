# Exact release tests for affine companions

22 November 2026. Paper proof for actual supplied critical exits.
The original \(b-2\) companion can merge after further observed
expansions and a release. A finite signed-rational test gives the
exact admissible terminal exponents after any supplied prefix when
the two complete paths use equal clocks and odd counts and satisfy
the indicated affine relation.

## General affine release test

Write \(T(x)=x/2\) on even states and \(T(x)=(3x+1)/2\) on odd
states, including signed integers and rationals with odd denominator.
For such rationals use the parity of the reduced numerator. Shortcut
time counts applications of \(T\). Odd time counts odd departures.

Let the actual observed and alternate boundaries be positive odd
states \(z,w\). The observed prefix has shortcut time \(\mu\) and
odd count \(\nu\) more than the alternate prefix, with signed gaps
allowed. Assume that \(w=2^\mu 3^{-\nu}z+\beta\).
Suppose the actual observed continuation is a supplied odd word
\(V\) followed by one actual exponent \(e\ge1\), reaching \(y\).
Set \(D=\sum V\) and \(L=|V|+1\). Use the affine constant \(C_V\)
given by \(F_V(z)=(3^{|V|}z+C_V)/2^D\), including \(C_V=0\) for
the empty word. Define
\[
a=\beta-\frac{2^\mu(2^D+3C_V)}{3^{L+\nu}},\qquad
M=D+e+\mu,\qquad k=L+\nu.
\]
Negative \(M\) or \(k\) precludes the prescribed clocks. Otherwise
write \(a=n/3^d\) in lowest terms with \(d\ge0\). Define \(H\)
as the first shortcut time from \(a\) to zero, with \(H=\infty\)
if the trajectory first reaches a nonzero integer. Then the
alternate orbit reaches \(y\) at equal accumulated shortcut time
and odd count exactly when \(d=k\) and \(H\le M\). For a
successful test with \(k>0\) its final exponent is
\(D+e+\mu-H+1\). The last parents are different precisely when
\(H\ne D+\mu+1\). If \(k=0\), success forces \(M=0\) and \(w=y\)
because \(w\) is odd. The compared alternate suffix then has no
last parent. A preceding alternate prefix would need its own check.

**Proof.** The actual release at the end of \(V\) gives
\(3^L z+3C_V+2^D=2^{D+e}y\). Substituting this into the affine
relation gives \(w=a+2^M y/3^k\); in particular \(a\) has odd
denominator dividing \(3^k\). Congruence modulo \(2^M\) in the
ring of odd-denominator rationals forces equal first \(M\) shortcut
bits. At each step equal parity means the difference is divided by
two or multiplied by three and divided by two. With \(i\) odd
departures, the alternate endpoint is \(T^M(a)+3^{i-k}y\).
Therefore the desired count \(i=k\) and endpoint \(y\) occur
together exactly when \(i=k\) and \(T^M(a)=0\).

An even step leaves the power-of-three denominator unchanged.
An odd step reduces its exponent by one until the state is an
integer. The numerator remains a ternary unit while the denominator
exceeds three, and the last odd step at denominator three has
integer result. Any first arrival at zero must use exactly \(d\)
odd departures, because a nonzero integer cannot reach zero.
Before each odd departure, any run of divisions by two is finite
by the finite valuation of its nonzero numerator. This proves
finiteness of the test and the criterion. After the first zero,
the anchor remains zero by even steps. For \(k>0\), its last odd
departure was at time \(H-1\), giving the stated final exponent.
Two positive odd parents of the same target coincide if and only
if their actual exponents coincide, by the inverse formula.

If the initial affine relation holds on a supplied family of
boundaries with the same \(\mu,\nu,\beta\), then the test decides
the same threshold and last-parent guard for every actual terminal
exponent in that family. The relation also transports through
fixed actual prefixes. For observed and alternate prefixes with
clocks \(D_1,D_2\), odd counts \(L_1,L_2\), and affine offsets
\(c_1,c_2\), the new gaps are \(\mu'=\mu+D_1-D_2\) and
\(\nu'=\nu+L_1-L_2\), and the new offset is
\(3^{L_2}2^{-D_2}\beta+c_2-2^{\mu'}3^{-\nu'}c_1\).
This follows by substitution into the same affine relation.

## Specialized integer anchor through exponent-one runs

Suppose at some paired boundaries the observed state is \(z\) and
the alternate state is \(w=2^A z+1\), where \(A\ge1\) is integral
and the two states are positive odd. The accumulated odd counts are
equal and the observed accumulated shortcut time is \(A\) greater.
Suppose the actual observed continuation is \(1^r e\), with \(r\ge0\)
and \(e\ge2\), reaching the positive odd target \(y\).

Set \(c=1-2^A\) and \(L=A+r+1\). Run exactly \(L\) shortcut
steps from the signed integer \(c\). Let \(a=T^L(c)<0\) and let
\(j\) be the odd count in those steps. Put \(q=r+1-j\). If
\(q\ge0\), run the signed rational shortcut map from
\[
x=a+3^{-q}.
\]
Stop at zero or at the first nonzero integer. Let \(H\) be the
first shortcut time at zero and set \(H=\infty\) if the rational
run reaches a nonzero integer first.

There is a merger into \(y\) at equal accumulated shortcut time and
equal accumulated odd count **if and only if** \(q\ge0\) and
\(e\ge H+1\). The test depends only on \(A,r\), with the actual
terminal exponent \(e\) appearing only in the threshold. When
\(q>0\), the last parents are different. When \(q=0\) and there
is a merger, the last parents are different exactly when the
signed shortcut departure at time \(L-1\) is even.

## Proof of the specialized test

On the ring of rationals with odd denominator, congruence modulo
\(2^k\) forces the same first \(k\) shortcut departure parities.
Induct on the remaining number of steps. At each step the equal
parities mean that the difference is divided by two on an even
departure and multiplied by three then divided by two on an odd
departure. Thus if there are \(i\) odd departures in those \(k\)
steps, the output difference is \(3^i/2^k\) times the input
difference. The argument includes negative states and zero.

Write \(z_r=S^r(z)\) through the run of observed ones. Its shifted
height is \(z_r+1=(3/2)^r(z+1)\). Since \(e\ge2\), the release
parent \(z_r\) satisfies \(z_r=1\bmod4\) and hence
\(v_2(z+1)=r+1\). Consequently \(w-c=2^A(z+1)\) is divisible by
\(2^L\), so the first \(L\) alternate bits are those from \(c\).
Also the actual release gives
\[
2^{e-1}y+1=3^{r+1}(z+1)/2^{r+1}.
\]
The alternate state at time \(L\) is therefore
\[
T^L(w)=a+3^j(z+1)/2^{r+1}
      =a+(1+2^{e-1}y)/3^q.
\]
The desired alternate shortcut time from \(w\) is \(A+r+e\),
so there are \(e-1\) ticks left. The desired alternate count
is \(r+1\), so \(q<0\) already precludes it.

For \(q\ge0\), the difference between this alternate state and
\(x\) is \(2^{e-1}y/3^q\). They share the next \(e-1\) departure
bits. If those bits contain \(i\) odd departures, the alternate
endpoint is \(T^{e-1}(x)+3^{i-q}y\). Equal odd count requires
\(i=q\), at which point equality with \(y\) is equivalent to
\(T^{e-1}(x)=0\). For \(q>0\), the starting reduced denominator
of \(x\) is \(3^q\). It is unchanged at an even departure and
divided by three at every odd departure until it reaches one.
This follows from the ternary-unit numerator while the denominator
exceeds three, and directly when the denominator is three. It
follows that any arrival at zero uses exactly \(q\) odd departures
and no later departure from zero changes the count. Once the
trajectory reaches a nonzero signed integer it cannot reach zero.
For \(q=0\) this also shows that the test can succeed only if
\(x=0\) already. This proves the equivalence and finiteness.

The observed last odd departure is \(e\) ticks before \(y\).
An alternate odd departure at or after time \(L\) is at most
\(e-1\) ticks before \(y\). Thus a successful test with \(q>0\)
forces distinct last exponents and distinct last parents. For
\(q=0\), all departures at and after time \(L\) are even. The
alternate last exponent equals \(e\) precisely if its departure
at time \(L-1\) was odd. Equal final exponents give equal parents
by the exact inverse formula.

## New supplied critical guards

For a plus cancellation \(9v+1=2^t z\) with \(t\ge3\), the
inherited alternate word \(11\) yields \(w=2^{t-2}z+1\). For a
minus cancellation \(9v-1=2^t z\) with \(t\ge4\), the word
\(21\) yields \(w=2^{t-3}z+1\).
In each case it restores the odd-count equality and leaves the
observed clock ahead by \(A=t-2\) or \(A=t-3\), respectively.
These relations hold through any actual mixed \(12,212\) preload
from the original \(b\), with the inherited source \(b-2\).
See the [signed cancellation calculation](SYNCHRONIZED_CANCELLATION_GATES_EN.md).

For \(A=3,r=10\), the signed integer anchor \(-7\) has shortcut
cycle \(-7,-10,-5\) and departure bits \(101\). At \(L=14\)
it is at \(-5\) with odd count nine, so \(q=2\). The rational
anchor \(-44/9\) reaches zero in six steps with bits \(001001\).
Hence any actual \(e\ge7\) gives a different-parent merger. The
exact alternate word from \(w\) is \((21)^4(4,3,e-6)\).
This applies to the following full supplied observed prefixes,
with any legal mixed preload \(p\) and any \(s\ge0\).

| Sign | Observed prefix |
| --- | --- |
| Plus | \(p\,(111)1^s(9)1^{10}(e)\) |
| Plus | \(p\,(112,7)1^{10}(e)\) |
| Minus | \(p\,(111)1^s(3,7)1^{10}(e)\) |
| Minus | \(p\,(112,1,7)1^{10}(e)\) |

For \(A=4\), the signed anchor \(-15\) reaches \(-1\) through
\((2,5)\), using two odd steps and seven shortcut steps. For
every \(r\ge2\), the comparison at \(L=r+5\) gives \(a=-1\) and
\(q=1\). The rational anchor \(-2/3\) reaches zero in two
shortcut steps. Thus every actual \(r\ge2,e\ge3\) gives a
different-parent merger. The exact alternate word from \(w\)
is \((2,6,e-2)\) when \(r=2\), and
\((2,5)1^{r-3}(2,e-2)\) when \(r\ge3\).

For \(r\ge3\) this also has a direct shifted-height proof.
After two observed ones, the companion from \(w=16z+1\)
follows \((2,5)\) and reaches \((9z+1)/8=(z_2-1)/2\).
The older half-source gate applies to the remaining observed
ones and release. The first two observed ones and the alternate
\((2,5)\) change the observed clock lead from four to minus
one. The half-source gate pays the remaining step with equal
odd counts. The \(r=2\) formula requires the extra halving
in the second alternate exponent. These give mixed-prefix
guards after \(p(111)1^s(10)\), \(p(112,8)\),
\(p(111)1^s(3,8)\) or \(p(112,1,8)\).

For \(A=7,r=8\) the signed shortcut comparison ends at \(-4\)
with \(q=2\). Then \(-35/9\) reaches zero by bits \(100001\),
and every \(e\ge7\) is sufficient. The signed anchor has not
yet reached \(-1\) by the end of the comparison.

## Another expansion after repeated releases

For \(A=3\), every actual observed word \(1\,2^k1^r(e)\),
with \(k,r\ge1,e\ge3\), gives a distinct-parent merger from
\(w=8z+1\). Here \(2^k\) denotes \(k\) copies of the exponent
two. The first observed \(12\) gives \(x=(9z+5)/8\), and the
alternate \(21\) gives \(8x-3\). Those two alternate letters
are exact by their odd integer endpoint. If another observed
two gives \(x'\), the alternate exponent is four and the state
becomes \(2x'-1\), since \(3(8x-3)+1=16(2x'-1)\). The clock
lead becomes one. Every subsequent observed two then has an
alternate two and preserves the relation \(2x'-1\).

At the start of the final observed \(1^r(e)\), the relation
is \(w'=8x-3\) with clock lead three for \(k=1\), or
\(w'=2x-1\) with clock lead one for \(k\ge2\). When \(r\ge2\),
the first observed one gives \(x_1=(3x+1)/2\), and the
alternate exponent is five or three, respectively, to
\((x_1-1)/2\). The observed clock lead becomes minus one.
Applying the one-run half-source gate to the remaining observed
\(r-1\) ones and the release matches both total clocks and counts.
When \(r=1\), that first alternate numerator has one more
factor two, and the alternate exponent is six or four to
\((x_1-1)/4\). Its next odd numerator is a quarter of the
observed release numerator, so exponent \(e-2\) completes the
merger. Each case has a different last parent. This gives
arbitrarily many successive twos before the new run after any
of the four \(A=3\) critical cancellations listed above.

In each case the unrepaired original companion has the same full
gain as the observed word. If \(b-2\) is a nonunit and the preload
is empty or begins with \(12\), its first actual step has exponent
at least two and gives a positive unit below \(b\). Removing that
step preserves the endpoint and its different last parent, with the
corresponding change in gain and clocks. An observed preload starting
with \(212\) directly descends on the first step from any such
\(b>1\). At a nonperiodic supplied target the arrival is first,
including the time-zero test. Inverse-prefix-free use of multiple
arrivals still needs its own guard.

## Scope

The proof uses exact parity cylinders with signed reference paths.
An earlier fixed-affine precedent gives a slope condition for
bounded-clock mergers on dyadic lifts. Here the actual inherited
companion is fixed at the original source, and the finite residual
test uses the equal slope to characterize the remaining intercept
after a supplied run and release, even for signed anchors that
cycle away from \(-1\). [Sylve recursions, *Eight-step Collatz descent
with arbitrarily delayed coalescence of a designated affine pair*, v1,
Proposition 1](https://rstation.ai/problems/collatz/papers/204/v1).

The general and specialized tests, their last-parent guards, and
the final repeated-release construction passed an independent
collaborating-agent review. Exact executable comparisons checked
6,864 single-run cases, 3,948 other affine comparisons with signed
clock and count gaps, and 336 instances of the repeated releases.
The normal and optimized Python runs agreed on all counts.
[Exact executable check](../../../work/post_v7_research_2026-11-22/exits/check_affine_release_clocks.py)

The standalone pinned Lean check covers the signed lift, scaling
by an odd common factor, the reduced ternary denominator test for
zero arrivals, and the equivalent endpoint and odd-count test at
the prescribed shortcut clock. It works directly with a fixed odd
denominator and signed numerators. All four audited roots use only
`propext`, `Classical.choice` and `Quot.sound`. Compilation took
34.91 seconds. The reduction from the supplied observed word, the
clock and last-parent formulas, and the exit applications are
paper deductions.
[Lean source](verification/AffineReleaseClock.lean)
[Verification receipt](verification/AFFINE_RELEASE_CLOCK_RECEIPT.json)

The theorem addresses the specified same-clock, same-odd-count
comparison at the displayed target. Other clock splits, unrelated
competing sources, and coverage of arbitrary supplied prefixes
by successful tests remain open.
