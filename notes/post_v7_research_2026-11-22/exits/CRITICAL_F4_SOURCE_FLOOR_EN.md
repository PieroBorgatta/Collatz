# A source floor through a critical expansion and four following contractions

22 November 2026. Paper proof for all smaller positive odd visitors to the
specified actual observed states, with no restriction on the visitors'
valuations or last parents.

## Statement

Let \(S(x)=\operatorname{oddpart}(3x+1)\) on positive odd integers. Suppose
\(b>1\) is odd, \(b\equiv1\pmod{3^m}\) for \(m\ge1\), and the actual word
from \(b\) begins with \((1,1,2)1^r2^q\), where \(r\ge0\) and \(0\le q\le4\).
For \(q>0\) assume the last observed value is at least \(b\).
Each exponent-two step contracts above one, so the earlier release
values are at least \(b\) as well.

Write \(y_j\) for the observed state at odd clock \(j\), including \(y_0=b\).
For every displayed \(j\), any positive odd \(s<b\) that reaches \(y_j\) at
odd clock \(k\) satisfies \(k>j+m\). The bound includes time zero and
arrivals through the observed parent.

## Affine comparison

The affine map of a positive-exponent word \(W\) is
\(F_W(x)=(3^j x+C_W)/2^A\), where \(j=|W|\), \(A=\sum W\) and \(C_W\ge0\).
At the actual observed endpoint \(y=F_W(b)\), use the dyadic rational
reference \(\alpha=F_W(1)\) and the inverse benchmark \(B_*=2^A/3^j\).
Then \(y-\alpha=(b-1)/B_*\) is divisible by \(3^{j+m}\) in the ring of
rationals with denominator a power of two.

Let \(I_e(z)=(2^e z-1)/3\). Every actual inverse word of length \(k\le j+m\)
at \(y\) can be evaluated from \(\alpha\) with all its states in this
dyadic rational ring. Before each reverse step the difference is
divisible by three in that ring, so actual integrality implies
integrality of the reference numerator after removing its dyadic
denominator. The difference is then multiplied by \(2^e/3\). If the
reference endpoint is \(\beta\) and the inverse word's gain is
\(B=2^{\sum e}/3^k\), the actual source is
\(s=\beta+B(y-\alpha)\). Hence \(\beta\ge1\) and \(B\ge B_*\) suffice.

For \(z>0\), \(I_e(z)+1\ge(2/3)(z+1)\). If the current reference has reduced
denominator \(2^D\), then \(I_e\) removes at least \(\min(e,D)\) of those
dyadic digits, by factoring \(2^e\) out of \(2^e N-2^D\) when \(e<D\).
After a positive integer is attained, every next legal inverse state
is positive odd. If a later state of that integer tail equals one,
every preceding odd integer in the tail is also one, since \(S(1)=1\).
The integer at the start of the tail can be even only if it is two,
since \(I_e(z)=1\) on positive integers requires \(2^e z=4\).

## The critical triple and the exponent-one run

The noninitial references for the first two observed clock times are
\(2\) and \(7/2\), with benchmarks \(2/3\) and \(4/9\). For reference \(2\),
a nonempty word ending at an odd integer at least three has \(B\ge3/2\)
by forward affine positivity. An endpoint one requires \(I_1(2)=1\)
followed by zero or more loops \(I_2(1)=1\), which increase the inverse
slope. At reference \(7/2\), the first inverse exponent is odd and the
least parent is \(I_1(7/2)=2\). The denominator has cleared and the
slope is at least \(2/3\) after one step. At later depths, an odd
integer at least three gives \(B\ge3/(7/2)\). An endpoint one requires
the first parent to be two, then \(I_1(2)=1\) and possibly the same loops.
This yields \(B\ge4/9\). For the reference at observed time zero, namely
one, simply use \(B\ge\beta\ge1\) by affine positivity. Empty inverse
words at the other tested references satisfy the inequalities directly.

