# Restricted coalescence bounds and mixed inverse families

24 November 2026. Use the [R4 statistic and strict future test](../post_v7_research_2026-11-24_r4/README_EN.md).
Write \(h=\log_2 X\), \(L=\lceil h\rceil^2\),
\(\sigma=\log_2 3\), \(\alpha=1/\sigma=\log_3 2\), and
\(a=\log_2(3/2)=\sigma-1\). The small wall of interest is
\(Y=X^{0.173}\). Its unresolved populations are distinct
from the arithmetic examples below, which occur at wider
power walls. The statements are paper arguments. An exact
finite replay checks the mixed-word family.

The separate [premeeting-minimum bound](PREMEETING_MINIMA_EN.md)
weights floor-preserving suffixes and gives a smaller support
for surviving high meetings. The arithmetic examples here
also test the transfer from such support counts to weights.

## Reciprocal exposure after the first low label

For an arm with first label \(v\in[Y/2,Y)\) strictly before
its meeting \(m\), let \({\cal E}(v,m)\) be the sum of \(1/u\)
over its odd departures from \(v\) to \(m\), excluding the
departure from \(m\). At each clock \(d\le L\) to a fixed
\(m\), the relation \(vP=2^d m/3^j\) and
\(1\le P\le\exp({\cal E}/3)\) allow \(O(1)\) odd totals
\(j\) if \({\cal E}\le E_0\le1\). For each \(j\), the
possible labels lie in one interval of length \(O(YE_0)\).
The uniform first-label weight bound contributes
\(O(L^2X/Y)\) per label. Summing over \(d\) bounds the
population feeding \(m\) through such a suffix by
\(O(XL^3(Y^{-1}+E_0))\).

