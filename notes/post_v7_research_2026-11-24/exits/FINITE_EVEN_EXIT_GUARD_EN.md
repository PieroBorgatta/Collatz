# A uniform critical guard for any fixed even-departure budget

24 November 2026. Paper proof. For every prescribed finite
budget of even shortcut departures after the critical
expansion, sufficiently long initial runs exclude all
other positive odd sources at the observed odd count and
shortcut clock. The guard continues through every actual
appended word within the budget. Its length in odd steps
can be arbitrarily large across the allowed source classes.
Any named finite list of these endpoints also admits the
all-clock nearby exclusion construction.

## Statement

Fix integers \(K,H\ge0\). There are integers \(n_0,r_0\),
depending only on \(K,H\), with the following property.
Let an actual positive odd source \(b\) supply the word
\[
 (1,2)^K\,1^n\,9\,1^r\,V,\qquad n\ge n_0,\quad r\ge r_0 ,
\]
where \(V\) is any finite actual odd exponent word with
at most \(H\) even shortcut departures, meaning
\(\sum_{e\in V}(e-1)\le H\).
Consider any odd endpoint at or after the \(r_0\)-th
one of the displayed \(1^r\), through the entire supplied
suffix \(V\). At that endpoint \(y\), with its observed
shortcut clock \(A\) and odd count \(i\),

- \(b\) is the unique positive odd source that reaches
  \(y\) after exactly \(A\) shortcut ticks and \(i\)
  odd departures.
- No positive odd source reaches \(y-2\) at those two
  clock values.

The whole observed prefix is strictly above \(b\) at
each nonempty shortcut prefix. Thus this joint-clock
exclusion still holds throughout the non-descending
continuation allowed by the budget. Ordinary time for
the prescribed pair of clocks is \(A+i\).

## A fixed signed reference for all large shifts

Use \(q=3/2\), and put \(p_K=-5+4(8/9)^K\).
Formal evaluation of the observed prefix at \(p_K\)
gives \(-1\) after \((1,2)^K\) and the first \(n\)
ones, then \(x_0=-1/256\) after exponent nine.
The corresponding homogeneous slope through nine is
\[
 g_0=(9/8)^K q^{n+1}/256 .
\]
Choose \(n_0\ge13\) with \(g_0>2^H\) for every
\(n\ge n_0\).

Let \(W\) be the observed word from \(x_0\) to a
specified mark, as a list of shortcut departures.
It uses at most \(H\) even departures and at least
one odd. Its formal affine evaluation is
\(F_W(x)=G_W x+C_W\). If its \(j\)-th odd departure
is at shortcut time \(t_j\), counting \(j\) from
zero, then \(t_j\le j+H\) and
\[
 \frac{C_W}{G_W}
    =\sum_j\frac{2^{t_j}}{3^{j+1}}
    <2^H .
\]
The formal value \(F_W(x_0)\) is positive because
the first odd formal step from \(x_0\), or from any
of its halvings, is positive. Subsequent formal
steps preserve positivity. Hence both formal marks
\(F_W(x_0)\) and \(F_W(x_0)-2\) are above minus two,
and each is strictly below the full slope \(g_0G_W\).

Write any distinct positive odd rival as \(b-d\)
with nonzero even \(d\). If it reaches the mark at
the prescribed joint clocks, its affine word has
the same full slope \(g_0G_W\) and at most
\(K+8+H\) even departures. The actual numerical
equality would then also be an equality of formal
evaluations at the respective starts \(p_K\) and
\(p_K-d\). For \(d\ge2^{K+H+9}\), its formal
start is more negative than \(-2^{K+H+9}\).
An odd formal departure cannot decrease its
magnitude while the magnitude is at least one.
Only the at most \(K+8+H\) halvings can reduce it,
so its final value is below minus two. For
\(d\le-6\), its formal start exceeds one and the
nonnegative affine correction makes its output
strictly larger than the full slope. Both cases
are impossible.

## The remaining signed references

There remain only the shifts \(d=-4,-2\) and
positive even \(d<2^{K+H+9}\), a finite set depending
on \(K,H\). At the time
\[
 S=3K+n+1
\]
the actual companion from \(b-d\) has shared its first
\(S\) shortcut departure bits with signed reference
\(p_K-d\). This is the same dyadic lift as in the
earlier \(1^n9\) comparison. By choosing \(n_0\) large
enough, every one of the remaining references by
time \(S\) has either spent at least \(K+H+9\) even
departures or arrived at the fixed point \(-1\).
A signed rational with odd denominator a power of
three that does not reach \(-1\) spends arbitrarily
many even ticks. If it had only finitely many, after
the last even tick infinitely many odds would clear
the denominator and then an integer would have to
remain odd indefinitely. The only such integer is
\(-1\). Zero also makes even departures indefinitely.
The fixed shifts \(d=-4,-2\) never reach \(-1\);
for positive shifts the earlier reflected estimate
requires at least \(K+2\) evens to do so.
[Earlier signed preload bound and exact parity lift](../../post_v7_research_2026-11-22_continuation/exits/FINITE_NEIGHBOR_CRITICAL_OBSTRUCTION_EN.md)

