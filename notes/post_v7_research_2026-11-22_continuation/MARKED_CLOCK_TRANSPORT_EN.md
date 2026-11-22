# A finite entrance certificate for a central off-parent clock window

22 November 2026. The earlier marked catalogue uses an asymptotic
ordinary clock law without an onset bound. This note gives a
finite sufficient certificate for the scalar lower count.
The external input is the relative timed passage estimate of
Leen, with its uniformity in the landing test, source octave
and compact normalized frequency window. The proof joins the
passage estimates across scales and pays a bounded suffix
clock only on a finite verified entrance set.
[Earlier finite onset test](../post_v7_research_2026-11-22/QUANTITATIVE_MARKED_ONSET_EN.md) ·
[Leen, Gaussian law, v1, Theorem 5.3 and Section 8](https://doi.org/10.5281/zenodo.23046896)

## Certificate and conclusion

Use the shortcut map \(T(v)=v/2\) for even \(v\) and
\(T(v)=(3v+1)/2\) for odd \(v\). Its map between odd
states is \(U(v)=(3v+1)/2^{a(v)}\). Let
\(J_y(v)\) be the number of \(U\) steps to the first visit
to the odd target \(y\), counting zero at the target.
For a cutoff \(N\), let \(J_{\le N}(v)\) and \(P_N(v)\)
be the clock and its first odd landing at most \(N\).
Let \(\tau_y(v)\) count ordinary steps to the first visit.

Fix a nonperiodic positive odd target \(y\) and a specified
odd parent \(p\) with \(U(p)=y\). Put
\(A=P(y)\setminus P(p)\), where \(P(w)\) is the set of odd
sources reaching \(w\) at time zero or later. A nonzero
hit at \(y\) belongs to \(A\) exactly when its last odd
parent differs from \(p\). A visit to \(p\) strictly before
the first hit at \(y\) would force the next odd state to be
\(y\), and any visit to \(p\) after that hit would make
\(y\) periodic.

Let \(\alpha=1001/1000\), \(N\ge\max(y,p)\), and
\(N^\alpha\le b\le N^{\alpha^2}\). The certificate consists
of a finite set \(E\) of odd \(u\le N\) in \(A\), an upper
bound \(H\) on all \(J_y(u)\), and \(m\) distinct odd
sources in \([b,2b)\) with \(P_N(v)\in E\). Both paths can
be checked exactly, including time zero and the last parent
test. Write
\[
 s=\frac{m}{\#([b,2b)\cap(2\mathbb Z+1))}>0 .
\]
For \(A_E=\{v:P_N(v)\in E\}\), a failed landing gives
membership zero. The label is invariant under \(U\)
above \(N\). It is contained in \(A\), since prior odd
states above \(N\) differ from \(y,p\), and any suffix
starting in \(E\) belongs to \(A\).

Put \(d=\ln(4/3)\), \(\mu=3/d\) and
\(\sigma_{\rm ord}^2=2(\ln 6)^2/d^3\).
For every fixed positive exponent \(D\) there are constants,
depending on the stated analytic input and \(D\), with the
following sufficient conditions:
\[
  \ln N\ge C_D,\qquad
  (\ln N)^{-D}+N^{-\xi}\le c_D s,\qquad
  \ln Y\ge C_D(1+\ln N+H)^2 .
\]
Here \(\xi>0\) is absolute. Then a positive absolute
multiple of \(s\) of the odd sources \(v\in[Y,2Y)\) belong
to \(A_E\) and satisfy
\[
 |\tau_y(v)-\mu\ln v|\le\tfrac12\sigma_{\rm ord}\sqrt{\ln v}.
\]
Thus a fixed smooth ordinary clock weight that equals one
on \([-1/2,1/2]\), vanishes off \([-1,1]\), and takes
values in \([0,1]\) has a scalar mean at least \(c s\)
for the mark \(A\). For a dyadic band large enough to be
evenly split by parity, its mean over all integers is at
least \(cs/2\). The theorem concerns actual central
arrivals. Peak bounds and prescribed source masks require
the separate catalogue selection.

## An elementary bound for the clock at the certificate octave

Let \(q=\lfloor(\log_2 N)/16\rfloor\).
Unless a shortcut state at most \(N\) occurs through time
\(q\), the affine product through that clock is at most
\((1+1/(3N))^q\). On a parity word with at most
\(9q/16\) odd departures the state at clock \(q\) is at most
\[
 2N^{\alpha^2}(1+1/(3N))^q\,2^{-q/10}<N
\]
for sufficiently large \(N\). Here \(3^5<2^8\) gives the
exponent \(-q/10\), and
\(\alpha^2-1<1/160\) absorbs the initial height.
If the shortcut path reaches \(N\) or below at an even
state, its next odd state is also at most \(N\). The odd
clock of this landing is at most \(q+1\).

The first \(q\) parity bits are exact on residues modulo
\(2^q\). Uniform odd sampling on \([b,2b)\) differs from
the fair bits with first bit one by \(O(2^q/b)\) in
total variation. A fair binomial tail for the remaining
bits therefore gives
\[
 \mathbb P(J_{\le N}(W_b)>q+1)\le C N^{-\xi}.
\]
The event here includes failure to reach the cutoff.
For labelled sources passing the clock test, the total
odd clock to \(y\) is at most \(q+1+H\).

## Relative timed transport to the fixed octave

Write \(p(u)=\mathbb P(W_u\in A_E)\) for uniform odd
sampling in \([u,2u)\), and \(p_b=p(b)\ge s\). Let
\(\sigma_J^2=2(\ln 2)^2/d^3\) and define
\[
 F_u(\theta)=\mathbb E[
    \mathbf1_{A_E}(W_u)\exp(i\theta(J_y(W_u)-\ln u/d))].
\]
For \(x\ge N\) and \(x^\alpha\le u\le v\le x^{\alpha^2}\),
the labelled clock splits exactly at \(P_x\). The landing
test in Leen's theorem is
\[
 g_x(w)=\mathbf1_{A_E}(w)
      \exp(i\theta(J_y(w)-\ln(x/2)/d)),
\]
extended by zero off the label. Its form accounts for
the centering \(\ln(2u/x)/d\) in the cited theorem.
At both source scales the common functional has the same
test \(g_x\), so it cancels after multiplying the smaller
source by the Gaussian factor for \(\ln(v/u)\).
At frequency zero the corresponding nonnegative functional
on \(|g_x|\) is at most \(2p(u)+C(\ln x)^{-D}\), by
absorbing the relative error for large \(N\). In particular
\[
 \left|F_v(\theta)-e^{-\sigma_J^2\theta^2\ln(v/u)/2}
                              F_u(\theta)\right|
 \le C_\Theta\{p(u)(\ln x)^{-c}+(\ln x)^{-D}\},
\]
for \(|\theta|\le\Theta/\sqrt{\ln x}\), with an absolute
fixed \(c>0\) in the range of Theorem 5.3. Its constants are
independent of \(E,y,p\), and of the later source \(Y\).

Starting at \(Y\ge b\), successively take powers \(1/\alpha\)
until the remaining source octave has left endpoint
in \([b,b^\alpha)\). Compare this last octave directly
to the fixed \(b\) with threshold \(b^{1/\alpha}\).
For the other adjacent comparisons take the common
threshold to be the lower left endpoint to the power
\(1/\alpha\). Every threshold is at least \(N\).
The logs of the thresholds form a geometric chain up to
the first step, so the sums of their negative \(c\)-th
and \(D\)-th powers are \(O((\ln N)^{-c})\) and
\(O((\ln N)^{-D})\). At frequency zero the product of
the factors \(1+C(\ln x)^{-c}\) is at most two for large
\(N\). Thus the masses at all intermediate octaves are
\(O(p_b+(\ln N)^{-D})\). For \(|\theta|\le\Theta/\sqrt{\ln Y}\)
all the frequency bounds hold. Contracting and summing
the adjacent errors gives
\[
 F_Y(\theta)=e^{-\sigma_J^2\theta^2\ln(Y/b)/2}F_b(\theta)
      +O_\Theta(p_b(\ln N)^{-c}+(\ln N)^{-D}).
\]
This transport uses no asymptotic clock law at the target.

The finite entrance clock yields
\[
 |F_b(\theta)-p_b|
 \le |\theta|(q+1+H+\ln b/d)p_b+2C N^{-\xi}.
\]
For the normalized frequency \(z=\theta\sigma_J\sqrt{\ln Y}\)
in any fixed compact window, the conditions in the
statement make \(F_Y\) close to \(p_b e^{-z^2/2}\)
with arbitrarily small fixed relative error, by increasing
the constants. The difference between \(\ln(Y/b)/\ln Y\)
and one is also absorbed by the same conditions. At all
frequencies \(|F_Y|\le p(Y)\le 3p_b\).

Choose \(0\le\psi\le1\) smooth, supported in
\((-1/4,1/4)\), and positive near zero. Its Fourier
transform is integrable. A fixed frequency cutoff makes
the high-frequency integral as small a fraction of \(p_b\)
as desired by the uniform mass bound. On the remaining
compact frequency window use the transport estimate.
Fourier inversion against \(\psi\) then gives a lower
bound of \(\tfrac12 p_b\,\mathbb E\psi(Z)\) for the
weighted marked count, where \(Z\) is standard normal.
In particular these sources satisfy
\[
 |J_y(v)-\ln Y/d|\le \tfrac14\sigma_J\sqrt{\ln Y}.
\]

Finally if \(j=J_y(v)\), the ordinary first-arrival
clock is
\[
 \tau_y(v)=(1+\log_2 3)j+\log_2(v/y)+\log_2 P
\]
where \(P\) is the positive correction product. The
states before a first arrival are distinct, so
\(\ln P\le \tfrac13\sum_{k=1}^j1/k\).
Replacing \(\ln Y\) by \(\ln v\) costs a bounded
error, and the target shift and correction cost
\(O(\ln N+\ln\ln Y)\). Their contribution fits inside
the remaining quarter of the ordinary clock window
by the hypothesis on \(\ln Y\) and by enlarging its
absolute constant. The equalities
\((1+\log_2 3)/d+1/\ln2=3/d\) and
\((1+\log_2 3)\sigma_J=\sigma_{\rm ord}\) give the
stated window.
