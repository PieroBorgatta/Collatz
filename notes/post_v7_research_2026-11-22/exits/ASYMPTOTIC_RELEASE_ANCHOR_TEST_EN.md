# A finite anchor test for a bounded number of release steps

22 November 2026. Paper deduction with a finite exact test. The conclusion
extends the [four-step source floor](CRITICAL_F4_SOURCE_FLOOR_EN.md) to
an asymptotic regime. It also describes how a match in the finite test
would produce an actual smaller rival.

## Statement and finite predicate

Use positive odd Syracuse time for the number of odd steps, and shortcut
time for the sum of their exponents. Fix a finite bound \(Q\ge1\). For
\(1\le\ell<Q\), start the odd map on rationals with odd denominator at
\[
x_\ell=-1+2/3^\ell.
\]
An odd step applies \(3x+1\) and removes all powers of two, as on
integers. A zero numerator stops the comparison. Otherwise each step
lowers the ternary denominator exponent by one until the first odd
integer is reached. Denote that integer by \(u_\ell\) and the shortcut
time to it by \(d_\ell\).

For \(u_\ell>1\), let \(q_u\) be its first positive odd arrival time
at one, if any, and let \(A_u\) be its total exponent through that
arrival. The matching condition at bound \(Q\) is
\[
1\le\ell<Q,\qquad
u_\ell>1,\qquad q_u\le Q,\qquad d_\ell=2q_u-A_u .
\]
This is finite. To evaluate \(x_\ell\), use the odd numerator
\(n=2-3^\ell\) over denominator \(3^\ell\). At a step from denominator
\(3^j\), replace \(n\) by the odd part of \(n+3^{j-1}\), and
record its removed powers of two. For \(j>1\) the numerator
remains a ternary unit. At \(j=1\) the denominator is gone.
An integer endpoint is positive only when the comparison has
avoided zero. The remaining test uses at most \(Q\) actual odd
steps from each positive endpoint.

There are two zero cases, \(\ell=1,2\). For odd \(\ell\ge3\),
the first numerator \(-2+2/3^{\ell-1}\) loses at least four
powers of two, since \(3^{\ell-1}=1\pmod8\). Its odd image
lies between \(-1/8\) and zero, so the second odd image is
positive. For even \(\ell\ge4\), the first exponent is two.
The next numerator is one quarter of the first numerator from
\(x_{\ell-1}\), so the second exponent is its exponent minus two.
The two resulting states and shortcut clocks coincide, hence
\((u_\ell,d_\ell)=(u_{\ell-1},d_{\ell-1})\). In particular each
\(\ell\ge3\) has a positive integer endpoint.

**Theorem.** Assume this test has no match at bound \(Q\). Fix
\(0<\gamma<\log(\sqrt2)/\log(3/2)\) and choose \(r>Q\) with
\[
\bigl(\sqrt2(2/3)^\gamma\bigr)^r\ge8\cdot3^{Q+1}.
\]
If an actual positive odd source \(b\equiv1\pmod{3^m}\) follows
\(1121^r2^q\), where \(0\le q\le Q\) and \(1\le m\le\gamma r\),
every smaller positive odd source reaching its \(j\)-th displayed
state takes more than \(j+m\) odd steps. The bound includes time
zero and arrivals via the observed last parent. For example one
can take \(\gamma=5/6\), since \((\sqrt2(2/3)^{5/6})^6=256/243>1\).

**Finite test through 256 releases.** The exact executable test
evaluated all 255 rational references with \(1\le\ell<256\).
Of these, 127 reach a positive integer above one. Each of those
127 reaches one within 256 actual odd steps. None satisfies the
clock equality. This proves the finite predicate for \(Q=256\),
given the completeness of the reduction below. An independent
replay by individual shortcut steps on exact fractions confirmed
all counts, a longest first odd arrival of 52 and a least
gap \(d_\ell-(2q_u-A_u)=27\).
[Integer-numerator check](../../../work/post_v7_research_2026-11-22/exits/check_exit_arithmetic.py)
[Independent shortcut replay](../../../work/post_v7_research_2026-11-22/adversarial/replay_release_anchor_fraction.py)

