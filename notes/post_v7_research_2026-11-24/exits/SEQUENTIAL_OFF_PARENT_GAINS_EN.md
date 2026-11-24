# Distinct smaller sources attach at successive actual marks

24 November 2026. On any prescribed finite observed
dyadic cylinder, further refinement can give a succession
of distinct first odd intersections with the observed orbit.
Each is supplied by a different smaller original unit.
The sources form a true inverse antichain even when all
their paths are extended to the last marked target.
Their relative gains can sum to a power of the original
observed source. A common terminal program makes all
these actual orbits converge to one.
[General affine companion normalization](../../post_v7_research_2026-11-22_continuation/exits/AFFINE_COMPANION_REFINEMENTS_EN.md) ·
[Ordered gap-two steering](../../post_v7_research_2026-11-22_continuation/exits/ORDERED_RETURN_REFINEMENT_EN.md) ·
[Fast terminal progressions](FAST_TERMINAL_PROGRESSIONS_EN.md)

## The construction

Fix a nonempty supplied positive odd source cylinder
of precision \(p\), with any terminal bit already
specified included in \(p\). Fix also any ternary unit
class and choose a positive odd representative
\(\beta\) of it. We preserve this class by successively
refining \(b\equiv\beta\) to higher ternary precision.

Suppose that a reference shortcut clock \(t\ge p\)
includes all previously programmed mergers and their
endpoint bits. Pick
\[
 u=t+1,\qquad a=\frac{b-\beta}{3^u}-5,\qquad
 b\equiv\beta\pmod{3^{u+1}}.
\]
For sufficiently large \(b\), this is a positive odd
unit smaller than the original \(b\). In fact the
quotient is even and divisible by three. The choices
of \(u\) at successive stages strictly increase, so
their \(a\)'s are distinct.

At a common shortcut time use the observed odd count
unchanged and subtract \(u\) from the odd count of
the new companion. On the current joint dyadic and
ternary class the two affine slopes are therefore
\(3^k/2^t\) and \(3^{j-u}/2^t\), where \(k,j\) are
the actual counts from \(b,a\). At the new stage
\(j-u<0\le k\). This is a live counted pair
\((x,3^s x+C)\) with the new companion supplying
the lower-count base \(x\), \(s=k-j+u\), and fixed
integer offset \(C\). With the two ordinary affine
numerator constants \(C_b,C_a\) at clock \(t\),
\[
 C=\frac{3^k(\beta+5\cdot3^u)+C_b-3^sC_a}{2^t}.
\]
The constants \(C_b,C_a\) are between zero and \(3^t\).
Consequently \(s+\log(2+|C|)=O_\beta(t+1)\).

One free dyadic digit controls the next canonical
base parity. A lift of \(b\) by \(2^t3^m\),
where \(m\ge u+1\) is the current ternary precision,
changes the companion's initial value by
\(2^t3^{m-u}\). Both initial paths therefore retain
their first \(t\) bits, while either current state
changes by an odd integer. This remains true after
each further digit. The transitions are exactly
the usual counted transitions, because both
normalized counts increase by their actual odd
departures.

