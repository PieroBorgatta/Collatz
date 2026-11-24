# A growing interval of excluded target values

24 November 2026. The critical fixed even-budget guard
isolates an entire interval of odd targets at the
prescribed paired clock. Programming a common terminal
then makes every nearby original source miss every target
in these intervals, at all clocks. The target intervals
can grow at a power of the source bit length while both
sides of the original source window grow at a square root
of that bit length.
[Uniform fixed even-budget guard](FINITE_EVEN_EXIT_GUARD_EN.md) ·
[Parallel absorption and completion](PARALLEL_NEIGHBOR_EXCLUSION_EN.md)

## An interval containing exactly one matched arrival

Fix integers \(K,H\ge0\). Use the actual supplied word
\((1,2)^K1^n9 1^rV\) and both signed cutoffs from the
fixed-budget guard, increasing \(n_0\) if necessary so the
gain \(g_0\) through the critical exponent nine satisfies
\(g_0>2^{H+1}\). The supplied suffix \(V\) can use any
sequence of at most \(H\) even shortcut departures. Let
\(y\) be a named odd mark at or after the cutoff
\(r_0\). Its shortcut clock is \(A\), its odd count is
\(i\), and its full homogeneous slope is
\(\Omega=3^i/2^A=g_0G_W\), where \(W\) is the word
after exponent nine up to this mark. Set
\(p_K=-5+4(8/9)^K\).

For any positive odd source and odd target in the interval
\[
 J_y=[(b-p_K)\Omega-2,\ (b+6)\Omega],
                                                               \tag{1}
\]
the only arrival at both prescribed clocks is the observed
arrival from \(b\) to \(y\).

In fact the observed mark has the exact affine formula
\[
 y=(b-p_K)\Omega+F_W(-1/256).
\]
The ratio \(F_W(-1/256)/G_W\) is at least
\(1/3-1/256>1/4\), because the first departure of \(W\)
is odd and the normalized offset includes its contribution
\(1/3\). It is strictly below \(2^H\), by the
even-budget offset estimate. In particular \(y\) lies
strictly inside (1). It has lower margin more than
\(G_W/4\) and upper margin more than \(\Omega/2\).
The latter uses \(p_K+6>1\) and \(g_0>2^{H+1}\).

A rival at the paired clocks has the same affine slope.
Write its original source as \(b-d\), with even \(d\).
Subtracting \((b-p_K)\Omega\) from its displayed endpoint
is the same as formally evaluating its actual branch
word at \(p_K-d\). For \(d\ge2^{K+H+9}\), the permitted
even departures cannot bring that formal start up to
minus two. For \(d\le-6\), the actual source is at
least \(b+6\) and its positive affine correction puts
its actual endpoint strictly above \((b+6)\Omega\).
All other nonzero shifts have a different counted
clock by the already uniform signed comparison.
The original source itself has only the one state
at its prescribed shortcut clock. This proves (1).

The easier symmetric selection is the set of odd
targets \(y+c\) with even \(|c|\le G_W/4\).
At the \(j\)-th consecutive one after the critical
exponent, \(G_W=(3/2)^j\). After those \(r\) ones and
any bounded-budget continuation,
\(G_W\ge (3/2)^r2^{-H}\), including at all its marked
odd endpoints. The interval (1) itself has length
\((p_K+6)\Omega+2\).

## Retaining all-clock misses

On any fixed supplied initial cylinder, the slopes
\(\Omega\) are fixed. Select any finite list of the
named marks and every even shift \(c\) in their
symmetric selections. The full interior and all odd
targets of (1) can also be selected, since their shifts
relative to \(y\) range through a fixed finite set
on the cylinder. Let \(C_0\) be the largest selected
absolute shift. Take the odd original pool
\(b-D_0,b-D_0+2,\ldots,b+D_0\), where
\(D_0=2\lfloor D/2\rfloor\), and synchronize it at
shortcut clock \(L\) with equal counts after all named
marks.

Every earlier affine comparison with a shifted mark
has either identical slopes or a nonzero slope
difference. In the first case the paired clock
and (1) force a different intercept, with the
one allowed comparison of \(b\) at its own mark.
In the second case, all such positive integer
coincidences satisfy
\[
 b\le(D+C_0+2)3^L.
\]
Indeed the common denominator \(2^L\) gives a
nonzero integral slope difference numerator. The
two word correction numerators are at most \(3^L\)
each, and the original translation and the marked
shift contribute at most \(D3^L\) and \(C_0 3^L\).
There is no additional cost proportional to the
number of tested targets. The same threshold clears
them all. Moreover \(C_0=O(3^L)\), since each
target slope uses a prefix of length at most \(L\).

