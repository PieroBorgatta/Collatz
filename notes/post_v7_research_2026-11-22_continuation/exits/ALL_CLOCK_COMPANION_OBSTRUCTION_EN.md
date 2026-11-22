# Whole-cylinder companion returns and all-clock counterfamilies

22 November 2026. Paper proof. A synchronized return identity is
necessary for an original \(b-2\) companion to hit a specified shifted
observed endpoint on its entire observed cylinder, even with an
unrestricted companion clock. When the identity fails, arbitrarily
large counterexamples occur inside every fixed dyadic refinement. The
original companion in these counterexamples reaches one by a
prescribed actual word and can be chosen to be a positive unit.

## Exact classification on a fixed finite segment

Write \(T(x)=x/2\) for even integers and \(T(x)=(3x+1)/2\) for odd
integers. Shortcut time counts departures under \(T\). For a fixed
nonempty positive-exponent word \(W\), let \(D\) denote its total
exponent and let \(b\) range over its exact observed cylinder modulo
\(2^{D+1}\), including the final odd endpoint bit. Write \(y_i(b)\)
for its \(i\)-th odd endpoint, \(D_i\) for that endpoint's shortcut
time, and \(y_0(b)=b,D_0=0\). Fix any finite list of targets
\(Y(b)=y_i(b)+d\) with fixed even shifts \(d\). These are positive
odd integers for all sufficiently large members of the cylinder.

Call such a target an identity target if the actual affine expression
for \(T^{D_i}(b-2)\) on the cylinder is identically \(Y(b)\). This
can only occur when the companion uses exactly \(i\) odd departures
at that time, by equality of slopes. In particular a merger uses
\(d=0\), and the gap-two return uses \(d=-2\).

Fix any nonempty dyadic refinement of this observed cylinder and any
ternary precision \(m\ge1\) with a fixed unit \(b\)-class \(\beta\)
modulo \(3^m\). Then there are arbitrarily large \(b\) meeting
all these congruences with the following simultaneous properties.

- The original \(b-2\) is positive odd and reaches one. When
  \(\beta\equiv1\pmod3\), it is a unit as well.
- Each identity target has its unique arrival from \(b-2\) at time
  \(D_i\), including a possible time-zero arrival.
- Every other listed target is never visited by that companion.

In particular, for any individual listed target the identity is
equivalent to an arrival for every sufficiently large unit member
of the full cylinder. It is also equivalent to the existence of any
fixed dyadic and ternary refinement with that universal arrival
property. These equivalences allow a different arrival clock for
each individual source.

**Proof.** Let \(2^L\) be the modulus of the chosen dyadic refinement,
increasing \(L\) if necessary so that \(L\ge D+1\). In that class,
the first \(L\) actual shortcut departure bits of \(a=b-2\) are fixed.
The first bit is one. Append an odd endpoint bit at time \(L\) by
encoding the \(L\) departure bits as a positive-exponent word \(U\)
whose total exponent is \(L\). Here each one starts a block and its
following zeros finish it. This exact cylinder for \(U\) refines
the specified class for \(a\) modulo \(2^L\).

Let \(k=|U|\) and let \(C_U\) be the affine numerator constant of
\(U\), so \(F_U(a)=(3^k a+C_U)/2^L\). Put \(C=3C_U+2^L\).
Choose arbitrarily large exponents \(E\) with
\[
 2^{L+E}\equiv C+(\beta-2)3^{k+1}\pmod{3^{k+m+1}},
 \qquad a_E=\frac{2^{L+E}-C}{3^{k+1}},\qquad b_E=a_E+2.
\]
The right side of the congruence is a ternary unit, since \(C\) is
a unit. Two generates the units modulo each power of three, so the
congruence has a positive exponent lift in every sufficiently late
period. For those lifts \(a_E\) is a positive odd integer with
\(a_E\equiv\beta-2\pmod{3^m}\). In particular both \(a_E,b_E\) are
units for \(\beta\equiv1\pmod3\). The formal word \(U,(E)\) from
\(a_E\) ends at one. The exact
odd endpoint criterion makes the full word actual. Thus \(b_E\) has
the chosen observed refinement and \(a_E\) reaches one immediately
after its fixed prefix and one arbitrarily long gap. This uses the
same primitive-root mechanism as the earlier programmed bridge.
[Programmed bridge](../../post_v7_research_2026-11-22/PROGRAMMED_BRANCHING_EN.md)

