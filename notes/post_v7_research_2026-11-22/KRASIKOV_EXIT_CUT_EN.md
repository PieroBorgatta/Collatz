# An explicit first-exit antichain from the exact Krasikov rows

22 November 2026. The exact coefficient vector also gives a
constructive inverse flow. Every height cutoff has a finite first-exit
antichain in a bounded multiplicative interval. This gives the width
estimate in the companion note by a second argument, and places its
sources in one controlled physical scale.
[Exact coefficients and verifier](adversarial/DIRECT_KRASIKOV_COMPARISON_EN.md)

Fix a nonperiodic positive integer \(a\equiv2\bmod3\). Work in its
actual inverse shortcut tree. At every retained vertex \(z\equiv2\bmod3\),
use the principal arm to \(4z\) through \(2z\). For \(z\equiv2\bmod9\)
add the arm to \(2u\) through the odd parent \(u=(2z-1)/3\).
For \(z\equiv8\bmod9\) add just the arm to that odd parent \(u\).
Every next retained vertex is again \(2\bmod3\). The two arms, when
present, have different first shortcut parents. Their homogeneous
gains, forward from their endpoints into \(z\), are respectively
\(1/4\), \(3/4\), and \(3/2\). All intermediate shortcut vertices
have height at most the larger of the arm's two endpoints.

Write \(\gamma=21/25\). Let \(c(z)\) be the certified positive
coefficient of \(z\bmod3^{11}\). For each retained arm to \(u\)
use its certified rational lower weight \(w(z,u)\le g(z,u)^\gamma\).
The row check gives
\[
 Z(z)=\sum_u w(z,u)c(u)\ge c(z).
\]
Indeed the checker uses a minimum over the three finer lifts in
the side term, so the inequality holds using the actual child.
Split a unit flow at \(z\) into the rational proportions
\(w(z,u)c(u)/Z(z)\). For every retained vertex \(v\), telescoping
the coefficients from the root along its unique inverse route gives
\[
 \mu(v)\le \frac{c(v)}{c(a)}
            \left(\prod_{\text{arms}} g\right)^\gamma
       \le 98(a/v)^\gamma .
\]
The last inequality uses the actual forward affine correction
product, which is at least one, and the checked ratio of coefficients.
On a subdivided arm give each intermediate shortcut vertex the mass
of the arm's endpoint. Its capacity remains at most
\(98(a/v)^\gamma\) if its height is at most that endpoint, as it is
in both subdivided cases. This defines conserved flow on the
selected actual shortcut tree.

Stop in the expanded shortcut tree at the first vertex above
\(X\ge a\), including the intermediate vertices. The physical
target is nonperiodic, so each distinct vertex has one position
in its inverse tree and the stopped tree is finite. Each interior
vertex has a child. The first-exit leaves form an antichain of
exact total flow one. Their heights lie in \((X,2X]\) since a
single shortcut inverse edge increases by at most a factor two.
Summing the capacity bound gives at least \((X/a)^\gamma/98\)
leaves. The full path to every leaf has height at most \(2X\).
Starting at cutoff \(X/2\) gives the width bound
\(W(a,X)\ge(X/a)^\gamma/196\) when \(X\ge2a\).
The root singleton supplies it for the remaining \(X\ge a\).

For a nonperiodic target \(a\equiv1\bmod3\), start with the sole
inverse even edge to \(2a\) and then apply the construction.
This gives the width bound with denominator 392, and a first-exit
cut with leaf count at least \((X/a)^\gamma/196\) for \(X\ge2a\).
At an odd root, the flow can be read on the accelerated unit tree
by aggregating across shortcut halving segments. The mass of a
ray containing only further even ancestors is zero because its
heights double at each step and the capacity tends to zero.
Thus the aggregate next-odd masses sum to the mass of the given
odd state. All positive odd vertices of this support are units.

## Strict slack controls the exit clock