Use the fast terminal construction with
\(\lceil\log_2(D+C_0+4)\rceil\) in place of the
original size allowance. The bit length of the
selected \(b\) is still
\(O_{m,\varepsilon}(L+\ln(D+2)+1)\) for any fixed
ternary class modulo \(3^m\). All targets in (1)
are above \(b-2\) because
\(\Omega>2\), and the entire final tail stays below
\(b-2\). The inserted states of the long division
block are even, as are the ordinary states omitted
by the shortcut map. Therefore every nonzero
source translate misses every named odd target
at every ordinary clock. The original source
misses every selected nonzero target shift. Every
original source first reaches one in at most
\((1+\varepsilon)\log_2(b-d)\) ordinary steps.
[Single-exponential terminal completion](FAST_TERMINAL_PROGRESSIONS_EN.md)

The same construction can require every nearby
trajectory to pass from below to above every
excluded interval in a shared positive ascent.
After coalescence, write its shared slope as
\(\omega=3^k/2^L\). Prescribe even departures until
the new slope is at most \(\Omega_{\min}/4\), where
\(\Omega_{\min}\) is the minimum of the named mark
slopes. Then prescribe enough odd departures
to raise the slope to at least \(4\Omega_{\max}\),
and choose the final state odd. The full addition
uses \(O(L)\) free bits because all named slopes
and \(\omega\) have logarithms of absolute size
\(O(L)\). This makes the common ascent an exact
consecutive exponent-one run. Use the enlarged
length in the affine exception and terminal
size thresholds. Its affine corrections are
then smaller than \(b/2\), so the first odd state
of the new run is below every target window and
its last odd state above every target window.
The fresh part is strictly after all named
clocks and creates no new matched slopes.
Thus a pair of consecutive odd states of the
common ascent straddles each excluded interval.
The source-size and terminal-clock orders are
the same as before this addition.

## Two quantitative regimes

For the first regime take \(V\) empty and fix
\(K,n\) above the valid cutoffs. Write
\(h=\lfloor\log_2 D_0\rfloor+1\). Choose
\(r=h-(3K+n+10)\) for large \(D\), so the
supplied observed word including its final odd bit
uses precision at most \(h\). The quadratic
parallel absorption gives \(L=O(D^2)\). With
\(\lambda=\log_2(3/2)\), the last marked window
contains at least \(cD^\lambda\) odd states.
The construction hence gives, on an unbounded
sequence of \(b\),
\[
 \text{excluded original neighbors on each side}
    \ \ge c\sqrt{\ln b},\qquad
 \text{odd targets in the last window}
    \ \ge c(\ln b)^{\lambda/2}.
\]
The product gives at least
\(c(\ln b)^{(\log_2 3)/2}\) excluded source-target
incidences in that one rectangle. There are
also \(\gg\ln\ln b\) earlier disjoint marked
windows since consecutive one steps separate
their centers by a fixed fraction of the earlier
state, whereas the widths are a fraction
\(O(1/b)\) of their centers. A later positive
ordered return is still available by reserving
a sufficiently large fixed multiple of \(r\)
in the supplied precision for the existing
return gate and its pre-descent buffer. This
uses \(r\ge c_0\log_2 D\) for a smaller
positive constant \(c_0\), and gives a smaller
positive power of \(\ln b\) for target width.
[Later ordered return with the original \(b-2\)](LATE_ORDERED_RETURN_AFTER_EXCLUSION_EN.md)

