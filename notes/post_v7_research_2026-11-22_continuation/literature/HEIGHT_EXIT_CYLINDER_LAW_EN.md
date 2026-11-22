# The inverse-prefix and ordinary-clock laws on a high first-exit cut

22 November 2026. Sampling actual odd unit first exits with their raw
homogeneous gains gives the canonical inverse law on every fixed number
of inverse edges, in total variation. Their rescaled exit height and
ordinary arrival time have independent limits, also independent of the
inverse prefix. This is a paper deduction from the actual cut limit and
external written density, trace and marked central limit theorems.
[Actual first-exit limit](../FIRST_EXIT_TRACE_LIMIT_EN.md) ·
[Valbuena, Theorems 14 and 16](https://doi.org/10.5281/zenodo.23025885) ·
[Weaver, Corollary 7 and equations (24), (27)](https://rstation.ai/problems/collatz/papers/12/v1)

Let \(y\) be a fixed positive nonperiodic odd unit with \(h(y)>0\).
Write \(U\) for the odd map and \(P(y)\) for its odd predecessor set,
including time zero. Define \(\mathcal C_X^\times\) to consist of
unit \(v\in P(y)\), \(v\ge X\), whose subsequent odd states through
first arrival at \(y\) are all below \(X\). For every such source let
\(P_y(v)\) be the product of \(1+1/(3u)\) over the odd departures
before first arrival and let \(\Omega_y(v)=y/(vP_y(v))\). The first-exit
limit applies to \(P(y)\) by taking the entire mark with no removed
parent. It also applies to \(A=P(y)\setminus P(p)\) for a fixed odd
parent \(p\). In the latter case keep only the corresponding sources,
and suppose the limiting mass \(h(y)-\omega(p)h(p)\) is positive,
where \(\omega(p)=3/2^{v_2(3p+1)}\).

Set \(d=\ln(4/3)\), \(\mu=3/d\), and
\(\sigma_6^2=2(\ln 6)^2/d^3\). Use the ordinary first-arrival
clock \(\tau_y(v)\) and let
\[
 Z_X(v)=\frac{\tau_y(v)-\mu\ln X}{\sigma_6\sqrt{\ln X}},\qquad
 D(dz)=\frac{q(z)}{d}\frac{dz}{z}\quad (z\ge1).
\]
Here \(q\) is the survival profile of the geometric-valuation walk
in the cut limit, so \(D\) is a probability. Let \(\Phi(I)\) be the
standard normal probability of an interval \(I\). For a fixed legal
inverse path \(w=(y=a_0,a_1,\ldots,a_k=a)\), put
\(
 \Omega(w)=\prod_{i=1}^k 3/2^{v_2(3a_i+1)}.
\)
The restricted cut has the following limit for \(1\le l<r\le\infty\).
\[
 \lim_{X\to\infty}\sum_{\substack{v\in\mathcal C_X^\times,\ w\text{ a prefix of }v\to y\text{ reversed}\\
                         l\le v/X<r,\ Z_X(v)\in I}}
       \Omega_y(v)
   =\frac23\,\Omega(w)h(a)\,D([l,r))\,\Phi(I).                 \tag{1}
\]
For the off-parent cut use \(k\ge1\). The right side is zero if
\(a_1=p\), and is as displayed otherwise. For the full cut at
\(k=0\) use \(\Omega(w)=1\) and \(a=y\).

## Height and clock factorization

For any fixed terminal mark \(A\) as above, take a fixed ordinary
cutoff \(B\ge y,p\), and replace \(\mathbf1_A(v)P_y(v)^{-1}\) by
\(\mathbf1_A(s)P_y(s)^{-1}\), where \(s\) is the first ordinary
landing at most \(B\). If \(s\) is even, define \(P_y(s)\) from
its odd part. Give the weight zero in the cemetery cell. The mark is
invariant above \(B\). The weight changes by \(o_{B\to\infty}(1)\)
uniformly in \(v>B\) because the omitted odd departures are greater
than \(B\), have distinct states, and the published high reciprocal
sum bound tends to zero. On each marked landing cell \(s\), the
minimum is \(m(s)\) and \(\tau_y-\tau_*\) is a fixed signed
integer. All states before \(s\) exceed \(B\).
[Published packing bound, v7](https://doi.org/10.5281/zenodo.24284425)

Leen's Theorem 3 holds jointly with every countable terminal label
of Theorem 4(a). Remark 7.6 gives the ordinary clock and variance
used above. On each finite scaled interval \([lX,rX)\) with fixed
finite \(r\), subtraction of the two natural counts retains the joint
law for the landing cell, the source modulo any fixed modulus, and
\(Z_X\). Indeed \(\ln v-\ln X\) is bounded there and its effect on
the normalized clock vanishes. This gives a factor \(\Phi(I)\) in
the weighted progression count, first at each fixed \(B\), then in
the limit of the uniform approximation. Taking all residues that
prescribe a fixed shortcut parity prefix and the two unit classes
modulo three gives the progression factors in the cut proof. The
same finite-prefix height screen, late-path exception and reciprocal
tail bounds remain valid on the restricted clock set, since their
errors bound the unrestricted weights. This proves the product with
\(D([l,r))\Phi(I)\) for the full and off-parent cuts. Only a central
limit theorem for fixed intervals of the normalized clock is used.
[Leen, *Brownian motion in Collatz orbits*, v2, Theorems 3–4(a) and Remark 7.6](https://doi.org/10.5281/zenodo.23269488)

## Fixed inverse prefixes and total variation

Once \(X>\max_i a_i\), the sources with prefix \(w\) in the
cut at \(y\) are exactly the sources in the full cut at \(a\).
The appended path from \(a\) to \(y\) stays below \(X\).
Nonperiodicity gives the unique first-arrival decomposition.
The gains factor as \(\Omega_y(v)=\Omega(w)\Omega_a(v)\), and
the added ordinary time is the fixed \(\tau_y(a)\). This leaves the
Gaussian interval limit unchanged. If \(3\mid a\), there is no
odd parent of \(a\), so the high-source cylinder is empty and
\(h(a)=0\). These facts give (1) for every cylinder.

Sum the limiting cylinder masses over all depth-\(k\) prefixes.
Countable odd-parent harmonicity \(Lh=h\), iterated \(k\) times,
gives \(\sum_w\Omega(w)h(a)=h(y)\). Restricting the first
parent to differ from \(p\) gives instead \(h(y)-\omega(p)h(p)\).
The sums equal the corresponding total mass limits from the cut
formula. To justify the conclusion with infinitely many cylinders,
choose a finite subset whose limiting masses contain all but
\(\varepsilon\) of the total. Convergence on that subset and
convergence of the total leave at most \(\varepsilon+o(1)\)
actual mass on every other cylinder combined and on all paths
of depth less than \(k\). This proves that the shallow exits have
vanishing mass and that the full prefix distributions converge in
total variation. It also works in a fixed height-and-clock rectangle
of positive limiting mass. Thus after normalizing by total gain the
prefix law is \(P_h\), or \(P_h\) conditioned on avoiding \(p\) on
the first edge. Jointly, \(v/X\) and \(Z_X\) converge weakly to
\(D\) and the standard normal, independently of the prefix. No
height-dependent factor \(h(v)\) is needed on the sampled exits.

The same argument with weight \(1/v\) gives Weaver's natural inverse
law \(Q\). For a cylinder ending at \(a\), its limiting unnormalized
unit-cut mass is \((d/3)d_a\), where \(d_a\) is the relative odd
natural predecessor density. The corresponding total mass is
\((d/3)d_y\), or \((d/3)(d_y-d_p)\) off the parent.
The consistency identity \(d_a=\sum_{U(x)=a}d_x\) supplies the
same finite-subset argument. The height and Gaussian factors are
unchanged.
[Weaver, Corollary 7 and Section 11](https://rstation.ai/problems/collatz/papers/12/v1)

## Relationship to earlier work

Lagarias and Weiss use the fair shortcut walk in Section 2 and
study its stochastic maximum excursion in Theorems 2.3–2.4.
Grouping fair bits into odd-to-odd gaps gives the valuation walk
used here. The reciprocal exit integral is the
mean reflection identity for Lindley's recursion. Weaver's Theorems
4–5 give earlier weighted arithmetic first-entry and survival laws for
finite shortcut clocks, reciprocal-square weights, and avoidance of
a floor or the complete orbit union generated below it. Their Section
4 also computes weighted first-entrance coefficients for a fixed
low cutoff and uses them in an occupation formula. Our cut takes the
last high odd state before a marked fixed-target arrival and uses
reciprocal gains and an unrestricted future height test. The fixed
prefix limit realizes the already known inverse laws on this actual
height cut. The sources read so far give distinct results for these
choices of event and weight.
[Lagarias and Weiss, 1992](https://doi.org/10.1214/aoap/1177005779) ·
[Lindley, 1952](https://doi.org/10.1017/S0305004100027638) ·
[Weaver, *Ternary harmonic moments and Collatz orbit occupation*, v1](https://rstation.ai/problems/collatz/papers/176/v1)