Put \(c=3/2\). After the critical triple and \(i\) successive ones the
reference and benchmark are
\[
\alpha_i=(31/8)c^i-1,\qquad B_i^*=(16/27)c^{-i}.
\]
The reference after the triple is \(23/8\). It has denominator eight,
and each formal exponent-one step doubles that denominator. At inverse
depth \(k\le i+3\), the relaxed all-one lower comparison is positive
since \(c^{-i-3}(\alpha_i+1)-1=4/27\). More precisely, a word of total
exponent \(A\) satisfies
\[
\beta\ge2^{A-k}[c^{-k}(\alpha_i+1)-1].
\]
Indeed the affine constant divided by \(2^A\) is at most \(c^k-1\),
by using \(e\ge1\) in each term of its geometric numerator sum.

At depth \(k\ge i+1\) the inverse word needs an exponent greater than
one. After the first \(i\) inverse ones it encounters \(23/8\equiv1\pmod3\),
where exponent one is illegal. Thus \(A\ge k+1\) in that range. For
\(k\le i\) we have \(B\ge c^{-i}\), and for \(i+1\le k\le i+3\) we have
\(B\ge2c^{-i-3}=B_i^*\). For \(k\le i+1\) the all-one lower reference
already exceeds one. At \(k=i+2\), the prefactor of at least two in
the displayed bound yields \(\beta\ge13/9\). At \(k=i+3\), the
denominator has cleared, so positivity gives an integer at least one.

Consider \(k>i+3\). An odd integer endpoint at least three yields
\(B\ge3/\alpha_i>B_i^*\). An endpoint one forces the integer
reference at depth \(i+3\) to be one or two. When it is one, the
remaining loops increase the slope. If it is two, the first \(i+3\)
inverse exponents have sum at least \(i+5\). A word of sum \(i+4\)
has only one exponent two, which must be immediately after the
\(i\) ones. All preceding references are \(-1\pmod3\), which
allows only odd inverse exponents. The resulting unique
word \(1^i,2,1,1\) ends at one. Thus a prefix ending at two has
slope at least \(2B_i^*\). The possible next inverse \(I_1(2)\)
costs a factor \(2/3\), and further loops multiply by \(4/3\).
It still pays \(B_i^*\).

## Up to four following exponent-two steps

At \(r\) observed ones followed by \(q\) twos, the reference and
benchmark are
\[
\alpha_{r,q}=1+(3/4)^q(\alpha_r-1),\qquad
B_{r,q}^*=(16/27)c^{-r}(4/3)^q.
\]
The reduced denominator exponent is \(D=r+3+2q\). Also
\(\alpha_{r,q}B_{r,q}^*<3\) for \(0\le q\le4\). The product equals
\(62/27+(16/27)c^{-r}[(4/3)^q-2]\), at most \(6526/2187<3\).

If the reverse word follows all the release twos, factor their inverse
slope \((4/3)^q\) and use the preceding one-run result. If it ends
before the matched release twos are exhausted, its actual source is
one of the observed release states, which are at least \(b\). This is
the only case that uses the actual endpoint height guard.

If a first deviation happens among the reverse twos, factor the earlier
matched twos and work from \(\alpha_{r,n}\) for some \(1\le n\le q\).
This reference is \(1\pmod3\), so the first different exponent
is at least four and even. Its parent is at least
\(I_4(\alpha_{r,n})=4\alpha_{r,n-1}+1\).

For \(n=1,2\), the first exponent contributes at least three excess
units to \(A-k\). The denominator clears by depth \(L=r+2n\).
Through depth \(L\) the all-one comparison after the first inverse
gives a reference plus one at least
\(c^{-(L-1)}(4\alpha_{r,n-1}+2)\). This expression is
\(31/3-2c^{-r-1}\ge9\) for \(n=1\) and \(31/9\) for \(n=2\).
Thus the reference always exceeds two. The inverse slope through
depth \(L\) is at least \(8c^{-L}\), whose ratio to \(B_{r,n}^*\)
is \(27/(2\cdot3^n)\ge3/2\).