The second regime allows higher initial precision \(p\)
and a narrower original source pool. Successively
join each member to the observed one by the linear
absorbing-word theorem, keeping earlier joins.
At a common reference clock \(t\ge p\) a pair
has canonical level at most \(t\) and offset
at most \((2D+3)9^t\) in absolute value. This
follows by subtracting the two exact affine
states after factoring the ratio of their
slopes. One free source bit prescribes each next
canonical base parity, because its coefficient
on the free source lift is odd. The linear
bound increases \(t+\lceil\log_2(D+4)\rceil+1\)
by a factor at most 40 at each join. There
are at most \(D_0\) joins. Consequently
\[
 L=O\bigl(40^{D_0}(p+\ln(D+2)+1)\bigr).
\]
With fixed \(D\) and \(p=r+O_{K,H}(1)\)
this gives a target interval containing at least
\(c b^\eta\) odd states for a fixed \(\eta>0\)
depending on the fixed parameters. More generally,
for each desired \(0<\alpha<1\), set
\(D_0=2\lfloor\zeta\ln r/2\rfloor\) for a
sufficiently small fixed \(\zeta>0\).
The source has \(\ln b=O(r^{1+\zeta\ln40})\).
There are at least \(c\ln\ln b\) excluded neighbors
on each side and at least
\(\exp(c(\ln b)^\alpha)\) odd targets in the
last window. For these regimes one may retain
the later ordered return as well, by choosing
its supplied word and buffer of total
precision \(O_{K,H}(r)\) before the joins.
[Weaver, linear absorbing words, Theorem 1](https://rstation.ai/problems/collatz/papers/81/v2)

## Any comparable band with an additive clock budget

For every sufficiently large radius parameter \(D\)
in the quadratic regime, the shared ascent and
all earlier guards use a prefix of length
\(L'=O(D^2)\). Fix a ternary source class. For
every physical scale \(B\) with
\(\ln B\ge C D^2\), for a sufficiently large
fixed \(C\), there are at least
\(c\exp(c' D^2)\) selected originals in
\([B,4RB)\) with the same source and target
window conclusions. Here \(R\) is the fixed
terminal progression band ratio. Each source
in each pool satisfies the additive bound
\[
 \tau_1(b-d)\le\log_2(b-d)+C' D^2 .
\]
Thus one can let both windows grow and
obtain a common multiplicative factor
\(1+o(1)\) by taking \(D\to\infty\)
with \(D^2=o(\ln B)\).

For this deduction take the prescribed common
counted time at least \(D^2\), as in the
quadratic bound, and choose a fixed terminal
progression band \([X,RX)\) with
\(\ln X\asymp L'\) and \(Q2^h\le X^{1/2}\).
Here \(Q\) is its odd modulus and \(h\) the
terminal comparison horizon. The terminal
lemma gives a fixed positive fraction of
that progression for whichever residue is
required. In particular there are at least
\(cX^{1/2}\) eligible terminal values. If the
common odd count in the terminal numerator
is \(N\), choose the integer total block clock
\(A\) with
\[
 2B/X\le 2^A/3^N<4B/X .
\]
The large scale inequality leaves the actual
final block with positive length and makes
all isolated-coincidence and terminal peak
guards valid. The source is
\(b=(2^Aq-C_0')/3^N\) for the fixed prefix
constant \(C_0'\). Each selected \(q\) gives
a distinct \(b\) in the desired band.
The common ordinary clock is at most
\(A+N+8\lceil\log_2(RX)\rceil\), while
\(\log_2(b-d)\ge A+\log_2 X-N\log_2 3-O(1)\).
Their difference is \(O(L')\) independently
of the chosen final division exponent.
[Quantitative terminal band selection](NEIGHBOR_EXCLUSION_BAND_COUNTS_EN.md)

## A physical clock bound for the entire target interval

The exact matched-clock claim is uniform in the
original cylinders, before selecting a completion.
For any target \(Y=y+c\in J_y\), its shift satisfies
\(|c|/y=O(1/b)\), because \(y\ge b\Omega\)
and \(|c|=O(\Omega)\). Thus the earlier
high-state logarithm comparison applies throughout
\(J_y\), including when its physical width exceeds \(b\).
Specifically, if the fixed-budget observed mark
satisfies \(b\le y\le b^\Gamma\), a nearby odd original
source \(a=b-d\), \(|d|\le b^{1-\varepsilon}\),
can reach any such odd \(Y\), aside from the one
observed arrival condition, only after at least
\[
 \log_2 b+\log_{3/2} y-O(\ln\ln b)
 \quad\hbox{shortcut steps},
\]
and at least
\[
 \log_2 b+2\log_{3/2} y-O(\ln\ln b)
 \quad\hbox{ordinary steps}.
\]
Precisely the exclusion applies to every \(d\ne0\),
and to \(d=0\) when \(Y\ne y\).
To obtain it, any faster visit would have
logarithmic odd depth and distinct slope. The
input ratio contributes \(O(|d|/b)\) and the
endpoint ratio contributes only \(O(|c|/y)\)
to the logarithmic separation. The observed path
stays high. Therefore the rival has a polylogarithmic
odd valley, costing at least \(\log_2 b-O(\ln\ln b)\)
to reach and at least the asserted additional
ascent time. For the original \(b-2\) after the full
run of \(r\) ones, the previous compulsory early
odd-departure correction applies unchanged.
[Physical clock floor and two-logarithm input](FINITE_EVEN_EXIT_GUARD_EN.md)

Three additional local Lean roots check exact
formal affine translation, both large-shift
exclusions from the closed interval, and both
mark margins. The analytic terminal selection,
the original parity-lift guard for the small
shifts, and the quantitative physical conclusions
remain paper deductions.
[Lean source](verification/TargetWindowGuards.lean) ·
[Verification receipt](verification/TARGET_WINDOW_GUARDS_RECEIPT.json)

An independent finite replay checked 20,494
small-shift counted exclusions and 56 matched-slope
large-shift comparisons. In three programmed pools,
23 full ordinary paths reach one within a factor
1.1 of the halving floor. Their shared positive
odd stages straddle all 14 intervals, and all
1,180,722,032 neighbor–odd-target incidences are
excluded by exact trajectory and interval
membership checks. The replay tests the actual
trajectory through first one, so the terminal
cycle adds no visits. It never uses the interval
claim to decide an individual finite comparison.
[Exact forward replay](../../../work/post_v7_research_2026-11-24/exits/check_target_window_exclusion.py)
