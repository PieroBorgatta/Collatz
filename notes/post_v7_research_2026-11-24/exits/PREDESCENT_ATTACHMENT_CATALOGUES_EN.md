# Several smaller unit sources attach before the observed descent

24 November 2026. Iterating a published expanding-prefix
extension gives a finite inverse antichain of distinct
smaller original units. Their first odd intersections
with the observed orbit occur at different actual marks,
all before that orbit first descends. Common terminal
programming realizes the powers of the relative gain
at comparable physical scales and certifies convergence
of all chosen starts.
[Weaver, Paper 21 v3, Proposition 1 and Theorem 3](https://rstation.ai/problems/collatz/papers/21/v3) ·
[Fast terminal progressions](FAST_TERMINAL_PROGRESSIONS_EN.md)

## One actual attachment and its unit original

Fix a supplied finite shortcut prefix \(V\) with
every nonempty homogeneous prefix multiplier
greater than one and at least two odd departures.
Write \(L,K\) for its shortcut length and odd
count, and \(x=G b+\beta\) for its endpoint,
where \(G=3^K/2^L\). The original \(b\) can be
kept in any specified ternary unit class.

Use the notation of Weaver's expanding-prefix
extension. Write
\[
 W=(1,1,1,2,1,1,4),\quad
 P=(1,6,3,1),\quad Q=(2,1,2,5).
\]
For \(j=L+57\), select its exact dyadic refinement
on which the observed continuation from \(x\)
is \(W^jP\). The size requirement in Theorem 3
is satisfied because \(G+\beta+17=O((3/2)^L)\).
The whole extension still has every nonempty
observed prefix multiplier greater than one.

In Theorem 3 the alternative source has an
initial step of exponent \(e_j\) into
\[
 a=\frac{x+17}{2^{4j+1}}-1.
\]
Use \(a\) itself as the new original smaller
source. It is positive and odd on the exact
class, by Proposition 1. It is also a unit
because \(a\equiv2x\bmod3\) and the actual
prefix to \(x\) has at least one odd departure.
It lies below the original \(b\) since
\(G/2^{4j+1}<1\) and the affine correction is
bounded. Its actual word to the new mark is
\(1^{7j}Q\). The original and this alternative
share the same positive odd endpoint \(y\).
Their last odd exponents are respectively
one and five, so the last odd parents
differ.

The shortcut and odd count excesses of
the observed path over this alternate
path are \(s=L+4j+1\) and \(K\),
respectively. This follows because
\(W\) has total exponent eleven and
seven odds, while \(P,Q\) have totals
eleven and ten and four odds each.
The exact relative gain is
\[
 \Gamma=\frac{\Omega_y(a)}{\Omega_y(b)}
          =\frac{2^s}{3^K}=\frac{2^{4j+1}}G
          \ge 2^{3L}.
\]
The original sizes obey \(a=b/\Gamma+O(1)\)
uniformly over these stages, since
\(\beta+17=O((3/2)^L)\) and the displayed
exponent dominates that correction.

## Successive exact first attachments

Use the extended observed word \(VW^jP\)
as the supplied prefix at the next stage.
It still meets the input expansion condition.
The new \(W\) begins at an odd state, so the
previous endpoint bit is retained on the
refinement. Every earlier alternate source
and word remains actual on this refined class,
and every one follows the observed continuation
after its own merger. The exact length
recursion is \(L_{\rm next}=12L+638\),
since each extension costs \(11j+11\).
For \(J\) stages the final shortcut length
\(L_J\) is therefore at most \(C^J(L_0+1)\)
with a fixed constant.
The last stage's preceding length is a fixed
positive fraction of \(L_J\) for large \(J\).

Choose a common terminal program to one
after the last mark. All earlier marked
states exceed the original \(b\), so they
are outside the terminal cycle. A repeated
visit to such a mark before the terminal
hit would contradict convergence. If a
companion shared an earlier common odd
state with the observed orbit, the remaining
time from that state to the designated mark
would be the same on both trajectories. The
two clocks would then align with the same
shortcut offset \(s\) as at the designated
mark, making its last odd parents equal.
An observed state after the designated
mark cannot be a prior intersection either,
by the same nonrepetition. Thus the
displayed mark is the first common odd
state for the corresponding original pair.
The observed final exponent one also makes
it their first common shortcut state.
Their first common ordinary state is the
inserted even value \(2y\).

The original companions are distinct and
pairwise incomparable. A visit from one
to another before its own intersection
would force the same first intersection.
A visit after its intersection puts the
other original on the observed odd orbit,
also contrary to its nonzero first
attachment with different last parents.
Consequently they form an actual inverse
antichain after extending all of their
routes to the last marked target. Each
corresponds to the off-parent marked set
of its own target along the observed path.

## Physical scaling and the common convergent tail

With \(J\) fixed, a pure division terminal
to one is available on arbitrarily large
positive lifts by the prescribed exponent
class. To retain the power gain as \(J\)
grows, use the fast terminal progression,
so the comparison scale has bit length
\(O(L_J)\) and all sources are positive
at \(\ln b\asymp_{\varepsilon} L_J\).
At the last mark the observed state is
already odd. Append its next odd shortcut
departure and \(E\) even departures.
Write \(C'=3C+2^{L_J}\) for the resulting
numerator constant and \(N\) for its odd
count. Preserve \(b\equiv\beta_0\bmod3^m\)
by taking a fast terminal in the class
\[
 q\equiv 2^{-(L_J+1+E)}(C'+\beta_0 3^N)\pmod{3^{N+m}}.
\]
The modulus has \(\log Q=O(L_J)\) and the
terminal progression has \(\ln X=O(L_J)\).
The common tail is evaluated from the
observed state. If \(\tau_b\) is the
observed ordinary clock to one, the
companion from stage \(i\) takes exactly
\(\tau_b-s_i-K_i\) ordinary steps. Its
ordinary surplus over \(\log_2 a_i\) is
at most the observed surplus plus a
constant, because
\(\log_2\Gamma_i=s_i-K_i\log_2 3\).
The observed surplus is \(O(L_J)\)
once the terminal progression is
selected. Choosing the final division
length as a sufficiently large
multiple of \(L_J\), depending on
\(\varepsilon>0\), therefore gives
\(\tau_1(v)\le(1+\varepsilon)\log_2 v\)
from all original starts.

The same selection fits every sufficiently
large comparable physical band \([B,4RB)\),
where \(R\) is the fixed terminal band ratio.
Choose the largest \(J\) with
\(L_J\le c_\varepsilon\ln B\). The
growth bound gives \(L_J\asymp_\varepsilon
\ln B\), and the terminal affine scale
can be tuned as in the other comparable
band programs. It supplies at least
\(B^\eta\) distinct selected originals
for some fixed \(\eta>0\). Their
individual catalogues have at least
\(c\ln\ln B\) distinct pre-descent marks.
The sum of relative gains in each catalogue
is at least \(b^{\eta'}\) from its last
stage alone, for some fixed \(\eta'>0\)
depending on the input and \(\varepsilon\).
The earlier fixed-stage gains need not
grow with \(b\). This exponent is
within the ordinary-clock restriction
for pre-descent gains. Nothing in the
construction assigns an extension
to the already fixed orbit of an
arbitrary numerical source.
[Comparable terminal bands](TARGET_WINDOW_EXCLUSION_EN.md) ·
[Ordinary-clock obstruction](DYADIC_SCALE_OFF_PARENT_GAINS_EN.md)

The new deduction is the composition of the
published one-attachment refinement, its
unit repair, and the shared verified mark
and terminal program. The expanding
amplifier and its affine endpoint identities
are the cited prior work.

## Balancing the actual odd counts

The unit repair also permits an exact count repair.
In each stage choose \(j=3L+57\) instead. Starting
from the unit \(a\) above, take \(K\) successive
unit odd predecessors, each with one exponent
from \(\{1,\ldots,6\}\). Such a predecessor exists
because powers of two traverse all units modulo
nine. The complete inverse word is fixed on
the supplied cylinder and the already fixed
class of \(b\bmod3\). Indeed \(a\) is affine
in \(b\) with linear coefficient \(3^K\) times
a dyadic unit. Its residue modulo \(3^{K+1}\)
is therefore fixed. That supplies all the
digits required for \(K\) consecutive unit
tests modulo nine.

Let \(\widehat a\) be the resulting original
odd unit and let \(D\le6K\) be the summed
exponents of this prepended path. The strict
inverse height bound gives
\[
 0<\widehat a<\frac{2^D}{3^K}\,a
            < 2^{-(L+4j+1-D)}\,b .
\]
The new alternate path has \(K\) additional
odd departures, so the two actual odd counts
at their mark now agree. Its raw and ordinary
clock saving is the same integer
\(s'=L+4j+1-D\ge7L\). Thus its exact relative
gain is \(2^{s'}\). The last-parent distinction
and the first-intersection proof are unchanged.
This uses predecessors of the repaired unit
\(a\), after skipping the nonunit source in
the published construction. It does not
prepend an odd history to that nonunit.

The exact recursion is now
\(L_{\rm next}=34L+638\), so the same
iteration and common terminal choice apply.
On the selected large physical bands,
\(\widehat a=2^{-s'}b+O(\exp(C L_J))\);
the implicit additive term comes from the
finite inverse-word constants and the
smaller-source affine correction. The
original \(b\) can be made to dominate
that term on the scale \(b2^{-s'}\) by
decreasing \(c_\varepsilon\). In that case
the ordinary surplus of every \(\widehat a\)
differs from that of \(b\) by at most a
constant. Consequently the same number
of actual pre-descent attachments, power
gain, comparability and convergence claims
hold with equal physical odd counts.

An exact forward replay checked six distinct attachments
across three supplied expanding words, including three
successive marks on one observed orbit. It exercised
the length-dependent choice in the single-stage case
and bounded amplifier lengths in the multi-stage cases
to keep the replay small. Two additional examples
verify three balanced attachments, including two on
one observed path and a largest raw clock saving of
703. Every observed path stayed
above its original through its final marked target.
All fourteen original paths converged within a factor
1.1 of the ordinary halving bound. Normal and optimized
Python gave byte-identical outputs.
[Exact forward replay](verification/check_predescent_attachment_catalogues.py)
[Kernel-checked equal-count gain identity](verification/DyadicScaleGuards.lean)