For each fixed \(0\le t\le L\), the actual value \(T^t(b_E-2)\)
is an affine function of \(b_E\) with slope \(3^{j_t}/2^t\),
where \(j_t\) counts the prescribed companion bits through time
\(t\). The target \(Y(b_E)\) has slope \(3^i/2^{D_i}\). Equality
of these slopes forces \(t=D_i\) and \(j_t=i\) by unique
factorization. Hence any equality at a different clock, or at the
forced clock without an identity, excludes at most one particular
\(b_E\). There are finitely many listed targets and prefix clocks,
so all such exceptions can be discarded. The intermediate states
after the odd departure at time \(L\) and before one are even,
and the subsequent shortcut cycle is \(1,2\). The listed targets
are odd and tend to infinity. This leaves exactly the claimed
arrivals and proves their uniqueness.

## Many counterexamples in a comparable range

The exact level-14 first-exit construction strengthens the same
classification to at least \(cX^{109/125}\) such members \(b\) in
\([X,C'X]\) for every sufficiently large \(X\). Here \(c,C'>0\)
may depend on the fixed observed cylinder, refinement, ternary
class and listed targets. Their original companions reach one in
\(O(\log X)\) shortcut time.

Keep the fixed companion prefix \(U\) above, and now fix an exponent
\(E\) while varying its terminal target \(q\). The formula becomes
\[
 b(q)=\frac{2^{L+E}q-C}{3^{k+1}}+2.
\]
The prescribed original ternary class requires exactly one unit
class \(q_0\bmod 3^{k+m+1}\) for \(q\). For all positive odd \(q\)
of that class and sufficiently large height, \(U,(E)\) is actual
from \(b(q)-2\) to \(q\), by the same odd endpoint criterion.
Choose \(E\) large enough that the slope of \(b(q)\) exceeds two
and that every listed target \(Y(b(q))\) has slope greater than
two as a function of \(q\). All listed targets then exceed \(2q\)
for large \(q\).

Use the short-clock portion of the actual first-exit cut at the
nonperiodic root five. It has at least \(c_1 X^{109/125}\) leaves
\(x\in(X,2X]\), prime to three, whose whole shortcut paths to
five stay at most \(2X\) and take \(O(\log X)\) ticks. From each
such leaf choose a direct odd unit ancestor
\(q=(2^j x-1)/3>x\) in the prescribed class \(q_0\). The
primitive-root congruence \(2^j x\equiv3q_0+1\pmod{3^{k+m+2}}\)
gives \(j\ge2\) bounded in terms of the fixed refinement. This
works for either parity of \(x\). The \(j\)-tick route from \(q\)
to \(x\) has peak at most \(2q\), since its first value is
\((3q+1)/2\) and subsequent states are halvings. The route from
\(x\) through five and then to one has peak at most \(2q\) when
\(X\ge8\). Two distinct incomparable leaves cannot give the same
\(q\), since its unique route to five would visit both leaves.
[Exact first-exit bound and clock](../../post_v7_research_2026-11-22/KRASIKOV_EXIT_CUT_EN.md)

Thus \(q\) takes at least \(c_1 X^{109/125}\) distinct values
between \(X\) and a fixed multiple of \(X\). The actual path
from \(b(q)-2\) to \(q\) still has only the finitely many fixed
affine odd states at clocks through \(L\) before its terminal
division block. The same finite set of exceptional affine
equalities can be discarded. After that block no target is
visited, because the entire remaining peak is at most \(2q\).
This proves the count, uniqueness at identity targets, and the
logarithmic companion clock. The integral exponent construction
uses elementary modulo-three arithmetic and the prior explicit
cut certificate.

## A non-descending critical exit with arbitrarily many missed targets

For integers \(s\ge10\) and \(r\ge12\), take the exact observed word
\[
 W=1^{s+3}(9)1^r(2).
\]
It is an f3 plus cancellation at valuation five. At the paired
boundary after the observed exponent nine and its alternate
correction, the states are \((z,8z+1)\), with equal accumulated
odd counts and the observed shortcut clock ahead by three.
[Actual signed critical transitions](../../post_v7_research_2026-11-22/exits/SYNCHRONIZED_CANCELLATION_GATES_EN.md)

Let \(z_i=S^i(z)\) for \(0\le i\le r\) along the supplied
one-run. The observed shifted value satisfies
\(z_i+1=3^i(z+1)/2^i\). The signed integer anchor \(c=-7\) has
shortcut cycle \((-7,-10,-5)\). Since \(8z+1-c=8(z+1)\)
is divisible by \(2^{i+3}\), the companion shadows \(c\) for the
\(i+3\) aligned ticks. If the odd count at that cutoff is \(i\),
the resulting companion value is \(z_i+1+T^{i+3}(-7)\).
A merger would need anchor \(-1\), and a gap-two return would
need anchor \(-3\). Neither anchor occurs. A different odd count
already rules out an affine identity. Thus all these displayed
targets \(z_i,z_i-2\) fail the identity test.

For the final release, put \(L'=r+4\), the exact prefix length
shared with \(-7\) because the next observed exponent is two.
The anchor's shortcut bits are \((101)^\infty\). If \(r=3k\),
\(3k+1\), or \(3k+2\), the number of odd departures still
needed after \(L'\) to match \(r+1\) is respectively \(k-2\),
\(k-1\), or \(k-1\). For \(r\ge12\) this is at least two.
Only one tick remains to the aligned clock after the observed
release. Hence its endpoint and its shift by minus two also
fail the identity test.

Apply the preceding finite classification to the entire observed
word and this list. It supplies arbitrarily large actual positive
unit seeds \(b\) in every fixed refinement with \(b\equiv1\pmod3\).
Their original unit companion \(b-2\) never visits any of the
listed points at any shortcut or ordinary time. An odd point
visited by the ordinary map is also visited by the shortcut map.
The observed word has no strict descent below \(b\) through its
endpoint. The initial ones expand, the homogeneous gain through
exponent nine is \(3^{s+4}/2^{s+12}>1\), and the local final
release has gain \((3/2)^r(3/4)>1\). Thus no finite congruence
refinement supplies a universal same-companion return or merger
at any of these particular boundaries by choosing a later clock.

## Scope

The counterexamples are selected from exact actual cylinders by a
programmable long exponent. They do not give a density assertion
about successful and failed comparisons on those cylinders. The
obstruction concerns the specified original companion and named
targets. It gives neither an all-smaller-source exclusion nor a
restriction on mergers at unspecified later observed states.

The executable comparison checked 72 sparse programmed sources,
792 named targets and 120 identity arrivals. A separate 60-source
critical replay checked 2,616 named targets and their complete
companion paths through one, with observed sources up to 341 bits.
Normal and optimized Python modes agreed. These are finite
arithmetical replays of the paper proof.
[Exact executable replay](../../../work/post_v7_research_2026-11-22_continuation/exits/check_all_clock_obstructions.py)

The slope restriction itself is classical for fixed affine paired
words. Monks's Lemmas 3.4 and 3.7 already give the prescribed-word
completion by a free division block and the extra ternary source
digits. The new step here is using that convergent tail to
prove necessity against arbitrary individual companion clocks
on infinitely many members of every refinement. The same finite
argument treats several named actual targets simultaneously. The
first-exit refinement keeps the terminal exponent fixed while
choosing many convergent terminal values with a controlled peak.
[Monks, *The sufficiency of arithmetic progressions for the 3x+1 conjecture*, Lemmas 3.4 and 3.7](https://monks.scranton.edu/content/pubs/SufficiencyRev4.pdf)
[Sylve recursions, v1, Proposition 1](https://rstation.ai/problems/collatz/papers/204/v1)