If by time \(S\) the reference has already used
\(K+H+9\) evens, it can never match the odd count
at any of the specified raw clocks. Otherwise its
state is \(-1\), with even count \(K+m\) for some
\(2\le m\le H+8\). The actual companion state at
that time is
\[
 -1+(2^8z+1)/3^m ,
\]
where \(z\) is the observed state just after exponent
nine. Since the next \(r\) observed exponents are one,
\(z+1\) is divisible by \(2^{r+1}\). The companion
therefore shares its next \(r+9\) departure bits with
\[
 a_m=-1-255/3^m .
\]
Each \(a_m\) avoids \(-1\). For \(m\ge6\), its first
departure is even, since the numerator is even,
and its half exceeds \(-1\). The interval
\((-1,\infty)\) is preserved by both shortcut branches.
For the four smaller cases, the exact prefixes are
\[
\begin{array}{c|c|c}
 m&\text{bits}&\text{endpoint}\\ \hline
 2&0001&-5\\
 3&0101&-5\\
 4&000&-14/27\\
 5&010&-14/27
\end{array}
\]
and \(-5\) is on the signed cycle \(-5,-7,-10\).

Thus each of these finitely many \(a_m\) spends
arbitrarily many even departures. Choose \(r_0\ge11\)
such that the \(a_m\) has spent \(H+9-m\) evens by
clock \(r_0+8\) for every \(2\le m\le H+8\).
At the \(r_0\)-th observed one after exponent nine,
exactly \(S+8+r_0\) shortcut steps have elapsed.
Every small-shift companion has then spent at least
\(K+H+9\) evens, one more than the observation can
ever spend through the whole supplied suffix. The
matched odd counts are therefore impossible at
all of the specified clocks. The shift \(d=0\)
gives the observed endpoint, and cannot give its
distinct shift.

Finally, all prefixes before the exponent nine are
strictly expansive. After it, the homogeneous factor
of any remaining prefix is at least \(2^{-H}\) because
only its even departures shrink. Thus \(g_0>2^H\)
keeps the entire positive observed route above \(b\).

## Explicit cutoff growth

There is an elementary bound
\[
 n_0+r_0=O_K((H+1)g^H),\qquad g=\log_2 3.
\]
Here is a uniform estimate for each signed test. If all
denominators divide an odd integer \(Q\), set
\(P=Q\max(1,|a+1|)\). An even tick never increases
\(P\). A run of \(u\) odd ticks that starts at
\(a\ne-1\) has \(u\le\log_2 P\), since \(Q(a+1)\)
is a nonzero integer divisible by \(2^u\). The
shifted magnitude after the run is multiplied by
\((3/2)^u\); therefore the new \(P\) is at most
\(P^g\). Before the \(J\)-th even tick or arrival
at \(-1\) there are at most \(J\) such runs. It
suffices to wait
\[
 J+\left\lceil\log_2(P)\sum_{j=0}^{J-1}g^j\right\rceil.
\]
In the first signed test, \(Q=3^{2K}\) and
\(\log_2 P=O_K(H+1)\), with \(J=K+H+9\).
In the residual test, \(Q\le3^{H+8}\) and
\(\log_2 P=O(H+1)\), with \(J\le H+7\).
The extra condition \(g_0>2^H\) increases \(n_0\)
at most linearly in \(H+1\).

## Quantifiers and completion

The cutoff is uniform in the specific word \(V\).
Only its even-departure budget matters, and \(V\)
need not consist of consecutive exponent twos.
With fixed \(K,H\) and a named finite set of these
marks, complete the common nearby tail exactly as
in the parallel exclusion argument. There are no
matched affine identities. Any other equality
before the programmed drop is an isolated affine
coincidence, and the terminal path stays below the
marks. This gives arbitrarily large selected sources
in every fixed compatible deeper dyadic refinement
and any fixed ternary unit class, with all-clock
misses for a supplied finite collection of signed
nearby shifts.
[Parallel programming and quantitative times](PARALLEL_NEIGHBOR_EXCLUSION_EN.md)

For growing windows one may set
\(H=\lfloor c\ln\ln D\rfloor\) with any fixed
\(0<c<1/\ln g\) and fixed \(K\). The two signed
cutoffs are then \(o(\ln D)\). A supplied continuation
whose full precision stays below the parallel-coupling
threshold \(h=\lfloor\log_2 D_0\rfloor+1\) may be
retained, with ordinary clocks to one and source size
as in the quadratic-window theorem.

## Physical clock floor for alternate nearby visits