The same integer-numerator check through \(Q=4096\) found zero
matches among 4,095 anchors. All 2,456 positive integer endpoints
above one reached one within the tested odd clock. A separate
fraction replay through \(Q=1024\) also found zero matches, with
675 such endpoints, all reaching one. These bounds are finite
predicates in the paper reduction.
[Integer-numerator result through 4096](../../../work/post_v7_research_2026-11-22/exits/release_anchors_4096.json)
[Fraction result through 1024](../../../work/post_v7_research_2026-11-22/exits/release_anchors_1024_fraction.json)

## How the finite predicate arises

As in the four-step proof, use the formal positive dyadic
reference obtained by evaluating the supplied observed word
at source one. After \(1121^r2^q\), its value is
\[
\alpha_{r,q}=1+(3/4)^q(\alpha_r-1),
\quad \alpha_r+1=(31/8)(3/2)^r,
\quad B_*=(16/27)(2/3)^r(4/3)^q.
\]
Here \(B_*\) is the inverse slope of the complete observed
word. For a rival with \(k\le r+3+q+m\) odd steps, its inverse
word can be evaluated at \(\alpha_{r,q}\) inside the dyadic
rational ring. The actual source is
\(s=\beta+B(y-\alpha_{r,q})\), where \(\beta\) is the
reference endpoint and \(B=2^{\sum e}/3^k\). It suffices
that \(\beta\ge1\) and \(B\ge B_*\).

The early critical and exponent-one targets are handled by the
previous proof, for every \(m\) and \(r\). Consider \(q\ge1\).
The onset condition gives \((3/2)^r\ge8\cdot3^{Q+1}\), hence
\(B_*<19/27\) uniformly for \(q\le Q\). It follows that the
observed gain is greater than one and
\(\alpha_{r,q}B_*\le62/27+B_*<3\). Any reference endpoint at
least three then gives \(B\ge3/\alpha_{r,q}>B_*\) by forward
affine positivity. If \(k<q\), the all-one lower comparison
already gives a reference at least three. Its value plus one
is at least \((31/8)2^{-q}(3/2)^r>4\) by the same onset.

For \(k\ge q\), evaluate the first \(q\) inverse letters
also at 1. They are legal there because
\(\alpha_{r,q}\equiv1\pmod{3^q}\) in the dyadic rational
ring. Let their inverse endpoint at 1 be \(u\), let their
total exponent be \(A\), and put \(\delta=2^{A-2q}\).
Their reference endpoint at \(\alpha_{r,q}\) is
\[
u+\delta(\alpha_r-1)=a+\Delta,\qquad
a=u-2\delta,\qquad \Delta=\delta(\alpha_r+1).
\]
Here \(u\) is a positive odd integer that reaches one
along an actual word of \(q\) odd steps. Also
\(u\le 2^A/3^q=\delta(4/3)^q\) by forward affine
positivity. The rest of the reference word compares to
\(a\) through the next \(r\) inverse steps, or through
the rest of the word if shorter. The difference \(\Delta\)
has \(r\) ternary digits of divisibility.

