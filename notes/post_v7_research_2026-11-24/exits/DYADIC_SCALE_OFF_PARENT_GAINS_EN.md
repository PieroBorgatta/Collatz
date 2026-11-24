# Prescribed power gains at successive actual marks

24 November 2026. The original smaller sources can
attach at distinct actual marks with independently
chosen dyadic scale exponents. The observed and
alternate odd counts agree at their attachment,
while their shortcut and ordinary clocks differ
by the exact chosen dyadic scale. There is a
bound on the number of odd departures that is
independent of all intervening division lengths.
[Sequential first attachments](SEQUENTIAL_OFF_PARENT_GAINS_EN.md) ·
[Exact affine companion normalization](../../post_v7_research_2026-11-22_continuation/exits/AFFINE_COMPANION_REFINEMENTS_EN.md)

## The fixed finite list

Fix any exact finite observed odd source cylinder
and any fixed compatible ternary unit class.
For a fixed list \(0<\theta_1<\cdots<\theta_J<1\),
every sufficiently large size parameter \(B\)
admits a positive original \(b\asymp B\) on
the prescribed cylinder and \(J\) distinct
smaller positive odd unit sources \(a_i\).
Their first common odd states with the observed
orbit are distinct marked targets \(y_i\), in
that order. The last odd parents differ at each
attachment. The source set is an actual inverse
antichain through the last marked target.

For each \(i\) one has
\[
 a_i\asymp B^{1-\theta_i},\qquad
 y_i\asymp B^{1-\theta_i},\qquad
 \frac{\Omega_{y_i}(a_i)}{\Omega_{y_i}(b)}
       =2^{\lfloor\theta_i\log_2 B\rfloor}.
\]
All paths continue to one. Their ordinary
clocks satisfy \(\tau_1(v)=\log_2 v+O(1)\),
where the constant depends on the fixed list
and supplied cylinder but not on \(B\).
This includes the original \(b\) and all
the smaller originals.

## Adding one source after a chosen division block

Count shortcut departures by a reference
clock for the observed path. Begin after
the supplied bits, adding enough prescribed
odd bits to have an accumulated odd count
at least two. After any already programmed
attachments, refine successive free bits
to pad the observed path with even
departures until reference clock \(t\).
Previously merged paths follow the same
states at their own shifted clocks.

Write \(k\ge2\) for the accumulated observed
odd count. Once its first \(t\) bits are
fixed, let \(R_t\in[0,2^t)\) be the source
residue, and write the state as
\[
 x_b=\frac{3^kb+C}{2^t}.
\]
The real correction satisfies
\[
 0\le C/2^t\le \frac12\sum_{j=0}^{k-1}3^j
                 <3^k/4 .
\]
Indeed the contribution from every odd
departure at clock \(e<t\) has a factor
\(2^{e-t}\le1/2\). Thus the bound depends
on the count alone, even after arbitrarily
many even padding steps.

Put \(s=t-1\) and choose the new original
\[
 a=\frac{b-R_t}{2^s}-q,\qquad q\in\{1,3,5\}.
\]
The quotient is even. One of the choices
of \(q\) makes \(a\) a unit on the fixed
ternary source class, and all of them make
it odd and positive for sufficiently
large \(b/2^t\). Use the companion's
own shortcut clock equal to the reference
clock minus \(s\). At reference clock \(t\)
it is therefore at its first shortcut
iterate, with odd count one, and
\[
 x_a=\frac{3b}{2^t}
                +\frac{1-3q}{2}-\frac{3R_t}{2^t}.
\]
Comparing these states gives the live
canonical pair \(x_a,3^{k-1}x_a+D\).
The integer \(D\) has absolute size
at most \(C_1 3^k\), uniformly in \(t\).
Every new dyadic source digit controls
one next canonical base parity. Indeed
at reference clock \(\ell\ge t\), a lift
of \(b\) by \(2^\ell3^m\) changes the
original \(a\) by \(2^{\ell-s}3^m\).
Both previously specified trajectories
retain their past bits. Their current
states change by odd integers.

