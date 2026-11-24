# Purely backward upper approximations for the band optimum

24 November 2026. This deduction complements the monotone
lower approximation obtained by restricting descendants at
true terminal band vertices. Its local profile uses only
scaled height and a ternary residue. It gives one-sided
upper bounds at every finite horizon for actual optima and
their universal limit.
[Comparable-height optimum](../post_v7_research_2026-11-22_continuation/COMPARABLE_BAND_OPTIMUM_EN.md)

## A deterministic upper certificate

Let \(I=[X,RX)\) and keep the odd unit starts in the
off-parent mark for a fixed nonperiodic target \(y\).
Their actual forward comparison before first \(y\) forms
a finite rooted forest, with edge to the next kept band
vertex. Put \(w(v)=\Omega_y(v)\). For a vertex \(v\), let
\(B(v)\) be the optimum in its complete kept subtree and
\(B^-(v)\) the optimum in its proper subtree. Then
\[
 B^-(v)=\sum_{\text{children }u} B(u),
 \qquad B(v)=\max(w(v),B^-(v)).
\]
The nonnegative charges \(c(v)=(w(v)-B^-(v))_+\) telescope
across the forest to give
\[
 G_X(R)=\sum_{v}c(v).
\]
They also give a dual certificate. The sum of charges on
each full subtree is at least the weight of its root,
and distinct chosen roots from an antichain have disjoint
subtrees. A primal witness attaining the charge sum proves
the optimum exactly.

For \(J\ge0\), restrict the proper subtree of \(v\) to band
ancestors reaching \(v\) within \(J\) shortcut departures.
Retain their actual comparison relation. Let its optimum
be \(B_J^-(v)\) and put \(c_J(v)=(w(v)-B_J^-(v))_+\).
As sets of competitors increase with \(J\), these charges
decrease to \(c(v)\) at every \(v\). In particular
\[
 G_X(R)\le U_{X,J}(R):=\sum_v c_J(v).
\]
These statements are finite and need no density or
convergence assumption beyond the stated first
arrivals. The same charge argument applies to any
specified subset of band vertices, including a peak cap
whose eligibility has been verified.

## The backward residue and scaled-height calculation

Fix \(J\) and take \(X\) larger than \(2^J\max(y,p)\).
Every inverse candidate contributing to \(B_J^-(v)\)
is integral and positive, lies in the band and is odd
and prime to three. Its trajectory before reaching
\(v\) stays above \(X2^{-J}\), so it shares the terminal
mark of \(v\). There is no intermediate condition on
physical height in this calculation. Precedence between
candidates is the prefix relation in the inverse tree.

A reverse shortcut word of length \(j\) with \(m\) odd
preimages has source
\[
 u=\frac{2^jv-C}{3^m}.
\]
The constant \(C\) obeys \(C\mapsto2C\) on adding an
even inverse step and \(C\mapsto2C+3^m\) on adding an
odd inverse step. The latter increments \(m\).
The single divisibility test modulo \(3^m\) implies
integrality of all intermediate preimages. This follows
backwards from the final condition, which reduces to
the preceding divisibility condition modulo
\(3^{m-1}\) after an odd step. Each odd inverse formula
is odd once integral, because its numerator is odd.
An even predecessor is always even. Final unit status
is one more ternary digit. Thus any fixed reverse word
with \(m\) odd operations is legal on exactly one
class modulo \(3^m\), before the unit restrictions.

Put \(F_w=3^m/2^j\) and write \(z=v/X\).
The limiting band condition is \(z/F_w\in[1,R)\).
The genuine gain ratio of the candidate to \(v\)
is exactly \(F_w\), including its affine correction.
For any root residue \(r\) of sufficient ternary
precision, compute a normalized proper-subtree
optimum with weights \(F_w\) on the eligible words.
Call the resulting normalized charge \(b_J(z,r)\).
It belongs to \([0,1]\); it is constant between
finitely many rational height boundaries when \(R\)
is rational. One can use modulus \(3^{J+1}\).
Away from the boundaries only words with
\(F_w\in[1/R,R]\) can matter, so it suffices to use one
more digit than the largest corresponding \(m\).

For fixed \(J\), applying the weighted residue law
to the finite partition gives
\[
 \lim_{X\to\infty}U_{X,J}(R)/y
   =\Lambda K_J^+(R),\qquad
 K_J^+(R)=\frac12\int_1^R
       \mathbb E_{r\in\mathbb Z_3}
          [\mathbf1_{3\nmid r} b_J(z,r)]\,\frac{dz}z .
\]
The factor \(1/2\) imposes odd parity. The expectation
includes the ternary unit test on the root. The
normalization is the relative odd weighted terminal
mean \(\Lambda\) of the fixed mark. Equality boundaries
have zero real measure. The exact charge bound gives
\(K(R)\le K_J^+(R)\), and the upper coefficients
are nonincreasing.

## An explicit tail for the backwards upper approximation

For \(z\in[1,R)\), a possible ancestor in the same
band at shortcut distance \(j\) has
\(F_w\in[1/R,R]\). Over a Haar ternary root, its
expected contribution to the count of such ancestors
is at most \(3^{-m}\). Hence
\[
 \sum_{\substack{w:\ |w|=j\\ z/F_w\in[1,R)}}3^{-m(w)}
 \le R\,\mathbb P(F_j\ge1/R)
 \le R^{3/2}\rho^j,\qquad
 \rho=\tfrac12(\sqrt{1/2}+\sqrt{3/2})<1 .
\]
The first inequality uses
\(3^{-m}=2^{-j}/F_w\); the probability is for
independent fair shortcut bits. This controls a count
of potential long ancestors on the model, not an
assumed physical backward independence.

For completeness, identify the decreasing limit by
comparison with the earlier short-comparison forest
at a horizon \(H>J\). Its charge at a root, taken to
be zero for deleted roots, agrees with the backward
charge at horizon \(J\) unless at least one of the
following occurs:

- The root fails its medium-clock high-odd test.
- A band ancestor within \(J\) fails its own medium
  test. Its offending clock exceeds \(H\), so the
  offending high odd value occurs on the root's
  common future after \(H-J\).
- Some band ancestor reaches the root at a clock in
  \((J,H]\).

Outside the three events all short candidates are
retained and there is no additional retained ancestor
of the root: every chain in the short forest has
span at most \(H\). When the candidates in the first
\(J\) are retained, their order agrees because their
comparison precedes reaching the root and lasts at
most \(J\). Both normalized charges lie in \([0,1]\).
For fixed \(H,J\), the conditions on finite future
and inverse words admit the same exact height and
CRT transfer as the short forest. The fair future
bound for the first two cases is \(O_R(\rho^{H-J})\).
The backwards count for the third case is at most
\(R^{3/2}\rho^{J+1}/(1-\rho)\).
Take \(X\to\infty\) first and then \(H\to\infty\).
The short coefficient tends to \(K(R)\). Consequently
\[
 0\le K_J^+(R)-K(R)\le
 \frac{R^{3/2}\ln R}{2(1-\rho)}\rho^{J+1}.
\]
The charge construction bypasses analysis of actual
long backward multiplicities. The explicit bound can
be conservative when \(J\) is small.

The true-terminal lower approximation and this upper
approximation can therefore be computed independently,
with opposite monotonicity. Neither requires testing
when a selected branch will first reach a particular
small target, once the weighted terminal factor has
been fixed by the asymptotic transfer.
