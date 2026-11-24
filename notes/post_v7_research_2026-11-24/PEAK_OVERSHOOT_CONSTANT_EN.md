# First-order high-cap loss in the geometric height model

24 November 2026. Weaver's peak-tail constant gives the
leading raw loss. A two-sided passage calculation identifies
the leading contribution from the common future segment at
a true band sink of the antichain forest. Both calculations
take the physical source scale to infinity at fixed band
and cap, before sending the cap to infinity.
[Capped charge model](CAPPED_CHARGE_EN.md) ·
[Order of the optimal cap loss](adversarial/STRICT_PEAK_CAP_MONOTONICITY_EN.md)

## Exponential change of measure

Let \(A_i\) be independent positive integers of mass \(2^{-a}\)
and put \(S_m=\sum_{i=1}^m(\ln3-A_i\ln2)\). The original law
\(\mathbb P\) has negative mean increment \(-d=-\ln(4/3)\).
Since \(\mathbb E e^{S_1}=1\), the change of measure on a
length-\(m\) prefix is \(d\mathbb Q/d\mathbb P=e^{S_m}\).
Under \(\mathbb Q\), each gap has mass \(3\cdot4^{-a}\)
and mean \(4/3\). The new log mean is strictly positive.
Write \(T_x=\inf\{m\ge1:S_m>x\}\) and \(H_+=S_{T_0}\)
under \(\mathbb Q\). Then
\[
 e^x\mathbb P(T_x<\infty)=\mathbb E_{\mathbb Q}[e^{-(S_{T_x}-x)}].
\]
This identity follows by summing the finite-prefix change
of measure over all possible hitting clocks. Under
\(\mathbb Q\) the clock is finite almost surely.