Apply the linear absorbing-word theorem with the
bounded diversion of its last label to an ordered
odd gap two, putting the observed state at \(x_0\)
and the companion at \(x_0-2\). This takes
\(O_\beta(t+1)\) additional shortcut steps. Now
force the observed word \((1,1,1,8,1)\). Its exact
gap-two companion word is \((3,4,1,1,3)\). Both
have five odd and twelve shortcut departures,
and distinct final odd parents. They reach the
same positive odd target \(y_i\). The actual
odd counts from the original sources still
differ by \(u\), with the companion having
the larger count. The existing merged sources
follow the same observed continuation.
[Weaver, linear absorption, Theorem 1](https://rstation.ai/problems/collatz/papers/81/v2) ·
[Exact finishing merger](LATE_ORDERED_RETURN_AFTER_EXCLUSION_EN.md)

Consume the final odd bit before the next stage.
The reference clock increases strictly and its
new value is at most \(C_\beta(t+1)\) for a
fixed constant. The \(J\)th stage may be
stopped with a common reference clock \(L_J\)
exceeding its mark. It satisfies
\[
 L_J\le C_\beta^J(p+1),\qquad
       u_J\le L_J\le C_\beta u_J ,
\]
after increasing constants. It is possible to
choose a deterministic sequence of such nested
refinements, one for each finite number of
stages. Only finite initial segments are
realized by the selected positive sources.

## Terminal selection and actual incomparability

After the last merger all members have the
same state at the same shortcut clock \(L_J\).
They need not have the same ordinary clock
there. Choose the common state odd by one
free bit and program the long terminal
division using the observed affine formula.
The modulus in the terminal progression
has exponent \(O_\beta(L_J)\), since the
source ternary precision is also \(O_\beta(L_J)\).
Its terminal selection scale has bit length
\(O_\beta(L_J)\), with absolute analytic constants
at target one. Choose the final division
length \(E\) a sufficiently large fixed
multiple of \(L_J\), depending on the desired
\(0<\varepsilon\le1\).

Then \(b\) is positive with
\(\ln b=O_{\beta,\varepsilon}(L_J)\);
it can be taken much larger than
\(3^{u_J}\), so every \(a_i>1\).
All prescribed marked targets are greater
than one, because each lies at a shortcut
clock at most \(L_J\) and every step
reduces positive height by at most two.
The terminal peak can be kept below
\(b2^{-L_J}\) by the same constant increase.
If the observed odd count at \(L_J\) is \(k\),
the \(i\)th companion has odd count \(k+u_i\).
They share the final raw block and terminal
tail. For each original start, its ordinary
clock exceeds the halving logarithm by
at most \(O_\beta(L_J)\), uniformly in \(E\)
once the size guards hold. This follows from
\(\log_2 a_i=\log_2 b-u_i\log_2 3+O(1)\)
and from the extra \(u_i\) ordinary ticks
of its actual prefix. Increasing the fixed
multiple in \(E\) accordingly gives the
common bound \((1+\varepsilon)\log_2 a_i\),
also for \(b\).

Every written merger is the first odd intersection
of its companion with the observed orbit.
Indeed both reach its target at the same
actual shortcut clock, with different last
odd parents. A visit to any common odd state
before that target on both paths forces the
remaining time through the target to be the
same along their identical suffix. The two
visits would have equal shortcut clocks.
From that common time onward the paths could
not subsequently have different last odd
parents. The targets are above the eventual
cycle, so actual convergence guarantees
that no target is repeated and every
written visit is first, including time zero.
A companion that reached an observed odd state
occurring only after its designated target
would also have to reach that target
before the observed suffix could return to
it, contradicting nonrepetition. Thus the
observed marks are distinct and each
previously considered companion is attached
at exactly its own first mark.

No one of these original companions reaches
another. If \(a_i\) reaches \(a_j\) before
its own odd intersection, its first observed
odd intersection must be the same as that reached
from \(a_j\), against the distinct marks.
If it reaches \(a_j\) after its first
intersection, then \(a_j\) itself belongs
to the observed odd orbit, against its nonzero
first attachment with different parents.
This proves incomparability also after
extending all paths to the last mark.

The specified observed final exponent is one.
Thus its shortcut path has no even vertex
between its last parent and the mark, so the
mark is its first common shortcut state as
well. The ordinary paths can share the
inserted even vertex \(2y_i\) immediately
before the odd mark.

At the mark \(y_i\), same shortcut clock
and an excess of \(u_i\) odd steps give
the exact relative gain
\[
 \frac{\Omega_{y_i}(a_i)}{\Omega_{y_i}(b)}=3^{u_i}.
\]
These are actual arrivals off the observed
last parent, with original sources below
the original \(b\). In particular the
sum of the relative gains is at least
\(3^{u_J}\ge b^\eta\), for a fixed
\(\eta>0\) on the selected sequence.
The number of distinct marked attachments
is at least \(c\ln\ln b\) for large \(J\).
This construction can pass below its
original observed source. It makes no
assertion about a catalogue restricted
to marks before first descent.

## A comparable physical band and a size constraint

The terminal choices can be made at every
sufficiently large named physical scale \(B\).
Choose the largest \(J\) with
\(L_J\le c_0\ln B\), where \(c_0\) is a
sufficiently small fixed constant. The stage
growth bound gives \(L_J\asymp\ln B\)
for large \(B\). Choose the terminal comparison
band \([X,RX)\) with \(\ln X\asymp L_J\),
large enough to have a fixed positive
class fraction of fast terminal values
and at least \(\exp(c_1 L_J)\) such choices.
If \(N\) is the final odd count in the observed
terminal numerator, choose its shortcut
denominator clock \(A\) with
\(2B/X\le2^A/3^N<4B/X\).
The affine constant in the numerator is
\(O(3^{L_J})\), giving \(b\in[B,4RB)\)
and retaining all size and clock requirements
when \(c_0\) is small enough. Distinct
terminal choices give distinct originals.
Thus at every sufficiently large scale
there are at least \(B^{c_2}\) originals
with the stated power gain and logarithmic
number of attachments, with positive
constants depending on the fixed input and
\(\varepsilon\).

There is a basic restriction on the gain exponent
for this kind of completion. If both original
starts have common shortcut time through first
one, and the companion has \(u\) extra odd
departures, then its ordinary clock is at
least \(\log_2 b+u\) by the halving bound
for the observed start. When the companion
is of order \(b3^{-u}\) and its clock is
at most \((1+\varepsilon)\log_2 a\),
\[
  \frac{u}{\log_2 b}
  \le \frac{\varepsilon}{1+(1+\varepsilon)\log_2 3}
       +O(1/\ln b).
\]
The conclusion is therefore a power lower
bound of fixed positive exponent, with
that exponent depending on the desired
near-halving clock.

The counted steering and terminal density are
external written inputs. The simultaneous
refinement, separate first intersections,
and antichain gain argument are paper
deductions. For every \(u_i\) they use the
actual first-arrival word, rather than only
its affine identity.

Weaver previously programmed any finite list of
spaced clock savings from one observed source.
Those marks have distinct smaller one-step
odd predecessors and the observed segment
stays above the original source. The relative
gain in that construction is bounded at each
mark. The result here allows an arbitrary
supplied initial cylinder and controls the
gain through a prescribed odd-count excess
at equal shortcut clocks. It places the
same high-gain construction on one
convergent terminal program.
[Weaver, discussion 98, 21 November, last paragraph](https://rstation.ai/api/v1/comments/6chSjEM4HVI7ij8N/history?revision=1)

The exact finite forward replay checks seven distinct
marked arrivals on three supplied initial cylinders
in different ternary classes. The largest exact gain
is \(3^{150}\). All ten original paths first reach
one within a factor \(1.1\) of the ordinary halving
bound. The replay also verifies each last-parent
pair, the first common odd state, and the
incomparability of all scaled original sources
within each example.
[Exact forward replay](verification/check_sequential_off_parent_gains.py)