Choose the ordered odd gap two using
the linear counted steering with a
diverted last label. Its cost is
\(O(k+1)\) shortcut steps because
\(\log(2+|D|)=O(k+1)\). Then use the
same finishing merger as before, with
observed word \((1,1,1,8,1)\) and
alternate word \((3,4,1,1,3)\).
They have equal additional odd counts
and shortcut lengths. At the merger
the accumulated odd counts agree,
with the observed shortcut and
ordinary time both ahead by \(s\).
The last odd parents differ. At the
current observed clock, consume the
odd endpoint bit before choosing the
next even padding block.
[Ordered gap-two word](../../post_v7_research_2026-11-22_continuation/exits/ORDERED_RETURN_REFINEMENT_EN.md) ·
[Finishing merger and actual guards](LATE_ORDERED_RETURN_AFTER_EXCLUSION_EN.md)

After \(J\) attachments the total number
of odd departures so far is at most
\(C_2^J(p+1)\), where \(p\) is the
initial dyadic precision and \(C_2\)
is fixed. None of these estimates
charge the lengths of the even padding
blocks. At the \(i\)-th stage set
\(t_i=1+\lfloor\theta_i\log_2 B\rfloor\).
The gaps between the reference clocks
eventually exceed all the chosen short
steering and gate lengths, so each
padding block is possible. Once the
paths converge to one and all marks
exceed one, the fixed reference offset
proves the first-attachment property:
an earlier common odd state would
force subsequent agreement at the
same reference times and identical
last parents. An intersection with
an observed state after the marked
target would force that target to be
repeated. The first shortcut
intersection is also the marked odd
state because the observed last
exponent is one. The ordinary paths
already meet at the inserted even
state \(2y_i\). Distinct first
attachments give the incomparability
of all original companions, as in the
preceding construction.

## Exact pure-halving completion

