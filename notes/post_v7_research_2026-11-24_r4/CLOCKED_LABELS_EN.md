# Many first low labels that pass the branch tests

Use the shortcut map, first-exit gate and pair filters of the
[main note](README_EN.md). This argument uses the exact local Krasikov
rows and the 81 sparse-odd upper rows. It needs no analytic density or
passage result.

## A high route above a fixed label

Let \(Y=X^\tau\) for fixed \(0<\tau<1\). Suppose \(a\in[Y/2,Y)\) is
a unit modulo three. Double \(a\) twice if \(a\equiv2\pmod3\), or
three times if \(a\equiv1\pmod3\). The resulting \(z\) is in
\([2Y,8Y)\) and has class two. Every vertex added so far is at
least \(Y\).

From any such class-two endpoint \(z\), take \(j\in\{0,1,2\}\)
principal \(4\)-multiplications to \(p=4^jz\equiv2\pmod9\).
Take the side arm through \((2p-1)/3\) to \((4p-2)/3\). Its
endpoint is a class-two unit. Along the block every vertex is
at least \((2z-1)/3>Y\) for large \(Y\), and its endpoint is
its largest vertex. The endpoint grows by a factor in
\([5/4,64/3]\) once \(z\ge8\). Each block uses at most six
shortcut edges, including exactly one odd edge.

Repeat and stop at the first physical vertex above \(X/2\).
The stop lies in \((X/2,X]\). There are \(O(\log X)\) edges
before the stop. Every completed block supplies one low odd
departure in the forward return to \(a\), because the inverse
odd edge started at a vertex at most \(X/2\). At most one
block is cut in progress. The number of completed blocks is at
least
\[
\frac{(1-\tau)\log_2X}{\log_2(64/3)}-O(1).
\]
Indeed, the first block that crosses \(X/2\) would finish at
a height no larger than \((64/3)^{n+1}\,8Y\), where \(n\)
counts the preceding completed blocks. The forward route from
the selected seed first crosses below \(Y\) at the label \(a\).
Distinct labels therefore give distinct seeds, even when their
forward paths eventually join.

## A fixed meeting under unboundedness

Suppose a positive orbit is unbounded. Fix a unit \(b\) on it
and \(m=2^j b\equiv2\pmod9\), \(0\le j\le5\), as in the
[fixed-meeting proof](PROOFS_EN.md#separate-subtraction-costs-and-a-fixed-meeting).
The two class-two anchors \(4m\) and \((4m-2)/3\) enter \(m\)
through different children. Apply the two short-clock lower cuts
with auxiliary cap \(Y\), stopping at the first inverse crossing
of \(Y/2\). This gives \(\gg_b Y^{\gamma_*}\) leaves on each
side, with \(\gamma_*\) from the
[local certificates](KL_LEVEL18_EN.md). Drop a possible
endpoint exactly equal to \(Y\). All remaining labels are in
\([Y/2,Y)\) and are units, including a possible stop in the
middle of a retained arm.

The sparse-odd upper rows bound the leaves on either side with
at most \(\lfloor(69/100)\log_2Y\rfloor\) odd steps by
\[
O_b\left(Y^{9/20+(69/100)\log_2(157/100)}\right)
= o(Y^{\gamma_*}).
\]
For the strict comparison, \(157^{250}<100^{250}2^{163}\)
gives \(\log_2(157/100)<163/250\). Every odd step on the
remaining label path counts at cap \(X\), since its destination
is at most \(Y\), and \(2Y\le X\) eventually. Append the high
route from each label to a shell seed. The resulting branch
length from the shell seed to \(m\) is \(O_b(\log X)\). Its
low odd count is at least
\[
\left[\frac{69}{100}\tau+
      \frac{1-\tau}{\log_2(64/3)}\right]h-O_b(1).
\]
At \(\tau=0.173\), \(0.183\), or \(0.194\), the bracket exceeds
\(0.30\), using \(\log_2(64/3)<9/2\).
Every cross pair then passes both individual
tests and the sum test. An earlier intersection across the arms
would force the same immediate incoming edge at \(m\).
The shared future of \(m\) gives one admissible exit at every
large cap.

Consequently, the qualifying pairs in that exit use at least
\(c_bY^{\gamma_*}\) distinct first low labels on each side of
one fixed meeting. Every cross pair of these labels occurs,
with the first low visit strictly before the meeting and with
the actual local clocks and richness tests. Thus removing
inactive labels, or imposing pairwise compatibility of the
labels, still leaves a support bound of order \(\sqrt Y\)
strong enough to rule out an unbounded orbit.

The same label construction at the fixed convergent target
\(m=20\) supplies clocked, incomparable labels on either side
of one meeting in the capped target-5 tree. Its shared tail
stays bounded. This isolates where the admissibility test is
needed, even after both strict branch tests have been checked.

## A wider low band with an unconditional supply

Use the [moving meeting](ARITHMETIC_FAMILIES_EN.md) of order
\(X^\lambda\), \(\lambda=\log_3 2\), and take \(Y=X^{199/200}\).
The anchors \(4m,(4m-2)/3\) are now \(\Theta(X^\lambda)\) and
eventually lie below \(Y/2\). The two cuts at cap \(Y\) give
\(\gg X^{\gamma_*(199/200-\lambda)}\) labels per side.
For each side the sparse-odd bound discards
\(O(X^{(9/20)(199/200-\lambda)+(1/4)\log_2(157/100)})\)
labels to make its local count exceed \(\lfloor h/4\rfloor\).
This has a smaller exponent, since
\[
(0.9032-0.45)(0.995-0.632)>0.652/4,
\qquad 3^{632}>2^{1000}.
\]
One may simply double each surviving label to its unique
shell seed. Its low odd count is unchanged by these even
steps, and the dyadic segment has the required first entry.
The known strict excursion from this \(m\) gives admissibility.
This larger low band admits polynomially many qualifying label
pairs at every large cap. It leaves open the unconditional
label count at \(Y=X^{0.173}\).
