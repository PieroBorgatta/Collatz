# A direct comparison for the Krasikov–Lagarias inequalities

22 November 2026. Paper proof of the abstract exponential comparison
used in the [inverse antichain construction](../KRASIKOV_ANTICHAIN_EN.md).
It uses the original feasible linear inequalities and the
monotonicity of the physical profile. It gives the coefficient
in Krasikov and Lagarias's Theorem 2.2 by a direct finite-state
argument. An independent exact level-11 certificate below
verifies the coefficient inequalities at exponent \(21/25\).

Let \(\Phi_m(y)\ge1\), for \(y\ge0\), be finite, nondecreasing
functions indexed by the finitely many classes \(m\equiv2\bmod3\)
modulo \(3^k\). Write \(p(m)=4m\bmod3^k\). For \(y\ge2\) assume
the inequalities (D1)–(D3). Each has the principal term
\(\Phi_{p(m)}(y-2)\). For the two-branch classes the other term
is \(\min_{q\in Q_m}\Phi_q(y+\delta_m)\), with \(Q_m\) the
three lifts of the specified class modulo \(3^{k-1}\) and
\(\delta_m=\log_2 3-2\) or \(\log_2 3-1\). For the
one-branch class only the principal term is present.

For \(1\le\lambda\le2\), assume a positive feasible coefficient
vector \(c_m\) for the original linear program. In particular,
\[
 c_m\le\lambda^{-2}c_{p(m)}
       +\lambda^{\delta_m}\min_{q\in Q_m}c_q,
\]
with the second term omitted in the one-branch class. This
follows from (L1)–(L4) of the paper by bounding the auxiliary
coefficient by every principal coefficient in its lifted class.
Then
\[
 \Phi_m(y)\ge \frac{c_m}{4\max_q c_q}\lambda^y
 \qquad (y\ge0).
\]
[Krasikov and Lagarias, Theorem 2.2 and (D1)–(D3)](https://www.impan.pl/shop/en/publication/transaction/download/product/81918)

**Proof.** Denote the claimed right side by \(F_m(y)\).
For \(y<2\) it is at most one, since \(\lambda\le2\).
Call a point bad when \(\Phi_m(y)<F_m(y)\). Its height
must be at least two. At a bad point choose a minimizer
\(q\in Q_m\) for the actual second term when that term occurs.
The coefficient inequality says that the corresponding sum
of one or two \(F\) terms is at least \(F_m(y)\), even when
the actual minimizer is not a coefficient minimizer.
Therefore at least one of the chosen children is bad.
Follow any such child, with the fixed shift prescribed by that
branch. All child heights are nonnegative, so this can
continue indefinitely from any bad point.

The \(\Phi\) values along this chain never increase.
They strictly decrease at every use of a minimum term,
since its accompanying principal term is positive.
Principal edges lower height by two. There must therefore
be infinitely many minimum edges, or the height eventually
falls below two.

Look only at endpoints of minimum edges. When a residue
occurs again at such an endpoint, its \(\Phi\) value
strictly decreases from the earlier occurrence's value.
Monotonicity in height implies its height also strictly
decreases. A first occurrence of a residue can gain at
most \(\log_2 3-1\) over the previous height, and there
are finitely many first occurrences. Consequently the
chain's heights are bounded above. In particular the
number of principal edges between two successive minimum
edges is uniformly bounded.

Compress those bounded runs of principal edges into
the steps between successive minimum endpoints.
Each resulting edge is specified by its source and target
residue and its fixed real height shift. There are only
finitely many such edge types. Discard the finite initial
part containing all occurrences of any edge type that
occurs only finitely often. For each remaining residue \(m\),
the heights at its recurring minimum endpoints form a
strictly decreasing sequence bounded below by two. Write
\(\ell_m\) for its limit. If a remaining edge \(m\to q\)
has shift \(\delta\), it occurs infinitely often, so
\(\ell_q-\ell_m=\delta\) by taking a limit along that edge.
Thus the difference between the current height and the
limit of its current residue is constant along the
remaining chain. On an infinite subsequence at a recurring
residue this difference tends to zero, so the constant
is zero. This contradicts that residue's strictly
decreasing sequence of visits. There was no bad point.

Only positivity, monotonicity, the finite list of real
shifts and the coefficient inequalities are used.
The proof is independent of how the profile is obtained,
and in particular applies to the full height-bounded
antichain profiles in the linked construction.

For the integer-valued antichain profiles there is a
shorter final argument. Each minimum step drops the
integer profile value by at least one, and all
other edges do not increase it. There can only
be finitely many minimum steps. Principal-only
continuation then drops the height by two each
time, so the chain cannot remain bad.

## Exact level-11 feasibility at exponent \(21/25\)

Put \(\lambda=2^{21/25}\). For the principal, (D1) and (D3)
coefficient weights, respectively, use the rational lower
bounds
\[
 \frac{312082636}{10^9},\qquad
 \frac{785328684}{10^9},\qquad
 \frac{1405777724}{10^9}.
\]
They are strictly below \(2^{-42/25}\), \((3/4)^{21/25}\),
and \((3/2)^{21/25}\). The checker proves the comparisons
by raising positive rational quantities to the twenty-fifth
power and comparing integers. It then verifies the
coefficient inequality with these smaller weights for
all \(3^{10}=59049\) classes \(m\equiv2\bmod3\) modulo
\(3^{11}\), using the minimum of the three exact lower-level
lifts in each branching row. All checks passed with strict
slack. The integer coefficients range from \(10^9\)
to \(97105504960<98\cdot10^9\), and the minimum
integer slack after multiplying by \(10^9\) is
\(55884580953580\).

A floating-point iteration located this candidate in 46
updates. Its convergence or rounding accuracy is unnecessary
for the exact check. The coefficients and checker use
ordinary integers and the Python standard library. This
session's certificate independently verifies the exponent
\(21/25\). The published level-11 feasibility result gives
a slightly larger numerical exponent.
[Krasikov and Lagarias, Section 6 and Table 2](https://www.impan.pl/shop/en/publication/transaction/download/product/81918)

For the antichain profile and \(a\equiv2\bmod3\), the
checked coefficient ratio gives the explicit bound
\[
 W(a,X)\ \ge\ \frac1{392}(X/a)^{21/25},\qquad X\ge a,
\]
on the nonperiodic domain. For \(a\equiv1\bmod3\),
attach the unit even arm \(2a\) for \(X\ge2a\), and
use the root singleton for \(a\le X<2a\). This gives
the same bound with \(1/784\).

From this note's directory, the exact replay is
`python3 -O verification/check_krasikov_certificate.py verification/krasikov_k11_weights.txt.gz`.
It checks the certificate even under Python optimization.
The generator requires a C++17 compiler and writes a plain
text vector to its filename argument. No floating-point
operation is used in the checker.

| File | SHA-256 |
|---|---|
| [Candidate generator](verification/find_krasikov_certificate.cpp) | `3932a2aa46db14fd16271f09ee166bb273a6b68aa98d5e8d3f9e72d47f15d426` |
| [Exact checker](verification/check_krasikov_certificate.py) | `6c6b988667364565e1f4b7e3493a1afe53574a9d4d21e1cc7347ff6200b79b61` |
| [Compressed integer coefficients](verification/krasikov_k11_weights.txt.gz) | `79c0e39589f3eb007a995162eaa9669f15bf771e67b97094c566f4f411ee4957` |
| Uncompressed coefficient content | `7f99f964bb26cd93535857f486378146fbfdf5beea69f69aa7ca6e859cb77574` |
