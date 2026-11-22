# An explicit constant for counted pair coalescence

22 November 2026. This is an explicit-constant replay of the
written rate proof of Leen, with one finite integer calculation
to lower-bound a compact absorption trial. Let \(S_t(d)\) be
the probability that the shortcut Collatz histories of a Haar
source and its translate by integer \(d\) have not met with
equal odd counts by integer shortcut time \(t\ge1\). Then

\[
 S_t(d)\le\min\!\left(1,12{,}000{,}000
           \sqrt{\frac{1+\ln(1+|d|)}t}\right).
\]

For the adjacent count the same constant gives
\(S_t(1)\le\min(1,12{,}000{,}000/\sqrt t)\).
The bound is explicit and intentionally conservative.
It gives no efficient numerical onset for very rare marks.
[Leen, *Quantitative synchronization of Collatz trajectories*, v1](https://doi.org/10.5281/zenodo.23268755)

## Rational bounds on the return estimates

Use Leen's canonical level and displacement \((s,D)\),
normalized displacement \(z=D/3^s\), and the square-root
moment \(V(w)=\sqrt{|w|}\). The canonical state attaches
two trajectories at the same shortcut clock with odd-count
difference \(s\). The current base is fresh Haar conditional
on every labelled history. This gives exact fair transition
coins and exact residue proportions for any finite depth.

In his fractional moment proof at \(\alpha=1/2\),
\[
 r=(3-\sqrt3)/\sqrt2<9/10,\qquad
 a=r/\sqrt2<127/200,\qquad
 \kappa=(1+\sqrt3)/(2\sqrt2)<97/100.
\]
The rational comparisons follow from
\(173/100<\sqrt3<7/4\). Write \(W(s,z)=r^sV(z)\).
At a positive level the additive term in its one-step
drift is at most \(r^{s-1}/2\). At an even offset, only
the odd label contributes an additive term, bounded by
\(r^s/(2\sqrt2)\). At an odd offset the two contributions
sum to at most
\(r^{s-1}(1+r^2/3)/(2\sqrt2)<r^{s-1}/2\).
The multiplicative factor is at most one. An odd
departure from level zero obeys
\(\mathbb E W_1\le aV(D)+1\).

The conditional holding bound at positive level \(j\) is
\(e_j+2\), with \(e_j=1\) for odd \(j\) and
\(e_j=2+v_2(j)\) for even \(j\). The killed embedded
simple-walk Green function gives \(2\min(s,j)\) visits
in expectation, starting at level \(s>0\). The
rational replay bounds

\[
 \sum_{j\ge1}(e_j+2)(9/10)^{j-1}<43.
\]

Indeed the series has the all-integer base term
\(3/(1-r_0)\) with \(r_0=9/10\), an extra sum on
even \(j\), and one sum on multiples of \(2^k\) for
every \(k\ge1\). Adding through \(k=5\) is exact.
The remaining sum is at most
\(r_0^{63}/((1-r_0)(1-r_0^{64}))\), by filling in the
exponents from \(64\) upward. Thus the first raw
boundary return \(U\) from any positive level has
\(\mathbb E V(U)\le V(z)+43s\), by the same stopped
drift calculation. The raw return after a departure from
odd boundary offset \(D\) satisfies
\(\mathbb E V(U)\le aV(D)+44\).
Taking an even coast afterward cannot increase the
expected square-root moment.

For the positive-level return time \(R\), the stopped
interval estimate in the same paper gives
\(\Pr(R>t)\le s/H+9sH/t\) for every integer \(H>s\).
If \(s\ge\sqrt t/3\) the trivial bound suffices.
Otherwise take \(H=\lceil\sqrt t/3\rceil\) and note
that \(t>9\), since \(s\ge1\). This gives
\(\Pr(R>t)\le9s/\sqrt t\). Integrating the tail
yields \(\mathbb E(1-e^{-\lambda R})\le16s\sqrt\lambda\)
for \(0<\lambda\le1\).

## The compact boundary and its finite trial

Take the compact odd boundary to be \(V(D)\le128\),
equivalently \(|D|\le2^{14}\), together with the
absorbing zero. Up to its first entrance, the killed
odd-boundary moment has contraction
\(c=a+44/128<49/50\). For initial raw boundary
moment \(u=\mathbb E V(U)\), the sum of its
unabsorbed post-coast moments is at most \(50u\).
Thus the expected number of departures before entrance
is at most \(50u/128\), and the sum of the
corresponding expected raw-return moments is at most
\(49u\). These estimates also hold for a random
raw boundary start by conditional expectation.

For nonzero integer \(U\), its even coast has length
\(v_2(U)\le(11/10)V(U)\); the maximum of
\(m/2^{m/2}\) over positive integer \(m\) is at
\(m=3\). All coast lengths, including the initial one,
therefore have expected sum at most \(55u\).
Each departure adds one step and one return whose
Laplace cost is at most \(16\sqrt\lambda\).
Using \(1-e^{-(b+c)}\le(1-e^{-b})+(1-e^{-c})\)
before summing, the pre-compact part has expected
Laplace cost at most \(64u\sqrt\lambda\).
The proof does not require the return times to have
finite first moment.

The finite trial uses the slab
\(0\le s\le2\), \(|D|\le2^{14}3^s\).
Let \(f_0\) equal one at \((0,0)\) and zero elsewhere.
At each step replace \(f_h\) at every state by the
sum of its two forward branch values, treating exits
from the slab as zero. The absorbing state doubles.
By induction \(f_{80}/2^{80}\) is the probability
of absorption by 80 labels with no previous exit.
There are 425,987 states in the slab. The exact
minimum numerator over all 16,384 odd compact
boundary offsets is

\[
  6{,}096{,}374{,}038{,}616{,}744{,}452{,}643,
  \qquad D=-16{,}131 .
\]

This is greater than \(2^{80}/200\). The actual
unrestricted 80-label trial therefore succeeds with
probability at least \(1/200\) on each entry to this
compact boundary. The paths omitted by the slab
are not needed in the lower bound.

## Paying each recovery and the initial offset

At every physical step the normalized square-root
moment has conditional drift at most
\((97/100)V(z)+1\), and the expected increment
of \(s^2\) is at most one. These follow directly
from the six normalized branches, including odd
departures from level zero and the absorbing state.
At the end of a trial of length 80, its unconditioned
normalized moment is at most \(162\) and expected
level is less than nine. Multiplying by the failure
indicator only decreases these bounds. The first
positive-level return from the failed trial endpoint
therefore costs at most \(16\cdot9\sqrt\lambda\)
and leaves a raw boundary moment contribution
at most \(162+43\cdot9\).

Counting the 80 steps and the subsequent pre-compact
part, the trial and recovery cost at most

\[
 [80+16\cdot9+64(162+43\cdot9)]\sqrt\lambda
 =35{,}360\sqrt\lambda .
\]

The expected number of trials is at most 200 by
the geometric conditional failure estimate. Thus
the total compact-phase Laplace cost is at most
\(7{,}072{,}000\sqrt\lambda\). Starting at a
general canonical state adds at most
\((64 V(z)+2768s)\sqrt\lambda\) for its first
return and pre-compact phases.

For the adjacent pair the initial state is already
in the compact boundary. With \(\lambda=1/t\),
division by \(1-e^{-1}>5/8\) proves the claimed
adjacent bound. For an arbitrary displacement at
level zero, first run
\(b=\lceil100(1+\ln(1+|d|))\rceil\) physical
shortcut steps. Its expected normalized moment is
at most 35 and its expected level is at most
\(\sqrt b\). For \(t\ge b\) the extra Laplace
cost \(b/t\) is at most \(\sqrt{b/t}\).
Use \(b\le101(1+\ln(1+|d|))\) and the previous
general bound to obtain the stated constant.
For \(t<b\) the uncut expression exceeds one.

## A finite stable-label consequence

On an aligned dyadic source octave \([X,2X)\),
take \(1\le h\le\log_2 X\) such that
\(X>2^{2h}(B+1)\). Two starts \(v,v+d\) with
\(d\ge0\) then keep the whole ordinary merger prefix
above \(B\), if they are absorbed by shortcut time
\(h\). The exact finite survivor census on the
octave is \(S_h(d)\), since the event is periodic
modulo \(2^h\). In Leen's translation coupling,
averaging \(0\le d<q\) and paying the change of
octave endpoints gives a joint \(\ell^1\) error for
every stable label of at most

\[
 24{,}000{,}000\sqrt{\frac{1+\ln q}{h}}+\frac{q-1}{X}.
\]

Thus the spatial comparison has a completely explicit
constant and can use the available height margin in
the octave. The scalar marked clock law is still a
different estimate. The previous source's general
translation theorem gives the same rate up to constants.
[Leen, *Joint laws and local synchronization*, v1, Sections 4 and 7](https://doi.org/10.5281/zenodo.23268759)

## Verification scope

The exact standard-library replay is
`work/post_v7_research_2026-11-22_continuation/literature/check_effective_pair_trials.py`.
It checks the rational holding sum and the 80-step
integer recurrence, without simulation or external code.
The remaining bounds are paper deductions from Leen's
canonical transition and return framework. The primary
author's private Lean development was unavailable for
independent replay.
