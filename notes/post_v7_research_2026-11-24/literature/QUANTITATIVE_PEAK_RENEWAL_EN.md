# Rates for the peak and band-avoidance constants

24 November 2026. The positive- and negative-height
ladder laws for the geometric Syracuse model have
polynomial renewal remainders in logarithmic height.
The resulting errors for the raw peak-loss constant
and the common-future cap loss at a last band vertex
are inverse powers of \(\ln b\). This is a deduction
for the homogeneous model, with the original
physical scale sent to infinity first.
[Raw and suffix cap constants](../PEAK_OVERSHOOT_CONSTANT_EN.md) ·
[Weaver, Paper 215 v1, §4 and Theorem 9](https://rstation.ai/problems/collatz/papers/215/v1)

## A bound for both ladder characteristic functions

Under the fair valuation law \(\mathbb P(A=e)=2^{-e}\),
write \(S_j=\sum_{i\le j}(\ln3-A_i\ln2)\).
The positive-drift tilt \(\mathbb Q\) has
\(\mathbb Q(A=e)=3\cdot4^{-e}\).
Let \(H_+\) be the first strictly positive height of
\(S\) under \(\mathbb Q\). Let \(H_-\) be the first
strictly positive height of \(-S\) under \(\mathbb P\).
Both are strictly positive almost surely. The first
is bounded by \(\ln(3/2)\). For the second, conditional
on the pre-crossing history and on an exit at that
step, geometric memorylessness gives its overshoot
as \(u+G\ln2\) for \(u\in(0,\ln2]\), with
\(\Pr(G=g)=2^{-g-1}\), \(g\ge0\).
In particular both laws have an exponential moment.

For \(H_+\), the words \((1)\) and \((2,1)\)
give atoms at \(a=\ln(3/2)\) and \(b=\ln(9/8)\).
For \(H_-\), one-step words give atoms at
\(a=\ln(4/3)\) and \(b=\ln(8/3)\).
In either case the two coefficient vectors in
\((\ln 2,\ln 3)\) have determinant of magnitude one.
For \(\kappa=4.116201\) and \(L=2\kappa\), the two-log
lower bound therefore gives
\[
  1-\Re\mathbb E[e^{-(\sigma+it)H}]
    \gg (1+|t|)^{-L}\qquad(|t|\ge1,\ 0\le\sigma\le1).
\]
Indeed, if \(ta\) and \(tb\) approach \(2\pi m\) and
\(2\pi n\), their errors bound \(2\pi|mb-na|\) by a
constant times their maximum. The integer coefficients
in \(mb-na\) are \(O(|t|)\) and are not both zero for
large \(t\). The two atoms bound the real part
defect below by a constant times the squared errors.
Compact frequencies away from zero are handled by
nonarithmeticity. The factor \(e^{-\sigma H}\) on the
two atoms is bounded from below uniformly in the
indicated strip.
[Bondareva, Luchin and Salikhov, Theorem 1](https://www.mathnet.ru/eng/cheb619) ·
[Wren, Paper 7 v3, Lemmas 3–4 for the original walk](https://rstation.ai/problems/collatz/papers/7/v3)

## Uniform overshoot convergence without a smooth test

Write \(U=\sum_{j\ge0}\mathcal L(H)^{*j}\) for either
renewal measure, \(m_H=\mathbb E H\), and let \(T\) have
density \(m_H^{-1}\mathbf1_{[0,\infty)}\).
The Fourier transform of \(U-T\) is
\[
 M(t)=\frac{1}{1-\mathbb E e^{-itH}}-\frac1{it m_H},
\]
with the removable value taken at zero. One can
take this identity as the boundary value of the
Laplace transforms at \(\sigma+it\) as
\(\sigma\downarrow0\). The preceding polynomial bound
is uniform for nonnegative \(\sigma\). The pole
cancels analytically near zero by the exponential
moment. The measures are tempered. For example
\(U([0,x])\ll 1+x\) by the expected number of trials
to obtain \(\lfloor x/c\rfloor+1\) independent
successes \(H\ge c>0\) of fixed positive probability.
These observations justify the boundary value
against Schwartz tests. Differentiating gives,
for every fixed \(j\),
\[
 |M^{(j)}(t)|\ll_j(1+|t|)^{(j+1)L}.
\]
This is the usual weakly Diophantine renewal
multiplier on its explicit half-line support.
[Boyer, Proposition 4.3](https://arxiv.org/abs/1506.07625)

Let \(O_x\) be the first strict overshoot of \(x\) by
the renewal sequence. For \(v\ge0\) put
\(k_v(s)=\mathbf1_{s\ge0}\Pr(H>s+v)\).
The identity \(\Pr(O_x>v)=U*k_v(x)\) follows by
choosing the last renewal at or before \(x\).
For every fixed \(j\) the functions \(s^jk_v(s)\)
have bounded variation and integrable norm uniformly
in \(v\). This follows from monotonicity and
exponential tails of the height distribution.
Consequently each fixed Fourier derivative of
\(k_v\) is \(O_j((1+|t|)^{-1})\), uniformly in \(v\).

Choose a smooth probability density \(\eta\) on
\([-1,1]\), and set \(\eta_\epsilon(s)=\epsilon^{-1}
\eta(s/\epsilon)\), \(0<\epsilon<1\).
Integrating by parts \(n\ge1\) times in the Fourier
integral for \((U-T)*k_v*\eta_\epsilon(x)\) gives
\[
 \left|(U-T)*k_v*\eta_\epsilon(x)\right|
       \ll_n x^{-n}\epsilon^{-(n+1)L}.
\]
Each derivative of the reciprocal contributes at
most the corresponding power above, the \(k_v\)
factor provides one inverse power of frequency,
and the mollifier supplies rapid decay for
\(|t|>\epsilon^{-1}\). The \(T\) contribution differs
from \(m_H^{-1}\int_v^\infty\Pr(H>s)\,ds\) by
\(O(e^{-c x})\), uniformly in \(v\).
The same integration by parts for the smooth
majorant \(\chi(s/\epsilon)\), with \(\chi\ge1\) on
\([-2,2]\), gives
\[
 U([x-2\epsilon,x+2\epsilon])
       \ll_n \epsilon+x^{-n}\epsilon^{-(n+1)L}.
\]
Here the extra factor \(\epsilon\) in its Fourier
transform takes the place of the inverse-frequency
bound from \(k_v\).

Outside the event of a renewal in that short
interval, every level within \(\epsilon\) of \(x\)
has the same next renewal. Its overshoot differs
from \(O_x\) by at most \(\epsilon\). Thus the
ordinary overshoot tail lies between the two
smoothed tails with \(v\) shifted by
\(\pm\epsilon\), up to the displayed renewal
interval probability. At \(v<\epsilon\) use one as
the upper bound. The residual-life tail is
Lipschitz with constant \(m_H^{-1}\).
For any \(0<\theta<1/L\), take
\(\epsilon=x^{-\theta}\) and take \(n\) large
enough that \(n-\theta(n+1)L\ge\theta\).
This proves the uniform Kolmogorov estimate
\[
 \sup_{v\ge0}
 \left|\Pr(O_x>v)-
     \frac1{m_H}\int_v^\infty\Pr(H>s)\,ds\right|
      \ll_\theta x^{-\theta}.                                  \tag{1}
\]
In particular endpoint atoms at moving thresholds
can be included in this error.

## Two consequences for the cap

The upward crossing likelihood ratio has overshoot
test \(e^{-v}\), of bounded variation. Applying (1)
to \(H_+\) therefore gives, for every
\(0<\theta<1/(2\cdot4.116201)\),
\[
 e^x\Pr_{\mathbb P}(\sup S_j>x)
  =c_{\rm pk}+O_\theta(x^{-\theta}).
\]
Likewise, to test band avoidance after a first
downward entrance from \(w>R\), apply (1) to \(H_-\)
at \(x=\ln(w/R)\). For each future word of length
\(J\), the set of overshoot values causing a band
visit at arrival or in those \(J\) steps is a
union of at most \(J+1\) intervals. Its indicator
has variation at most \(2(J+1)\). The averaged
finite test has the same variation bound.
The omitted probability is at most
\(R^{1/2}\sum_{j>J}\rho_{\rm g}^j\), uniformly on
all landing heights at most \(R\), where
\(\rho_{\rm g}=\mathbb E_{\mathbb P}e^{S_1/2}<1\).
Take \(J\) of order \(\ln x\) and apply (1) at a
slightly larger exponent than \(\theta\) to pay
this logarithmic variation factor. The band
avoidance probability equals
\(\ell_R+O_{R,\theta}((\ln(w/R))^{-\theta})\).

For the true band sink at height \(z\in[1,R)\),
use the same \(O(\ln\ln b)\) prefix length under
the upward tilt. The exponentially small
probability under \(\mathbb Q\) of any later band
return is bounded by
\(R^{1/2}\sum_{j>J}\mathbb E_{\mathbb Q}e^{-S_j/2}
=R^{1/2}\sum_{j>J}\rho_{\rm g}^j\).
The cap cannot yet have been reached and the
remaining distance is at least \((\ln b)/2\).
The two preceding overshoot estimates now give
uniformly in \(z\in[1,R)\),
\[
 b\big(q_R(z)-q_{R,b}(z)\big)
  = zc_{\rm pk}\ell_R\widetilde q_R(z)
       +O_{R,\theta}((\ln b)^{-\theta}).                         \tag{2}
\]

In the true-sink optimum integral one can replace
\(V_b\) by \(V_\infty\) at a power cost in \(b\).
An inverse path leaving the cap and returning to
the band uses at least
\(\lceil\ln(b/R)/\ln(3/2)\rceil\) additional odd
steps after crossing \(b\), since no reverse step
shrinks height by a factor smaller than \(2/3\).
For all such paths the depth-\(j\) raw
expected inverse weight is bounded by
\(\Pr_{\mathbb P}(e^{S_j}\ge1/R)
\le R^{1/2}\rho_{\rm g}^j\). This uses the
ternary congruence factor \(3^{-j}\) against
the homogeneous gain \(3^j2^{-D}\).
Summing over depths bounds
\(\mathbb E(V_\infty-V_b)\) by \(O_R(b^{-c})\)
uniformly in \(z\). Equation (2) hence gives
the same inverse-logarithmic remainder for the
normalized common-future contribution. The
other contribution to the full optimum loss
involves comparisons whose connecting fragment
itself exceeds the cap. Its limiting coefficient
is separate from the suffix calculation.
[True-sink formula](../adversarial/TRUE_SINK_BAND_MODEL_EN.md)

The model void constant \(\ell_R\) also appears as
Paper 18's \(\pi_0(\log_2 R)\). For \(R\ge3/2\),
a walk started below one necessarily enters the
band at its first upcrossing of one. Its no-band
event therefore does not depend on the upper
edge. The geometric excess above gives
\(\Pr(H_->s+\ln2)=\frac12\Pr(H_->s)\) for
all \(s\ge0\). The residual-life integral implies
\(\ell_{2R}=\ell_R/2\) for every real \(R\ge3/2\).
Paper 18's spatial-gap formula gives the same
scaling by the geometric increment and explicitly
records it at integer binary widths.
[Weaver, Paper 18 v1, Part D](https://rstation.ai/problems/collatz/papers/18/v1)
