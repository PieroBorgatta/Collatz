# A later ordered return after all-clock exclusion

24 November 2026. Paper proof. The same selected original
pair can exhibit all-clock misses at a growing list of
critical marks, an exact ordered gap-two return at a later
state, and then a different-parent merger at another target.
The observed path can stay above its original source through
all these events. The original companion is always \(b-2\).
The full nearby pool still reaches one within a factor
\(1+\varepsilon\) of the ordinary halving lower bound.

## Fix the local continuation before choosing the first run

Start \(b\) on the exact observed word
\[
 (1,2)^K\,1^n\,9\,1^r\,2,\qquad r\ge11.
\]
For \(n\ge3\), the earlier cancellation calculation gives
actual positive odd states \(z,w=8z+1\) at the beginning
of the supplied suffix \(1^r2\), with equal accumulated
odd counts and the observed shortcut clock three ahead.
This relation follows from the original pair
\((b,b-2)\); it does not replace the smaller source.
[Inherited plus-cancellation formula](../../post_v7_research_2026-11-22/exits/SYNCHRONIZED_CANCELLATION_GATES_EN.md)

Write \(a=r+3\). The exact local word \(1^r2\) specifies
\(z\) modulo \(2^a\), including its terminal odd departure
bit. At the aligned raw shortcut clock just after that bit,
the two states are \(T^a(z)\) and \(T^{a+3}(8z+1)\).
All the departure bits in these expressions are fixed by
the same class of \(z\): for the companion, changing \(z\)
by \(2^a\) changes its input by \(2^{a+3}\).
Thus both current states have fixed affine expressions
with denominator \(2^a\) and leading slopes
\(3^i/2^a,3^j/2^a\). Their accumulated odd-count
difference is \(s=|i-j|\le a+3\).
The canonical offset \(C\) is an integer fixed on this
local cylinder. Since each original word has a numerator
constant at most three to its shortcut length,
\[
 |C|+3^s\le 4\cdot 9^{a+3}.
\]
For the companion the substitution \(8z+1\) contributes at
most another \(3^{a+3}\) in its numerator before division
by eight. The offset uses these constants with a factor
at most \(3^s\), giving the displayed conservative bound.
The local state and all of these quantities are independent
of \(n\) and \(K\).

If \(n\) is at least the uniform signed cutoff for \(K\),
the original companion has fewer odd departures at the
last critical mark than the observed orbit. The next
observed departure is odd, so consuming this additional
terminal bit cannot reduce its odd-count lead. The
counted pair is therefore still live at the aligned time
used here.

The selected local word can be refined without imposing
a restriction on the previous run length. The value \(z\)
at the end of the earlier fixed prefix is affine with odd
coefficient on its free dyadic lift. Consequently the
free local dyadic digits of \(z\) are available by refining
the original source. A fixed ternary class is preserved
because its modulus is odd.

## Choose a later ordered return and a merger

For the live counted pair, use Weaver's linear absorbing
word up to the last label, then use the bounded diversion
to an ordered gap two in the earlier steering lemma.
Here \(s=O(r)\) and \(\log(1+|C|)=O(r)\), so the number
of additional shortcut departures is \(O(r)\). Make the
two endpoints odd by one further parity bit. The result
is an observed \(Y\) and alternate \(Y-2\), at the same
total shortcut and odd clocks from their original sources.
[Weaver, linear absorption, Theorem 1](https://rstation.ai/problems/collatz/papers/81/v2),
[ordered diversion and endpoint bit](../../post_v7_research_2026-11-22_continuation/exits/ORDERED_RETURN_REFINEMENT_EN.md)

At that boundary also prescribe the actual observed word
\((1,1,1,8,1)\). The older plus cancellation and terminal
gate give the actual companion word \((3,4,1,1,3)\).
Both totals are twelve shortcut steps and five odd
departures. The last parents are \(z'\) and \(4z'+1\)
at the cancellation boundary, so they differ, and both
paths reach the same next odd target. This adds a later
actual off-parent arrival to the ordered return example.
[Plus cancellation and terminal gate](../../post_v7_research_2026-11-22/exits/SYNCHRONIZED_CANCELLATION_GATES_EN.md)

The complete local prefix from \(z\) through these
events has some length \(J=O(r)\), independent of the
upstream \(n\). Every observed local homogeneous prefix
multiplier is at least \(2^{-J}\). Choose \(n=O_K(r)\)
large enough that the homogeneous gain through the
first exponent nine,
\[
 g_0=(9/8)^K(3/2)^{n+1}/256,
\]
satisfies \(g_0 2^{-J}>1\) and the uniform signed cutoff
for \(K\). Every earlier prefix through cancellation
has gain greater than one as well. Exact affine
corrections from positive starts are nonnegative.
Therefore the observed trajectory stays strictly above
\(b\) through the later return and merger.

## Retain both patterns while programming convergence

For every sufficiently large target radius \(D\), choose
\(r=\lfloor c_0\log_2 D\rfloor+11\) for a sufficiently
small fixed \(c_0>0\). The entire selected finite prefix,
including the later merger and its endpoint bit, has
dyadic precision \(O_K(r)\), with asymptotic coefficient
independent of \(D\). It fits below
\(h=\lfloor\log_2(2\lfloor D/2\rfloor)\rfloor+1\)
for large \(D\). Fix it before using the quadratic
parallel absorption and fast terminal completion.

The earlier positive high marks remain the states
\(z_i,z_i-2\) for \(11\le i\le r\), and \(y,y-2\)
at the first release. The global signed guard excluding
their matched identities holds for all \(n\) beyond its
fixed cutoff. Hence all nonzero even translations
\(|d|\le D\) still miss every one of those early marks,
at every actual clock. The stronger later prefix only
adds finitely many affine comparisons before the common
terminal division and does not affect the guard. At the
later \(Y\), the original \(b-2\) reaches \(Y-2\).
It subsequently reaches the same odd target as \(b\),
through the different last parent already identified.

All the selected starts reach one. Every marked or
returned state above \(b-2\) is above the terminal cycle.
A repeated visit before the programmed hit of one would
trap the orbit in a different finite cycle. Thus the
later visits in question are first arrivals. The source
satisfies \(\ln b=O(D^2)\), and all selected starts have
ordinary clocks to one at most
\((1+\varepsilon)\log_2(b-d)\). This leaves
\(c\sqrt{\ln b}\) excluded neighbors on each side and
\(c'\ln\ln b\) distinct earlier marks along the selected
sequence.
[Quadratic parallel conditioning and signed guard](PARALLEL_NEIGHBOR_EXCLUSION_EN.md),
[single-exponential fast terminal completion](FAST_TERMINAL_PROGRESSIONS_EN.md)

An independent exact finite replay found the stated
positive return and different-parent merger in all four
selected local prefixes. It retained 60 earlier all-clock
exclusions for the original neighbor and directly checked
the actual ordinary tail and the factor 1.1 clock bound.
Normal and optimized Python runs agreed.
[Forward replay](../../../work/post_v7_research_2026-11-24/exits/check_terminal_and_late_returns.py)