After the last attachment choose the common
state odd at the selected reference clock
\(L=t_J+O_{p,J}(1)\). Use one odd departure
followed by enough even departures to
land exactly at one. If the full odd
count is \(N\), the reconstructed original
is
\[
 b=\frac{2^{L+E}-C'}{3^N}.
\]
Both the exact prefix and the recorded
common clocks are retained by this
formula. The constant satisfies
\(C'/2^L=O(3^N)\) and \(3\nmid C'\).
For the prescribed \(b\equiv\beta\pmod{3^m}\)
it suffices to take
\(2^{L+E}\equiv C'+\beta3^N\pmod{3^{N+m}}\).
The generator property of two gives
one residue class for \(L+E\) of period
\(2\cdot3^{N+m-1}\). At fixed \(J,p\)
this period is bounded. Hence an integer
exponent in this class within a bounded
amount of \(\log_2(3^N B)\) gives
\(b\asymp B\). The division length is
positive for large \(B\) since
\(\theta_J<1\).

Every original receives the same final
odd count \(N\). Its ordinary clock
is \(L+E+N\) from \(b\) and
\(L+E+N-s_i\) from \(a_i\).
Therefore the additive ordinary
clock surplus is bounded by
\((1+\log_2 3)N+O(1)\) for all of
them. The scale formulas follow
from the explicit original sources
and the bounded number of raw steps
of each alternate before attachment.
The gain ratio is exactly \(2^{s_i}\)
since the odd counts agree. Each
marked target goes to infinity with
\(B\). The construction generally
descends below the original \(b\).
It does not provide a pre-descent
companion.
[Monks, exact continuation through a free doubling block](https://doi.org/10.1090/S0002-9939-06-08567-4)

## A growing list in every fixed comparable band

Fix \(0<\theta_-<\theta_+<1\) and
\(0<\gamma<1\). For each sufficiently
large \(B\) one can use \(J=\lfloor
c\ln\ln B\rfloor\) for a sufficiently
small fixed \(c>0\), and space the
\(\theta_i\) evenly between the two
fixed endpoints. The prescribed
clocks have gaps \(\gg\ln B/J\),
while \(C_2^J(p+1)=O((\ln B)^\gamma)\)
with this choice. All stages therefore
fit with positive padding. The narrow
exact-to-one exponent progression no
longer gives a fixed physical band
ratio. Instead use the fast terminal
progression with width \([X,RX)\)
and \(\ln X=O((\ln B)^\gamma)\).
The propagated terminal modulus is
\(Q=3^{N+m}\). It uses only
\(O((\ln B)^\gamma)\) ternary digits
because \(N\) counts odd departures
independently of the padded clock
\(L=\Theta(\ln B)\). The fast
comparator's horizon is \(O(1+\ln Q)\),
so the terminal scale can have
\(\ln X=O(1+\ln Q)\). Use the residue
\[
 q\equiv 2^{-(L+E)}(C'+\beta3^N)\pmod Q.
\]
The constant \(C'\equiv2^L\pmod3\)
is a unit. The same affine formula
now has \(2^{L+E}q-C'\) in the
numerator for the chosen fast
terminal \(q\). Select \(L+E\) with
\(2B/X\le2^{L+E}/3^N<4B/X\).
Then \(b\in[B,4RB)\) and the final
division block is still positive.

All original paths reach one with
additive ordinary surplus
\(O((\ln B)^\gamma)\). They are
above \(B^{1-\theta_+-o(1)}\)
through their respective marked
arrivals. The relative gain of
the last attachment is at least
\(B^{\theta_+}/2\), and all \(J\)
attaching sources remain in the
actual inverse antichain. The
physical widths and additive
clocks use the external fast
terminal input only in this
growing-list regime.
[Fast terminal progression](FAST_TERMINAL_PROGRESSIONS_EN.md)

## Equal gains from one narrow source pool

One can instead give all \(J\) attaching sources
the same dyadic gain while placing them in a
single narrow relative band. Fix \(0<\theta<1\)
and use \(s=\lfloor\theta\log_2 B\rfloor\) at
the first attachment. Keep its original
companion \(a_1\) as a reference. Before
each later attachment, let \(\ell\) be
the actual shortcut clock of \(a_1\) at
the current reference state. Choose
\[
 a_i=a_1-d_i,\qquad
 d_i\in\{2^{\ell+1},2^{\ell+2}\},
\]
using the choice that preserves unit status.
The first \(\ell\) bits of \(a_i\) are the
same as those of \(a_1\), so it has the
same odd count \(k\) at that reference
clock. Its current height is smaller
by \(3^k d_i/2^\ell\), a positive gap
of size at most \(4\cdot3^k\).
The same steering and merger therefore
cost \(O(k+1)\) and keep the common
reference offset \(s\). Each stage
continues strictly beyond the last
mark. The \(d_i\) are distinct.

With \(J=\lfloor c\ln\ln B\rfloor\)
as above, both \(k\) and \(\ell\)
remain \(O((\ln B)^\gamma)\).
The common terminal construction
still applies, and \(a_1\asymp
B^{1-\theta}\). All sources are
positive original units in the
interval
\[
 [a_1-\exp(O((\ln B)^\gamma)),a_1] .
\]
Thus for every fixed relative band
width they eventually lie together
inside that width. Their actual
relative gain is \(2^s\) each,
so the total is exactly \(J2^s\).
Their first intersections with
the observed odd orbit remain
distinct and their original sources
are incomparable. At fixed \(J\)
the same argument bounds the
diameter of the smaller source
pool by a constant, and the pure
terminal gives bounded additive
ordinary clock surplus.

For the growing list one may also take
\(s=\lfloor\log_2 B-(\ln B)^{\gamma'}\rfloor\)
with \(\gamma<\gamma'<1\). The smaller
source logarithms are of order
\((\ln B)^{\gamma'}\), which still
dominates the terminal comparison and
steering costs. The common terminal
block can be positive with this
choice, since its scale allowance
is of that larger logarithmic order.
The total relative gain is now
\(B^{1-o(1)}\), with all those
originals and their own marked targets
tending to infinity. Their relative
ordinary clock surplus tends to zero.

## Scope and exact replay

There is an independent ordinary-clock obstruction
to placing these large gains before the original
observed descent. If a positive odd \(a<b\) reaches
an observed odd \(y\ge b\) before first one, each
of the odd departures from \(a\) to \(y\) costs at
least two ordinary steps. The shifted height
\(x+1\) grows by at most \(3/2\) at each such
departure when the divisions are included.
The remaining path from \(y\) to one takes
at least \(\log_2 y\) steps. Thus
\[
 \tau_1(a)\ge \log_2 b+
       2\log_{3/2}\frac{b+1}{a+1}.
\]
If \(\tau_1(a)\le(1+\varepsilon)\log_2 a\), this entails
\[
 \frac{\ln(b/a)}{\ln b}
 \le
 \frac{\varepsilon}{1+\varepsilon+2/\log_2(3/2)}
       +O(1/\ln b).
\]
The first-arrival correction bound gives relative
gain at most \(e^{27} b/a\). Consequently a fixed
positive-power gain at a pre-descent mark is
incompatible with ordinary clock factor \(1+o(1)\).
This restriction does not require matching clocks
and applies beyond the chosen dyadic construction.
[Published first-arrival correction](https://doi.org/10.5281/zenodo.24284425)

Weaver's earlier pre-descent constructions
program a spaced list of allowed ordinary
clock savings, with a one-step smaller
visitor and bounded relative gain. The
prescribed dyadic scales here produce
power gains at both moving targets and
moving original competitors, after the
observed orbit has been allowed to descend.
[Weaver, discussion 98, 21 November, last paragraph](https://rstation.ai/api/v1/comments/6chSjEM4HVI7ij8N/history?revision=1)

Power-size individual companions are already
known before first descent. Weaver's Paper 81,
Theorems 2 and 3, gives equal actual odd counts
on the protected denominator-139 shadow and
proves a count in every large octave. Paper 21,
Theorem 3, extends any expanding supplied prefix
with at least two odd steps, with a smaller
visitor having a prescribed nonzero
odd-count difference. Paper 178, Theorem 6,
counts the first encounter with any smaller
source, with a one-step visitor. Here the
first-contact statement is pairwise and the
same observed source has successive prescribed
scale gains from incomparable attaching
sources, all with a common terminal to one.
[Weaver, Paper 81 v2, Theorems 2–3](https://rstation.ai/problems/collatz/papers/81/v2) ·
[Weaver, Paper 21 v3, Theorem 3](https://rstation.ai/problems/collatz/papers/21/v3) ·
[Weaver, Paper 178 v1, Theorem 6](https://rstation.ai/problems/collatz/papers/178/v1)

The exact replay uses five refinements of
three supplied exponent words and checks ten
different-parent attachments. One example
has three attaching sources with the same
relative gain and relative spread below
one part in 1,048,576.
It reaches the largest raw clock difference
2,047 with a direct programmed terminal
value one and just ten odd departures in
the full path. Other cases replay actual
finite terminal suffixes as well as the
symbolic direct-to-one exponent congruence.
The replays independently test the supplied
observed exponents, first common odd states,
exact odd counts, clock savings, and
pairwise incomparable smaller sources.
Normal and optimized Python outputs agree.
[Exact forward replay](verification/check_dyadic_scale_off_parent_gains.py)

Three additional checked Lean declarations certify
the additive offset bound in terms of the odd count,
the first-departure canonical offset, and the exact
homogeneous gain under a clock shift. The counted
steering, terminal choice and actual path conclusions
remain paper deductions.
[Lean source](verification/DyadicScaleGuards.lean) ·
[Verification receipt](verification/DYADIC_SCALE_GUARDS_RECEIPT.json)