Charge pairs of this kind to the other seed and one
of its at most \(L+1\) meeting ancestors. Even across
all admissible exits, pairs with such an arm cost
\[
 O\!\left(X^2L^4(Y^{-1}+E_0)\right).
\]
At \(Y=X^{0.173}\), take \(E_0=X^{-0.172}\). This is
smaller order than the level-20 lower exponent
\(X^{1.828033181\ldots}\). Therefore both surviving
arms have larger exposure after the first labels.
The departure from the label contributes at most
\(2/Y=o(E_0)\), so each such arm must visit an odd
departure below \(2L X^{0.172}\) strictly after its
first label and before the meeting. The estimate
does not give the same deletion at \(E_0=X^{-b}\)
with \(b<2-2\gamma_*\) from level 20.
[First-label weight bound](../post_v7_research_2026-11-24_r4/EXIT_WEIGHT_EN.md#first-low-labels)

For the stronger lower exponent \(1.8751\) obtained
with Müller's external row feasibility and the stopped-flow
deduction, the same argument can use \(Y=X^{1/8}\)
and \(E_0=X^{-0.12495}\). Its cost is
\(O(X^{1.87505}L^4)\), and the corresponding
post-label odd departure is below \(2L X^{0.12495}\).
This uses the external certificate in the exponent
comparison. The deletion at \(Y=X^{0.173}\) uses
the independent local level-20 rows.
[Müller, extended residue certificate](https://doi.org/10.5281/zenodo.21643795)

## Equal inverse valuations on the two arms

Group inverse shortcut steps between odd inversions as
\(I_e(x)=(2^e x-1)/3\), with \(e-1\) inverse even edges
before the odd edge. Synchronize the two arms by the number
of completed odd inversions. Stop when either arm first
goes below \(Y\) in inverse order. Any arm from a label
below \(Y\) to a high \(m\) has such a dip, caused by an
odd inverse.

If \(m\ge\eta X\), the first inverse exponent on the odd
child arm is 1, while that on the even child arm is an
odd \(f\ge3\) with \(2^{f-1}m\le X\). The first
odd endpoints have a difference of ternary valuation
\(v_3(f-1)\), since \(m\equiv2\bmod3\).
A subsequent block of \(\ell\) equal exponents
multiplies the difference of the two endpoints by
\(2^{\sum e}/3^\ell\), so \(3^\ell\) divides its
initial difference. The two states are distinct,
since their forward paths reach \(m\) through
different children of a capped exit tree. The first
equal block therefore has length \(O_\eta(1)\).
Every later equal block has length at most \(\log_3 X\).

If there are \(B\) unequal positions, the synchronized
odd depth \(k\) at the first dip is at most
\(B+O_\eta(1)+(B-1)\log_3 X\). But an odd inverse
multiplies \(x+1\) by at least \(2/3\), and even inverses
increase it, so
\[
k\ge\log_{3/2}((m+1)/(Y+1)).
\]
At \(Y=X^{0.173}\) this excludes \(B\le3\).
For \(k\gg h^2\) it forces \(B\gg h\).

There is a sharper bound when both first inverse dips
have the same odd depth. Their endpoints lie in
\([(2Y-1)/3,Y)\). The corrections through those capped
prefixes are \(1+O(L/Y)\), so the ratio of the endpoints
is \(2^{d_1-d_2}(1+O(L/Y))\), with \(d_i\) the two
shortcut clocks at that depth. Since the endpoints
have ratio strictly between \(1/2\) and 2, with a fixed
margin for large \(Y\), the clocks agree. Their
difference is \(O(L)\). A terminal equal block
of length \(\ell\) would make this nonzero difference
a multiple of \(2^{\sum e}\), and thus
\(\ell=O(\log L)\).

On any equal block, if \(M\) is the larger starting
height plus one, its length satisfies \(3^\ell\le M\).
The larger height plus one at the end is at least
\(M(2/3)^\ell\ge M^\alpha\). Each unequal step
reduces that size by at most \(2/3\). If \(B\le5\),
the first and last equal blocks cost at most a
power of \(\log X\), and there are at most three
interior equal blocks. The final maximum is then
\(\gg_\eta X^{\alpha^3}/(\log X)^C\gg Y\).
Hence simultaneous first dips at the small wall
require at least six unequal positions.
At \(Y=X^{1/8}\), the same argument excludes six
unequal positions, since \(\alpha^4>1/8\). Thus
at least seven are needed for simultaneous dips
at that wall.

The same argument admits a clock-sensitive version
even with different depths to the two dips. Call
an equal block balanced if the cumulative shortcut
clocks at its entrance agree. At its entrance let
\(M\) be the smaller height plus one. The ratio of
the heights is \(1+O(L/Y)\), and their difference
is \(O(LM/Y)\). Divisibility of that difference
shows that a balanced block ends at smaller shifted
height at least \(c M^\alpha(Y/L)^{1-\alpha}\).
If every unbalanced equal block has length
\(O(\log\log X)\), each combined block and following
unequal step gives a lower bound
\(\alpha\log(M/Y)-O(\log h)\) for the new log ratio.
Iteration from \(M\asymp_\eta X\) to the first dip
forces
\[
 B\ge\frac{\log h-\log\log h-O(1)}{|\log\alpha|}.
\]
Thus a bounded number of changes is possible only
if some equal block is long while the cumulative
shortcut clocks differ. This restriction uses the
odd-inverse grouping. It differs from the Hamming
and edit tests on complete shortcut words.

A clock imbalance of one can already change the
length of a common block. The two initial grouped
words \((1,2)\) and \((3,1)\) are simultaneously
legal at \(m\equiv2\bmod9\). Their endpoints \(y,x\)
satisfy \(y+1=2(4m+1)/9\) and \(x+1=2(y+1)\).
This exact shifted ratio persists through a common
block of exponent-one inverses. Impose
\(3^{r+2}\mid 4m+1\) and \(m\equiv-1\bmod256\)
in a high-band interval for \(m\), with
\(r=\log_3 X+O_\eta(1)\) and CRT step smaller than
the interval. The two initial words go through
different children, stay at or below \(4m\), and
can be followed by \(r\) such common inverses.
The shared future exceeds \(4X\). At a wider fixed
wall \(Y=X^\tau\), \(\alpha<\tau<1\), each arm dips
after a linear number of these common inverses,
with just the two initial mismatches through the
first dip. The dips occur at different odd depths.
[Related finite capped continuations](../post_v7_research_2026-11-24_r4/PROOFS_EN.md#high-meetings-and-bounds-on-their-pair-weights)

### A Subspace Theorem bound for almost aligned clocks

Suppose both inverse dips first occur at the same odd
depth, and compare the interior equal-exponent blocks.
With \(B=6\) at \(\tau=0.173\), four interior blocks must
have lengths of order \(h\). With \(B=7\) at either
\(\tau=1/8\) or \(0.131\), all five must have that size.
Indeed one can pass to limits of every block length
divided by \(h\). An interior block of limiting length
zero costs only \(X^{o(1)}\) in height, leaving at most
three or four height powers \(\alpha\), respectively.
The resulting lower height exponent exceeds \(\tau\).
Write \(p=4\) or \(5\) for the number of interior blocks
in these minimal cases.

The following excludes these cases if at each interior
block entrance the two accumulated shortcut clocks differ
by at most \(\epsilon h\), with \(\epsilon=1/1000\).
Write \(j_i\) for the accumulated odd depth,
\(d_i\) for the larger shortcut clock, and \(\delta_i\)
for the absolute clock difference. Write \(M_i\) for the
larger height plus one and \(\ell_i\) for the block length
in odd inversions. All clocks used here are \(O(h)\).
There are a fixed number of blocks with \(\ell_i\le\log_3 X\),
and the height cap and affine correction bound give
\(d_i\le\sigma j_i+O_\eta(1)\).

The absolute difference at the entrance is \(3^{\ell_i}q_i>0\).
For an unbalanced block put \(c_i=1-2^{-\delta_i}\). The
two forward correction products from the entrance to
\(m\) are \(1+O(L/Y)\), since no state has dipped yet.
The two homogeneous derivatives therefore give
\[
 A_i=\frac{3^{j_i+\ell_i}q_i}{2^{d_i}c_i}
        =m(1+O(L/Y)).
\]
At the following mismatch, let \(x,y\) be the states
immediately before its grouped odd inversions with
distinct exponents \(e,f\). Their next difference is
\((2^e(x-y)+(2^e-2^f)y)/3\). Both current states are
units because their next odd inversion is legal.
If the succeeding equal block is long, cancellation
requires \(v_3(x-y)=v_3(2^e-2^f)=O(\log h)\), by
lifting the exponent in \(2^{|e-f|}-1\).
Thus \(v_3(q_i)=O(\log h)\) for every nonfinal interior
block. Also \(v_3(c_i)=O(\log h)\). In each selection
of unbalanced blocks, the successive ternary valuations
of \(A_i\) differ by at least the next selected block
length minus \(O(\log h)\). The gaps tend to infinity.

Fix a subset \(I\) of \(s\ge2\) unbalanced blocks and multiply
all its \(A_i\) by a common denominator \(D\) to give
integers \(z_i\). At the places \(S=\{\infty,2,3\}\),
one can use \(|D|_S\le X^{s\epsilon}\), from the factors
\(2^{\delta_i}-1\). The height of the integer vector is
polynomial in \(X\) because the clocks are \(O(h)\).
Use the coordinate forms at 2 and 3. At the real place
use one coordinate and its differences from the rest.
The product of all form values is
\[
 \ll (L/Y)^{s-1}X^{s^2\epsilon}\prod_{i\in I}q_i.
\]
This follows by factoring out each real \(z_i\), applying
the displayed approximation to each difference form, and
cancelling the powers of 2 and 3 in the product over the
three places. An extra denominator \(2^{\delta_i}-1\) only
decreases \(|A_i|_S\), and the loss from making the vector
integral is already included. Dividing out the coordinate
gcd cannot increase the form product. If the product has
a strict negative power of \(X\), the \(p\)-adic Subspace
Theorem puts these vectors in finitely many proper rational
subspaces. This contradicts the separating ternary
valuations, since every fixed nonzero rational linear
relation would have a unique term of least valuation.
[Schlickewei's theorem as stated by Evertse, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf)

Along a subsequence write \(g_i=\lim\log_X M_i\) and
\(u_i=g_i-\sigma\lim(\ell_i/h)\). Then \(u_i\ge0\), and
the preceding argument gives
\(\sum_{i\in I}u_i\ge(s-1)\tau-s^2\epsilon\), using
\(q_i\le M_i/3^{\ell_i}\). A balanced block directly
gives \(u_i\ge\tau\) by the sharper difference bound.
Apply the subset estimate to the indices with \(u_i<\tau\)
to get \(\sum_i(\tau-u_i)_+\le\tau+p^2\epsilon\).
The first and last common blocks have sublinear length,
and the fixed number of mismatches has bounded height cost.
On each interior block the shifted height inequality gives
\(g_{i+1}\ge\alpha g_i+(1-\alpha)u_i\), with \(g_1=1\).
Iteration yields a terminal exponent at least
\[
 (1-\tau)\alpha^p+\tau\alpha-(1-\alpha)p^2\epsilon>\tau.
\]
For the strict comparisons substitute \(63/100<\alpha\),
verified by \(3^{63}<2^{100}\). The resulting lower bounds
exceed \(0.2333\), \(0.1563\) and \(0.1595\), respectively.
Thus with the stated clock imbalance guard, the simultaneous
first dips require at least seven mismatches at \(0.173\),
or eight at \(1/8\) and \(0.131\). This is an external-input
paper deduction for a fixed number of mismatches.

With the smaller \(\epsilon=1/10000\), both thresholds
increase by one. Allow one more interior block and pass to
a subsequence of the normalized lengths. At least the
original number \(p_0\) of blocks have positive limiting
length. If all \(p_0+1\) are long the same proof applies.
Otherwise ignore the one short block in the height
recurrence. Exclude its immediately preceding long block
from the Subspace argument, since the valuation of its
\(q_i\) may no longer be small. This exclusion is needed
only if another long block follows. The remaining indices
still have separating ternary valuations, so their combined
deficit below \(\tau\) is at most \(\tau+p_0^2\epsilon\).
The excluded index costs at most \(\tau\) and its weight
in the recurrence is at most \(\alpha\), since a long
block follows it. Thus the lower exponent with one short
block is
\((1-\tau)\alpha^{p_0}+\tau\alpha^2-(1-\alpha)p_0^2\epsilon\).
With all blocks long it is
\((1-\tau)\alpha^{p_0+1}+\tau\alpha-(1-\alpha)(p_0+1)^2\epsilon\).
Substituting \(63/100\) for \(\alpha\), their respective
values exceed \((0.1983,0.1901)\), \((0.1355,0.1321)\)
and \((0.1373,0.1355)\) at the three walls. The thresholds
are therefore eight mismatches at \(0.173\) and nine at
\(1/8\) or \(0.131\), with this tighter clock guard.

### A codebook for unequal inverse exponents

Fix one source and its clock to \(m\) on the arm with
the greater odd count. Its reverse word determines all
its inverse exponents. To recover the shorter odd
word, specify its odd count \(j\le L\), the positions
among those first \(j\) exponents where it differs,
and the new exponent at each such position. Each
exponent is at most \(1+\lfloor h\rfloor\) since
its inverse doubling coast fits within \(X\).
Specify the terminal inverse even coast as well,
with at most \(1+\lfloor h\rfloor\) possible lengths.
The resulting word fixes the other source at \(m\).
This bounds the ordered population on source set
\(S\) with at most \(B\) unequal exponents by
\[
 2|S|(L+1)^2(1+\lfloor h\rfloor)
       \sum_{i=0}^{B}\binom Li(1+\lfloor h\rfloor)^i.
\]
This encoding allows a change of one exponent
whose value or effect on the complete parity word
is large. For \(B=\lfloor\beta h/\log_2h\rfloor\),
the exponent is \(1+2\beta+o(1)\) with ordinary
seeds. With first labels and their weights at
\(Y=X^\tau\) it is \(2-\tau+2\beta+o(1)\).
At \(\tau=0.173\), \(\beta=0.0005\) suffices for
the label count to be smaller order than the
level-20 lower bound.

If both shortcut clocks are already \(O(h)\),
one can also encode the new exponents by their
ordered partial sums, since their total is \(O(h)\).
Both the position choices and the exponent
choices then cost binomial coefficients with
upper index \(O(h)\). This gives only
\(X^{o(1)}\) choices when \(B=o(h)\).

The separate odd-record codebook also applies
to the suffixes of first labels. Interpret its
source set as the integer shell \([Y/2,Y)\),
then multiply by the two first-label weight
ceilings. When one suffix has at most
\(\lfloor\rho h/\log_2 h\rfloor\) strict odd
records, the resulting exponent is
\(2-\tau+3\rho+o(1)\). The value \(\rho=0.00034\)
is removable at \(\tau=0.173\). This restricts
the label suffixes themselves, since many
odd records before the first label give no
information about records after that label.
The external exponent \(1.8751\) allows
\(\beta=0.000025\) and \(\rho=0.00003\) in these
two codebooks at \(\tau=1/8\).
[Odd-floor and record codebook](PAIR_CODEBOOK_EN.md#blocks-starting-at-their-odd-floor)

## The modulus cost of jointly prescribing the two directions

Fix a physical forward word of length \(d\) from a
meeting \(m\) to a state above \(4X\). Also fix an inverse
word from \(m\) to a value below \(Y\), with \(r\) odd
inversions. The forward parity word specifies exactly one
residue class of \(m\) modulo \(2^d\), by lifting one bit
at each step. The inverse word's integrality specifies
exactly one residue modulo \(3^r\). Its final value has
formal numerator \(2^D m+c\), where \(D\) is its full
inverse clock, over denominator \(3^r\). If this is integral,
each earlier numerator is also divisible by its corresponding
power of three, since the subsequent steps multiply that
numerator by powers of two and add multiples of that power
of three. Positivity and height constraints can further
restrict the class. If a second inverse word is prescribed,
the two ternary classes must be compatible and the finer
one is used.

With \(a=\log_2(3/2)\), the shifted height \(u+1\)
increases by at most \(3/2\) at each forward tick.
During the inverse word it decreases by the factor
\(2/3\) at an odd inversion and increases at an even
inversion. Consequently the joint CRT step satisfies
\[
 2^d3^r>
 \left(\frac{4X+1}{m+1}\right)^{1/a}
 \left(\frac{m+1}{Y+1}\right)^{\sigma/a}
 =(m+1)\left(\frac{4X+1}{(Y+1)^\sigma}\right)^{1/a}.
\]
This holds at every meeting scale and admits interim
reentries in the forward word. A construction that guarantees
a representative in a window of length \(O(m+1)\) by making
its CRT step no larger than that window requires
\(Y+1\gg X^\alpha\). The inequality leaves open the use of
many compatible word classes or a special small representative
in a class with much larger modulus.

### A descent made of repeated inverse blocks

Suppose a nonempty inverse block with full length \(D\)
and \(r\) odd inversions is repeated \(n\ge2\) times on
a simple capped arm. Write \(v_i\) for the endpoints of
the successive copies. The block is affine with multiplier
\(2^D/3^r\), so
\[
 v_n-v_{n-1}=\left(\frac{2^D}{3^r}\right)^{n-1}(v_1-v_0).
\]
If the complete repetition lowers the height, all copied
endpoints strictly decrease, so
\(3^{(n-1)r}\le |v_1-v_0|<v_0+1\).
The shifted height bound for the \(nr\) odd inversions
then gives
\[
 v_n+1\ge(v_0+1)^{(n\alpha-1)/(n-1)}.
\]
The same bound is immediate if the endpoint rises.
A complete descent from \(m\asymp X\) to either narrow
wall cannot therefore consist of a single repeated
inverse block, even when its period depends on \(X\).
For a fixed number of successive repeated blocks the
height exponents multiply. In particular, three blocks
whose repetitions each tend to infinity cannot reach
\(X^{0.173}\), and four such blocks cannot reach
\(X^{1/8}\). This argument allows different blocks on
one arm and uses only divisibility and height.

## A fixed rational comparison and its clock cost

Let a high meeting \(m\ge\eta X\) satisfy
\(m\equiv q\bmod3^r\) for a fixed rational
\(q=-A/D<0\), \(3\nmid D\). The congruence means
\(3^r\mid Dm+A\). Through the first \(r\) odd inverses
on each arm, replay the same word on \(q\). The
shadow values \(q_i\) remain negative and have
denominator dividing \(D\). Indeed, if \(x_i\) is
the physical value, the exact relation is
\[
 x_i-q_i=\lambda_i(m-q),\qquad
 \lambda_i=2^{d_i}/3^{j_i}.
\]
Here \(d_i\) is the full shortcut clock and \(j_i\)
the odd inverse clock, so \(Dq_i\) is integral
for \(j_i\le r\).

If \(D\) is odd, the shortcut map on rationals
with odd denominator uses the numerator parity
and is deterministic. The two inverse children
of \(q\), when present, are distinct, since their
equality would require \(q=-1/4\).
At most one lies on a cycle through \(q\).
The other arm's shadow is nonrepeating, since
a repeated vertex would put \(q\) on that
cycle and require the cycle child at the first tick.
Write \(n_i=-Dq_i\), distinct positive integers
on this arm. An inverse even edge doubles \(n_i\),
while an inverse odd edge sends it to \((2n_i+D)/3\).
Hence \(n_i=\lambda_i A P_i\), with
\[
 P_i=\prod_{\text{odd inverse edges}}
       (1+D/(2n_{\rm parent}))
 \le \exp\!\left(\tfrac D2(1+\ln(L+1))\right).
\]
The inequality follows by summing reciprocals of
distinct positive integers. In particular
\(\lambda_i\gg_q (L+1)^{-D/2}\), and
\(x_i=\lambda_i(m+A/D-AP_i/D)\gg_{\eta,q} X/(L+1)^{D/2}\).
After its first \(r\) odd inverses, this arm has
spent at least \(\sigma r-O_q(\log h)\) shortcut
ticks and remains at this height. Reaching
the small wall then needs at least
\(((1-0.173)/a)h-O_q(\log h)\) more ticks.
At \(r=\log_3 X+O(1)\) the total lower
coefficient is \(2.4137658\ldots\) in units of \(h\).
For a wall \(X^{1/8}\), the coefficient is
\(1+(7/8)/a=2.4958223\ldots\).

The same conclusion holds for a fixed positive
\(q\) with odd denominator. On any positive
shadow portion \(q_i\le\lambda_i q\) and
\(q_i\ge1/D\), so \(\lambda_i\ge1/(Dq)\).
Once a shadow turns negative it stays negative
in inverse order. The crossing is an odd inverse
from a positive value below \(1/2\). The negative
tail is nonrepeating, as no negative rational
cycle can reach a positive rational through
the deterministic forward map. Its reciprocal
product gives the same polylogarithmic lower
bound on its derivative. The zero comparison
admits only even inverse edges. If \(D\) is
even, first remove at most \(v_2(D)\) inverse
ticks to get odd-denominator shadow anchors.
Both anchors would need to be negative cyclic
states for simultaneous polynomial contraction.
The example \(q=-1/4\) has
\(E(q)=O(q)=-1/2\). Another inverse even edge
gives the negative fixed point \(-1\) on both
arms. Here \(E(x)=2x\) and \(O(x)=(2x-1)/3\).

Full congruence with any fixed \(q\) through
a dip to \(X^{0.173}\) is already impossible
for either arm, by \(3^r\le |Dm-Dq|\ll X\)
and the minimum odd depth to that wall.
The extra clock deduction applies to partial
agreement up to the available ternary depth.

## Rich mixed-word pairs at wider power walls

Fix \(0<\eta<1/4\) and \(\alpha<\tau<1\).
Choose \(\alpha<\zeta<\min(\tau,1-a/4)\) and put
\(Y=X^\tau\), \(Z=X^\zeta\).
For every sufficiently large real \(X\), there are
rich ordered pairs in one strict admissible exit
with \(m\ge\eta X\) and the following simultaneous
properties.

- Both actual first labels below \(Y\) are followed
  by an odd departure below \(Z\) before \(m\).
- Both arms have \(\Omega(\log X)\) odd records.
- The two full parity words have
  \(\Omega(\log X)\) right-aligned Hamming differences,
  mismatch runs and edit distance. The first-label
  suffix words also have these edit and mismatch properties.

All three statements are arithmetic. The analytic
variant at the end separately improves the population.
The coding comparisons use the tests in the
[pair codebook note](PAIR_CODEBOOK_EN.md).

### Two fixed periodic shadows

Choose a large fixed integer \(K\), with
\((1+8/K)/\sigma<\zeta\). Let
\[
 A={\tt O}{\tt E}^{7}{\tt O}^{K-1}{\tt E},\qquad
 B={\tt EEOOOEOEEEE}{\tt O}^{K-4}{\tt E}.
\]
These parity words contain \(K\) odds and eight evens
each. In the shifted coordinate \(s=x+1\), an even
step sends \(s\) to \((s+1)/2\), and an odd step sends
it to \(3s/2\). With \(D=3^K-2^{K+8}>0\),
the two affine fixed points in shifted coordinates are
\[
 Q_A=-\frac{(254/3)3^K+128\,2^K}{D},\qquad
 Q_B=-\frac{(251/9)3^K+128\,2^K}{D}.
\]
The formulas follow by composing the shifted words.
Since \(D\) is odd, these are actual rational
cycles when written back as \(x_A=Q_A-1\),
\(x_B=Q_B-1\). A formal step using the wrong
branch creates an even denominator from an odd
denominator. Every later formal step strictly
increases the power of two in an even denominator,
so the final odd denominator forces the prescribed parity.

The coefficients give \(x_A=3x_B+1\).
Thus the lift \(q=x_A/2\) has \(E(q)=x_A\)
and \(O(q)=x_B\). It is 3-integral. Its
denominator has a factor two because \(x_A\)
has odd numerator in odd denominator.
Inverting either cycle multiplies
distance to its fixed anchor by
\(g=2^{K+8}/3^K<1\). The maximum
homogeneous multiplier on either reversed cycle
is at most 2 for sufficiently large \(K\).
The first inverse edge doubles. It is followed
by at least \(K-4\) odd inverses before
the remaining even factors of total at most \(2^7\).

### Capped words through the first low labels

Take \(r=h/\sigma+O_\eta(1)\) integral with
\(256\cdot3^r\) less than the length of the
interval for \(m\) below. Choose \(m\) in
\[
 (X/5,X/4]\ \cap\ [\eta X,X/4]
\]
with \(m\equiv q\bmod3^r\) and
\(m\equiv-1\bmod256\). The CRT gives a
representative at each large \(X\).
On the even inverse side, first take \(2m\)
and then repetitions of reverse \(A\).
On the odd inverse side, start with \(O(m)\)
and repeat reverse \(B\). The actual words
are integral through \(r\) odd inverses by
the affine difference from the rational shadows.
Each formal actual state has denominator a power
of three, while that difference and its shadow
are both 3-integral.
Their prefix heights are at most \(4m\) because
each complete cycle decreases the actual root
by the affine formula with a negative fixed
point, and its intermediate homogeneous factor
is at most 2. The even arm reaches \(4m\) at
its first two inverse edges. The shared future
satisfies \(T^8(m)>4X\).

Stop each shadow arm at its first value below
\(Z\). This inverse crossing is odd and lands in
\([(2Z-1)/3,Z)\). The odd counts on the two
arms before stopping are both
\[
\frac{1-\zeta}{a-8/K}h+O_{K,\eta}(1).
\]
The fixed multiplier \(g\) determines the
number of complete cycles, and a partial cycle
changes the count by \(O_K(1)\). By the
choice of \(K\), these odd depths are below \(r\)
with a fixed linear margin. Continuing either word to its next
odd inversion shows that the actual dip endpoint is a unit
modulo three. The two odd counts exceed \(h/4\)
by \(\zeta<1-a/4\). Only \(O_{K,\eta}(1)\)
can be uncounted as low since after a fixed number
of complete cycles the upper heights are below \(X/2\).
All larger starts below use the same two stems
and first meet at \(m\).

### An expanding graft with many odd records

From either dip endpoint add two or three
doublings to get an even class-two root \(z_0\asymp Z\),
with \(z_0\ge4\) times that endpoint. At a new
class-two state \(z\), choose one of the first
two powers \(p=4^j z\) in class \(2\) or \(8\bmod9\).
Take its odd inverse \(u=(2p-1)/3\). Double this
three times if \(u\equiv1\bmod3\), and twice
if \(u\equiv2\bmod3\). The endpoint \(z'\)
is class two, satisfies \(z'>2z\) for large \(z\),
and is the largest height in its block.
The only odd source in the block is \(u=z'/8\)
or \(z'/4\). Over successive complete blocks
the odd sources strictly increase in inverse
order, since endpoint heights increase by
more than a factor of two and the two possible
ratios of endpoint to odd source differ by a
factor of two.

Stop at the first physical inverse crossing of
\(X/2\). All leaves fit within \(X\), and each
path completes \(\Omega(\log(X/Z))\) blocks
in \(O(\log X)\) total shortcut ticks, by the
uniform bounded growth factors. If an unfinished
terminal block crosses the threshold in its
initial doublings, it adds no odd source. If
it crosses in the doublings after its odd inverse,
its one odd source is larger than any from the
earlier inverse blocks, by the endpoint comparison
for that block. Thus every complete block still
gives an odd record in forward order.

The first label below \(Y\) on each forward
path is followed by the original dip below
\(Z\), since an entrance below \(Y\) from above
has height at least \(Y/2>Z\). All graft heights
between that label and the dip are \(O(Y)\).
A block with a state below \(Y\) starts below
\((3Y+1)/2\), and earlier endpoints are smaller.
The block containing the label starts above a
fixed multiple of \(Y\), since no state in a
block exceeds a fixed multiple of its start.
Thus the part of the graft after the actual
first label still contains \(\Omega(\log(Y/Z))\)
complete blocks and as many odd records.
Therefore the two actual first-label paths
still have merger cap \(H=4m\) and a shared
future strictly above \(4H\).

The cutoff construction also gives a
polynomial population. The two upper growth
bounds by root residue \(2,5,8\bmod9\)
are respectively \((16/3,32/3)\), \((64/3,128/3)\),
and \((8/3,256/3)\). Give weights
\((54/100,47/100)\) at the first two residues
and \((4/5,2/5)\) at the last. Each weight
is at most its growth bound to power \(-1/5\),
by exact fifth powers, and each row sums above
one. Normalize the rows. A full endpoint
receives at most \((z_0/z')^{1/5}\) of the
mass by telescoping the height factors. A
physical stop midway may carry all its
parent's mass, but its height is at most
\((256/3)\) times that parent. Each stopped
leaf therefore carries \(O((Z/X)^{1/5})\).
The total stopped mass is one and all
physical leaves are distinct in the actual
exit tree. This gives
\(\gg X^{(2/5)(1-\zeta)}\) ordered rich
cross pairs at one high meeting with the
three properties.

The same flow yields polynomially many different actual
first labels. Stop it first at a physical height at least
\(Y\). There are \(\gg (Y/Z)^{1/5}\) distinct stopped
nodes on each arm. From each one complete its current
block, if needed, and grow along fixed choices until a
class-two endpoint at height \(v\in[3Y,CY]\). At such
an endpoint every further graft block stays at least
\(Y\), since its smallest possible odd inverse is
\((2v-1)/3\) and successive endpoints increase.
The last state below \(Y\) in inverse order is now
the actual first label in forward order. Two different
initial stopped nodes cannot give the same label. Its
next inverse step across \(Y\) must be the doubling
edge, and the unique capped path from that crossing
back to the dip determines its first crossing of \(Y\)
in inverse order. The labels still lie in \([Y/2,Y)\).
The two sides are incomparable, since they enter \(m\)
through different children. Each label has
\(\gg (X/Y)^{1/5}\) distinct top starts from the continued
flow. With the external linear arrival bound at the
endpoint wall \(v+1\), this improves to \(\gg X/Y\) top
starts for each of these polynomially many labels.
[External linear first-label weight](../post_v7_research_2026-11-24_r4/LABEL_CONSTANT_CUT_EN.md)

### Parity differences in the common clock range

Aligned at \(m\), the branches have a common
overlap of \(\Theta(h)\) ticks in which one
parity word repeats reverse \(A\) and the
other reverse \(B\). No rotations of these
periods can agree, since their cyclic even
blocks have lengths \(7,1\) and \(3,1,4\).
Each full period has some matching positions
because \(K+8>16\), and at least one differing
position. This gives linear lower bounds on
both the Hamming count and the number of runs
of mismatches, for label suffixes and complete paths.

A common-length terminal suffix of length
\(\Theta(h)\) contains \(\Theta(h)\) occurrences
of six consecutive even bits in the first
branch and \(O_K(1)\) in the second. A single
edit changes only a bounded number of such
occurrences. Given an edit alignment of two
complete words, one can restrict it to a
specified suffix in one word and repair the
start position in the other suffix with
at most the total alignment cost. So the
same-length suffix edit distance is at most
twice the full edit distance. This gives
the linear edit lower bound for complete
paths and the actual label suffixes.

As a stronger count using external inputs,
first grow one deterministic record scaffold to an
endpoint \(v\asymp X^\kappa\) with
\(\zeta<\kappa<\tau\), then use the external
linear first-label bound at wall \(v+1\).
All earlier outer states are at least \(v+1\),
so they cannot erase the odd records on the
scaffold below \(v\). The two populations
give \(\gg X^{2(1-\kappa)}\) pairs at the
same high meeting with all three properties.
The external paths lie at or below \(X/2\)
apart from initial dyadic padding, so the
actual label-merger cap is still \(4m\).
[External linear first-label weight](../post_v7_research_2026-11-24_r4/LABEL_CONSTANT_CUT_EN.md)

### The load at the last departure below the wall

On each stem let \(b\) be its first physical value below
\(Y\) in inverse order. Every grafted top start on that
side has the same last departure \(b\) below \(Y\) before
the meeting in forward order. This is compatible with the
polynomial number of actual first labels constructed above.
The elementary flow gives at least
\(\Omega(X^{(1-\zeta)/5})\) starts feeding this one \(b\)
in the admissible exit, with both the odd records and the
deep dip still present. This exceeds \((X/Y)(\log X)^C\)
for any fixed \(C\) if \(1-\tau<(1-\zeta)/5\).
The locally replayed Krasikov rows give the larger lower
load \(\Omega(X^{\gamma_*(1-\zeta)})\) without imposing
the expanding graft's record condition. They apply on the
stopped tree below \(X/2\), since a repeat there would be
incompatible with the strict common future. This is enough
to beat the flat ceiling at every fixed
\(\tau>1-\gamma_*(1-\alpha)\), by choosing \(\zeta\) close
enough to \(\alpha\).
[Local row certificate and stopped construction](../post_v7_research_2026-11-24_r4/KL_LEVEL18_EN.md)
The external linear scaffold argument improves the load
to \(\Omega(X^{1-\kappa})\) for \(\zeta<\kappa<\tau\),
which exceeds that proposed flat ceiling at every wider
wall in the construction. Controlling the support of
the last departure therefore does not give its weighted
load. In particular the \(O(L)\) proximity of last labels
at synchronized dips still needs a separate weight estimate.
[Earlier last-label bound](../post_v7_research_2026-11-24_r4/EXIT_WEIGHT_EN.md#last-low-labels-before-a-high-meeting)

### Two last labels at distance four with synchronized dips

There is an elementary example where the two heavily fed
last labels have the same clocks and odd depth from their
meeting, and differ by just four. Set
\(Y=X^{19997/20000}\) and \(Z=X^{999/1000}\).
For a word of \(d\) inverse edges with \(j\) odds, use its
affine form \((2^d x-C)/3^j\). The following words are in
inverse order. The two entries in each row act respectively
on the smaller and larger state once there are two states.

| Stage | Smaller word | Larger word | \(d,j\) | Offsets \(C\) | Gap before and after |
| --- | --- | --- | --- | --- | --- |
| From the meeting | `OEOOOOEEOEO` | `EEOOOOOEEOO` | 11, 7 | 8965, 4591 | 0, 2 |
| Repeat | `EEOOOOEOEEOOOOEOOEO` | `EOOEOEOOEOOEOEOOEOO` | 19, 12 | 1774615, 1760309 | 2, 2 |
| First dips | `EEOOOOOEOOEOEOEOOOEOEOOEOOEOO` | `EEEEEOEOEOOEOOOEOOEOOOOOOOOOO` | 29, 19 | 4791496519, 1216192475 | 2, 4 |
| Repeat deeper | `EOEOEOEOOOEEOOOEOOO` | `EEEEOOOOEOOOOOEOEOO` | 19, 12 | 1161353, 1132741 | 4, 4 |

The offsets follow from \(C\mapsto2C\) on an even inverse
and \(C\mapsto2C+3^j\) on the next odd inverse. Each gap
follows by subtracting the two affine forms. The two repeated
stages have common multiplier \(\lambda=2^{19}/3^{12}<1\).
Write \(c=2^{11}/3^7\), \(\mu=2^{29}/3^{19}\). Every
homogeneous prefix multiplier in the gap-two stage lies
between \(3\lambda/4\) and \(1024/243\), and
\(c\,(1024/243)<4\). In the first-dip stage both final
multipliers are \(\mu\), while each earlier multiplier is
at least \(\mu/\lambda\). These comparisons are exact.
Repeated affine corrections are bounded independently of
the repetition count, by the geometric sum in \(\lambda\).

Use \(p\) repetitions of the gap-two stage. Choose \(p\)
so that
\[
 m_* = \frac{(199/200)Y}{c\lambda^p\mu}
 \qquad\text{lies in } (\lambda\cdot 9X/40,9X/40].
\]
Such an integer exists for all large real \(X\), since the
adjacent values of \(m_*\) differ by the ratio \(1/\lambda\).
Take \(m\) within \(m_*/10000\) of this center. The bridge
endpoints are \(c\lambda^p\mu m+O(1)\) and differ by four,
so lie strictly below \(Y\). Each earlier vertex lies at
least \(Y\) for large \(X\). On the bridge this follows from
the factor \(1/\lambda\) over the final height, and on the
preceding repeated stage from the lower factor \(3/4\) on
its last full block's output scale, which exceeds \(\mu\).
The initial eleven edges have heights comparable to \(X\).
The two dips occur at the same odd depth \(26+12p\) and
the same clock \(40+19p\).

Then take \(q\) gap-four repetitions with
\(\lambda Z<\lambda^qY\le Z\). The two new roots have order
\(Z\) and lie below \(Z\). Enforce integrality through one
more such unused repetition to make both roots units.
Integrality of the complete smaller word is one congruence
for \(m\) modulo \(3^R\), where \(R=38+12(p+q)\). The integer
gap identity at its end forces the other word to be integral
too. The formal partial denominators are powers of three,
so final integrality forces all intermediate integrality.
Moreover
\[
 \sigma R/h=\frac{12\sigma(1-999/1000)}{12\sigma-19}+o(1)<1,
\]
by \(3^{11988}>2^{19000}\). Combine the class with
\(m\equiv-1\bmod256\). Its step is \(o(X)\), so the prescribed
window contains a representative at every sufficiently large
real \(X\). The initial and gap-two stages are capped at
\(4m\). All bridge and deeper states are \(O(Y)=o(X)\).
The two arms come from distinct children and \(T^8(m)>4X\)
because \(m>X/5\). The paths therefore first meet at \(m\)
in a single strict admissible exit. Their last labels below
\(Y\) have the same clocks, as claimed.

Apart from \(O(1)\) initial odd inversions, the two stems
lie below \(X/2\). Their low counts are
\(12(1-999/1000)h/(12\sigma-19)+O(1)>h/4\), using
\(\sigma<317/200\). Apply the elementary expanding flow
from the two unit roots of order \(Z\). It gives
\(\Omega((X/Z)^{1/5})=\Omega(X^{0.0002})\) upper-band
starts feeding each of the two close last labels, while
\(X/Y=X^{0.00015}\). The actual first labels precede the
visit below \(Z\). The same intermediate stop and stabilization
at \(Y\) give \(\Omega((Y/Z)^{1/5})\) distinct actual first
labels on each side. All clocks are still \(O(h)\). This
gives a polynomial failure of flat last-label weights
even within the synchronized case. The walls here are
wide and the construction is a paper argument. At the finite
replay \(X=2^{80000}\), the common clock is 8438 and the
common odd depth at the two last labels is 5330. The two
deterministic grafts go through the actual first-label shell
and add 122 and 125 ticks from their deep roots to the top band.
[Exact finite replay of the four stages and synchronized dips](verification/synchronized_label_replay.py)

## The external quadratic limit for unweighted label pairs

Let \(Q_w(Y,L)\) count distinct ordered incomparable
labels in \([Y/2,Y)\cap B_X(w)\) whose two meeting
clocks are at most \(L\). For any fixed
\(Y=X^\tau\), \(0<\tau<1\), the external minimum,
clock and peak laws give
\[
 \frac{\max_{w\ {\rm admissible}} Q_w(Y,L)}{Y^2}
 \longrightarrow\frac{d_*^2}{4},
\]
where \(d_*\) is the supremal density of an
unbounded full component. For the lower bound
retain labels with true minima at most a fixed
\(R\), time to the minimum at most \(L/2\),
and peak at most \(X\) up to that minimum.
The discarded late or high pre-minimum labels
cost \(o(Y)\) in the band because the clocks
are tight on their logarithmic scale and
\(X/Y\to\infty\). Fixed connectors between
the minima in an unbounded component fit
at large \(X\), meeting within \(L\) on both
arms and then reaching a common admissible
exit. Comparable retained labels contribute
at most \(2YL\), since one label is then visited
by the other within its \(L\) meeting ticks.
Send \(R\) to infinity using the tight minimum
law. The upper bound is the square of the
coarse label population.

For \(\tau>\log_2(4/3)/4\), the same limit
holds even when requiring the unique dyadic
lifts of both labels into \((X/2,X]\) to form
a rich pair. At each fixed meeting in an
unbounded component, apply the fixed-target
first-passage law to its two immediate
children. In the label shell each group has
population \(Yh_T(\mathrm{child})/2+o(Y)\)
and a typical first-hit clock
\((2/\ln(4/3)+o(1))\ln Y\), with height at
most \(X/2\) up to the child outside \(o(Y)\)
starts. The affine identity gives
\((1/\ln(4/3)+o(1))\ln Y>h/4\) odd departures
on each arm. They are all low at cap \(X\),
and dyadic lifting adds only even steps
and is injective on the label shell.
For any finite set of fixed meetings in the
component, these pair counts are disjoint
and lie in one admissible exit for large \(X\).
The external fixed-meeting density identity
\(d_c^2=2\sum_m h_T(2m)h_T(O(m))\)
gives the lower bound as the finite set
exhausts the component. The upper bound
is unchanged.

These are deductions from the cited density
inputs. Even an \(o(Y^2)\) upper bound on this
short, genuinely qualifying label population
at either \(Y=X^{0.173}\) or \(Y=X^{1/8}\)
would rule out unboundedness under the
positive predecessor-density input.
[Coarse label limit](../post_v7_research_2026-11-24_r4/EXIT_WEIGHT_EN.md#a-limit-for-the-coarse-label-bound-using-external-inputs) ·
[Clock, peak and fixed-meeting inputs](../post_v7_research_2026-11-24_r4/EXTERNAL_LIMIT_EN.md)

## Replay and the remaining scale gap

Run the checks from the project root.

~~~sh
python3 -B notes/post_v7_research_2026-11-24_r4_followup/verification/mixed_shadow_replay.py
python3 -OB notes/post_v7_research_2026-11-24_r4_followup/verification/mixed_shadow_replay.py
python3 -B notes/post_v7_research_2026-11-24_r4_followup/verification/synchronized_label_replay.py
~~~

The finite script checks \(K=64\), \(Y=X^{4/5}\) and
\(Z=X^{3/4}\), using one deterministic widening path on
each side. It checks actual rational cycle parity, the
CRT lift, the first meeting and strict gate, the physical
first labels, the deeper odd visits, richness and the
three combinatorial statistics. At \(X=2^{5000}\) the
two lengths are \(5111,5116\), low-odd counts
\(3222,3227\), and odd-record counts \(513,518\).
The Hamming count is \(1367\), with \(691\) mismatch
runs. The two complete words contain \(84,0\)
occurrences of six consecutive even departures.

The fixed rational shadow mechanism cannot itself
reach a polynomial wall smaller than \(X^\alpha\)
at a meeting of order \(X\). Its exact available
ternary precision is at most \(\log_3 X+O(1)\)
for a fixed rational lift, and each of those odd
inverses decreases the shifted height by at most
the factor \(2/3\). A smaller wall needs an additional
mixed descent beyond the shadow precision, or a
different construction of high excursions. The
paper bounds above do not estimate the total
weighted population of two such branches at
\(Y=X^{0.173}\).

There is an elementary obstruction even when the
cycle length \(K\) in this particular family moves
with \(X\). Clearing the denominator of \(q=x_A/2\)
gives the required divisibility
\[
 3^r\mid
 (6m+257)3^{K-1}-128(4m+1)2^K.
\]
In particular \(\min(r,K-1)\le\log_3(4m+1)\).
If \(r>\log_3(4m+1)\), then \(K\le\log_3 X+O(1)\).
The cleared integer is positive and
\(O(X3^K)\), yielding \(r\le2\log_3 X+O(1)\)
in all cases. The shadowed inverse portion
therefore cannot stop below order
\(X^{2\alpha-1}=X^{0.2618595\ldots}\).

The fixed-budget excursion estimate with its
external \(S\)-unit input strengthens this
particular obstruction to every fixed \(\tau<\alpha\).
At such a wall the minimum odd depth to reach
it and the bound \(r\le K+\log_3 X+O(1)\)
force \(K\gg h\). Then at most \(O(1)\) cycles
can be completed, since each has \(K\) odds
and the total available depth is \(O(K+h)\).
The eight even edges per cycle and the initial
edge give a fixed total even budget. The external
fixed-budget bound precludes the required meeting
height of order \(X\) from such a small start,
uniformly for that budget.
[Weaver, Discussion 23, equation (1)](https://rstation.ai/r/collatz/posts/23)
