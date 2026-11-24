# High-cap loss approaches the raw coefficient in thin bands

24 November 2026. In a sufficiently thin fixed band, the
high-cap loss of the optimum differs from the raw peak
loss by at most a constant times the square of the
logarithmic band width, in the leading \(b^{-1}\)
normalization. This identifies the first-order
narrow-band coefficient even when the full large-cap
limit at each fixed width remains open.
[Raw high-cap overshoot coefficient](../PEAK_OVERSHOOT_CONSTANT_EN.md) ·
[Thin-band resonance weights](NEAR_NEUTRAL_BAND_BRIDGES_EN.md)

## Two limits and a uniform error

Fix the target, marked set, and normalization \(y\Lambda>0\)
from the capped band optimum. Let \(R=e^\delta\), where
\(0<\delta<1/4\). Write \(A(R;b)\) for total eligible unit gain,
\(K(R;b)\) for optimal unit gain, and \(b=\infty\) for
the uncapped values. The physical cap is \(3bX\);
the \(X\)-limit is taken first at fixed \(R,b\).
With the positive constant \(c_{\rm pk}\) from the
raw ascent overshoot law, there is an absolute \(C\)
such that
\[
\begin{split}
 \limsup_{b\to\infty} b\{K(R;\infty)-K(R;b)\}
      &\le c_{\rm pk}(R-1)/3,\\
 \liminf_{b\to\infty} b\{K(R;\infty)-K(R;b)\}
      &\ge c_{\rm pk}(R-1)/3-C\delta^2 .
\end{split}
\]
In particular both outer limits after
division by \(\delta\), as \(\delta\downarrow0\),
are \(c_{\rm pk}/3\). The argument below also gives
the error \(O(W(\delta)+\delta(1-\ell_R))\), where
\(W\) is the near-resonance sum and \(\ell_R\) is the
limiting chance of avoiding the band from arbitrarily
high initial states.

## Only bad-peak vertices incident to comparisons can mask loss

At finite physical scale retain only comparison edges
between marked unit band vertices at odd distance at
most \(J\). Both restricted independence optima use the
same true marked vertices before the cap test. If a
bad-peak vertex is isolated in the uncapped graph, its
gain is lost on imposing the cap. The other components
cannot increase their optimum after deletion. The
difference of these restricted optima is at least the
total bad-peak weight minus the bad-peak weight incident
to a restricted edge.

Any remaining long comparison is removed by deleting
its earlier endpoint, which belongs to the set of
sources with a band visit beyond \(J\). Its total
weight tends to zero as \(J\to\infty\) after \(X\to\infty\),
by the relative late-high estimate. Its bound for
the uncapped graph also bounds the corresponding
capped set. Thus we can estimate incident bad peaks
at a finite \(J\), then send \(J\) to infinity for
each fixed \(b\).

First consider a bad-peak root at \(Xz\) with a band
ancestor at fixed depth \(m\le J\) and total \(D\).
The inverse word imposes one residue modulo \(3^m\)
whose Haar weight is \(3^{-m}\), before further unit
conditions. The root's forward cap violation depends
on its future dyadic word. Finite parity and ternary
transfer factor these tests, and then the late-high
estimate gives the full forward cap failure
probability. The homogeneous martingale bounds this
probability by \(z/b\le R/b\). The inverse band's
overlap in log height has length
\((\delta-|m\ln3-D\ln2|)_+\).
On that overlap \(3^{-m}\le R2^{-D}\).
Summing over the words and depths pays a total
at most \(C W(\delta)/b\), uniformly in \(J\).
For a fixed \(m\), the actual comparison can only
use finitely many totals, since its endpoint
ratio is at most \(4^m2^{-D}\) and at least \(1/R\).

Next consider a bad-peak source with a forward band
visit. If it makes a band visit before its first high
crossing, the strong Markov property at that first
visit bounds its future crossing probability by
\(R/b\). A union over all near-resonant return words
and integration over their overlaps gives the same
bound \(C W(\delta)/b\).

