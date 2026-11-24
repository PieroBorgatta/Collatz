# Parallel synchronization and all-clock exclusion for nearby sources

24 November 2026. Paper proof. Fix any number of preceding
\((1,2)\) blocks. There are arbitrarily large positive odd sources
\(b\) with a prescribed non-descending critical segment and a
symmetric interval of nearby odd sources. Every original and
neighboring start reaches one. None of the neighbors visits any
late marked endpoint of the segment or its shift by minus two
at any clock. Each side of the excluded window can contain
\(c\sqrt{\ln b}\) odd sources, including when there are
\(c'\ln\ln b\) distinct late marks. For any fixed
\(\varepsilon>0\), all starts \(a\) in the same pool can first
reach one within \((1+\varepsilon)\log_2 a\) ordinary steps.
The factor one is the elementary halving lower bound.

## Exact conditioning after a supplied prefix

Use the shortcut map \(T(x)=x/2\) when \(x\) is even and
\(T(x)=(3x+1)/2\) when \(x\) is odd. A dyadic class modulo
\(2^p\) fixes the first \(p\) departure bits for \(b\) and for
every fixed translate \(b-d\). At clock \(p\) a member with
odd count \(j\) has value
\[
 \frac{3^j(b-d)+C_d}{2^p},\qquad 0\le C_d\le3^p.
\]
A pair ordered by its odd counts has values \(x,3^s x+C\)
with integer offset \(C\) fixed on the class. At equal
counts either orientation can be fixed, and \(s=0\).
The current base \(x\), as a function of the free
dyadic digits, is Haar on \(\mathbb Z_2\), because a lift
of \(b\) by \(2^p\) adds \(3^j\) to the chosen base.
A fixed ternary class is preserved by instead lifting
through multiples of \(2^p3^m\), with the same conclusion.
Each pair's next canonical label is fair after every
finite label history. No independence across pairs is needed.

Let \(z=C/3^s\), \(V(z)=\sqrt{|z|}\), and let \(\tau\)
be the remaining time until state and odd count both agree.
The previous explicit replay of Leen's general-state argument gives
\[
 \mathbb E_{(s,C)}(1-e^{-\lambda\tau})
 \le (7{,}072{,}000+64V(z)+2768s)\sqrt{\lambda},
 \qquad 0<\lambda\le1 .
\]
For integer \(t\ge1\), taking \(\lambda=1/t\) and using
\(1-e^{-1}>5/8\) gives
\[
 \Pr_{(s,C)}(\tau>t)\le
 \frac{C_*}{\sqrt t}\,{\bf1}_{(s,C)\ne(0,0)}
       (1+V(z)+s),\qquad C_*=12{,}000{,}000 .
\]
The constants are from the earlier rational replay and
finite 80-label trial. Equality of odd counts at a common
shortcut time implies equality of ordinary times as well.
[Leen, *Quantitative synchronization of Collatz trajectories*, v1, Sections 2–4](https://doi.org/10.5281/zenodo.23268755),
[effective constant replay](../../post_v7_research_2026-11-22_continuation/literature/EFFECTIVE_PAIR_CONSTANT_EN.md)

## Quadratic clock for an entire nearby interval

Put \(D_0=2\lfloor D/2\rfloor\) and
\(h=\lfloor\log_2D_0\rfloor+1\). The \(D_0+1\) starts
\(b-D_0,b-D_0+2,\ldots,b+D_0\) are joined by \(D_0\)
neighboring edges of difference two. Suppose the supplied
dyadic precision is at most \(h\). Choose any extension
to precision exactly \(h\). For an edge starting at \(x\),
the canonical state at time \(h\) depends only on
\(x\bmod2^h\), including all orientation choices, because
the same two affine expressions apply to every lift.
Define its nonnegative defect weight as
\[
 g_h(x)={\bf1}_{(s_h,C_h)\ne(0,0)}
         (1+V(C_h/3^{s_h})+s_h).
\]

The Haar mean of \(g_h\) for initial displacement two
is bounded by an absolute constant independently of \(h\).
First, Leen's normalized drift
\(\mathbb E[V(z_{u+1})\mid\mathcal F_u]\le .97V(z_u)+1\)
and \(V(z_0)=\sqrt2\) give \(\mathbb E V(z_h)\le35\).
Next, the conditional increment of \(s\) has mean zero
at positive levels: mixed steps move up or down with
equal probability, and shared steps hold the level.
The only positive mean increments occur at odd level-zero
departures, where the increment is one. Absorption is
retained thereafter. Thus \(\mathbb E s_h\) is the expected
number of odd level-zero departures through time \(h\).
Its supremum is finite by Leen's compact-trial proof:
the whole boundary phase counts each such departure
among its non-recovery steps, whose expected total is
finite even though the excursions themselves need not
have finite mean.

One explicit bound is \(\mathbb E s_h<60{,}000\).
At displacement two the first label changes the gap
to one or three, both in the compact set. Each reached
80-label trial accounts for at most 80 departures.
On failure its endpoint and first raw boundary return
have square-root moment contribution at most
\(162+43\cdot9=549\), with the failure indicator included.
The expected number of further odd boundary departures
before the next compact trial is at most \(50\cdot549/128\)
per reached trial. Their number of trials has mean at
most 200. Hence \(200(80+50\cdot549/128)<60{,}000\).
Take \(G_*=60{,}036\) for the Haar mean of \(g_h\).
[Leen, stopped boundary phase and compact trials, Section 4](https://doi.org/10.5281/zenodo.23268755),
[rational constants and finite trial](../../post_v7_research_2026-11-22_continuation/literature/EFFECTIVE_PAIR_CONSTANT_EN.md)

On odd \(x\), one period of \(g_h\) has \(2^{h-1}\)
entries and mean at most \(2G_*\). The \(D_0\) adjacent
edge starts in the window are consecutive odd integers.
Since \(2^{h-1}\le D_0\), padding their residue interval
to full periods costs at most a factor two. Thus in every
chosen \(h\)-bit class their total defect weight is at
most \(4G_* D_0\). The general-state conditional tail
then bounds the probability of any still-unabsorbed
edge at time \(h+t\) by \(4C_*G_*D_0/\sqrt t\).
Taking
\[
 L=h+(8C_*G_*D_0)^2
\]
leaves at least half the refinements successful.
The event is constant on classes modulo \(2^L\):
all departure bits and counts are fixed there, and
equal-state tests with equal counts are affine
identities in the remaining lift. Hence an actual
refinement yields a common state and count at clock
\(L\) for the entire interval. This is the adjacent-edge
count from Leen followed by a sum of the conditional
defect weights. It applies after any supplied precision
at most \(h\), including an arbitrary further prefix
within that budget.
[Leen, adjacent-edge count, Section 5](https://doi.org/10.5281/zenodo.23268755)

For completeness, a supplied precision \(p>h\) can be
retained with the bound
\[
 L=O\!\left(p+\ln(D+2)
        +D^2\left(1+\frac{p-h}{\sqrt h}\right)^2\right).
\]
At \(h\) the Haar square-root tail bounds the number of
unabsorbed edges by \(O(D/\sqrt h)\), by the same padded
period argument. Through the next \(p-h\) forced bits
the level of each surviving edge increases by at most
\(p-h\). Its normalized offset at \(p\) is at most
\(4(3/2)^p\), by subtracting the two affine expressions
with initial displacement two. After
\(w=\lceil100(p+1+\ln(D+2))\rceil\) free bits the normalized
square-root moment is bounded by 35, and its additional
expected level is at most \(\sqrt w\), from
\(\mathbb E[s_{u+1}^2-s_u^2\mid\mathcal F_u]\le1\).
Since \(\sqrt w=O(\sqrt h+p-h+1)\), the total expected
remaining defect weight is
\(O(D(1+(p-h)/\sqrt h))\).
Use the same remaining-time estimate and union bound.
This keeps a quadratic bound when \(p-h=O(\sqrt h)\).

## Critical marks with no matched identity at any nonzero shift

Fix \(K\ge0\). Choose \(n\ge13\) depending only on \(K\)
as specified below. Consider the actual exact word
\[
 (1,2)^K\,1^n\,9\,1^r\,2,\qquad r\ge11 .
\]
All nonempty prefixes through this segment are above \(b\).
Write \(z\) for the endpoint after exponent nine, \(z_i\)
for the state after its next \(i\) ones, and \(y\) for the
final odd endpoint. Select \(z_i,z_i-2\) for \(11\le i\le r\)
and \(y,y-2\). The earlier signed analysis excluded all
same-count arrivals at the observed clock from any fixed
finite pool, by choosing \(n\) for that pool. The following
formal evaluation eliminates large shifts without any
growth of \(n\).

Put \(q=3/2\) temporarily and
\(p_K=-5+4(8/9)^K\). It is the signed affine input to
\((1,2)^K\) giving \(-1\) at that boundary. Evaluate
the observed word as an affine expression at \(p_K\).
The ones leave \(-1\) fixed, and exponent nine sends
it formally to \(-1/256\). Set \(\alpha=255/256\).
The evaluated late marks before shifting are
\[
 \alpha q^i-1,\qquad \tfrac34\alpha q^r-\tfrac12 .
\]
They exceed two even at \(i,r=11\). Their positive
slopes are \(g_0 q^i\) and \((3/4)g_0 q^r\), where
\(g_0=(9/8)^K q^{n+1}/256>1\). Every marked affine
value at \(p_K\), including the shift by minus two,
is therefore positive and strictly below its own slope.

An affine identity from a translate \(b-d\) to a marked
endpoint would force the same odd count and shortcut clock
as the marked observed prefix. In particular the competing
word has at most \(K+9\) even departures. If
\(d\ge2^{K+10}\), its formal initial value \(p_K-d\) is
below \(-2^{K+10}\). Throughout any such formal word its
magnitude remains above two: when the magnitude is at
least one the odd affine branch cannot decrease it, and
each even branch halves it. The formal output is negative,
so it cannot agree with the marked affine value. No
actual parity assertion at the formal input is needed.
If \(d\le-6\), its formal initial value \(p_K-d>1\);
the nonnegative affine correction makes its formal
output strictly larger than its slope, again impossible.
For the remaining finite set of nonzero even shifts
take \(n\) large enough for the prior signed budget and
eight-word residual test. That test requires only the
first eleven ones after exponent nine and works for every
\(r\ge11\). Therefore one fixed \(n=n(K)\) excludes all
nonzero even translations from affine identity to any
of these marks, for every \(r\ge11\).
[Earlier finite-window signed test](../../post_v7_research_2026-11-22_continuation/exits/FINITE_NEIGHBOR_CRITICAL_OBSTRUCTION_EN.md)

At the marked odd count and shortcut clock, the observed
\(b\) is therefore the unique positive odd source for
the unshifted mark. There is no positive odd source for
the shifted mark at that pair of clocks. In fact any
other odd source has the form \(b-d\), and a numerical
equality at these two clocks would force equality of the
affine intercepts of the two actual words. This reasoning
also covers a shift \(d\) chosen from the numerical source,
since the formal test holds for every even nonzero \(d\).
An unmatched pair of clocks may still give a visit to a
particular mark. The following completion removes those
isolated coincidences while keeping the supplied prefix.

## Completion at all clocks and the growing window

Fix a ternary unit class \(\beta\bmod3^m\) for the
observed \(b\). For fixed \(r\), the supplied exact word
uses a fixed dyadic precision, including its terminal
odd bit. For growing \(r\) one can take, for sufficiently
large \(D\),
\[
 r=\left\lfloor\tfrac12\log_2D_0\right\rfloor+11.
\]
The supplied precision is at most \(h\) for all sufficiently
large \(D\), because \(K,n\) are fixed and the remaining
precision is \(r+O_K(1)\). Any compatible fixed amount of
additional dyadic precision can also be retained. The quadratic clock supplies the
common refinement and common state at time \(L=O(D^2)\).

For each \(d\ne0\), affine equality with a mark before
or at clock \(L\) has at most one isolated numerical
coincidence at each fixed clock. In the common denominator
\(2^L\), a nonzero slope difference has nonzero integer
numerator, and the difference of the affine constants is
at most \((D+4)3^L\). This bound follows from
\(0\le C_t\le3^t\), \(j\le t\) for each translated
state, and the endpoint shift \(|c|\le2\) for marks.
Equal slopes have unequal intercepts by the signed proof.
Thus all isolated coincidences are excluded once
\(b>(D+4)3^L\).

The fast terminal construction programs the next common
odd departure and a long division block to a terminal
\(q\) in a prescribed ternary class. It gives
\(b>(D+4)3^L\), \(\ln b=O_{m,\varepsilon}(L+1)\), and an
actual tail from \(q\) to one whose entire physical peak
is below \(b-2\). Every mark is above \(b-2\), and the
internal states of the division block are even. The
shortcut cycle \(1,2\) and the ordinary cycle \(1,4,2\)
are below the marks. Consequently the claimed no-visit
assertions hold at all clocks. Every start \(a=b-d\)
in the same pool, including the original \(b\), reaches
one in at most \((1+\varepsilon)\log_2 a\) ordinary
steps. Since any ordinary step reduces a positive value
by at most a factor two, this multiplicative bound can
approach the optimal factor one.
[Fast terminal progressions and size bound](FAST_TERMINAL_PROGRESSIONS_EN.md)

For fixed \(K,m,\varepsilon\) and either fixed \(r\) or
the growing \(r\) above, varying \(D\) gives an unbounded
sequence because \(b>D\). The bound \(\ln b=O(D^2)\)
gives at least \(c\sqrt{\ln b}\) excluded odd sources on
each side. In the growing case \(r\gg\ln\ln b\).
All selected marks are distinct for large \(b\):
\(z_{i+1}-z_i=(z_i+1)/2\), and
\(y-z_{r-1}=(z_r+7)/12\), \(z_r-y=(z_r-1)/4\).
Thus the total number of excluded source–mark incidences
is at least \(c'\sqrt{\ln b}\,\ln\ln b\).

One can also program the division block directly to one,
using a primitive-root exponent congruence. This gives
the same exclusions and sharp clock, with
\(\ln\ln b=O(L)\), hence the weaker radius
\(c\sqrt{\ln\ln b}\) without the fast-convergence density
input. For fixed \(D\) the elementary qualitative
construction from the previous session already gives
arbitrarily large examples in every fixed deeper dyadic
refinement. An ordered gap-two return is accessible after
choosing a different future refinement of a live pair
and a later mark. One can also retain a later ordered
return and a different-parent merger in the same family,
with the observed path above \(b\) throughout.
[Earlier direct terminal programming](../../post_v7_research_2026-11-22_continuation/exits/ALL_CLOCK_COMPANION_OBSTRUCTION_EN.md),
[later positive return in the same selected family](LATE_ORDERED_RETURN_AFTER_EXCLUSION_EN.md)

## Exact checks

A standalone local Lean check verified the negative
formal even-budget bound, the nonnegative affine
correction, and the isolated integer coincidence
bound. Its three roots use only standard axioms.
The analytic conditional clock and its application
are paper deductions.
[Lean source](verification/FormalShiftGuards.lean),
[Lean verification receipt](verification/FORMAL_SHIFT_GUARDS_RECEIPT.json)

An independent finite replay checked 3,189 adjacent
period tests and 12,800 conditional state lifts. There
were five actual pooled examples with 352 no-visit
tests at ordinary clocks. The original and all
neighbors reached one within a factor 1.1 of the
halving lower bound. A separate exact finite replay
checked 90,114 level moves and the mean departure
identity on every precision through twelve, and
1,152 large signed shift comparisons, including 576
matched-slope cases. Normal and optimized Python
gave byte-identical results.
[Pool and ordinary-orbit replay](../../../work/post_v7_research_2026-11-24/exits/check_parallel_neighbor_exclusion.py),
[signed and level replay](../../../work/post_v7_research_2026-11-24/exits/check_terminal_and_late_returns.py)