Successive strict ascending records generate a renewal
process with independent heights of law \(H_+\). Its
increments lie in \((0,\ln(3/2)]\) and are nonarithmetic.
For example the first-gap word \((1)\) and the two-gap
word \((2,1)\) give strictly positive ladder heights
\(\ln(3/2)\) and \(\ln(9/8)\). Their ratio is irrational
by unique prime factorization. The nonarithmetic renewal
theorem gives the limiting overshoot distribution with
density \(\mathbb Q(H_+>t)/\mathbb E_{\mathbb Q}H_+\) for
\(t\ge0\). Integration against \(e^{-t}\) yields
\[
 c_{\rm pk}=\frac{\mathbb E_{\mathbb Q}(1-e^{-H_+})}
                   {\mathbb E_{\mathbb Q}H_+},\qquad
 \lim_{x\to\infty}e^x\mathbb P(\sup_{m\ge1}S_m>x)=c_{\rm pk}.          \tag{1}
\]
This is the usual Cramér–Lundberg calculation specialized
to the geometric Syracuse gaps. It is the constant in
Weaver's Paper 215, Theorem 2 and equations (5), (7).
Grouping the shortcut walk at odd departures gives the
same maximum and ascending record heights. The peak laws
in that paper's Theorem 9 concern sinks defined by an
immediate cap exit, with a different normalization and
selection rule.
[Gallager, nonarithmetic key renewal theorem](https://ocw.mit.edu/courses/6-262-discrete-stochastic-processes-spring-2011/931ffa0940899c27f34b71ad64fd2bb0_MIT6_262S11_chap04.pdf) ·
[Blanchet and Glynn, random-walk maximum and the ladder-height representation](https://arxiv.org/abs/math/0607121) ·
[Weaver, Paper 215 v1, §§4 and 8](https://rstation.ai/problems/collatz/papers/215/v1)

For the normalized eligible mass \(A(R;b)\) with ordinary
cap \(3bX\), the uncapped loss is
\[
 A(R;\infty)-A(R;b)=
 \tfrac13\int_1^R \mathbb P\!\left(\sup_{m\ge1} S_m>\ln(b/z)\right)\frac{dz}{z}.
\]
The raw unit factor is \(1/3\) in the full-ring
normalization. Multiplying by \(b\) and using the
martingale bound \(b\Pr(T_{\ln(b/z)}<\infty)\le z\)
gives the exact limit \(c_{\rm pk}(R-1)/3\).
Removing all bad-peak vertices from an attaining
uncapped antichain loses at most this raw mass. In
particular
\[
 \limsup_{b\to\infty} b(K(R)-K(R;b))
          \le c_{\rm pk}(R-1)/3.                                      \tag{2}
\]

The backward-charge formula sharpens (2). Let \(c_b(z,r)\)
and \(c_\infty(z,r)\) be its relative root charges with and
without the backward cap, set to zero on nonunits. Let
\(s_b(z)\) be the forward cap survival probability without
a band-return restriction. Fewer backward candidates can
only increase the charge, so \(c_b\ge c_\infty\). The exact
charge difference is
\[
 K(R)-K(R;b)=\frac12\int_1^R\!\left[
 (1-s_b)\mathbb E_r c_\infty-s_b\mathbb E_r(c_b-c_\infty)
 \right]\frac{dz}{z}.
\]
It follows from (1) that the upper limit in (2) is at most
\(\frac12c_{\rm pk}\int_1^R\mathbb E_r c_\infty(z,r)\,dz\).
This bound is strictly smaller than (2). In every band a
near-resonant word has a band predecessor on a set of
positive height and ternary measure, giving charge less than
one there. Everywhere the charge is at most one on the
units and zero elsewhere.
[Backward charge](BACKWARD_CHARGE_EN.md) ·
[Thin-band predecessor construction](THIN_BAND_RESONANCES_EN.md)

## Forward cap loss at a true sink

Let \(B=[1,R)\) denote the scaled band. For \(z\in B\)
write \(q_R(z)\) for the probability under \(\mathbb P\)
that \(z e^{S_m}\notin B\) for all \(m\ge1\). Write
\(q_{R,b}(z)\) for the same event with all heights at most
\(b\), and \(\widetilde q_R(z)\) for the band-avoidance
probability under \(\mathbb Q\), without a cap. Band
boundaries at any finite word occupy a countable set
of initial \(z\), which does not affect these integrals.

Start the original walk above \(R\) at height \(w\).
As \(w\to\infty\) its probability of never visiting
\(B\) tends to a constant \(\ell_R>0\). To see this,
the first strict downcrossing of height \(R\) has
value \(R e^{-O^-}\), where the negative log overshoot
converges to the equilibrium residual life for the
first strict ascending ladder height \(H_-\) of
\(-S\) under \(\mathbb P\). Here \(H_-\) has finite
mean by geometric memorylessness of the exiting gap.
Conditional on the pre-exit path and the crossing
event, the overshoot is a displacement in \((0,\ln2]\)
plus \(\ln2\) times a nonnegative geometric variable
of mass \(2^{-g-1}\). The first-gap words \((2)\)
and \((3)\) give incommensurable negative ladder
heights, so the renewal law is nonarithmetic. Its
limiting overshoot density is \(\mathbb P(H_->t)/
\mathbb E H_-\).

If the landing lies in \(B\) it is already a visit.
If it lies below one, its subsequent no-visit
probability, as a function of the landing height,
is bounded and continuous except at a countable
set. Indeed the finite truncations are step
functions with countably many possible endpoints,
and their tail errors are uniform on bounded
initial heights by negative drift and the
fair exponential moment. Thus the limiting
overshoot density permits this bounded test.
Using \(f_R(w)=\Pr_{\mathbb P}(w e^{S_m}\notin B
\text{ for all }m\ge1)\) at \(w<1\), the result is
\[
 \ell_R=\frac1{\mathbb E H_-}
        \int_{\ln R}^{\infty} f_R(Re^{-t})\,\mathbb P(H_->t)\,dt.         \tag{3}
\]
It is positive since unusually long outgoing gaps
make the ladder overshoot unbounded, and a source
below \(1/2\) has positive probability of never
returning to height one by the martingale bound.
For \(R\ge3/2\), a path below one can reach the upper
region only by entering the band, so \(f_R\) there is
independent of \(R\). Geometric memorylessness also
gives \(\mathbb P(H_->t+\ln2)=\mathbb P(H_->t)/2\)
for all \(t\ge0\). It follows that \(\ell_{2R}=\ell_R/2\).
The band-void constant and its dyadic behavior have a
direct precedent in Weaver's equation (D.1).
[Weaver, Paper 18 v1, Part D](https://rstation.ai/problems/collatz/papers/18/v1)

The event counted by \(q_R(z)-q_{R,b}(z)\) reaches
\(b\) before revisiting the band, then continues
with no band visit. By the strong Markov property
and the convergence just proved, its probability
is \((\ell_R+o(1))\) times the original probability
of crossing \(b\) before any band visit. To evaluate
the latter, tilt up to the crossing. At any fixed
prefix length \(N\), the no-visit test up through
\(N\) is a fixed event and the cap cannot have yet
been reached for large \(b\), because each upward
increment is at most \(\ln(3/2)\). Conditional on the
prefix, the future tilted overshoot has the same
limit in (1). The omitted tilted probability
is at most the probability that the first band
return is finite but later than \(N\). Letting
\(N\) tend to infinity gives
\[
 \lim_{b\to\infty}b\{q_R(z)-q_{R,b}(z)\}
        =z\,c_{\rm pk}\,\ell_R\,\widetilde q_R(z).                       \tag{4}
\]

In the true-sink formula let \(V_b(z,r)\) be the
backward optimum for paths staying below \(b\),
including the unit condition at the root. It
increases to \(V_\infty(z,r)\) and is bounded
by the stationary inverse capacity \(\varphi(r)/\alpha_*\).
The exact difference of the full and capped
integrands is
\(q_R(V_\infty-V_b)+(q_R-q_{R,b})V_b\).
By (4) and dominated convergence, the second term,
after integration and multiplication by \(b\), tends to
\[
 \frac{c_{\rm pk}\ell_R}{2}
      \int_1^R \widetilde q_R(z)\,\mathbb E_r V_\infty(z,r)\,dz.        \tag{5}
\]
This contribution is strictly positive. For a positive
length interval of root heights below \(R\), one gap
of length one jumps above \(R\), and several further
ones put the tilted walk above \(2R\). Its chance of
never dropping below \(R\) is then positive by the
tilted martingale \(e^{-S_m}\). The unit root itself
gives positive backward payoff. The first term of
the exact integrand difference counts cap violations
on the inverse part before the sink. Equation (5)
does not evaluate that second mechanism and does not
establish existence of a full optimal-loss constant.
[True-sink normalization](adversarial/TRUE_SINK_BAND_MODEL_EN.md) ·
[Stationary inverse capacity](adversarial/ASYMPTOTIC_BAND_SATURATION_EN.md)

## An upper certificate for the incoming contribution

For \(R\ge3/2\), the return from a cap-violating inverse
fragment has a useful explicit upper bound. Put
\(a(z)=\mathbb E_r V_\infty(z,r)\). In the reverse height
process \(Y_j=z e^{-S_j}\) driven by independent fair
geometric gaps, let \(T\) be its first exit above \(b\)
and \(J>T\) its first subsequent value below \(R\).
The latter automatically belongs to the band if it
exists, because a reverse downward step has ratio
\(2/3\). Any incoming band candidate disqualified by
the cap is downstream of such a first return. Its
remaining optimum is at most the full subtree optimum
at that return. Summing over all legal first-return
words and changing ternary variable from the original
root to the return residue yields
\[
 \mathbb E_r[V_\infty(z,r)-V_b(z,r)]
       \le \mathbb E_{\mathbb P}[a(Y_J);J<\infty].                        \tag{6}
\]
For each fixed word the gain \(3^j2^{-D}\) times the
Haar Jacobian \(3^{-j}\) gives the probability
\(2^{-D}\). The first-return condition uses only
the real word, so its remaining ternary variable
is unrestricted in the Haar integral. Subtree
competitions can make (6) strict.

Let \(O^+\) and \(O^-\) be the equilibrium overshoots
for the two ladder laws above and put \(c_-=\mathbb E
e^{-O^-}\). Under \(\mathbb P\) the reverse process has
positive log drift and \(Y_T=b e^{O_b^-}\) with
\(O_b^-\) converging in distribution to \(O^-\).
Conditional on \(Y_T\), the subsequent reverse
downcrossing uses the exponential tilt in (1).
The return height is \(R e^{-O^+_{\ln(Y_T/R)}}\)
and the likelihood factor is
\((R/Y_T)e^{-O^+_{\ln(Y_T/R)}}\). It follows that
\[
 \lim_{b\to\infty}b\,\mathbb E_{\mathbb P}[a(Y_J);J<\infty]
   =R c_-\,\mathbb E[e^{-O^+}a(Re^{-O^+})].                             \tag{7}
\]
The function \(a\) is bounded and continuous outside
a countable set on the band. At finite inverse depth
it is a finite step function. The integrated tail is
bounded uniformly by summing expected gains of all
omitted words. For a word at depth \(j\) the Haar sum
again produces its geometric weight. Ending in the
band requires forward gain at least \(1/R\), so the
exponential moment pays the sum by a uniform
geometric tail. The limiting overshoot distribution
has a density, so one can apply its limit to this test.
The limit for the inner overshoot is uniform for all
thresholds at least \(\ln(b/R)\), and the remaining
factor \(b/Y_T\) is bounded by one. This proves (7)
and gives a computable upper contribution when
inserted in the first term of the true-sink formula.

## Exact numerical enclosure of (1)

The verifier counts the first strict positive record
under the tilted law. At odd depth \(m\), a crossing
from a nonpositive state is only possible at total
gap \(D=\lfloor m\ln3/\ln2\rfloor\): the crossing
step must have gap one. The positive-integer gap
recurrence uses prefix sums for counts at fixed
\((m,D)\). The mass of a word of that total is
\(3^m4^{-D}\), and its contribution to the numerator
adds the exact factor \(1-2^D/3^m\). The denominator
uses a rational enclosure of \(\ln(3^m/2^D)\).
The missing tilted mass is exactly one minus the
computed crossing mass. Its numerator contribution
is between zero and one third of that mass, and its
first-moment contribution between zero and
\(\ln(3/2)\) times that mass. An independent short
word enumeration checks the dynamic recurrence. At odd
horizon 384 the outward-rounded enclosure is
\(0.831837568521\le c_{\rm pk}\le0.831837568523\).
The replay also computes \(c_-\) using the descending
ladder. Given first descent at depth \(m\), the exit
total is \(\lceil m\ln3/\ln2\rceil+G\), with a fresh
nonnegative geometric \(G\). This yields the first
moment and the Laplace numerator by rational counts
and logarithm enclosures. At the same horizon,
\(0.504326946680\le c_-\le0.504326946681\).
[Exact ladder replay](verification/check_peak_ladder_constant.py)

The independent Spitzer recurrence encloses both
quantities more tightly and checks the exact relation
\(c_-=c_{\rm pk}(\ln3-\tfrac43\ln2)/\ln(4/3)\).
The two ladder overshoot laws also admit a quantitative
renewal estimate using the published two-logarithm
bound. This gives logarithmic power remainders for
the terms above, separately from the unknown full
incoming optimization coefficient.
[Independent Spitzer replay](literature/verification/check_spitzer_peak_constant.py) ·
[Quantitative renewal comparison](literature/QUANTITATIVE_PEAK_RENEWAL_EN.md)