There is an all-sources consequence even when the
companion clock is unconstrained. Fix
\(\varepsilon>0\) and \(\Gamma\ge1\).
Suppose a named unshifted mark satisfies
\(b\le y\le b^\Gamma\), and use a nearby odd source
\(a=b-d\) with \(|d|\le b^{1-\varepsilon}\).
For \(d\ne0\), any actual visit at \(y\) or \(y-2\)
then takes at least
\[
 \log_2 b+\log_{3/2}y-O(\ln\ln b)
\]
shortcut steps and at least
\[
 \log_2 b+2\log_{3/2}y-O(\ln\ln b)
\]
ordinary steps. For \(d=0\) the same bounds apply
to a visit at \(y-2\). At comparable \(y\) the
ordinary coefficient is about \(4.419\) times
\(\log_2 b\).

To prove either bound, it is enough to consider an
arrival whose ordinary duration is \(O_\Gamma(\ln b)\):
the odd count is then logarithmic. In proving the
shortcut bound one may assume its shortcut duration
is \(O_\Gamma(\ln b)\), which also bounds the ordinary
duration by twice as much. The observed odd count
is \(O_{K,H,\Gamma}(\ln b)\), because its total
number of even departures is fixed above and its
gain through a mark of odd count \(i\) is at least
\((3/2)^i2^{-(K+8+H)}\).

The two slopes cannot match by the joint-clock
guard. The earlier high-state logarithmic form
comparison for these actual paths forces one odd
departure to be at most a fixed power of
\(\ln b\). For precision, if both paths have all odd
departures at least \(U\), the additive logarithmic
correction comparison gives
\[
 1\ll (|i-j|+1)^\kappa
  \left(\frac{|d|+2}{b}+\frac{\max(i,j)}{U}\right)
\]
for the distinct slopes, where \(j\) is the rival
odd count and one may take \(\kappa=4.116201\).
The first term is negligible at logarithmic depth.
Since the observed path stays at least \(b\), the
rival must have an odd departure \(u=O((\ln b)^{\kappa+1})\)
before hitting the mark. This holds for all sufficiently
large \(b\) in the stated cylinders, without choosing a
convergent tail.
[Earlier high-path comparison and external two-log input](../../post_v7_research_2026-11-22_continuation/exits/UNEQUAL_CLOCK_DEPTH_FLOOR_EN.md)

Both maps require at least \(\log_2(a/u)\) steps
to reach \(u\) from \(a\), because every step reduces
height by at most a factor two. The remaining segment
needs at least \(\log_{3/2}((y-1)/(u+1))\) odd
departures even for the shifted mark: \(T(x)+1\)
grows by a factor \(3/2\) on an odd shortcut tick
and does not grow on an even tick. These odd
departures use at least the same number of shortcut
ticks and twice as many ordinary ticks since both
low state and mark are odd. Adding the two segments
proves the physical clock bounds.

For the original \(b-2\), at any mark after the
displayed \(r\) ones the same argument accounts for
its compulsory early odd departures. The actual word
\((2,1)^K(3)1^{n-3}(4,1,1)\) reaches \(w=8z+1\)
with \(2K+n+1\) odds. Its next \(r+3\) shortcut
bits follow the signed cycle of \(-7\), namely the
prefix of \((101)^\infty\). Put
\[
 J_0=2K+n+1+
      \#\{\text{ones among the first }r+3
                                       \text{ bits of }(101)^\infty\}.
\]
The whole compulsory initial path remains at
least a fixed positive multiple of \(b\).
The repeated \((2,1)\) blocks and repeated raw
\(101\) blocks have homogeneous gain \(9/8\)
and a fixed positive prefix minimum. The only
other shrinking exponents in this part are three
and four, with fixed multipliers. Thus an odd
state of polylogarithmic height occurs only after
this path and has already accrued at least \(J_0\)
odd departures. In the descent to \(u\), the
nonnegative affine correction now gives shortcut
clock at least \(\log_2(a/u)+(\log_2 3)J_0\),
and ordinary clock at least
\(\log_2(a/u)+(1+\log_2 3)J_0\).
These respective extra terms can be added to the
two displayed physical lower bounds for \(b-2\).
[Exact inherited word and local lead](../../post_v7_research_2026-11-22/exits/SYNCHRONIZED_CANCELLATION_GATES_EN.md)

The joint-clock statements hold for all actual
positive sources in the exact cylinders. The stronger
all-clock statements select a further continuation.
The fixed budget is essential to this argument; it
does not cover trajectories whose even-departure
count grows without restriction after cancellation.

The independent finite replay checked 33,032 signed
references, 9,316 actual small-shift comparisons and
1,096 matched-slope large-shift comparisons for budgets
zero, one, three and five at two preloads. The two
Python modes agreed.
[Exact executable replay](../../../work/post_v7_research_2026-11-24/exits/check_even_guard_and_language.py)

Four local Lean roots separately check the even-budget
affine correction and gain bounds, every large residual
\(a_m\) with \(m\ge6\), and all four small residual
endpoints. The signed comparison from the actual
critical word, the all-slope application, and the
physical clock deductions are on paper.
[Lean source](verification/FiniteEvenResiduals.lean),
[verification receipt](verification/FINITE_EVEN_RESIDUALS_RECEIPT.json)