The same argument applies to any verified positive row vector at
an exponent \(0<\gamma<1\). Set \(B=(\max c)/(\min c)\).
If the least integer slack is \(s>0\) and the common denominator
is \(Q\), set \(\rho=1+s/(Q\max c)\). Every actual row then
has \(Z(z)\ge\rho c(z)\). After \(n\) arms the telescoping bound
is \(B\rho^{-n}(a/v)^\gamma\). It also holds at an intermediate
vertex of arm \(n\), since that vertex has the mass of the
arm endpoint and its height is no greater.

The minimum exact normalized row slack gives a sharper
uniform \(\rho-1\). The level-14 replay gives
\(45790625754127/996774414475329536\).
The clock constant remains large even with this improvement.
[Normalized slack replay](literature/EXACT_KL_CERTIFICATES_EN.md)

The mass remaining at endpoints after \(n\) full arms without
a physical exit is at most
\[
 B\rho^{-n}a^\gamma\sum_{1\le v\le X}v^{-\gamma}
 \le \frac{B\rho^{-n}a^\gamma X^{1-\gamma}}{1-\gamma}.
\]
The endpoints at that depth are distinct actual integers.
Consequently at least half the first-exit flow exits in at most
\[
 2\left\lceil\frac{\ln(2Ba^\gamma X^{1-\gamma}/(1-\gamma))}
                        {\ln\rho}\right\rceil
\]
shortcut departures. For an original class-one root and \(X\ge2a\),
use \(2a\) in this formula and add one shortcut departure. If
\(a\le X<2a\) the initial even arm exits directly. For \(a\le X\) this is
\(O(\log X)\) with a constant depending only on the certificate.
Each shortcut departure costs at most two ordinary Collatz
departures. These short-clock leaves still number at least
\((X/a)^\gamma/(2B)\) for a root in class two.

Also \(v\le4^n a\) on arm \(n\). The same capacity bound therefore
admits the exponent \(\gamma+\ln(\rho)/\ln4\). This small reserve
depends on the checked strict slack. The estimates below use
the original rational exponents.

The independent level-14 replay gives \(\gamma=109/125=0.872\)
with 1,594,323 principal rows and \(B<338\). This supplies
at least \((X/a)^{109/125}/676\) leaves with the stated
height and clock bounds when \(a\equiv2\bmod3\).
This exponent is an independent numerical check in the
classical feasibility framework. Larger level-14 predecessor
count exponents already occur in Sharpe's manuscript.
[Exact level-14 evidence and precedents](literature/EXACT_KL_CERTIFICATES_EN.md)

## Finite first-exit replay

The retained exact replay verified subdivision identities,
distinct stopped positions, \((X,2X]\) localization,
total rational mass one and the \(21/25\) capacity inequality
by integer powers. It checked 988 leaves over five roots
and four cutoff factors per root. Normal and optimized
Python modes produced the same output. The finite replay
covers the original capacity construction, while the
logarithmic clock bound follows from the argument above.

| Artifact under the dated work directory | SHA-256 |
|---|---|
| check_krasikov_exit_flow.py | 98ca21334183cdf8d760dbfddcbf17edcde745a2fb78709fdaeb6ad624b26e9f |
| krasikov_exit_flow_exact.log | 899b7234d945da1b2a9ffe712d683f73058a94bfa236d5fce3b0b064a43890d0 |

## Relation to earlier bounds

This direct construction uses the same classical inverse rows as
Krasikov and Lagarias. Exact stochastic row normalization is the
usual construction behind weighted inverse-tree density bounds.
The supplied coefficient vector gives a concrete rational example
at exponent \(21/25\). It also supplies actual leaves all of
comparable height for the later parity bridge and mask deletion.
The capacity here is proportional to \(v^{-21/25}\).
The reciprocal-cut obstruction concerns \(o(\log v/v)\) capacities.
[Krasikov and Lagarias, Proposition 2.1](https://arxiv.org/pdf/math/0205002)
[Weaver, modular routing, Sections 4 and 8](https://rstation.ai/problems/collatz/papers/37)
[Freelan Lab, reciprocal cuts, Corollary B](https://rstation.ai/problems/collatz/papers/195/v1)