For \(n=3,4\), a word of length at least three has total excess at
least five. If its first exponent is at least six, this holds
directly. If its first exponent is four, the parent
\(4\alpha_{r,n-1}+1\) is \(5\pmod9\) because
\(\alpha_{r,n-1}\equiv1\pmod9\). Its next exponent is odd.
Exponent one would yield \(0\pmod3\), precluding the third
inverse, so the second exponent is at least three. In either
case the first two exponents sum to at least seven. Thus the
denominator clears by \(L=r+2n-2\). If \(Y_2\) is the reference
at depth two, then
\[
Y_2+1
=\frac{2^{e_1+e_2}\alpha_{r,n}-2^{e_2}-3}{9}+1
\ge\frac{128}{9}(\alpha_{r,n}-1/16)+2/3.
\]
Here \(e_1\ge4\). Since \(1-2(3/4)^n>1/16\), multiplication
by \(c^{-(L-2)}\) bounds each reference plus one through
depth \(L\) from below by \(279/3^n\ge31/9\). The first one
or two states exceed two directly, using the lower initial
parent and one further minimum inverse. For lengths from
three through \(L\), the slope is at least \(32c^{-L}\),
with ratio \(243/(2\cdot3^n)\ge3/2\) to the benchmark.
For lengths one or two, \(8c^{-2}\) already exceeds the
benchmark.

In both ranges a longer word starts its integer tail at a positive
integer greater than two. Its final odd integer cannot be one
by the integer-tail observation. Thus its slope is at least
\(3/\alpha_{r,n}>B_{r,n}^*\), completing the comparison.

## Actual f4 sources with unbounded extra clock

In the [prior f4 family](../../post_v7_research_2026-11-17/agents/A_CRITICAL_11_F3_F4_EN.md)
with \(b=(2^{t+5}-35)/27\), impose
\[
2^{t+5}\equiv62\pmod{3^{m+3}},\qquad t\equiv0\pmod{64}.
\]
The first congruence has one exponent class modulo \(2\cdot3^{m+2}\)
because two generates the units modulo each power of three. Reduction
modulo \(81\) gives \(t=16\pmod{54}\), the earlier unit class. The
second congruence is compatible by CRT because this class is even
and the two moduli have greatest common divisor two. Thus \(b\) is
a positive odd unit congruent to one modulo \(3^m\).

The actual prior path \(1121^t\) reaches \(y=2\cdot3^t-1\).
Here \(v_2(y-1)=3+v_2(t)\ge9\), by the even-exponent valuation
formula for \(3^t-1\). The next four exponents are two because
each exponent-two step multiplies the difference from one by
\(3/4\), removing exactly two dyadic digits. The actual endpoint guard
holds through these four releases since
\((27/16)(3/2)^t(3/4)^4>1\) for \(t\ge16\).
Taking the least positive CRT representative gives
\(t\le64\cdot3^{m+2}\), hence \(m\ge\log_3 t-O(1)\) along
this family. These representatives grow unboundedly because
\(2^{t+5}=62\) has no integer exponent solution.

Weaver's Lemmas 2–3 give close positive-anchor precedents. His
odd-ascent case uses a source divisible by a high power of three.
His comparisons during contraction use positive anchors one
and two. Here the original sources are units congruent to one
modulo \(3^m\), and the law follows the dyadic references
\(7/2\), \(23/8\), the long one-run and up to four actual
following twos. Sylve recursions' Proposition 3 likewise uses
a ternary source congruence for an all-odd shortcut prefix
and two finite clock limits. We read those arguments and
use their affine comparison mechanism in the different
critical word and odd-clock setting above.
[Weaver, *Source floors and the least competing peak before the first Collatz descent*, v1](https://rstation.ai/problems/collatz/papers/177/v1).
[Sylve recursions, *Eight-step Collatz descent with arbitrarily delayed coalescence of a designated affine pair*, v1](https://rstation.ai/problems/collatz/papers/204/v1).

These are paper deductions and the extra clock precision varies with
the constructed source. A later merger and an analogous conclusion
for arbitrary subsequent exponent words remain open.
