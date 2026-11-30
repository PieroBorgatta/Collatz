# Counting Collatz prefixes in narrow height corridors

30 November 2026. Follow-up to
[Post 114](https://rstation.ai/r/collatz/posts/114).
These are paper bounds for physical shortcut trajectories.
They apply to any segment of one arm before a high first
meeting, including an elevated segment in the part discarded
when synchronizing the two arrival clocks.

Write \(\sigma=\log_2 3\) and \(s=\sigma-1\).
For \(U\ge2\), put \(n=\lfloor\log_2 U\rfloor\).
We first count integers \(z\) with
\[
 U\le T^t(z)\le C U \qquad(0\le t\le n)
 \tag{1}
\]
for a fixed real \(C>1\). These counts concern the finite
physical band \([U,CU]\).
The affine identity writes
\[
 \log_2(T^t(z)/U)
   =a-t+\sigma J_t+\epsilon_t,\qquad a=\log_2(z/U),
 \quad
 0\le\epsilon_t\le \frac{n}{3U\ln 2},
 \tag{2}
\]
where \(J_t\) counts odd departures.
With \(\epsilon=n/(3U\ln 2)\) and \(W=\log_2 C\),
the homogeneous values \(a+\epsilon-t+\sigma J_t\)
belong to \([0,W+\epsilon]\). Their residue \(x_t\)
in \([0,\sigma)\) is the rotation of \(a+\epsilon\)
by \(-t\) modulo \(\sigma\).

For antecedents, Houze studies the homogeneous coefficient
strip and computes the word entropy at fixed intercept
for \(3<C\le9/2\). Remark 17 identifies the loss from
consecutive ambiguous times when \(C>9/2\).
Weaver's Paper 181, Theorem 4, uses a phase partition and
optional grades for a physical interval of ratio \(29/9\).
Its Appendix B treats the closed threefold band.
Paper 222 uses physical phases for the odd-to-odd clock.
The estimates below use this framework with additional
widths, step matrices and moving intervals. The weighted
application uses the earlier minimum-to-seed estimates.
[Houze, Propositions 14 and 16 and Remark 17](https://aixiv.online/pdf/2611.00363v1) ·
[Weaver, Paper 181, Theorem 4 and Appendix B](https://rstation.ai/problems/collatz/papers/181) ·
[Weaver, Paper 222](https://rstation.ai/problems/collatz/papers/222)

## Fixed height intervals

If \(1<C<3\), a trajectory in \([U,CU]\) has a
bounded possible duration for sufficiently large \(U\),
with bound depending only on \(C\). To see this,
choose a fixed small enlargement \(\epsilon_0>0\) of
the log width with \(W+\epsilon_0<\sigma\).
The irrational rotation sends every initial phase
into the omitted open arc by a uniformly bounded date.
This follows from density for each phase and a finite
subcover of the circle. Test that bounded number of
steps in (2). Their correction is below \(\epsilon_0\)
for large \(U\).

For \(3\le C<9\) we obtain the upper bound
\[
 \#\{z:\text{(1)}\}\le U^{\theta(C)+o(1)},\qquad
 \theta(C)=\min\{\log_3(C/3),\theta_2\},
 \tag{3}
\]
where
\[
 \theta_2=\log_2\varphi+
     (2/\sigma-1)\log_2((1+\sqrt2)/\varphi^2)
     <2/3,\qquad \varphi=(1+\sqrt5)/2.
\]
For the first term, each \(x_t\) has one possible level
in \([0,W+\epsilon]\), with a second level possible only
on an arc of length \(W+\epsilon-\sigma\).
An irrational rotation visits each arc with its length
frequency uniformly over the initial phase, up to
\(o(n)\) visits in \(n\) steps. For example, choose a
coprime approximant \(p_0/q_0\) to \(1/\sigma\) with
error \(<1/q_0^2\). Each block of \(q_0\) steps lies
within \(1/q_0\) of the translated uniform grid. The
visit count in a block is \(q_0\) times the normalized
arc length plus \(O(1)\). First take \(q_0\) large and
then let \(n\) increase. This bound is uniform over arcs
and handles the vanishing enlargement \(\epsilon\).

At time \(t\) the possible integers \(J_t\) change
as \(a\) crosses at most \(O_C(1)\) endpoints, since
\(a\in[0,W]\). Partition that interval at the endpoints
for all \(t\), keeping singleton boundary cells. On each
of the resulting \(O_C(n+1)\) cells choose the cumulative
counts at the times with two levels. Their differences
determine a word if it is legal. The number of choices
per cell is at most \(2^{(\log_3(C/3)+o(1))n}\).
A word determines one residue modulo \(2^n\). The
difference of two trajectories of the same word is their
initial difference times \(3^{J_n}/2^n\), so the residue
is unique. To see that every word is represented, lift
a residue for a length-\(t\) word to its two residues
modulo \(2^{t+1}\). Adding \(2^t\) changes the state at
time \(t\) by the odd integer \(3^{J_t}\), so one lift
has each possible next parity. Each residue has
\(O_C(1)\) starts in \([U,CU]\). This proves the first
term in (3).

For the bound by \(\theta_2\), keep the requirement
that consecutive cumulative counts differ by zero or one.
Write \(x_{t+1}=x_t-1+\sigma r_t\) with \(r_t=1\) for
\(x_t<1\) and \(r_t=0\) otherwise. The possible levels
are \(0,1\). A step updates the level by the parity bit
minus \(r_t\). The two matrices of possible transitions,
before removing disallowed levels, are
\[
 M_0=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
 M_1=\begin{pmatrix}1&0\\1&1\end{pmatrix}.
\]
Refine the phase cells at the wrap thresholds so that
a cell fixes the \(r_t\)'s. The number of words
is at most a constant times the Euclidean operator norm
of the product of these nonnegative matrices, since
removing disallowed states can only lower the count.
Each matrix has norm \(\varphi\), and
\(\|M_1^2\|=1+\sqrt 2\).
There are no consecutive zeros in \(r_t\), since
\(x_t\ge1\) implies \(x_{t+1}<s<1\). There are no three
consecutive ones, since \(2s>1\).
Also \(\sum_{t<n}r_t=n/\sigma+O(1)\) by the rotation
identity. The number of disjoint double-one runs is
therefore \((2/\sigma-1)n+O(1)\). Multiplying the norms
with each such pair grouped gives \(2^{\theta_2n+O(1)}\).
The same \(O_C(n+1)\) phase cells and parity residues
complete (3). The inequality \(\theta_2<2/3\) follows
from \(2/\sigma-1>13/50\),
\(\varphi<16181/10000\), \(1+\sqrt2<24143/10000\),
\(1+\sqrt2<\varphi^2\), and the integer comparison
\[
 16181^{72}24143^{39}<2^{100}10000^{111}.
\]

A second elementary improvement is available for \(3<C<6\).
Write \(\Delta=W-\sigma\), so \(0<\Delta<1\). In the
expanded strip and for large \(U\), the ambiguous phases
are \([0,\Delta+\epsilon]\subset[0,1)\). Any consecutive
ambiguous block has length one or two because \(2s>1\).
Each double block starts on an arc of length
\((\Delta+\epsilon-s)_+\). On that block an upper level can
drop to the lower level, but a lower level cannot rise
because \(r_t=1\). There are at most three assignments
instead of four. Disjoint double blocks and rotation
frequencies give another upper exponent
\[
 \frac{\Delta}{\sigma}
   -\frac{(\Delta-s)_+}{\sigma}\log_2(4/3).
 \tag{4}
\]
For \(C=5\), for example, this is below \(0.426\).
The inequalities at \(C=5\) can equally be proved with
strict rational enclosures, as in the finite check below.
The same exponent is Weaver's \(D\) in equation (9)
and is used at the binary horizon in Section 4.4.
[Weaver, Paper 181/v1](https://rstation.ai/problems/collatz/papers/181/v1)

There is an elementary sharper bound at \(C=3\).
More generally, for \(C=3+O(U^{-\kappa})\) with fixed
\(\kappa>0\), there are \(O_\kappa(1+n)\) physical starts
up to a constant depending on the width bound. Indeed
the ambiguous arc has length
\(O(U^{-\kappa}+n/U)\). If two ambiguous dates are
\(d\ge1\) apart, there is an integer \(j\) with
\(\lvert d-\sigma j\rvert=O(U^{-\kappa}+n/U)\).
For large \(U\), \(j\ge1\). The different integers
\(2^d,3^j\) give
\(\lvert 3^j/2^d-1\rvert\ge2^{-d}\), which is larger
than the permitted error when
\(d\le \tfrac12\min(\kappa,1)n\). Thus only
\(O_\kappa(1)\) ambiguous dates fit through clock \(n\).
The phase partition and parity residues give the
claimed logarithmic support. A segment of distinct
states confined to such a strip has length \(O_\kappa(\log U)\),
since every start at least \(n\) ticks before its end
is itself in that support.

## Wider stationary and rising intervals

The level matrices also give savings when the ratio \(C\)
exceeds 9. For fixed \(C<3^k\), \(0\le\gamma\le1/10\),
and
\(n=\lfloor\log_2 U\rfloor\), the number of integer
sources staying in \([U2^{\gamma t},CU2^{\gamma t}]\)
through that clock is
\(O_C(U^{E_k}\operatorname{polylog}U)\), with the
following certified exponents.

| \(k\) | \(E_k\) | Upper bound on \(\|BA\|\) | Upper bound on \(\|B^2A\|\) | Upper bound on \(\|B^3A\|\) |
| --- | --- | --- | --- | --- |
| 3 | \(0.806\) | \(5.103\) | \(11.495\) | \(25.155\) |
| 4 | \(0.866\) | \(5.540\) | \(13.017\) | \(30.159\) |
| 5 | \(0.896\) | \(5.770\) | \(13.843\) | \(32.957\) |
| 6 | \(0.912\) | \(5.905\) | \(14.335\) | \(34.642\) |

Subtract \(\gamma t\) from the linearized log height.
Use the same phase cells as in the two-level count,
with wrap rotation now adding \(-(1+\gamma)\) modulo
\(\sigma\). The physical floor stays at least \(U\)
so the correction used in the phase partition is
still uniform. Since \(C<3^k\), for all
sufficiently large \(U\) the linearized heights in the
cell use a subset of levels \(0,\ldots,k-1\). Put
\(q=3/2\) and weight an odd departure by \(q\). The
transition matrices are \(A=I+qS\) and \(B=qI+S^{\mathsf T}\),
where \(S\) has ones immediately above the diagonal.
Here \(A\) corresponds to a zero wrap and \(B\) to a
one wrap. Keeping all \(k\) levels throughout is an
upper bound.

Write \(p=(1+\gamma)/\sigma\). The count of one wraps is
\(pn+O(1)\). The zero wraps are the crossing times of
a mechanical word of slope \(1-p\): they can be written
as consecutive differences of floors of \(t(1-p)\)
plus a fixed intercept. The distance between consecutive
zeros is therefore either \(\lfloor1/(1-p)\rfloor\)
or \(\lceil1/(1-p)\rceil\). If \(p\le2/3\), divide the
word into \(10\) and \(110\) apart from the end blocks.
Their counts are \((2-3p)n+O(1)\) and \((2p-1)n+O(1)\).
If \(p\ge2/3\) the blocks are \(110\) and \(1110\),
with counts \((3-4p)n+O(1)\) and \((3p-2)n+O(1)\).
The bound \(p<3/4\) follows from \(0\le\gamma\le1/10\).
Since the endpoints have bounded relative height
after subtracting the slope, \(J_n=pn+O_C(1)\).
Each admissible word therefore contributes a weight
\(\gg_C q^{pn}\). With \(c_1,c_2\) the norm bounds in
the table, the number of words per cell for \(p\le2/3\)
is at most a constant times
\[
  c_1^{(2-3p)n}c_2^{(2p-1)n}q^{-pn}.
\]
For \(p\ge2/3\) the bound uses
\(c_2^{(3-4p)n}c_3^{(3p-2)n}q^{-pn}\).
The two exponents agree at \(2/3\) and each decreases
with \(p\), since \(c_2^2<qc_1^3\) and \(c_3^3<qc_2^4\).
Substituting \(p>200/317\) and using a rational
power comparison gives \(E_k\).
For each product \(W=BA,B^2A,B^3A\), the norm certificate
checks \((WW^{\mathsf T})w\le c_i^2w\) componentwise
at \(w=(WW^{\mathsf T})^{20}\mathbf 1\). Positivity of
\(w\) gives the bound by the same symmetric matrix
argument used for the mean height below. All comparisons
are reproduced in the [exact checker](../verification/check_corridor_word_bounds.py).
The phase cells and residues then give the asserted
integer source count.

For example, suppose a window on either arm starts at
scale \(U\) comparable to the smaller minimum bin.
The fixed-target argument below deletes stationary or rising
ratios \(C<27,81,243,729\) when the two minimum bins
are both at least \(X^{0.143}, X^{0.151}, X^{0.155},
X^{0.157}\), respectively. These examples use the
corresponding four exponents \(2-(2-E_k)\log_X\min(A,B)\),
all below \(1.8296\). A variable floor in a window is
rounded down to a geometric grid. Round a variable
slope down to a mesh of size at most a fixed constant
divided by \(n\). Both grids can be chosen to keep
the enlarged width strictly below \(3^k\), and together
cost only a polylogarithmic factor.

## A matching count with a slightly shorter clock

For fixed \(3<C<6\) put
\(n_-=\lfloor\log_2 U-2\log_2\log_2 U\rfloor\).
The number of physical starts that satisfy (1) with clock
\(n_-\) is \(U^{\vartheta(C)+o(1)}\), where
\(\vartheta(C)\) is the exponent in (4).
The upper bound uses the same phase count and now allows
\(O((1+\log U)^2)\) lifts per word.
Weaver's matching count at a fixed shorter fraction
of the binary horizon has the same phase and lift
argument. The margin below applies when the horizon
is shorter by a logarithm of the bit length.
[Weaver, Paper 181/v1, Section 4.4](https://rstation.ai/problems/collatz/papers/181/v1)

For the lower bound choose a fixed interior band with
bottom \(U(1+\epsilon_0)\) and top \(CU(1-\epsilon_0)\),
so its ratio \(C'<C\) still exceeds three. Consider
homogeneous height paths with initial phase in \([0,\sigma)\)
relative to the interior bottom and with initial level zero.
A complete ambiguity run begins after an unambiguous phase
with \(r_t=0\): its first phase is below \(s\), since otherwise
the previous phase \(x_t-s\) would also be ambiguous.
All phases within the block are below 1, and the
outgoing transition has \(r_t=1\).
Both levels are therefore available on a single ambiguity.
For a double ambiguity, the allowed choices are
\((0,0),(1,0),(1,1)\). The forced zero levels between
blocks make these choices independent. The prefix and
suffix partial runs affect the count by at most a constant.
Uniform rotation frequencies give
\(2^{(\vartheta(C')+o(1))n_-}\) homogeneous words
through the longest complete blocks, for any generic phase.

Partition the initial phase interval at all the
wrap and height boundaries of this clock. There are
\(O_C(1+n_-)\) intervals. At least one has length
\(\gg_C 1/(1+n_-)\). On a fixed subinterval of half
its length, the same choices are valid throughout.
The corresponding interval of original start values
has length \(\gg_C U/(1+n_-)\), which exceeds
the spacing \(2^{n_-}\).
Each word therefore has an integer realization in that
interval. Distinct words have distinct realizations.
The affine corrections are positive, so the physical
states stay at least at the interior bottom.
Their total correction is \(o(1)\) in log height,
and the fixed interior margin keeps the physical
states below \(CU\). This gives the lower exponent
\(\vartheta(C')\). Let \(C'\) tend up to \(C\).

The slack in the clock ensures that a narrow phase
interval contains a lift of each word. This argument
does not give the same lower bound at
\(n=\lfloor\log_2 U\rfloor\), or construct a high
meeting after the surviving window.

## Moving height intervals

Suppose a length-\(n\) prefix stays in
\[
 [\,U2^{g_t},CU2^{g_t}\,]\qquad(0\le t\le n),
 \quad g_0=0 .
 \tag{5}
\]
First allow any real sequence for which
\(\sum_{t<n}|g_{t+1}-g_t|\le v_n\) and \(v_n=o(n)\),
with the deterministic bound \(v_n\) prescribed.
For fixed \(3\le C<9\), the set of possible starts
still satisfies (3), uniformly over these sequences.

Fix a small mesh \(\varepsilon>0\). Record a mesh
point within \(\varepsilon\) of \(g_t\), retaining the
old point until its error exceeds \(\varepsilon\).
On an update choose a closest mesh point, which resets
the error to at most \(\varepsilon/2\). There are
\(O(1+v_n/\varepsilon)=o(n)+O(1)\) changes. The sum
of the absolute mesh displacements is
\(O(1+v_n/\varepsilon)\) in mesh units. This follows
by charging each change to the variation since the
preceding change and its two rounding errors.
A mesh record is determined by the change times,
the signs and the positive integer mesh displacements.
Choosing the times and the compositions of their total
shows that there are \(2^{o(n)}\) records for fixed
\(\varepsilon\).

The physical floor is at least \(U2^{-v_n}\), so the
correction in (2) is \(o(1)\). For a fixed mesh record
enlarge the log strip by \(2\varepsilon+o(1)\) and
partition \(a\in[0,W]\) at \(O_C(n+1)\) endpoints.
On each interval of constant mesh height the static
rotation argument applies. For the phase-frequency
bound, fix a tolerance and a block length beyond which
the uniform rotation count has that tolerance. All
shorter intervals together cost \(o(n)\) bits because
the number of changes is \(o(n)\). For the matrix bound
use the product estimate on each constant-height portion,
with a bounded matrix-endpoint factor per portion and a
bounded extra count at each mesh change. These factors
are also \(2^{o(n)}\). Letting the mesh and the frequency
tolerance decrease proves the stated exponent.
For example, a corridor whose lower height changes by an
overall factor \(U^{o(1)}\) monotonically has this property.

If \(C<3\), a different and stronger bound holds for
\(g_t\) made of a fixed number of affine pieces with
bounded slopes, including negative slopes, provided
the physical floor is \(U^{\varepsilon_0}\) or larger
for a fixed \(\varepsilon_0>0\). The correction is then
\(o(1)\). Round the piece intercepts to constant mesh,
the slopes to \(O(1/n)\) mesh, and record the integer
breakpoints. There are polynomially many records in
\(n\), since all log heights relative to the initial
floor differ by \(O(n)\).
For a fixed record and a sufficiently fine mesh, the
per-date admissible interval for the homogeneous log
height has width strictly below \(\sigma\). Thus for a
fixed \(a\) there is at most one cumulative odd count
at each date. Partition at \(O_C(n+1)\) endpoints as
before. The total support is polynomial in \(n\),
uniformly over these piecewise affine profiles.

The same argument allows \(m_n=o(n/\log n)\) bounded-slope
pieces. There are at most \((O(n^3))^{m_n+1}\) rounded
records, which is \(2^{o(n)}\). The resulting bound for
\(C<3\) is \(U^{o(1)}\). Initial positions and all piece
intercepts have log height \(O(n)\) relative to \(U\)
because the physical step ratios and the strip width
are bounded.

For \(3\le C<9\), the phase-frequency term
\(\log_3(C/3)\) of (3) also works for these piecewise
affine profiles if the slopes are within a distance
tending to zero of a fixed finite list
\(\gamma_1,\ldots,\gamma_k\), with
\((1+\gamma_i)/\sigma\) irrational for every \(i\).
For any target frequency tolerance, first choose
a fixed fine rational rotation grid for each of these
slopes. Every sufficiently close slope has the same
uniform tolerance on any block of that fixed length,
with a harmless enlargement of the arc endpoints.
This follows by bounding the shift of each point of a
finite rotation block by the block length times the
slope error. Use such blocks within the pieces.
The number of leftover dates is \(o(n)\).
Thus the ambiguity frequency is bounded by
\(\log_3(C/3)+o(1)\) after rounding the strip
and taking its expansion to zero.
In particular this applies to a fixed finite list
of rational slopes different from \(-1\).

A different estimate allows a positive fixed slope.
For \(1<C<4\), take any \(g_t=\gamma t\) with
\(0\le\gamma\le1/10\). Then the number of starts meeting
(5) for at least one such \(\gamma\) is
\[
 O_C((1+n)^2 U^{1/3}). \tag{6}
\]
Round \(\gamma\) down to a mesh of size \(\varepsilon/n\),
which enlarges \(W\) by at most \(\varepsilon\).
There are \(O_C(1+n)\) choices. The rising strip has
floor at least \(U\), so the total correction in (2)
is \(o(1)\). Take \(\varepsilon\) small enough that the
expanded width is still strictly less than \(2\).
The phases \(x_t\) now rotate by \(-(1+\gamma)\) modulo
\(\sigma\). Any two phases at dates one or two steps
apart have circle distance at least \(2-\sigma\).
For a one-step difference this follows from
\(\sigma-11/10>2-\sigma\). For a two-step difference
the unreduced distance lies in \([2,11/5]\), and both
\(2-\sigma\) and \(2\sigma-11/5\) are at least \(2-\sigma\).
The arc of ambiguous phases has length strictly less
than \(2-\sigma\). Consequently each block of three
dates contributes at most one ambiguous count. The
phase partition contributes \(O_C(1+n)\) choices per
rounded slope. The residue argument then proves (6).

The power \(1/3\) is attained on a clock shortened by
a constant depending on \(C\), for every \(3<C<4\).
Take slope \(\gamma=2\sigma/3-1\), and use the word
\(1\) followed by arbitrary copies of \(110\) or \(101\).
At all prefix dates \(0\le 3J_t-2t\le3\), so the
homogeneous heights lie between \(z2^{\gamma t}\)
and \(3z2^{\gamma t}\).
Take an initial interval \([U,(1+\epsilon_0)U]\) with
\(3(1+\epsilon_0)<C\).
A clock of the form \(1+3j=\lfloor\log_2 U\rfloor-O_C(1)\)
can be chosen with \(2^{1+3j}<\epsilon_0U/2\).
Every word has a realization in the initial interval.
The positive physical correction is \(o(1)\) in log
height because all these states are at least \(U\),
and the fixed top margin then gives the required
physical strip. This supplies \(\gg_C U^{1/3}\)
starts at the shortened clock.

## From one window to the weighted pairs

Let the two actual premeeting minima be in dyadic bins
\([A,2A),[B,2B)\) and let the first meeting be
\(m\ge\eta X\), as in
[the premeeting minimum estimates](../PREMEETING_MINIMA_EN.md#an-estimate-for-one-pair-of-dyadic-bands).
Suppose one arm contains a window satisfying the strip
condition before reaching \(m\). For any specified
window start \(z\), the fixed-target estimate gives at
most \(O((L+1)^2)\) candidates for that arm's original
minimum, since its path to \(z\) stays above its own
minimum. There are at most \(L+1\) choices of \(m\)
among the subsequent states of \(z\). At fixed \(m\)
the other minimum has another \(O((L+1)^2)\) choices.
The seed weights contribute \(O(X^2(L+1)^4/(AB))\)
per pair of minima. Each \(m\) fixes its first exit.
Thus a support bound \(M(U)\) for these window starts
gives a pair bound
\[
 O_\eta(X^2\operatorname{polylog}X\, M(U)/(AB)).
 \tag{7}
\]
The window can be on either arm, at any time before the
first meeting.

The base \(U\) can range over all real heights by rounding
it down to a fixed fine geometric grid. This multiplies
\(C\) by the grid ratio and introduces \(O(\log X)\) bins.
The original length is at least the required length
after rounding down. The weighted consequences below
allow a strict margin for this enlargement.

- For a static strip of ratio \(10/3\), use grid ratio
  \(1001/1000\). The exponent of \(U\) is strictly
  below \(1/10\), by \(1001^{10}<3\cdot900^{10}\).
  If \(AB\ge X^{0.271}\), (7) is
  \(O_\eta(X^{1.829}\operatorname{polylog}X)\) for any
  \(U\le X\). With \(U\le X^{1/4}\), already
  \(A,B\ge X^{1/10}\) gives power \(1.825\).
- For a static strip of ratio at most 8, round with
  grid ratio \(17/16\) and apply the matrix bound.
  If \(A,B\ge X^{0.16}\) and \(U\le X^{0.22}\),
  the power is at most \(137/75=1.82666\ldots\).
- For a strip of any fixed ratio \(C<4\) rising at a
  rate between \(0\) and \(1/10\) log bits per step,
  (6) gives the power \(2-\log_X(AB)+(\log_X U)/3\).
  In particular, if \(U\) is within fixed factors of
  the relevant original minimum and both minimum bins
  are at least \(X^{0.103}\), the power is at most
  \(137/75+1/600=1.82833\ldots\).

Each of these powers is below \(1.8296\).
The hypotheses concern actual windows on the branches.
They leave elevated paths with large or irregular changes
of height open.

## Bounds from the mean height

A physical upper strip can be replaced by a moment
condition. Suppose \(z\) starts in a fixed proportional
interval \([U,C_0U]\) and the first \(n\) states stay
at least \(U\), with \(n=\lfloor\log_2 U\rfloor\).
Use the shifted homogeneous height as in (2), and
write it as \(x_t+\sigma \ell_t\) with
\(x_t\in[0,\sigma)\) and \(\ell_t\ge0\).
This uses only the physical lower floor.
The \(x_t\)'s still rotate by \(-1\) modulo \(\sigma\).
Their mean is \(\sigma/2+o(1)\) uniformly in the starting
phase by the uniform arc count. Once the initial phase
cell is fixed, the list of levels \(\ell_t\) determines
the cumulative odd counts. The wrap thresholds give
\(O_{C_0}(n+1)\) such phase cells.

If the mean of \(\log_2(T^t(z)/U)\) at dates \(0\le t\le n\)
is at most \(\sigma(1/2+\alpha)\), with fixed \(\alpha\ge0\),
then
\[
 \sum_{t=0}^{n}\ell_t\le (\alpha+o(1))(n+1).
\]
For a prescribed sum bound, counting nonnegative integer
levels by compositions and then applying the parity
residue property gives at most
\[
 U^{G(\alpha)+o(1)},\qquad
 G(\alpha)=(1+\alpha)\log_2(1+\alpha)-\alpha\log_2\alpha
\]
possible starts, with \(G(0)=0\). This permits arbitrary
upper excursions subject to the mean-log condition.
For example, \(\alpha=1/10\) gives \(G(\alpha)<1/2\).
The weighted bound can still use power \(1/2\) after
rounding \(U\) down to a grid with ratio \(1001/1000\).
The enlarged mean-log condition has level budget
\(\alpha'\le 51/500\) for all large \(U\),
since \(\log_2(1001/1000)<1/500\).
The possible one-tick shortening changes the mean bound
by \(o(1)\), using nonnegativity of the log heights.
The exact comparison \(G(51/500)<1/2\) follows from
\(551^{551}<2^{250}500^{500}51^{51}\).

Keeping transitions between the levels improves this moment
bound. If the mean log height is at most 2, equivalently
the geometric mean height is at most \(4U\), the support
is \(O(U^{0.832}\operatorname{polylog} U)\).
This permits the same grid rounding as above. In fact the
rounded mean-log bound gives
\[
 \sum_{t=0}^n\ell_t\le (191/250)(n+1)
\]
for all large \(U\), since
\((2+1/500)/1.5849-1/2<191/250\).

Set \(q=(23/25)^2\). On levels \(i,j\ge0\), weight a
legal transition by \(q^{(i+j)/2}\). The two matrices
are now \(A\) and \(A^{\mathsf T}\), with \(A\) having
entries \(A_{i,i}=q^i\) and
\(A_{i,i+1}=q^{i+1/2}\). The total product weight of
a path meeting the level budget is at least a constant
times \(q^{(191/250)n}\). The initial level lies in
a fixed finite set and the terminal level is \(O(n)\).
The matrix product therefore bounds the sum of the
weights up to a polynomial factor. As for the
two-level calculation, there are
\((2/\sigma-1)n+O(1)\) disjoint double-one runs of the
wrap sequence, with \(2/\sigma-1>13/50\).
For each use \(\|A^2\|\) instead of \(\|A\|^2\).

The [exact matrix check](../verification/check_corridor_word_bounds.py)
gives \(\|A\|<1577/1000\) and \(\|A^2\|<2419/1000\).
Its finite verification suffices for the infinite
matrices as follows. For \(W=A\) or \(W=A^2\), let
\(B=W W^{\mathsf T}\) and \(w=B^{20}{\bf 1}\).
These expressions are well defined row by row because
\(B\) is banded. A positive vector with \(Bw\le Fw\)
gives \(\|B\|\le F\), by applying
\(2|u_i u_j|\le (w_j/w_i)u_i^2+(w_i/w_j)u_j^2\)
to its nonnegative symmetric entries on finitely
supported vectors.
For the two cases, \(W_{i,i+j}=q^{m i} c_j\) with
\(m=1,2\) and \(c\) supported on \(0\le j\le m\).
For \(i\ge sm\), the value
\((B^s{\bf 1})_i\) is a constant times \(q^{2msi}\),
by shifting all paths in the row expansion.
Thus the ratio \((Bw)_i/w_i\) decreases from \(i=21m\)
onward, so checking rows \(0,\ldots,21m\) suffices.

Since \(2419/1000 < (1577/1000)^2\), grouping the
double-one runs and removing the weights gives exponent
at most
\[
 \frac{12}{25}\log_2(1577/1000)
 +\frac{13}{50}\log_2(2419/1000)
 -\frac{191}{250}\log_2 q < 0.832.
\]
The last comparison is a rational power inequality.
Thus if the base is comparable to one actual minimum
and \(A,B\ge X^{0.146}\), (7) gives
\(O_\eta(X^{1.829472}\operatorname{polylog}X)\).
This count controls the mean height through a full
binary window, allowing individual peaks above \(4U\).

There is a second form using reciprocal heights.
The mean of \(2^{-x_t}\) along the rotation is
\(2/(3\ln3)+o(1)\). At every date of positive level,
\(2^{-x_t}(1-3^{-\ell_t})\ge2/9\). The physical
reciprocal differs by a factor \(1+o(1)\) from
\(2^{-x_t}3^{-\ell_t}\), uniformly. Thus a mean reciprocal
height at least \(3/5\), in units \(U/T^t(z)\), implies
\[
 \#\{t:\ell_t>0\} \le (4/125)(n+1)
\]
for large \(U\). Here \(2/(3\ln3)<607/1000\) and
\(607/1000-3/5<(2/9)(4/125)\).
The strict inequalities also allow a grid ratio
\(10001/10000\) to round the base down and the possible
one-tick change in the window.

For each phase cell, choose the dates of positive
level. All cumulative counts outside those dates
are known. A gap of \(g\) steps with both endpoint
counts fixed costs at most \(2^{g-1}\) words,
since the odd total is prescribed. The terminal
gap costs at most one bit for each unknown date,
and \(J_0=0\) fixes the initial count.
Consequently the support exponent is at most
\(H_2(4/125)+4/125+o(1)<6/25\), by
\(125^{125}<2^{26}4^4 121^{121}\).
The argument is related to the
[outlier occupation count](ELEVATED_CORRIDORS_EN.md);
here the measured condition is one reciprocal mean.

Applied to (7), the mean-log bound deletes the indicated
windows when \(A,B\ge X^{0.136}\) and \(U\le X^{1/5}\),
at power \(1.828\). The reciprocal bound does so when
\(A,B\ge X^{1/8}\) and \(U\le X^{0.33}\), at power
\(1.8292\). Both permit individual states far above
the base. They require the whole tested window to
remain above \(U\).

## Verification

The [exact check](../verification/check_corridor_word_bounds.py)
verifies the rational exponent comparisons. It also scans
the physical starts in selected fixed and rising strips at
bit horizons 8, 10, 12 and 14. A separate rational phase
partition counts allowed homogeneous words using the
larger correction envelope \((1+1/(3U))^n\).
The finite replay checks 388,072 starts, with 5,214 survivors
within the word bounds. It also checks the three-date
ambiguity bound and the exact-factor-three phase count in
these examples. The asymptotic estimates above are paper proofs.
