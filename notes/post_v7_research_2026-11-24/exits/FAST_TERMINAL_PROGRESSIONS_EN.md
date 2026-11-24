# Fast terminal arrivals in a prescribed odd-modulus class

24 November 2026. Paper proof. Equal-count pair synchronization
transfers positive-density logarithmic-time convergence to every
class of a growing odd modulus, at a source scale polynomial in
that modulus. A fixed supplied dyadic word can then be completed
in a prescribed ternary class with source bit length linear in
the word length. This replaces an exponent congruence whose
least representative can have exponentially large value.

## Uniform selection in the odd modulus

Fix a positive target \(z\). Suppose there are constants
\(0<\delta\le1\), \(c\ge1\), and \(X_0\) such that, for
every \(Y\ge X_0\), at least \(\delta Y\) positive integers
at most \(Y\) first reach \(z\) in at most \(c\log_2 u\)
ordinary steps from their source \(u\). The target-one
case is supplied by Mazur's explicit positive lower density
for the ordinary bound \(10.46\ln u<8\log_2 u\).
Choose \(\delta\) no greater than half a verified lower
density to account for floors and endpoint conventions.
The present argument uses the external statement and
does not require a new build of its Lean package.
[Mazur, *Explicit positive-density Collatz convergence in logarithmic time*, v2.1](https://www.proofatlas.ai/formalizations/positive-density-log-time-collatz/),
[Lau, version 2 and literal formal theorem](https://hexagonmath.org/2610.00249v2),
[external Lean statement](https://github.com/AxiomMath/CollatzPositiveDensity/blob/main/Challenge/Basic.lean#L28-L39)

For every odd \(Q\ge1\) and every residue \(a\bmod Q\), set
\[
 R=\lceil 4/\delta\rceil,\qquad
 h=\left\lceil(16C_*/\delta)^2(1+\ln Q)\right\rceil,
 \qquad C_*=12{,}000{,}000.
\]
Take an integer
\[
 X\ge\max\left(X_0,\ (z+1)2^h,\ \lceil 32Q\,2^h/\delta\rceil\right).
\]
At least a fixed positive fraction, depending only on
\(\delta\), of the class members \(q\in[X,RX)\) then first
reach \(z\) in at most \(c\log_2(RX)\) ordinary steps. Each
selected \(q\) has physical ordinary peak through its hit
at most
\[
 \max\{2^{h+1}RX,\ (RX)^{1+2c}\}.
\]
In particular one may take \(X=Q^{O_{\delta,c,z}(1)}\) for
large \(Q\), uniformly in the residue. For fixed \(Q\) the
same statement holds at every sufficiently large \(X\).

**Proof.** Take consecutive complete blocks
\([q,q+Q)\subset[X,RX)\) with \(q\equiv a\bmod Q\), and let
\(J\) be their number. Their union omits fewer than \(2Q\)
integers from the full band. The good comparator set in the
union has cardinality at least \(\delta RX-X-2Q-O(1)\),
by subtracting the possible good integers at the lower
end and in these incomplete blocks. In particular for the
threshold above it has fraction at least \(\delta/2\).
Choose a uniform full-block left endpoint \(q\), and an
independent uniform \(0\le d<Q\). Then the comparator
\(u=q+d\) is uniform on that exact block union.

For fixed \(d\), failure of counted absorption of \(q,q+d\)
by shortcut time \(h\) depends on \(q\bmod2^h\). Since \(Q\)
is odd, the progression of the \(J\) possible \(q\)'s runs
through complete periods of length \(2^h\) and a possible
remainder. Its conditional failure fraction is at most
\[
 C_*\sqrt{(1+\ln(1+d))/h}+2^h/J .
\]
The constants above make the first term at most \(\delta/16\)
and the second at most \(\delta/16\). For the latter, the
union has at least \((R-1)X-2Q\) integers, so in particular
\(J\ge X/(2Q)\). No independence between comparator success
and absorption is asserted. The union bound leaves a joint
fraction at least \(3\delta/8\), and projection to \(q\)
retains that fraction of left endpoints.
[Leen, exact residues and square-root pair bound](https://doi.org/10.5281/zenodo.23268755),
[explicit constant replay](../../post_v7_research_2026-11-22_continuation/literature/EFFECTIVE_PAIR_CONSTANT_EN.md)

Through shortcut time \(h\) both paths stay above \(z\):
each step reduces a positive value by at most a factor of two,
and \(q,u\ge X\ge(z+1)2^h\). Ordinary states inserted after
odd departures are twice the next shortcut state, hence
also above \(z\). At time \(h\) the counted absorption gives
a common state at the same ordinary time. Both first
arrivals at \(z\) then use the comparator's remaining path
and have identical ordinary clocks. The q-prefix shortcut
peak is at most \(2^h q\), so its ordinary peak is at most
\(2^{h+1}q\). The comparator's entire ordinary peak is at
most \(4^{c\log_2 u}u\), because a positive ordinary step
increases the value by at most a factor four. These are the
claimed peak bounds. The projection remains a positive
fraction after restoring the at most two incomplete blocks.

If a positive lower density of **odd** fast comparator
sources is supplied, the same conclusion can require
\(q\) odd. Use \(q\equiv a\bmod Q\) odd, progression step
\(2Q\), and even offsets \(0,2,\ldots,2(Q-1)\); the
comparators then cover complete blocks of consecutive odd
integers. The pair failure bound conditional on odd
starting values costs at most a factor two, and the exact
odd-period remainder still costs at most \(2^h/J\).
Only fixed constants change. The terminal construction
below permits either parity of \(q\).

## Completing a fixed word at single-exponential source scale

Suppose a finite pool of original odd sources at distance
at most \(D\) from \(b\) has already been synchronized in
state and odd count at shortcut time \(L\) throughout one
selected dyadic refinement. Assume the observed source \(b\)
is in that pool and its first \(L\) parity bits are fixed.
Preserve a given \(b\bmod3^m\) class \(\beta\), with \(m\)
fixed. Choose the common state at time \(L\) to be odd by
one further dyadic digit. Let its affine numerator be
\(3^k b+C_U\), \(0\le C_U\le 3^L\), where \(k\le L\).
A raw shortcut block consisting of one odd step and
\(E-1\) even steps has terminal numerator constant
\(C'=3C_U+2^L\). Put \(A=L+E\), \(N=k+1\), \(Q=3^{N+m}\) and require
\[
 q\equiv 2^{-A}(C'+\beta3^N)\pmod Q,\qquad
 b=\frac{2^A q-C'}{3^N}.
\]
The class is well-defined because \(Q\) is odd. These
equations give integral \(b\) in the desired ternary class.
They also give the actual specified binary word through
time \(A\). For a fixed binary word the exact input
cylinder is the unique solution of \(3^N b+C'\equiv0
\bmod2^A\). This follows from lifting one departure bit
at a time, since its endpoint coefficient is odd. An even
terminal \(q\) extends the even run beyond time \(A\);
the internal states of the prescribed block are still even.
All members share the block and its actual tail.

Apply the first section with \(z=1,c=8\). Choose \(X\)
at the displayed threshold and \(v=\lceil\log_2(RX)\rceil\).
Both \(h,v=O_m(L+1)\). The selected \(q\)'s reach one in
at most \(8v\) ordinary steps with peak at most \(2^{17v}\),
using \(h\le v\). For \(0<\varepsilon\le1\) and
\(\ell=\lceil\log_2(D+4)\rceil\), it suffices to choose
\[
 E=4L+\ell+8+20v+
     \left\lceil\frac{5(L+2)+9v}{\varepsilon}\right\rceil .
\]
Indeed \(C'\le4\cdot3^L\) gives
\(b\ge 2^{A-1}X/3^N\). This exceeds
\((D+4)3^L\) and \(2^{17v}+2\).
If marked odd endpoints of the supplied observed word have
height at least \(b-2\), they lie strictly above the entire
tail from \(q\); even intermediate states of the division
block cannot be marks either. The \((D+4)3^L\) threshold is
the affine-exception bound for marks of shift zero and
minus two, when all matching identities have already
been excluded.

For each original start \(a=b-d\), including \(d=0\),
we have \(a>b/2\) and
\(\log_2 a\ge A+\log_2 X-N\log_2 3-2\).
Its first ordinary clock to one is at most \(A+N+8v\).
The chosen \(E\) makes this at most
\((1+\varepsilon)\log_2 a\). Moreover
\[
 \log_2 b\le A+v=O_{m,\varepsilon}(L+\ell+1).
\]
When \(L\ge\ell\), the original source thus has bit length
\(O_{m,\varepsilon}(L+1)\). In particular a quadratic
conditional synchronization horizon in the prescribed
nearby radius gives a radius of order \(\sqrt{\ln b}\)
along the selected all-clock obstruction family.
[Critical family and physical guards](PARALLEL_NEIGHBOR_EXCLUSION_EN.md)

## Every class of an arbitrary modulus

For every \(\varepsilon>0\) there is \(C_\varepsilon>0\)
such that every integer class \(a\bmod M\), \(M\ge2\),
contains a positive \(b\) with
\[
 M\le b\le C_\varepsilon M^{C_\varepsilon},\qquad
 \tau_1^{\rm ordinary}(b)\le(1+\varepsilon)\log_2 b .
\]
To see this, write \(M=2^p Q_0\) with \(Q_0\) odd.
The dyadic part specifies the first \(p\) departure bits.
By a further choice of lift the state at time \(p\)
is odd. Use its affine numerator \(3^k b+C\),
where \(k\le p\), and append one odd departure followed
by \(E-1\) even departures. Write \(C'=3C+2^p\).
The odd terminal modulus now is \(Q=Q_0 3^{k+1}\)
and the required class of the terminal \(q\) is
\[
 2^{p+E}q\equiv C'+a3^{k+1}\pmod Q.
\]
The formula \(b=(2^{p+E}q-C')/3^{k+1}\) gives both
the specified odd-modulus residue and the specified
dyadic departure bits. The selection in the first
section gives \(v=\lceil\log_2(RX)\rceil=O(\log M)\)
and an actual terminal \(q\) with positive ordinary
clock at most \(8v\). Use the preceding choice of
\(E\) with \(L=p\) and \(\ell=\lceil\log_2 M\rceil\);
the same height and clock comparisons yield the claim.
The proof also permits prescribing the parity of \(b\)
when \(M\) is odd, by including it as one more fixed
input bit. For a fixed modulus class, using arbitrarily
large \(X\) instead gives arbitrarily large witnesses
with the same ordinary clock bound.
[Monks, arithmetic-progression sufficiency](https://doi.org/10.1090/S0002-9939-06-08567-4)

There is also a classwise abundance statement at a
larger clock coefficient. Given \(\eta>0\), choose a
sufficiently small \(\delta_0>0\). For every large \(X\)
and every class of any modulus \(M\le X^{\delta_0}\),
a fixed positive fraction of its members in a fixed
comparable band reach one within
\((8+\eta)\log_2 b\) ordinary steps. Use the exact
first \(p\) shortcut bits from \(M=2^pQ_0\).
If there are \(k\) odds, the image runs through one
odd-modulus class of step \(3^kQ_0\) at scale
\(Y=(3^k/2^p)X\). The affine offset shifts these
band endpoints by \(O((3/2)^p)=o(Y)\).
For small \(\delta_0\), the first section's
comparator threshold is below \(Y\) uniformly in
the word and odd class. The image fraction has
ordinary clock at most \(8\log_2(RY)\). Returning
to \(b\) adds \(p+k\), so the total is at most
\(8\log_2 X+(8\log_2(3/2)+2)p+O_R(1)\).
Reduce \(\delta_0\) to fit the stated coefficient.
The band ratio can be enlarged by a fixed factor to
absorb the affine endpoint shift.

## Sharp additive clock after a fixed prefix

Suppose the supplied binary shortcut word of length \(L\)
contains \(k\ge1\) odd departures. Its affine numerator
is \(3^k b+C\) with \(C\) prime to three, since the last
odd departure contributes a power of two modulo three.
Assume the dyadic class specifies departures only through
clock \(L-1\). Then the next parity is still free. For
any fixed ternary class \(b\equiv\beta\bmod3^m\), choose
arbitrarily large \(E\) with
\[
 2^{L+E}\equiv C+\beta3^k\pmod{3^{k+m}},
 \qquad b=\frac{2^{L+E}-C}{3^k}.
\]
Two generates the units modulo the displayed modulus.
The actual departure word is the supplied prefix followed
by \(E\) even steps, ending at one. It uses no further
odd departures. For large \(E\), the entire fixed prefix
stays above one, by \(T^t(b)\ge b/2^t\). The first
ordinary clock therefore satisfies
\[
 \tau_1^{\rm ordinary}(b)-\log_2 b
  = (1+\log_2 3)k-\log_2(1-C/2^{L+E})
  \longrightarrow (1+\log_2 3)k.
\]
This is the infimum of the additive gap for arbitrarily
large convergent members of that fixed cylinder.
Indeed, a convergent lift of size greater than \(2^L\)
uses at least \(k\) odd departures before its first one.
If its full word has \(N\) odds and shortcut clock \(A\),
then \(b\le 2^A/3^N\) by the nonnegative correction and
its ordinary clock is \(A+N\). Hence its additive gap
is at least \((1+\log_2 3)k\).

The sharp limit holds simultaneously for every fixed
translate in a counted synchronized pool, since their
common time is the same and \(\log_2(b-d)-\log_2 b\)
tends to zero. One can also use a pure-halving suffix
to the selected \(q\) in the polynomial-scale construction,
with \(C'=C\) and \(N=k\). If \(k=0\) and a nonunit ternary
class is required, the earlier construction with one
odd departure still applies.

## Precedents and scope

The comparator coupling is the same shift-averaging
mechanism as Leen's arithmetic-progression transfer and
the growing-step comparator used for fixed-target visits
in Paper 215. The additional use here is the uniform fast
selection in a prescribed residue when that modulus grows,
followed by an actual finite-path completion and the
all-clock mark guard. The source-height bound does not
use an effective natural-density convergence rate.
[Leen, joint laws and growing steps](https://doi.org/10.5281/zenodo.23268759),
[*Capped sink trees, high excursions and eventual attachments*, §6.3 and Theorem 8](https://rstation.ai/problems/collatz/papers/215/v1),
[Gregory, uniform translated intervals and growing strides](https://doi.org/10.5281/zenodo.24460488)

The term \(O(\ln Q)\) in the return clock is of the best
possible order for an assertion uniform over all residue
classes: one can choose a class whose least positive
representative is at least \(Q/2\), and every route from
that source to fixed \(z\) takes at least
\(\log_2(Q/(2z))\) ordinary steps. The result does not
prescribe the number of odd departures or put a bounded
cap on each individual valuation. Weaver's inverse
construction gives an almost-linear valuation total
in the ternary precision with a common depth and a
logarithmic bound on each individual exponent, uniformly
in a supplied positive odd unit endpoint. The present
linear-order statement is for fixed positive-density
targets and places no constraint on separate exponents.
[Weaver, Theorem D in Paper 37 v4](https://rstation.ai/problems/collatz/papers/37/v4)

The independent finite checker tested 61,152 actual
comparator pairs across 15 specified residue classes
modulo 3, 9, 27 and 81. Among those it directly checked
7,101 fast counted absorptions, including identical
ordinary clocks and the physical peak bound. Four
complete critical examples used an even raw terminal
and replayed the entire tail to one. These are finite
checks of the arithmetic interfaces.
[Exact executable replay](../../../work/post_v7_research_2026-11-24/exits/check_terminal_and_late_returns.py)
