# Exact gap-two returns after refining arbitrary supplied prefixes

22 November 2026. Paper proof. The original \(b-2\) comparison
can be returned to an ordered gap of two on some refinement of
each finite observed cylinder, unless an exact equal-clock
merger has already occurred. The continuation is chosen by
refining the source class. The statement does not control the
unselected continuation of a given numerical source.

## Steering an ordered pair back to gap two

At a common shortcut time, record the two accumulated odd
counts. Write the actual states as \(x,3^s x+C\), where
\(s\ge0\) is the count difference. When \(s=0\), choose the
smaller state as \(x\), so \(C\ge0\). Retain which original
orbit supplies the base. A label is the next parity of the
current canonical base. On a dyadic cylinder determining the
past bits, its next label can be chosen by a one-bit refinement.
Indeed adding one copy of the current modulus shifts the base
by an odd number. Equal-count ordering is independent of the
lift, since the two affine slopes are then equal.

If \(s=0,C=0\), the state is already absorbed. Otherwise
we can reach an equal positive gap by the usual counted
transitions, with one modification to the route to absorption.
At positive \(s\), even-base steps halve any nonzero even
offset. If the offset is zero, an odd-base step supplies the
nonzero offset \((1-3^s)/2\). At odd offset an odd-base step
reduces \(s\), replacing \(C\) by \((C-3^{s-1})/2\) and taking
the absolute value at equal counts. The only transition to
absorption is from \((s,C)=(1,1)\) on label one. Instead,
take the four labels `0011`, which reach \((0,1)\) with
the base switched. This supplies a positive equal gap.
[Weaver, counted transition table](https://rstation.ai/problems/collatz/papers/81/v2)

For an equal positive even gap, simultaneous even steps reduce
it, preserving order. For an odd gap \(C>1\), take an odd
base. The other orbit becomes the lower-count base and the
signed offset is \((1-3C)/2<0\). Halve to an odd offset,
then take one odd-base step. The new equal gap is positive
and at most \((3C+1)/4<C\). The original lower state is
again the lower state because the last signed offset is
negative. Iterating reduces to gap one or two and preserves
the numerical order at every equal-count endpoint.

The fixed labels `1011110` turn an initial equal gap one
into an equal gap two with the same order. The fixed labels
`0000111110` take an equal gap two to an equal gap two with
the two original orbits switched. For example their exact
states, with base identity \(i\), are as follows.

| Initial state | Labels | Intermediate states, ending at gap two |
| --- | --- | --- |
| \((0,1,i)\) | `1011110` | \((1,-1,1-i),(2,-1,1-i),(1,-2,1-i),(1,-4,1-i),(1,-7,1-i),(0,4,i),(0,2,i)\) |
| \((0,2,i)\) | `0000111110` | \((0,1,i),(1,2,i),(1,1,i),(2,2,i),(2,-1,i),(1,-2,i),(1,-4,i),(1,-7,i),(0,4,1-i),(0,2,1-i)\) |

Choosing the required final order makes the observed orbit the
larger one. At equal gap two the two states have the same parity.
One more dyadic refinement can make both states odd, with no
further shortcut departure. Thus the final two paths have exact
odd endpoint bits as well as equal shortcut totals and odd counts.

## Consequence for an exact observed odd word

Suppose \(W\) is an arbitrary fixed positive-exponent word
actually supplied from \(b\), and compare the same original
\(b-2\). If \(D\) is its total exponent, start the steering at
shortcut time \(D+1\) so that the required final odd bit of
\(W\) has already been used. Any other fixed parity refinement
can be accommodated by starting after its last prescribed bit.
If the canonical state is absorbed, choose an odd subsequent
endpoint of the common orbit. Otherwise the count-and-gap
steering produces a dyadic refinement and a later observed
odd endpoint \(y\) with companion endpoint \(y-2\). The two
full words have equal odds and equal shortcut clocks. The
prescribed observed prefix remains exact throughout. A ternary
source class prime to three can be retained by CRT. For class
one modulo three the original companion is a unit as well.

The qualitative proof does not need a clock estimate. A
bound follows from Weaver's linear absorbing word by using
all except its final label, then using the bounded diversion
from \((1,1)\) into an ordered gap two. His final transition
must be the one diverted above. The resulting extension length
exceeds his absorbing bound by at most twenty shortcut ticks,
independent of the starting offset. Choosing the terminal odd
bit uses a residue refinement and costs no additional tick.
[Weaver, linear absorption, Theorem 1](https://rstation.ai/problems/collatz/papers/81/v2)

There are also finite realizations with no observed drop
relative to the original seed, after adding a chosen buffer
of old \(P=(1,2)\) blocks before \(W\). The companion follows
the old alternate \((2,1)\) blocks and arrives at the exact
gap-two boundary needed to start \(W\). For a chosen finite
observed continuation from that boundary, let \(G_{\min}>0\)
be its smallest shortcut prefix gain. Choose the number of
initial \(P\) blocks so \((9/8)^K G_{\min}>1\). Every prefix
within \(P\) also has gain above one. Nonnegative affine
corrections then keep all observed states through the later
return above the original seed. Arbitrarily large positive
unit members of the resulting exact cylinder exist by CRT.

This gives accessibility of a return after every nonabsorbed
prefix. It coexists with the all-clock obstruction at already
named endpoints. Those obstructions preclude inferring a
return at any of the named boundaries merely by changing the
alternate clock, while the present construction refines the
observed word to reach a new boundary.
[All-clock obstruction for named endpoints](ALL_CLOCK_COMPANION_OBSTRUCTION_EN.md)

The finite replay exercised 258 exact supplied prefixes.
It returned to the ordered gap for 251 and detected seven
already absorbed cases. The longest extension used 26
shortcut departures. Both Python modes agreed.
[Exact executable replay](../../../work/post_v7_research_2026-11-22_continuation/exits/check_ordered_return_refinements.py)
