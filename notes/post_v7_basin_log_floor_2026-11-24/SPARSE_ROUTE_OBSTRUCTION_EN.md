# Bounded numbers of exponents larger than one

Paper argument using the \(S\)-adic Subspace Theorem and \(S\)-unit
equation finiteness. The calculations below concern actual positive
integer inverse paths and are independent of the finite checker.

Fix a positive odd unit root \(b\) and an integer \(M\ge 0\).
Consider actual inverse words \(x_0=b,\ x_i=I_{a_i}(x_{i-1})\),
where \(I_a(t)=(2^a t-1)/3\), all \(x_i\) are positive odd units,
and at most \(M\) exponents are different from one. Let
\(E_i=\sum_{h\le i}a_h\), \(E=E_j\),
and \(R=\nu_3(x_j+1)\).

Then \(R=o(E)\) as \(E\to\infty\) on this family.
In fact \(j=o(E)\) and \(\ln x_j=(\ln 2+o(1))E\).
In particular any sequence of such paths with \(R\to\infty\) has
\(E/R\to\infty\) and \(\ln x_j/R\to\infty\).

## Ternary precision

Set \(u_i=x_i+1\). The single edge identity

\[
3u_i=2^{a_i}u_{i-1}+(2-2^{a_i})
\]

expands to

\[
A=3^j u_j=
2^E(b+1)+
\sum_{i:a_i\ne1}3^{i-1}(2-2^{a_i})2^{E-E_i}.
\]

Split each summand into two. On a subsequence with a fixed number
of exponents different from one, this gives
\(A=\sum_{t=1}^d c_t z_t>0\) with \(d\le 2M+1\), fixed nonzero
rational coefficients \(c_t\), and \(z_t=2^{\alpha_t}3^{\beta_t}\)
positive integers. For \(j\ge1\), every
\(\beta_t\le j-1\) and every \(\alpha_t\le E+1\).
Here \(\nu_3(A)=j+R\).

Suppose instead that \(R\ge\delta E\) on paths with \(E\to\infty\),
for some fixed \(\delta>0\). At the places \(\infty\) and \(2\),
take all coordinate linear forms. At place \(3\), take the
coordinate forms except at one fixed coordinate \(t\), where the
form is \(\sum c_h X_h\). The forms at each place are independent
since the replaced coefficient is nonzero. Each coordinate is an
\(\{\infty,2,3\}\)-unit, so the product of the values of all forms in
their respective absolute values equals

\[
  \frac{|A|_3}{|z_t|_3}
     =3^{\beta_t-j-R}\le 3^{-R}.
\]

Since \(j\le E\) and \(\ln\max_t z_t\le (E+1)\ln 2+j\ln 3\),
the product is bounded by a fixed negative power of the maximum
coordinate.

The \(S\)-adic Subspace Theorem puts the integer vectors in finitely
many proper rational subspaces. One rational linear relation for the
coordinates therefore holds on an infinite subsequence. Choose a
fixed inclusion-minimal vanishing subsum of that relation on a
further infinite subsequence. It has at least two terms. Dividing by
one of these terms makes an \(S\)-unit equation with no vanishing
proper subsum. Its tuples of ratios are finite by the
Evertse–Schlickewei–Schmidt theorem. In particular two distinct
coordinates have a fixed ratio on an infinite subsequence.

Suppose the fixed ratio is \(z_r/z_s=\lambda\). Replace the original
summands \(c_rz_r+c_sz_s\) by \((\lambda c_r+c_s)z_s\), removing
the term if the coefficient is zero. Any other sign is allowed
because the estimates take absolute values of the linear forms.
This leaves strictly fewer terms and keeps each remaining coordinate
within the original bounds on \(\alpha_t,\beta_t\). The value of
\(A\) stays positive and its valuation stays \(j+R\). At least one
term survives. Repeat the argument using the reduced sum, stopping
before another invocation of the Subspace Theorem if a single
term remains. For one term \(c z\),
\(\nu_3(cz)\le j-1+\nu_3(c)\), contradicting \(R\to\infty\).
This proves \(R=o(E)\).

## Length and height

Let \(F(E)\) be the maximum \(\nu_3(y+1)\) over endpoints of all
words of cost at most \(E\) with at most \(M\) exponents different
from one. This maximum is finite because the number of words of
bounded cost is finite and includes the empty word. If \(F(E)\)
were at least \(\delta E\) for some \(\delta>0\) along unbounded
\(E\), select a maximizing word for each such \(E\). Their costs
\(\widehat E\) tend to infinity, again by finiteness at bounded cost,
and their endpoint precisions are at least
\(\delta E\ge\delta\widehat E\). This contradicts the result just
proved. Hence \(F(E)=o(E)\), and every prefix of every word of
cost \(E\) has precision at most \(F(E)\).

The identity \(I_1(t)+1=2(t+1)/3\) shows that an inverse step with
exponent one decreases \(\nu_3(t+1)\) by exactly one. Each of at most
\(M+1\) runs of ones therefore has length at most \(F(E)\).
Consequently \(j\le M+(M+1)F(E)=o(E)\).
The positive edge equations imply

\[
3^j x_j\le 2^E b\le 4^j x_j,
\]

which gives the height claim. The bound also applies to targets
\(y\) satisfying \(3^R\mid 2^{e-1}y+1\) when the portal exponent \(e\)
is fixed, by adjoining the actual edge \(I_e(y)\). That edge adds
at most one to the count of exponents greater than one, takes one
ternary digit, and changes the logarithmic height by \(O_e(1)\).
For varying \(e\), the no-linear-total-cost conclusion still
applies if the portal exponent is included in the total cost.

## External inputs

- H. P. Schlickewei, *On products of special linear forms with algebraic
  coefficients*, Acta Arith. 31 (1976), 389–398, Theorem 4.1. Take all
  \(n\) forms at each finite place. [Original paper](https://matwbn.icm.edu.pl/ksiazki/aa/aa31/aa3148.pdf) · [DOI](https://doi.org/10.4064/aa-31-4-389-398).
  The product-of-forms statement used here is given as Theorem 11.1.2
  in [Evertse's lecture notes](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf).
- J.-H. Evertse, H. P. Schlickewei and W. M. Schmidt, *Linear
  equations in variables which lie in a multiplicative group*,
  Ann. of Math. 155 (2002), 807–836, Theorem 1.1.
  [Journal](https://annals.math.princeton.edu/2002/155-3/p04).