Otherwise the first high crossing occurs before
any subsequent band visit. The crossing itself has
probability at most \(z/b\). Its landing height
is at least \(b\), and at any such height the chance
of a later band visit is at most \(1-\ell_R+o_b(1)\).
The convergence at infinity applies uniformly over
heights at least \(b\). Thus the integral over this
last case costs at most \(C\delta(1-\ell_R+o_b(1))/b\).
All three bounds transfer to the actual normalized
gain, with the ordinary peak correspondence and
stable finite-prefix height tests of the capped
optimum. Finite absolute prefix errors vanish as
\(X\to\infty\), before the further limits.

Combining the isolated-vertex lower estimate and the
raw peak identity gives
\[
 \limsup_{b\to\infty} b\bigl(
 A(R;\infty)-A(R;b)-K(R;\infty)+K(R;b)\bigr)
 \le C\{W(\delta)+\delta(1-\ell_R)\}.
\]
The expression in parentheses is nonnegative,
since deleting all bad-peak vertices from an
uncapped optimizer gives an admissible capped
antichain. The raw loss has exact limit
\(c_{\rm pk}(R-1)/3\) after multiplication by \(b\).

## Band visits after descent from large height

The probability \(1-\ell_R\) is \(O(\delta)\).
Indeed for a walk descending from arbitrarily high
height the overshoot below \(R\) has the equilibrium
descending ladder density, bounded by
\(1/\mathbb E H_-\).
Landing directly in the band costs \(O(\delta)\).
For landing at log height \(-x<0\), the union bound
over later visits uses
\(\sum_{j\ge1}\Pr(S_j\in[x,x+\delta))\).
Integrating against the bounded overshoot density
costs at most
\[
 C\sum_{j\ge1}\int_0^\infty
               \Pr(S_j\in[x,x+\delta))\,dx
 \le C\delta\sum_{j\ge1}\Pr(S_j\ge0)
 =O(\delta).
\]
The sum is finite by the square-root moment bound
for the negative-drift fair valuation walk. The
finite irrationality measure for the two log slopes
makes \(W(\delta)=o(\delta^k)\) for every fixed \(k\).
In particular the displayed error on the high-cap
loss is \(O(\delta^2)\).

The descent calculation also gives the sharp
first term \(1-\ell_R\sim\delta/d\), where
\(d=\ln(4/3)\) is the negative mean log increment.
To see this, let \(L\) be the first strict descending
ladder time and \(H_-=-S_L\). Its time has geometric
tail because \(L>n\) implies \(S_n\ge0\).
For one excursion between descending records define
the expected visit reward from log height \(x\) by
\[
 g(x)=\mathbb E\sum_{j=0}^{L-1}
       \mathbf1_{\{x+S_j\in[0,\delta)\}}.
\]
It is directly Riemann integrable. Each summand for a
fixed path is an interval indicator of width \(\delta\).
The total upper sums and their tails are bounded by
these widths plus two mesh cells per indicator
and the integrable excursion length. On compact
sets finite time truncations converge uniformly.
Each truncation has only finitely many discontinuities
there, since at each fixed time the sum is supported
on a fixed translate of the \(\ln2\) lattice.
Also \(\int g(x)dx=\delta\,\mathbb E L\).
The nonarithmetic renewal theorem for descending
ladder heights now gives expected total visits
tending to \(\delta\,\mathbb E L/\mathbb E H_-\)
as the initial height goes to infinity.
Wald's identity makes this ratio \(\delta/d\).
After the first band visit, its expected number of
extra visits is at most
\(C e^{-I m_\delta}\), uniformly over all
starting heights inside the band. This follows
from the exact fixed-total near-resonance
probabilities summed over future clocks.
The strong Markov property at the first visit
therefore gives
\[
 1-\ell_R=\frac{\delta}{d}\bigl(1+O(e^{-I m_\delta})\bigr).
\]
This sharp avoidance term concerns a scalar
late walk. For the optimal cap problem the
possible competitions among incoming
subtrees at a fixed width remain unresolved.
[Descending ladder law](../PEAK_OVERSHOOT_CONSTANT_EN.md) ·
[Two-logarithm estimate and exact near-neutral probabilities](NEAR_NEUTRAL_BAND_BRIDGES_EN.md)
