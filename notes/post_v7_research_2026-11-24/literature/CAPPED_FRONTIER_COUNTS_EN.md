# Exact expected frontier bounds for capped charge certificates

24 November 2026. The expected number of unfinished inverse
branches gives the error bound for a capped charge certificate.
A prefix-sum count of positive valuation totals computes a
sharper bound than the geometric moment estimate. The calculation
requires no enumeration of the whole ternary quotient.
[Capped charge certificate](../CAPPED_CHARGE_EN.md) ·
[Weaver, Paper 215 v1, depth truncation in Theorem 1](https://rstation.ai/problems/collatz/papers/215/v1)

## Exact finite expected frontier

Fix scaled root height \(z\in[1,R)\) and the scaled odd-state
cap \(b\ge R\). Let \(N_j(z,r)\) count the unit nodes of the
capped odd inverse tree at depth \(j\ge1\), with \(r\) an
unconditioned Haar ternary root. A valuation word with
positive letters \(e_i\) and partial totals \(D_i\) survives its
height tests precisely when
\[
 2^{D_i}z<b3^i\qquad(1\le i\le j).
\]
Independently of these real tests, its integrality at all steps
fixes one root class modulo \(3^j\). The final source is a unit
on two of its three lifts modulo \(3^{j+1}\). All earlier
states, including the root, are already units because they
have an odd predecessor in the same word. Hence
\[
 \mathbb E_r N_j(z,r)=\frac{2}{3^{j+1}}\,A_j(b/z),
\]
where \(A_j(b/z)\) counts positive compositions with all the
displayed partial-total bounds. This is an equality for the
expected count; the probability of a nonempty frontier is
at most that count.

Start with \(a_0(0)=1\). For each depth \(i\ge1\) compute
\[
 a_i(D)=\mathbf1_{\{2^D z<b3^i\}}
                    \sum_{d<D}a_{i-1}(d).
\]
Then \(A_j=\sum_D a_j(D)\). Successive prefix sums give
the recursion in \(O_b(j^2)\) integer operations. At rational
\(b/z=P/Q\), the last allowed \(D\) at each depth is the
largest integer for which \(2^D Q<P3^i\), so the comparisons
are exact. In particular one can use the uniform bound at
\(z=1\) to obtain
\[
 0\le U_j(R;b)-L_j(R;b)
       \le \frac{\ln R}{3^{j+1}}A_j(b).
\]
This uses \(q_b(z)\le1\) and the initial odd factor \(1/2\).
For a tighter bound integrate the same expectation on the
height cells \([1,R)\) cut by \(z=b3^i2^{-D}\).
For each \(i\le j\) only \(O(1+\ln R)\) such boundaries
lie in the band, so that integral can also be accumulated
as a finite sum of rational multiples of logarithms.

## The exponential rate of this upper bound

Let \(a=\log_2 3\) and let \(D_{\max}\) satisfy the final
height test. If all earlier tests are dropped, the positive
composition count is exactly
\[
 \sum_{D=j}^{D_{\max}}\binom{D-1}{j-1}
                  =\binom{D_{\max}}j.
\]
For fixed \(b\) the endpoint-only expectation is therefore
\(O_b(j^{-1/2}\rho_*^j)\), where
\[
 \rho_*=\frac{a^a}{3(a-1)^{a-1}}<1.
\]
The estimate follows by Stirling with
\(D_{\max}=aj+O_b(1)\). This is the optimal exponential
constant in the elementary one-sided product moment, since
\(\rho_*=\min_{t\ge0}3^t/(2^{1+t}-1)\).

The expected fully guarded count satisfies the sharper
two-sided order
\[
 c j^{-3/2}\rho_*^j
 \ \le\ \mathbb E_r N_j(z,r)\
 \le\ C_b j^{-3/2}\rho_*^j
 \qquad(1\le z<b).
\]
For the lower bound take \(D=\lfloor aj\rfloor\),
so the total log gain
of every word with that total is positive. Rotate each word
after a minimum of its log partial sums up to depth \(j-1\).
Every new partial sum is nonnegative, and it is positive
at every nonempty depth by irrationality of \(a\).
Thus the rotated word satisfies all height tests already
at cap ratio one. Each rotation class has at most \(j\)
words. This gives at least
\(j^{-1}\binom{\lfloor aj\rfloor-1}{j-1}\) surviving
words, and the expected count is at least
\(c j^{-3/2}\rho_*^j\).

For the upper bound let \(S_i=\ln F_i\) under independent
geometric valuations, and put \(\ell=\ln(b/z)\). Tilt the
increments by the minimizing exponent \(t_*>0\) of their
exponential moment. Under the tilted law the increments
are centered and the valuations are still geometric,
with fixed parameters. Since \(3^{-j}=2^{-D}/F_j\), the
exact expectation is
\[
 \frac23\,\rho_*^j\,
   \mathbb E_*\!\left[e^{-(1+t_*)S_j};
                  \min_{1\le i\le j}S_i>-\ell\right].
\]

For this centered walk and for its sign reversal, the
probability of survival for \(m\) steps above zero from
height \(s\ge0\) is \(O((1+s)/\sqrt m)\). To see this,
assume \(s<H=\lfloor\sqrt m\rfloor\), as the other
case follows by enlarging the constant. Stop when the
walk leaves \([0,H]\). Its overshoot on each side has
uniformly bounded first and second moments, conditionally
on exiting on that side. One side has bounded increments.
On the other, the geometric law gives the bound by
memorylessness. The exit time has finite expectation
because a fixed run of increasing steps exits from
any point in the bounded interval. Optional stopping of
the centered walk bounds the upper-exit probability by
\(O((1+s)/H)\). Optional stopping of the squared walk
minus its variance times the clock then bounds mean
exit time by \(O((1+s)(1+H))\). Indeed the upper exit
has second moment \(H^2+O(H+1)\), and the lower exit
has bounded second moment. Pay the upper exit and the
event of no exit through time \(m\) to obtain the
survival bound.

Divide the \(j\) increments into three blocks of
comparable lengths. For \(S_j\in[-\ell+k,-\ell+k+1)\)
with \(k\ge0\), the first block must survive from height
\(\ell\). The reversed last block, with increments
negated, must survive from height \(k+1\). These events
depend on disjoint blocks and cost \(O((1+\ell)(2+k)/j)\).
Conditional on the outer two blocks, the sum of the middle
block must hit a specified interval of width one. Its
negative-binomial mass function has maximum \(O(j^{-1/2})\)
by Stirling, and the interval spans only boundedly many
possible values. Thus the joint probability of this bin
and survival is \(O((1+\ell)(2+k)j^{-3/2})\).
Summing the bins with the exponential weight gives the
claimed bound, since \(0\le\ell\le\ln b\).

This uses the usual three-block ballot argument specialized
to geometric increments. It bounds the first moment of
the capped inverse frontier without any independence
between different inverse branches.
[Addario-Berry and Reed, finite-variance ballot bounds](https://arxiv.org/abs/0802.2491) ·
[Weaver, Paper 178, tilted-walk bounds for smaller-orbit meetings](https://rstation.ai/problems/collatz/papers/178)

## Finite verification

The standard-library replay checked all ternary roots through
depth five at four rational cap ratios, comparing the total
frontier count to twice the prefix-sum answer. All twenty
exact comparisons passed. Some expectations at root height
one and cap two are shown below, rounded for display.

| Odd depth | All prefix height bounds | Endpoint-only bound | Original geometric bound |
| ---: | ---: | ---: | ---: |
| 20 | 0.0121360 | 0.0431712 | 0.957645 |
| 40 | 0.00167909 | 0.0137444 | 0.324238 |
| 80 | 0.0000640563 | 0.000734114 | 0.0371692 |
| 120 | 0.00000475857 | 0.000120566 | 0.00426090 |
| 200 | 0.0000000202811 | 0.000000522582 | 0.0000559937 |

The first two columns are obtained as exact rational counts
before displaying their decimal values.
[Exact finite replay](../../../work/post_v7_research_2026-11-24/literature/check_capped_frontier.py)
