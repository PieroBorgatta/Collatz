# Relative passage on growing two–three residue classes

24 November 2026. The extra ternary digits in the clock-retaining
Syracuse mixing theorem allow the sharp-octave relative passage
law to retain a specified source class modulo a power of three.
Together with the exact affine image of a dyadic word, this gives
relative spatial estimates for the finite comparable-band selector.
This route uses the written passage and mixing proofs.
[Leen, Theorem 5.3 and §5](https://doi.org/10.5281/zenodo.23046896) ·
[Weaver and Wren, Paper 48 v2, Theorem 6](https://rstation.ai/problems/collatz/papers/48/v2)

## Sharp-octave passage on one ternary progression

Take \(\alpha=1001/1000\), \(L=\ln x\), and fix \(A>0\).
There are \(\eta_A>0\) and \(c>0\) such that for all large \(x\),
all \(x^\alpha\le u\le x^{\alpha^2}\), all integers
\(0\le b\le\eta_A L\), and all residues \(r\bmod3^b\),
the source \(W_{u,r,b}\) uniform on the odd members of
\([u,2u)\) in that residue satisfies
\[
 \left|\mathbb E[g(P_x(W_{u,r,b}));\,P_x\text{ exists}]-H_x(g)\right|
 \le C_A\bigl(L^{-c}H_x(|g|)+L^{-A}\bigr),\qquad |g|\le1.       \tag{1}
\]
Here \(H_x\) is exactly Leen's nonnegative landing functional.
The constants are uniform in the residue and the test. The
following changes to the proof establish (1).

For the short starting valuation coupling, the source is on
one progression of step \(2\cdot3^b\). Its odd residues modulo
\(2^{3n_0+1}\), with Leen's
\(n_0=\lfloor L/(10\ln2)\rfloor\), are uniform up to
\(O(3^b2^{3n_0}/u)\) in total variation. This is a negative
power of \(x\) for sufficiently small \(\eta_A\). The remaining
good-prefix, actual first-passage, and shell reductions in
§5.2 are pointwise once the word is fixed. They work unchanged.
Write \(\ell=\lfloor L^{4/5}\rfloor\) for the shell depth.

For a word of \(k\) odd departures and total valuation \(s\),
let \(F_k\) be the real affine offset as well as its ternary
residue. The proposed integer source for an odd endpoint \(M\)
is \(2^s(M-F_k)/3^k\). The ordinary integrality criterion and
the extra source residue are exactly
\[
 M\equiv F_k+3^k2^{-s}r\pmod{3^{k+b}}.                      \tag{2}
\]
The actual valuation word and oddness of the source follow from
the usual affine fiber identity above the positive shell.
Indeed its inverse operations are integral beginning at the
last specified valuation and then backwards by reduction of the
remaining congruence. Each resulting state is odd because its
numerator is odd. The source-height test is the same real
inequality as for a full octave.

Consequently the proof's fiber formula uses the conditional
law \(\nu_{k,s}^{r,b}\) of the right side of (2) modulo
\(3^{k+b}\), and multiplies the one-source probability by
\(3^b(1+O(3^b/u))\). Concretely, away from the same exceptional
phase arcs its contribution is
\[
 (1+O(3^b/u))\,\frac{4\cdot 3^{k+b}}{M}\,
 2^{-\{U\}}p_k(\lfloor U\rfloor)
 \nu_{k,\lfloor U\rfloor}^{r,b}(M\bmod3^{k+b}),
 \qquad
 U=\log_2(2u/M)+k\log_2 3.                                \tag{3}
\]
On the exceptional arcs the same three neighboring totals bound
the contribution. Formula (3) holds because the real correction
is at most \(3^k\), as in the original fiber formula. The odd
source count used in the normalization is
\(u/(2\cdot3^b)+O(1)\).

Put \(q=k+b\). Throughout the passage window \(k\asymp L\),
with a positive uniform lower constant and \(k<0.01L\) for
large \(x\). Choose \(\eta_A\) so that \(b\le\delta k\) for
the required exponent in Paper 48's Theorem 6 and
\(q\le0.02L\). That theorem bounds the full sum over \(s\) of
\(\ell^1\) distances from uniform lifting of the marginal
modulo \(3^\ell\). For each \(s\), translation by
\(3^k2^{-s}r\) preserves that marginal and the distance.
For central \(s\), with \(|s-2k|\le K\sqrt{k\ln k}\), the
individual conditioned error is bounded by the joint error
divided by \(p_k(s)\), which is bounded below by a fixed
inverse power of \(k\). Choose the exponent in Theorem 6
after \(A,K\). This gives an arbitrarily small inverse-power
conditioned error, uniform in \(b,r,k,s\). The original
conditional-to-unconditioned comparison on the last \(\ell\)
valuations therefore gives
\[
 \nu_{k,s}^{r,b}(a)=3^{\ell-q}\pi_\ell(a\bmod3^\ell)
                     (1+\varepsilon(a\bmod3^\ell))+\sigma(a),
 \quad
 \|\varepsilon\|_\infty\ll L^{-1/10}\ln L,\quad
 \|\sigma\|_1\ll_{A,K}L^{-A}.                              \tag{4}
\]
The low marginal is unchanged, including its zero-mass classes.

Leen's harmonic fiber estimate in §5.1 already holds for any
ternary precision at most \(0.02L\). Apply it with \(q\) to
the noncentral terms and the error in (4), so no factor
\(3^b\) is lost. For the lifted main term, \(3^{k+b}\) in
(3) cancels against \(3^{-q}\) in (4), leaving the same
\(D_\ell(M\bmod3^\ell)/M\) as in Leen's proof. The same
Gaussian sum at frequency zero and the same shrinking-arc
bound thus give \(H_x(g)\) with the relative error of
Theorem 5.3. All other errors are smaller than the requested
\(L^{-A}\) by choosing the auxiliary exponents beforehand.
The argument preserves the bounded time phase of the original
theorem as well. The applications below use only frequency zero.

## Transfer for a stable weighted mark

Let \(f\colon\{\text{positive odd integers}\}\to[0,1]\) be
determined by the first odd entrance at or below \(B\), and
zero if that entrance fails. Let \(p_u=\mathbb E_u f\) on
the uniform odd octave. At a successful passage \(P_x\) with
\(x\ge B\) the mark is unchanged, and a source with positive
weight always has a passage. Apply (1) to \(g=f\) on the
landing set and also apply the full-octave law. Their common
main term satisfies \(H_x(f)\le2p_u+O_A((\ln x)^{-A})\) for
large \(x\), by relative error absorption. Thus for odd
octaves with \(u\ge B^\alpha\) and every allowed \(b,r\),
\[
 \left|\mathbb E[f(W_{u,r,b})]-p_u\right|
  \ll_A p_u(\ln u)^{-c}+(\ln u)^{-A}.                       \tag{5}
\]
The same scalar transport compares \(p_u,p_{u'}\) within
that error when both octaves have admissible scales for one
cutoff. For any two scales in \([X^{2/3},R X]\), a bounded
number of comparisons gives this bound with \(\ln X\) and
\(p_X\), provided \(\sqrt X\ge B^\alpha\).

Now add a specified dyadic residue modulo \(2^h\), with
\(h\ge1\) and odd initial bit. Assume
\(Q=2^h3^b\le X^{\delta_A}\) for a sufficiently small
\(\delta_A>0\) and \(X^{2/3}\le u\le R X\). The resulting
source progression
has step \(2^h3^b\). Its first \(h\) shortcut bits are fixed,
with odd count \(m\), and its image under \(T^h\) is a complete
progression of step \(3^{m+b}\) in
\([F u+D,2F u+D)\) with \(F=3^m/2^h\) and
\(0\le D\le(3/2)^h\). Replacing the endpoints by
\([Fu,2Fu)\) costs at most
\(O((D+3^{m+b})/(Fu))\) of the image population.

The image state need not be odd. Partition this progression
by its exact initial number \(e\) of halvings, truncated at
\(e_0=\lfloor10^{-4}\log_2u\rfloor\). The discarded fraction
is \(O(2^{-e_0}+3^{m+b}/(Fu))\), since the stride is odd.
At a retained \(e\) the first odd state runs uniformly in
one odd class modulo \(3^{m+b}\) on the octave at
\(Fu/2^e\). The preceding \(h+e\) steps stay above \(B\)
because every shortcut step loses at most a factor two and
\(\sqrt X\ge B^\alpha\). Hence the mark is unchanged.
Choose \(\delta_A\le10^{-4}\). Since
\(|\ln F|\le h\ln2\le \delta_A\ln X\) and
\(e\ln2\le10^{-4}\ln u\), all the projected scales
\(u'=Fu/2^e\) have \(\ln u'/\ln u\) between
\(1/\sqrt\alpha\) and \(\sqrt\alpha\). The common
cutoff \(x=u^{\alpha^{-3/2}}\) thus works for both
scales and is at least \(B\). The extra ternary
digits \(m+b\) are at most \(\delta_A\ln X/\ln2\),
so reducing \(\delta_A\) makes them admissible in
(1). All the preceding endpoint and coast errors are
negative powers of \(X\).
Use (5) on each retained class and the full-octave mean
comparison back to \(p_u\). Averaging over the retained
classes and paying the discarded fraction gives
\[
 \sup_{\substack{\gamma\bmod 2^h3^b\\\gamma\ {\rm odd}}}
 \left| \mathbb E[f(v)\mid v\equiv\gamma\bmod2^h3^b]-p_u\right|
 \ll_{A,R}p_u(\ln X)^{-c}+(\ln X)^{-A}.                    \tag{6}
\]
The conditional source is uniform on the odd octave at
\(u\). The proof of (6) only needs the post-dyadic
progression as an ordinary counting progression. It makes
no independence assumption about the actual later path.

## Application to source selectors in a band

For a test \(\varphi\) with values in \([0,1]\) and period
\(2^h3^b\), let \(\bar\varphi\) be its mean over odd
residues. Equations (5)–(6) and incomplete-period counting
bound its weighted octave mean minus
\(p_X\bar\varphi\) by
\(O(p_X(\ln X)^{-c}+(\ln X)^{-A})\) on all octaves
between \(X^{2/3}\) and \(R X\). To evaluate a prefix
\([1,tX)\) with \(1\le t\le R\), partition it into
dyadic octaves down to \(X^{2/3}\). The combined
normalized length of the omitted start segment is
\(O(X^{-1/3})\), and the retained error sums with the
octaves' lengths. Subtracting two such prefix estimates
therefore gives, for \(I\subseteq[X,RX)\),
\[
 \frac{2}{X}\sum_{\substack{v\in I\\v\ {\rm odd}}}
             f(v)\varphi(v)
 =p_X\bar\varphi\,\frac{|I|}{X}
  +O_{A,R}\!\left(p_X(\ln X)^{-c}+(\ln X)^{-A}
                          +X^{-1/3}\right).              \tag{7}
\]
Uniformity in the interval endpoints permits multiplication
by \(X/v\) by summation by parts.

The local antichain selector has period of this form on
each rational-height cell. Replace its shift-averaged
bound by (7) at horizons \(J,H=O(\ln\ln X)\). The total
new spatial cost is
\(O_{A,R}((J+H+1)^2[p_X(\ln X)^{-c}+(\ln X)^{-A}
+X^{-1/3}])\), plus the already controlled affine
seams. In the early high-event estimate of the untimed
peak proof one can use a separate cutoff
\(H'=\lfloor c_A'\ln X\rfloor\), with \(c_A'>0\)
small enough that \(2^{H'}\le X^{\delta_A}\) and
\(H'\le M\) on the covering octaves. The test up through
\(H'\) uses (6), and the absolute tail \(\rho^{H'}\)
is a negative power of \(X\). The spatial comparison
hence incurs no error of order \((\ln X)^{-1/2}\)
independent of the mass, and the graph horizon need not
grow to pay the absolute parity tail. The finite peak
and charge estimates can use the relative passage and
extra-depth mixing inputs throughout. Additional residue
conditions at other primes can retain the general
counted-pair comparison.
[Finite calibration](../EFFECTIVE_BAND_OPTIMUM_EN.md) ·
[Untimed high-event transfer](UNTIMED_PEAK_TRANSFER_EN.md)

For a fixed error tolerance \(\tau>0\), choose the graph
horizons depending only on \(R,\tau\), so that the
relative late term is at most a constant times
\(\lambda\tau\). For any given \(\varepsilon>0\),
take \(A>1/\varepsilon\). If the verified bottom mass
is \(\lambda>0\), the sufficient scale conditions
\[
 \ln B\ge C_{R,\tau,\varepsilon}\lambda^{-\varepsilon},
 \qquad
 \ln X\ge C_{R,\tau,\varepsilon}\ln B
\]
then make the remaining spatial errors and transport remainders
at most a prescribed fraction of \(\lambda\). This assumes
the unclassified bottom fraction and, if used, the measured
bottom bad-peak tail are at most \(c_{R,\tau,\varepsilon}\lambda\).
One must also satisfy the finite suffix-peak guard if using
that certificate. The scale conditions concern the proved
error terms with unevaluated analytic constants. They do not
bound the cost of finding a bottom certificate of mass
\(\lambda\). The original pair-based residue estimate
gave a sufficient logarithmic top scale of order at least
\(\lambda^{-2}\) for this relative tolerance.

## Faster absolute error at smaller precision

There is also a version with \(h,b\le c_1(\ln X)^{1/3}\)
for sufficiently small \(c_1>0\), in which the absolute
logarithmic remainder is
\[
 \mathcal R(X)=C\exp\bigl(-c_2(\ln\ln X)^2\bigr).
\]
The proof uses the quantitative stopped estimate behind
Paper 48's joint theorem. In its equations (59)–(60),
take the variable induction exponent \(a_0\ln q\),
rounded to an integer, with \(a_0>0\) sufficiently small.
If \(q-N=O(q^{1/3})\), the stopping deficit is
\(R=O(q^{1/3})\), so \(M=O(q^{1/2})\) in (59).
The clock-twist bound in (60) is then
\(C\exp(-c(\ln q)^2)\). In the high-frequency estimate
of Theorem 6, the suffix conductor is at least \(q/20\)
and its deficit at most \(q-N\). The same bound holds
for this suffix with changed constants. Equation (69)
loses only a factor \(O(q^{3/2})\), which reduces the
exponent constant. The first projection to precision
about \(0.9q\) is below \(N\) for all large \(q\).
The remaining geometric projections use the zero-deficit
estimate and independence of the appended clock. This is the
same telescoping as in Paper 7, Proposition 5′. Summing
yields \(C\exp(-c(\ln(\ell+1))^2)\) for the joint
coarse-lift error at retained precision \(\ell\).
[Weaver and Wren, Paper 48 v2, Lemma 5 and equations (68)–(69)](https://rstation.ai/problems/collatz/papers/48/v2) ·
[Wren, Paper 7 v3, Proposition 5′](https://rstation.ai/problems/collatz/papers/7/v3)

For the sharp passage proof, retain totals
\(|s-2k|\le\varepsilon_0\sqrt{k}\ln k\), with fixed
\(\varepsilon_0>0\) sufficiently small. Stirling's formula
gives \(p_k(s)\ge\exp(-C\varepsilon_0^2(\ln k)^2)\)
for large \(k\), allowing division by \(p_k(s)\) in
the improved joint estimate with a smaller positive
exponent constant. Chernoff's bound on the omitted totals
loses \(O(\exp(-c\varepsilon_0^2(\ln k)^2))\).
For the last \(\ell\) valuations restrict their total
to \(|s'-2\ell|\le C_1\sqrt\ell\ln k\). Chernoff's
bound, followed by at most the same division by \(p_k(s)\),
gives an error of the stated exponential form when
\(C_1\) is large. In the retained range the same
Stirling ratio as in Leen's coarse comparison differs
from one by \(O(\sqrt{\ell/k}(\ln k)^2)\). One way to
see this is that the cross term in its logarithm is
\(O(|s-2k||s'-2\ell|/k)\), and the remaining
quadratic and cubic terms are smaller. This remains
\(O(L^{-c})\) for any fixed \(c<1/10\). The harmonic
fiber estimate sums the absolute remainder with at
most a polynomial factor in \(L\), while the original
phase discrepancy bound multiplies the main functional.
Thus (1) has the same relative term and
\(\mathcal R(x)\) as its absolute remainder whenever
\(b\le k^{1/3}\) throughout the central passage window.

The dyadic projection proof of (6) now uses
\(m+b\le c_3(\ln X)^{1/3}\), with a small enough
constant \(c_3\) to ensure that ternary constraint.
Its even-coast and incomplete-counting errors remain
negative powers of \(X\). The high-event parity
split may use \(H'=c_4(\ln X)^{1/3}\). Its discarded
fair mass is again smaller than \(\mathcal R(X)\).
The top and bottom scalar transport also use this
same remainder with no extra digits. The geometric
logarithmic telescope preserves the form of
\(\mathcal R(B)\), after changing its constant.
Consequently the sufficient mass-dependent scale
conditions at fixed relative tolerance can be sharpened to
\[
 \ln B\ \ge\ \exp\!\left(C_{R,\tau}\sqrt{1+\ln(1/\lambda)}\right),
 \qquad
 \ln X\ \ge\ C_{R,\tau}\ln B,
\]
with the same census and peak conditions. The proof still
uses a relative archimedean discrepancy term of order
\(L^{-c}\). The faster rate concerns the additive error
only and does not evaluate the constants numerically.

More generally, fix any \(0<\beta_0<1\).
The same proof allows \(h,b=O((\ln X)^{\beta_0})\),
with the constants now depending on \(\beta_0\) and
the coefficient in this precision bound. In the
stopped estimate, the maximal threshold is
\(O(q^{\max(1/2,\beta_0)})\), which still gives a
positive logarithm-squared decay constant after
taking \(A=\lfloor a_0\ln q\rfloor\). The first
conductor projection lies below the natural depth
for large \(q\). The Stirling window constant
\(\varepsilon_0\) is chosen after this decay constant.
The dyadic projection changes the source logarithm
by \(O((\ln X)^{\beta_0})=o(\ln X)\), so the same
common-cutoff argument applies. The \(1/3\) choice
above is sufficient for the reported calibration.

## Primary precedents

Leen's stable-label theorem and Weaver's Papers 18 and
215 already use counted pair transfer to convert a finite
word to a later odd progression. They allow more moduli.
Weaver's Paper 13 v1, Proposition 1, already gives a
finite per-class comparison for arbitrary odd moduli and
normalizes any nonnegative periodic weight by its mean.
Corollary 2 gives qualitative mixed-modulus independence
in the subpolynomial range when the fixed label has a
natural mean, using exact binary projection. Its error is
absolute with respect to the label.
Equation (1) is the sharp-octave multiprecision passage
calculation used here to obtain a relative error for powers
of three, with (6) and (7) as its applications.
[Leen, Sections 4 and 7](https://doi.org/10.5281/zenodo.23268759) ·
[Weaver, Paper 13 v1, Proposition 1 and Corollary 2](https://rstation.ai/problems/collatz/papers/13/v1) ·
[Weaver, Paper 18 v1](https://rstation.ai/problems/collatz/papers/18/v1) ·
[Weaver, Paper 215 v1, §6.3](https://rstation.ai/problems/collatz/papers/215/v1)
