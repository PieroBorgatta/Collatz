# Simultaneous actual continuations for affine companions

22 November 2026. Paper proof. A finite pool of prescribed
affine companions can be given a common actual continuation
when their slopes are products of powers of two and three.
The selected source still realizes any supplied finite
observed prefix and compatible residue classes. Each named
mark has an exact clock test for structural arrival. An
arrival with unequal raw odd counts can be programmed when
an affine source supplies the corresponding clock or count
offset.

## Common clock and count after normalization

Let \(T\) be the shortcut Collatz map. Let the fixed observed
source be \(b\) on a supplied finite dyadic cylinder. Include
it in a finite pool of affine sources
\[
 a_\nu(b)=\frac{3^{r_\nu}}{2^{s_\nu}}b+d_\nu,
 \qquad r_\nu,s_\nu\in\mathbb Z,\quad d_\nu\in\mathbb Q.
\]
Assume a compatible dyadic refinement and ternary source
class on which all \(a_\nu(b)\) are odd integers. Positivity
holds for sufficiently large members. The observed source
has \((r_\nu,s_\nu,d_\nu)=(0,0,0)\). Increase the ternary
precision \(m\) if necessary so \(m+r_\nu\ge0\) for all
\(\nu\), choosing any lift of the compatible class.

At a common reference time \(t\), take \(a_\nu\)'s state
at its actual shortcut clock \(t_\nu=t-s_\nu\), and let
\(k_\nu\) be its actual odd-departure count there. Start
with \(t\) large enough that all \(t_\nu\ge0\) and the
supplied observed bits lie before \(t\). Choose any lift
to precision \(t\) if the original dyadic precision was
smaller. The slope of the current state is
\[
 \frac{3^{k_\nu+r_\nu}}{2^t}.
\]
Changing the source lift by \(2^t3^m\) changes \(a_\nu\)
by \(2^{t_\nu}3^{m+r_\nu}\). This preserves all already
specified departure bits of that orbit and changes its
current value by the odd integer \(3^{m+r_\nu+k_\nu}\).
In particular either next parity of any chosen state can
be fixed by one more dyadic digit without disturbing the
ternary class. The counts to compare are \(k_\nu+r_\nu\).
Their differences are integers even when a count after
normalization is negative.

For two trajectories, orient the one with the smaller
count after normalization as the base \(x\). Their values
are \(x,3^s x+C\), where \(s\ge0\) is the count difference
and \(C\) is a fixed integer. At equal counts use the
smaller value as base. One simultaneous real step on each
side increments the reference time and follows the counted
transition table, since each odd step increments the
respective normalized count by one. Thus the counted
absorbing word applies from any such state. After it,
the actual values and normalized counts agree. Their
actual clocks differ by \(s_\mu-s_\nu\) as required
by the normalization. Inductively join each remaining
member to the observed reference. Already joined members
remain identical at every future reference time.
[Weaver, counted transitions and linear absorbing words](https://rstation.ai/api/v1/papers/collatz_81/versions/2/download)

## Full convergence and all-clock classification of the marks

Fix finitely many marked endpoints \(Y(b)=y_i(b)+c\)
of the supplied observed word, with even shifts \(c\).
Each \(y_i\) has odd count \(i\) and shortcut clock \(A_i\).
On a final refinement of reference precision \(L>A_i\),
all pool members have their common state at that reference
time. The next parity at time \(L\) can be chosen odd.
Program the observed source's word to this state and its
next odd step into one. The exact odd endpoint criterion
realizes the whole word by a terminal exponent in a fixed
congruence class. Large exponents give arbitrarily large
sources in the selected dyadic and ternary classes. The
common state gives every pool member the same terminal
block and positive tail to one.
[Monks, prescribed inverse word completion](https://doi.org/10.1090/S0002-9939-06-08567-4), [exact endpoint programming](ALL_CLOCK_COMPANION_OBSTRUCTION_EN.md)

At an actual clock \(u\le L-s_\nu\), the slope of the
\(\nu\)-th state is \(3^{j+r_\nu}/2^{u+s_\nu}\), with \(j\)
its actual count at that clock. It matches the mark's
slope exactly when
\[
 u=A_i-s_\nu,\qquad j=i-r_\nu.
\]
At that clock, equality of the affine intercept decides
whether there is an arrival throughout the cylinder.
A negative required clock, an impossible odd count or an
unequal intercept excludes this identity. At any other
fixed earlier clock, equality costs at most one original
source. Moving the programmed exponent sufficiently far
excludes the finitely many isolated coincidences. The
terminal block has only even intermediate values, and the
common cycle \(1,2\) is below all marks for large \(b\).
Hence every identity is visited exactly at its predicted
actual clock and every other mark is missed at all clocks.
These conclusions hold simultaneously for the finite pool,
including the observed source.

## Unequal counted gap-two returns

For example, on any supplied observed cylinder and fixed
ternary unit class, choose an affine source
\(a(b)=(b+\eta)/3\), with an integer even \(\eta\) such that
\(b+\eta\) is divisible by three. This source is odd
and is smaller than \(b\) for sufficiently large \(b\).
Instead of absorption, apply the ordered gap-two
steering to the normalized pair at a fixed initial
reference time \(L\) after the last supplied bit.
One can arrange that the pair is still live at \(L\).
For any of the finitely many possible shortcut words
of length \(L\) from \(a(b)\), absorption there could
require at most one \(\eta\): with matching normalized
slopes, intercept equality fixes the additive source shift.
Choose an \(\eta\) outside this finite set in the required
congruence class.

The ordered return then gives exact odd endpoints
\(y,y-2\) after the supplied prefix. The raw shortcut
clocks agree and \(a(b)\) has made one more odd departure,
because \(r_\nu=-1\) and \(s_\nu=0\). The exact endpoint
bit and both return words remain valid on the whole
chosen refinement. In particular the marks grow
proportionally to \(b\). This construction allows the
choice of the affine shift and imposes no source-relative
minimum on the appended words.
[Ordered return steering](ORDERED_RETURN_REFINEMENT_EN.md)

For the prescribed original \(b-2\), with unit slope,
one can instead program a gap-two arrival at fixed small
marks on every supplied cylinder. Coalesce \(b\) and
\(b-2\) at equal clocks and counts, after the supplied
prefix, and program their common next odd endpoint into
seven. This uses the terminal congruence
\(2^{L+E}7\equiv C+\beta3^{k+1}\pmod{3^{k+m+1}}\), where
\(\beta\) is the original source class, \(k\) the odd count
through time \(L\), and \(C\) the numerator constant
including the final odd departure. Its right side and
seven are ternary units. The earlier fixed-affine states
are greater than seven when the exponent is large.
Seven reaches five through the exact odd states
\(7,11,17,13,5\), with exponent word \((1,1,2,3)\).
The original observed orbit first reaches seven, and its
prescribed companion first reaches five seven shortcut
ticks and four odds later. Both roots reach one.
This gives unequal counted arrivals from the original
neighbor but keeps those marks bounded as the sources grow.
For high unbounded marks, the preceding depth results
give an obstruction to an unequal-clock return while
both paths stay high.
[Depth and height conditions](UNEQUAL_CLOCK_DEPTH_FLOOR_EN.md)
