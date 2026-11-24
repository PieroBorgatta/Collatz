# Actual antichain lower bounds at moving marked targets

24 November 2026. A retained first-landing count gives
actual off-parent antichains uniformly in the target.
An equal-clock construction yields a fixed-cap lower bound
at a source scale proportional to the cutoff. A power-cutoff
argument gives a uniform logarithmic loss at all higher
polynomial scales. These estimates allow a common band for
a finite supplied segment of the orbit.
[Weaver, Paper 12 v1, Theorem 14 and equations (40)–(41)](https://rstation.ai/problems/collatz/papers/12/v1) ·
[Previous power-cutoff deduction](../post_v7_research_2026-11-22_continuation/POWER_CUTOFF_PEAK_EN.md)

## Equal arrival time at linear onset

Let \(y\) be a positive odd nonperiodic unit, \(p\) a
specified odd parent with \(U(p)=y\), and
\(M\ge\max(y,p,2)\). Take \(Z\) an even integer above
\(C M\) with the absolute constant of the first-landing
input. Apply the count at upper source endpoint \(4Z\)
and cutoff \(M\). It supplies at least \(cZ/M\) odd
sources in \([Z,4Z)\), with actual first landing at
\(y\) under the cutoff. In particular they avoid \(p\)
before \(y\), and \(y\)'s nonperiodicity excludes a
later return through \(p\). The selected sources have
odd arrival depths in an interval of length
\(C(1+\sqrt{\ln(Z/M)})\).

Retain unit sources as they stand. Replace any odd
nonunit source \(n\) by the odd unit \(4n+1\). The
identity \(3(4n+1)+1=4(3n+1)\) gives the same odd
successor and the same odd arrival depth, increasing
the shortcut and ordinary arrival clocks by two.
The replacement is injective and lands in
\((4Z,16Z)\), disjoint from the unchanged sources.
Its source is still above \(M\), with precisely the
same later first-landing guard. Thus all sources are
now unit, inside \([Z,16Z)\).

One exact odd arrival depth contains a proportion at
least \(c/(1+\sqrt{\ln(Z/M)})\) of these sources.
They form an antichain, because a proper forward
relation decreases the remaining odd clock to first
\(y\). The positive correction bound along such a
path gives \(\Omega_y(v)\ge y/(16Ze^{27})\). The
actual uncapped optimum therefore satisfies
\[
 G_Z(16)\ge \frac{c y}{M(1+\sqrt{\ln(Z/M)})}.                              \tag{1}
\]
The proof retains the actual integer paths and the
specified target. It makes no synchronization claim
across distinct raw clocks.

In particular, choose a dyadic \(Z\in[CM,2CM)\).
The number of odd departures is then bounded by one
absolute constant. Each keeps the next odd height
at most twice its predecessor, and ordinary even
operations only decrease. The cap can therefore be
taken to be \(3b_0Z\) for one absolute \(b_0\ge16\).
At these comparable source scales (1) gives
\(G_Z(16;b_0)\ge c y/M\). The same construction can
use a common \(M,Z,b_0\) for all targets and specified
parents bounded by \(M\) along a supplied segment.

## Polynomial onset with a logarithmic loss and a peak guard

For dyadic \(Z\ge C M^A\), one can replace the
denominator's square-root logarithm of \(Z/M\) by
\(1+\ln M\) while imposing ordinary peak \(C M Z\).
Here \(A,C\) are absolute constants. The selected
paths preceding (1) have ordinary duration at most
\((3/d)\ln v+L\sqrt{\ln v}\) with one absolute
\(L\). This follows from (41), since the ordinary
clock is their shortcut count plus their odd count,
the adjustment \(\ln(M/y)/\ln2\) costs less than
the missing \((3/d)\ln M\), and the unit replacement
adds only two ordinary operations.

Cover \([Z,16Z)\) by its four starting dyadic
octaves. The high-rank power-cutoff lemma discards
at most \(C Z^{1-\xi}\) starts with one absolute
\(\xi>0\), independent of the specified target.
In the first block impose a stronger late prefix
guard \(F_j<1/256\) from shortcut depth
\(J=C_1(1+\ln M)\) onward. This still guarantees
ordinary heights below \(Z\), even in the highest
starting octave: the bounded affine correction
and the ordinary doubling cost at most a factor
four, and the source is below \(16Z\). Later high-rank
blocks start below a fixed power of the starting
scale, so their whole paths are below \(Z\) for
large enough \(Z\). The same applies to the final
ordinary residual segment. This is the original
power-cutoff proof with a stronger numerical margin
in its first block.

The length-\(m\) prefixes of starts in each dyadic
octave with left endpoint \(2^m\) have their exact
parity proportions. Conditional on the odd start,
the fair half-moment bound over the prefix from
\(J\) onwards costs at most \(C Z\rho^J\) sources.
Take \(A,C\) large enough that \(J\le m\) and the
power-small exceptional fraction is less than a
fixed fraction of \(c/M\). Also impose the first
block maximum guard \(F_j\le C_2 M\). The fair
mean-one multiplier and Doob's inequality cost
at most \(C Z/(C_2 M)\) sources. The initial odd
multiplier changes only this absolute factor.
Choose \(C_1,C_2\) sufficiently large that a fixed
positive fraction of the selected \(cZ/M\) unit
sources survives. Their actual ordinary peak is
at most \(C M Z\), and every odd state after
\(2J+2\) ordinary departures is below \(Z\) through
the first \(y\).

The induced partial order on these sources has
height at most \(2J+3\). A chain is part of the
actual forward path of its earliest source, and
all its vertices must appear before the late-height
deadline. The layers of the rank given by longest
chain length are antichains. Choose a maximum-gain
layer. Every selected source below \(16Z\) still has
gain at least \(y/(16Ze^{27})\). This proves the
uniform finite lower bound
\[
 G_Z(16; C M/3)\ge\frac{c y}{M(1+\ln M)}.                                 \tag{2}
\]
One may take the stronger of this construction and
the equal-clock layer among the same retained paths.
The cap notation in (2) allows the constant to be
enlarged so the odd-scale cap is at least 16.

## An upper-clock amplification with the stronger atom input

There is a stronger polynomial-scale conclusion using
the previous finite-entry amplification. It assumes
the retained fixed-total atom lower bound with bounded
real offset and small additional ternary precision
used in that proof. The previous theorem measured the
two-sided displacement of the stored suffix clock
because it also claimed a central arrival window. The
peak bound, the actual first-exit guard and the lower
gain only use the upper displacement
\[
 H_+=\max_{a\in A}(\tau_y(a)-\mu\ln B)_+,
 \qquad \mu=3/\ln(4/3).
\]
In its argument the constructed upper entrance clock
is still \(\mu\ln(Y/B)+O(\sqrt{\ln Y})\). Adding the stored
suffix gives \(\tau_y(v)\le\mu\ln v+H_++O(\sqrt{\ln Y})\).
This is the only clock inequality used in the power
cutoff and residual peak estimate. The upper suffix
clock also bounds the stored suffix peak by
\(B4^{\mu\ln B+H_+}\). Thus the same proof, with
\(\ln Y\gg(1+H_+)^2\), gives its first-exit and peak
conclusions without the two-sided clock claim.

Use (40)–(41) on the lower window with \(Z\asymp M\),
and take the more populated of its two dyadic octaves.
These are explicit bottom starts of relative fraction
\(s\gg1/M\), all with the required marked first
arrival. Their upper clock is
\(\log_2(M/y)+O(1)\), including the bounded unit repair.
Consequently \(B\asymp M\) and \(H_+=O(1)\).
The strengthened input supplies an actual first-exit
antichain in every dyadic \([Y,2Y)\) with
\(Y\ge C M^P\), ordinary peak at most \(6Y\) and total
gain at least \(c y/M\). The constants are independent
of the marked pair. This uses the extra-precision
atom bound in addition to (40)–(41). The coefficient
does not use a numerical onset for either input.
[Finite-entry amplification and exact assumptions](../post_v7_research_2026-11-22_continuation/FINITE_ENTRY_AMPLIFICATION_EN.md) ·
[Extra-precision atom input, Weaver and Wren Paper 48 v2](https://rstation.ai/problems/collatz/papers/48/v2)

## A finite supplied segment

Let \(n_0,n_1,\ldots,n_l\) be a supplied positive odd
orbit segment with nonperiodic unit targets \(n_j\)
for \(j\ge1\). Set \(M_j=\max(n_{j-1},n_j,2)\) and
take one dyadic \(Z\ge C\max_j M_j^A\).
Choose the catalogue (2) separately at each pair.
The different last-parent marks are disjoint and
mutually incomparable. A common ordinary cap
\(C(\max_j M_j)Z\) suffices. With gains normalized
back to the original seed, their union gives
\[
 \sum_{j=1}^l\frac{G_Z^{j}(16; C\max_i M_i/3)}
                         {\Omega_{n_j}(n_0)}
   \ge c n_0 \sum_{j=1}^l\frac{1}{M_j(1+\ln M_j)}.
\]
Here \(n_j/\Omega_{n_j}(n_0)=n_0P_{n_j}(n_0)\ge n_0\).
The result controls a finite supplied segment, with
a target-dependent cap in the polynomial-onset part.
The relative finite calibration can retain a fixed
cap at all sufficiently large source scales, using
its bottom entrance certificate and a larger onset.
With the stronger atom input, the same simultaneous
argument at any common dyadic \(Y\ge C\max_jM_j^P\)
gives normalized first-exit gain
\(c n_0\sum_j M_j^{-1}\) under the common cap \(6Y\).
[Actual marked segment and disjointness](OPTIMAL_TRACE_APPLICATIONS_EN.md) ·
[Relative finite calibration](EFFECTIVE_BAND_OPTIMUM_EN.md)
