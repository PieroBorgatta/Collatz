# A quantitative peak cutoff from marked clock certificates

22 November 2026. This is a paper deduction from the finite
entrance transport, Leen's finite pair absorption bound, and
Shaik's upper peak control along a quantitative descent witness.
The cutoff is explicit in a finite verified entrance certificate
and the mask proportions, with constants inherited from the written
analytic inputs. The source-prefix thinning uses the empirical
marked count in the same dyadic band.
[Scalar transport](MARKED_CLOCK_TRANSPORT_EN.md) ·
[Leen, pair absorption and exact cylinders](https://doi.org/10.5281/zenodo.23268755) ·
[Leen, growing-residue transfer for stable labels](https://doi.org/10.5281/zenodo.23268759) ·
[Shaik, Proposition 6.4](https://shaikidris.github.io/polylog/paper/)

## Statement

Keep the nonperiodic target \(y\), specified actual odd parent \(p\),
and certificate \(N,b,H,s\) of the scalar transport. Set \(Y=2^M\).
For a sufficiently large constant \(C_D\), strengthen the required
size of the source octave to
\[
 M\ \ge\ C_D\left[(1+\ln N+H)^2+
                      s^{-2}(1+\ln(1/s))\right].
\]
Let a prescribed parity mask in \([Y,2Y)\) have fair fraction at
most \(c s\), for a sufficiently small absolute \(c>0\).
Then there is an inverse-prefix-free family of at least
\(c' sY\) actual odd unit sources in \([Y,2Y)\) outside
the mask. Their first arrivals at \(y\) use a different last
odd parent, occur in the ordinary window
\[
 |\tau_y(v)-(3/\ln(4/3))\ln v|
       \le \sigma_{\rm ord}\sqrt{\ln v},
\]
and stay at ordinary height at most \(C_* Y\) through arrival.
The raw homogeneous gain of the family is at least \(c''ys\).
The constants \(c',c'',C_*\) are absolute apart from the fixed
analytic inputs.

For a supplied finite nonperiodic odd unit segment
\(b_0=n_0,n_1,\ldots,n_J\), use the certificate at each \(n_j\)
with \(p=n_{j-1}\). Taking one \(Y\) above all the cutoffs, with
the stipulated small mask fractions, gives total relative gain at
least \(c'' b_0\sum_{j=1}^J s_j\). Source sets for different targets
are disjoint by the off-parent guard. Here relative gain divides
the raw gain by the homogeneous gain from the original \(b_0\)
to the observed target, as in the earlier mass theorem.

## Prescribed initial bits and unit sources

Fix absolute \(R\ge16\) and \(J_*\ge1\) so the fair probability
of either event
\[
 \max_{j\ge0} F_j>R/4,\qquad
 \sup_{j\ge J_*}F_j\ge1/16,\qquad F_j=3^{O_j}/2^j
\]
is at most \(1/8\). Here \(O_j\) counts odd shortcut departures.
The first estimate uses the mean-one positive martingale, and
the second uses \(\mathbb E F_j^\theta=\lambda^j\) with
\(0<\theta<1\) and \(0<\lambda<1\).
Truncate at \(K\ge J_*\), where \(K=O(1+\ln(1/s))\) is chosen
so the fair bad fraction after \(K\) is at most \(cs\).
The admissible odd unit residues avoiding both truncated tests
form a set \(E_Q\) modulo \(Q=3\cdot2^K\). Its fraction is
at least \((2/3)(1/2-1/8)=1/4\).
The exact parity bijection gives the binary part, and CRT leaves
two of the three lifts for the unit constraint.

Let \(H_Y(v)\in[0,1]\) be the smooth ordinary clock weight
on the label \(A_E\) of the scalar transport, extended by zero for
other starts. For even \(v\), the label means that the first odd
state at most \(N\) on its ordinary orbit lies in the same set
\(E\). All starts counted lie above \(N\), so this remains a
subset of the same off-parent mark. The scalar transport on odd
starts and nonnegativity on even starts give
\(Y^{-1}\sum_{Y\le v<2Y}H_Y(v)\ge c_0s\).

For clarity, the quantitative spatial step follows directly from
random shifts. Put \(a(v)=\mathbf1_{E_Q}(v\bmod Q)-|E_Q|/Q\).
Averaging shifts \(0\le d<Q\), the absolute discrepancy of the
weighted sample from its unrestricted mean is bounded by
\[
 \frac1Q\sum_{d<Q}\frac1Y\sum_{Y\le v<2Y}
          |H_Y(v)-H_Y(v+d)| +\frac{Q-1}{Y}.
\]
Indeed the average of \(a(v-d)\) is zero, and shifting the
interval creates only endpoint terms. Take shortcut horizon
\(t=\lfloor M/2\rfloor\). The uniform pair absorption bound and
exact cylinders give failure fraction
\(O(\sqrt{(1+\ln(1+d))/t})\) on the aligned band. On success
the two ordinary paths meet at common time at most \(2t\),
at a common shortcut endpoint. The first \(t\) shortcut steps
of both paths stay above \(N\), since the states are at least
\(Y2^{-t}\) and the extra ordinary states are no smaller than
the next shortcut endpoint. This lower bound exceeds \(N\)
in the specified size range. On successful pairs the label and
raw first-hit clock therefore agree. Changing the logarithmic
normalization of this same clock from \(v\) to \(v+d\) changes
the smooth weight by \(O(d/(Y\sqrt{\ln Y}))\). The bound follows
by differentiating on the compact support of the weight's
derivative.

These comparisons give a total error
\[
 O\!\left(\sqrt{\frac{1+\ln Q}{M}}+\frac QY\right).
\]
It is a small fraction of \(s\) at the stated \(M\).
Thus the actual starts with both initial tests and the unit
constraint have weight at least a fixed multiple of \(sY\).
The remaining bad parity events with \(K<j\le M\) cost at most
\(csY\) by the fair fractional-moment bound. Subtract the mask
and the Shaik timeout and high-prefix failures. The latter
fraction can be \(O(M^{-2})\) by choosing a sufficiently large
fixed polylogarithmic target exponent in Proposition 6.4.
Both subtractions cost at most a small fraction of \(sY\).
Every remaining weight is at most one and is positive only in
the specified ordinary clock window.

The central clock supplies the full source parity precision
with no shallow removal. If \(j\) is the odd depth and \(A\)
the shortcut clock, then \(j\le A\) and \(\tau_y=A+j\).
For the displayed ordinary window, \(\tau_y/2>M\) for large
\(M\). One also has \(3^j>y\). In fact the affine clock
identity in the scalar note, \(\ln P=O(\ln(j+1))\), and the
central ordinary clock give
\(j\ge \ln Y/d-O(\sqrt{\ln Y}+\ln\ln Y)\), where the
target term \(\log_2 y\) can only increase the lower bound.
Since \(y\le N<Y\) and \(\ln3/(2d)>1\), the claimed odd-depth
inequality follows. Thus the earlier full-prefix and deep
formulations both apply.

## Physical heights and the actual antichain

The two prefix tests bound the first high block from
Proposition 6.4, using its multiplicative correction at most
two. Every ordinary height in that block is at most \(C_*Y\),
and its ordinary values after \(2J_*+2\) are below \(Y\).
Later high blocks have exponent \(r_{\rm hi}(1+\tau)<1\)
relative to the initial scale, and the low blocks are
polylogarithmic. Both stay below \(Y\) for all sufficiently
large \(M\). The constructed witness time is
\((3/d)\ln v+O(\sqrt{\ln v\,\ln\ln v})\). If the actual arrival
is later than that witness, the remaining ordinary interval has
length \(O(\sqrt{\ln Y\,\ln\ln Y})\) by the ordinary window.
It starts at polylogarithmic height. Even fourfold growth per
ordinary step gives \(Y^{o(1)}\) throughout that interval,
again below \(Y\) at a sufficiently large absolute scale.

All remaining starts are in \([Y,2Y)\), so a path can visit
another such start only in its first \(2J_*+2\) ordinary
departures before the target. It cannot visit such a start
after reaching the nonperiodic \(y\), because that start
would return to \(y\). Rank the finite predecessor poset by
maximum chain length. Some rank class gives an actual
antichain of size at least \(c'sY\). Each source's raw
gain is \(y/(vP)\ge y/(2Ye^{27})\) by the published
first-arrival correction bound on these odd unit paths.
For the relative gain, the observed homogeneous gain
is at most \(y/b_0\) by the positive correction product.
The asserted summed bounds follow.
[Published correction bound](https://doi.org/10.5281/zenodo.24284425) ·
[Earlier asymptotic marked catalogue](../post_v7_research_2026-11-22/literature/OFF_PARENT_DENSITY_CATALOGUES_EN.md)