If \(u=1\), those first \(q\) inverse letters are all twos.
The previous one-run theorem then gives the required floor.
Assume \(u>1\). Only \(A<2q-1\) can give a noninteger
\(a\); in that case \(a=u-2^{1-d}>0\), where
\(d=2q-A\ge2\). Its reduced dyadic denominator is \(2^{d-1}\).
If a legal inverse path from \(a\) first clears its denominator
at \(-1\), the crossing step from a rational of reduced denominator
\(2^{D'}\) must use \(e=D'+1\). Indeed \(I_e(z)=-1\) gives
\(z=-2^{1-e}\). Thus the total exponent through the crossing
is \(d\). Write \(\ell\) for the number of these steps, so
\(\ell\le d-1\le q-1\). Reverse the word to obtain a formal
path from \(-1\) to \(u-2^{1-d}\). The same affine word
takes \(x_\ell=-1+2/3^\ell\) to \(u\).

On a rational with odd denominator, an integral endpoint of a
formal shortcut word gives the exact departure parities. To see
this, multiply by the odd denominator and reduce modulo two
to determine the first parity, then repeat for the suffix.
The final endpoint \(u\) is odd, so the word gives the exact
accelerated exponents as well. Consequently \(x_\ell\) reaches
\(u\) at shortcut time \(d\) after exactly \(\ell\) odd steps.
It is the first odd integer reached because each odd branch
has lowered the original denominator exponent by one. Finally
\(d=2q-A=2q_u-A_u\), since the steps after the first arrival at
one are all exponent-two loops. This is precisely a match
in the stated test. When the test has no match, a noninteger
\(a\) cannot clear its denominator at \(-1\).

## Lower bounds when the predicate has no match

The integer anchor \(a=-1\) requires a separate short argument.
Then \(u=2\delta-1>1\), so \(\delta=2^D\) for an integer \(D\ge1\).
The reference entering this comparison is
\(-1+\delta(31/8)(3/2)^r\). By inverse depth
\(L=\max(0,r+3-D)\), the dyadic denominator has cleared.
If \(L>0\), through depth \(L\) the all-one comparison gives
a value plus one at least \((31/27)3^D\ge31/9\), and the
inverse slope of this remainder is at least \((2/3)^L\).
Its ratio to the remaining benchmark
\((16/(27\delta))(2/3)^r\) is at least \(3^D/2\).
If \(L=0\), the starting value is already an integer above
two and the empty word pays that benchmark. After clearance
any later terminal odd integer is at least three: the odd
tail cannot end at one from a starting integer above two.
The reference times the remaining benchmark is less than
\(62/27<3\), so affine positivity again gives the required
slope bound. Multiplying by the inverse slope of the first
\(q\) letters recovers \(B\ge B_*\).

For the other cases let \(c=3/2\) and \(C_Q=3^{Q+1}\). One has
\(\delta\ge2^{-Q}\) and
\(|a|\le[(4/3)^Q+2]\delta\). When \(a\) starts nonintegral,
its denominator clears within \(Q\) inverse steps if the
word lasts that long. During those steps the inverse affine
formula has the form \(a_j=B_j(a-\gamma_j)\) with
\(0\le\gamma_j\le c^Q-1\). Since \(1\le2^Q\delta\),
\[
\frac{|a_j|}{B_j\delta}\le(4/3)^Q+2+2^Q(c^Q-1)\le C_Q.
\]
The same bound applies at integer starting anchors with \(B_j=1\).

Before clearance the actual dyadic reference is
\(a_j+B_j\Delta\). Since \(B_j\delta\ge3^{-Q}\) and
\((31/8)c^r\ge2C_Q\) by the onset condition, this is at
least \((31/16)3^{-Q}c^r\).
If the cleared anchor is zero, no further inverse is
legal during the \(r\)-step comparison. Since \(r>Q\),
the word stops at the already large dyadic reference.

A positive cleared integer anchor \(a_j\) compares to
positive integers thereafter. Its inverse slope \(B'\)
through any subsequent number of these steps satisfies
\(B'\ge1/a_j\), by forward affine positivity. The actual
reference is at least \(B'B_j\Delta\ge(31/8)c^r/C_Q\).

If the cleared integer anchor \(a_j\le-2\), all subsequent
negative magnitudes \(u_i\) are odd and at least three.
For each reverse step these magnitudes obey
\(u_i=(2^{e_i}u_{i-1}+1)/3\). After \(s'\) steps the magnitude
is \(|a_j|B'D'\), where the correction factors in \(D'\) are
\(1+1/(3u_i-1)\). The reflected odd forward map takes
\(3\) to \(1\) and interchanges \(5,7\). Thus \(3\) can occur
at most once, and it cannot coexist with \(5\) among the odd
magnitudes. Each occurrence \(u_i=5\) with \(i>1\) has
\(u_{i-1}=7\). Pair these disjoint occurrences, of correction
product \((15/14)(21/20)=9/8\). All unpaired magnitudes at
least seven have individual factor at most \(21/20<\sqrt{9/8}\).
There is at most one exceptional factor, from a first magnitude
five or a single magnitude three, and it is at most \(9/8\).
It follows that \(D'\le (9/8)(c/\sqrt2)^{s'}\). In particular
\(B'\ge1/(|a_j|D')\) because the terminal magnitude is at least one.

The actual reference after these steps is
\(B'[B_j\Delta-|a_j|D']\). The onset condition gives
\((31/8)(\sqrt2)^r\ge(9/4)C_Q\), so
\(B_j\Delta\ge2|a_j|D'\) for \(s'\le r\). The reference
is therefore at least
\[
\frac{B'B_j\Delta}{2}
\ge\frac{31}{18C_Q}(\sqrt2)^r.
\]
The only negative integer anchor omitted here was \(-1\),
which was handled above or
excluded by the finite predicate at denominator clearance.

The earlier bounds before clearance or after a positive integer
anchor are at least the same lower bound. If the word lasts past
the first \(q+r\) inverse steps, it has at most \(m+3\) more.
These multiply shifted height by at least \((2/3)^{m+3}\).
The terminal shifted height therefore exceeds four because
\[
\frac{31}{18C_Q}(\sqrt2)^r(2/3)^{m+3}
\ge \frac{31}{18}(2/3)^3\cdot8 >4.
\]
This proves \(B\ge B_*\) and the source floor, uniformly for
\(q\le Q\).

## What a match would construct

Suppose some \(\ell,u_\ell,d_\ell\) do satisfy the test for
a given \(q\ge q_u\). Put \(d=d_\ell\), \(u=u_\ell\) and
\(\delta=2^{-d}\). Take the actual positive word from
\(u\) to 1 padded with exponent-two loops to length \(q\).
It has total exponent \(2q-d\). Reverse it at the reference
\(\alpha_{r,q}\), leaving \(a+\Delta\) as above with
\(a=u-2^{1-d}\). The rational word from \(x_\ell\)
to \(u\) gives a formal word from \(-1\) to \(a\).
Reverse it in \(\ell\) steps of total \(d\), then
continue with \(r-\ell\) inverse ones. All these
comparisons are legal at the reference, using the
\(r\) ternary digits of \(\Delta\). The final reference
is \(-1+(31/8)2^{-\ell}\).

Lift this inverse word to any actual odd target supplied by
\(1121^r2^q\) with \(r>\ell\). The initial difference between
the two targets is divisible by \(3^{r+q+3}\), so positivity
and integer legality of the actual inverse word hold through
its full length \(r+q\). Its total exponent is \(r+2q-\ell\).
Its actual source is
\[
s=\frac{27b+35}{2^{\ell+4}}-1 .
\]
This is smaller than \(b\). If \(\ell\) is even, \(s\) is
a unit. If \(\ell\) is odd, delete its first actual
exponent-one step to obtain a positive odd unit still
below \(b\). In that case \(\ell\ge3\), since \(x_1=-1/3\)
has zero numerator. Thus a match would give a concrete
smaller-source certificate without a ternary congruence
on \(b\). The finite test found no match in the stated
range, and the test for unbounded \(q\) remains open.

## Realizations with many actual twos

For any fixed \(Q\) for which the predicate has no match, take
the older f4 family \(b=(2^{t+5}-35)/27\) with
\(2^{t+5}\equiv62\pmod{3^{m+3}}\) and \(t=0\pmod{2^{2Q}}\).
The two congruences are compatible since the first one specifies
an even \(t\) modulo \(2\cdot3^{m+2}\). The actual word
\(1121^t\) reaches \(y=2\cdot3^t-1\). Here
\(v_2(y-1)=3+v_2(t)\ge2Q+3\), so at least \(Q\) exponent-two
steps follow, each removing two dyadic digits from the difference
from one. The least positive CRT representatives satisfy
\(t\le 2^{2Q}3^{m+2}\) and tend to infinity as \(m\) grows.
Since \(3^m\le b-1<2^{t+1}\), eventually \(m\le 5t/6\) and
the onset condition for \(\gamma=5/6\) holds. Thus the theorem
supplies actual long source floors through all \(Q\) release
steps, with \(m\ge\log_3 t-O_Q(1)\).
[Prior family and four-release CRT construction](CRITICAL_F4_SOURCE_FLOOR_EN.md)

## Attribution and verification boundary

The arithmetic uses the classical affine and parity-vector formulas.
The floor halves meet the close positive-anchor comparisons in the
[four-step note](CRITICAL_F4_SOURCE_FLOOR_EN.md). The particular
separation into positive, negative and dyadic rational release
anchors and the finite match criterion are paper deductions. The
finite execution verifies the matching predicate through \(Q=4096\),
with a separate fraction replay through \(Q=1024\). Arbitrary \(Q\),
a uniform onset independent of \(Q\), and a merger on these prefixes
without a match remain open.
