# Bounded pointwise inverse weights without a lower floor

22 November 2026. Paper proof for actual positive odd integer states.
The endpoint \(q=3/2\) admits a bounded strictly positive weight
whose infimum on each unit ball is zero. At \(q=1\), bounded strictly
positive weights on the full integer unit graph are equivalent to
boundedness of every forward orbit. The statements here concern
pointwise functions on discrete integers. The corresponding
essential-boundedness question on the full Haar unit space has
a separate domain.

## A criterion in terms of forward growth

Let \(D\) be a nonempty subset of the positive odd units closed
under unit inverse parents and put
\[
 \omega(x)=\frac{3}{2^{a(x)}},\qquad
 Kh(y)=\sum_{x\in D:S(x)=y}\omega(x)h(x),\qquad
 \Omega_i(x)=\prod_{j<i}\omega(S^j(x)).
\]

The empty product is one. The sum is understood as the supremum of
finite subsums. Fix \(q>0\). There is a bounded \(h:D\to(0,\infty)\)
satisfying \(Kh\le qh\) if and only if both of these hold.

1. For each \(x\in D\),
   \(\Phi_x=\sup_{i:S^i(x)\in D}q^{-i}\Omega_i(x)<\infty\).
2. For each positive cycle in \(D\) with period \(p\), its gain
   \(\lambda=\Omega_p(x)\) satisfies \(\lambda<q^p\).

The constants \(\Phi_x\) may vary with \(x\). Inverse closure implies
that if a forward orbit from \(D\) returns to \(D\) after any steps,
the intervening odd states belong to \(D\).

**Necessity.** Keep just the specified forward path in the
iterated inverse inequality. This gives
\(h(S^i(x))\ge q^{-i}\Omega_i(x)h(x)\) whenever \(S^i(x)\in D\).
An upper bound for \(h\) proves the first criterion. At each cycle
state there is another actual unit parent in \(D\), because every
six consecutive exponents contain exactly two legal unit parents.
Its term is positive, so each cycle-edge inequality is strict.
Multiplying around the cycle proves \(\lambda<q^p\).

**Sufficiency.** For fixed \(x\in D\) set
\[
 G_x(y)=\sum_{i\ge0:S^i(x)=y}q^{-i}\Omega_i(x).
\]
If the forward orbit of \(x\) reaches no cycle in \(D\), there
is at most one term for each \(y\in D\), so \(G_x(y)\le\Phi_x\).
Otherwise let \(p\) and \(\lambda\) be the period and gain of
the cycle it reaches. The times of visits to one of its cycle
states form one arithmetic progression after first entry.
The successive terms have ratio \(\lambda/q^p<1\). All earlier
states still have at most one visit. Put \(C_x=1\) in the first
case and \(C_x=(1-\lambda/q^p)^{-1}\) in the second. Then
\(G_x(y)\le C_x\Phi_x\) for every \(y\in D\).

Choose \(f(x)=2^{-x}/(C_x\Phi_x)>0\) and define
\(h(y)=\sum_{x\in D}f(x)G_x(y)\). Every term is nonnegative.
The upper estimate is at most \(\sum_{x\ge1}2^{-x}=1\), while the
time-zero term makes \(h(y)\ge f(y)>0\). Applying \(K\) to the
series advances the forward paths by one step. Inverse closure
and nonnegative summation justify exchanging the sums, giving
\[
 Kh=q(h-f).
\]

This is the usual positive Green series, evaluated here using
single-source deterministic forward trajectories. Vere-Jones
uses the same fixed-source resolvent row as an almost invariant
weight under his different irreducibility hypotheses.
[Vere-Jones, 1967, Section 3 and opening of Section 4](https://msp.org/pjm/1967/22-2/pjm-v22-n2-p19-p.pdf#page=10)

## Endpoint consequences on the actual graph

For \(q=3/2\) each normalized step weight is \(2^{1-a(x)}\le1\).
Any positive cycle has a step with \(a(x)\ge2\), since otherwise
every step strictly increases the state. Thus on that cycle the
normalized multiplier is at most \(1/2\). The construction can
use \(f(x)=2^{-x}\) directly and gives \(0<h\le2\) and
\(Kh=(3/2)(h-f)\) on any inverse-closed domain. The two-ball
endpoint obstruction then gives infimum zero on each unit ball
of its domain.
[Two-ball obstruction](literature/ONE_BALL_ENDPOINT_EN.md)

This explicit weight also decays in physical height. Let
\(g=\log_2 3\) and \(\tau=\log 2/\log g\). A run of \(r\)
ones from \(x\) has endpoint \(z+1=(3/2)^r(x+1)\) and
\(2^r\mid x+1\), hence \(z+1\le(x+1)^g\). Steps with
exponent at least two are nonincreasing. If a path from
\(x\) to \(y\) has \(B\) such steps, it has at most \(B+1\)
one-runs, so
\(\log(y+1)\le g^{B+1}\log(x+1)\). Its normalized gain
is at most \(2^{-B}\), which is at most
\(2(\log(x+1)/\log(y+1))^\tau\).
The first-visit weight and geometric cycle sum therefore give
\(G_x(y)\le 4(\log(x+1)/\log(y+1))^\tau\).
Summing this against \(2^{-x}\) gives
\(h(y)=O((\log(y+1))^{-\tau})\).

For \(q=1\) every actual positive cycle has \(\lambda<1\),
because \(S(x)=\omega(x)x(1+1/(3x))\) and the correction factors
are strictly larger than one. If every forward orbit is bounded,
each is eventually periodic and \(\Phi_x<\infty\). In fact
\(\Omega_i(x)\le S^i(x)/x\) for every \(i\). Conversely an
unbounded forward orbit has no repeated state. After entering
the odd units, along its full injective forward path the checked
v7 first-arrival correction bound gives
\(S^i(x)=x\Omega_i(x)P_i\) with \(1\le P_i\le \exp(27)\).
Hence \(\Omega_i(x)\) is unbounded on that path and violates
the necessary condition for a bounded strictly positive weight
on the full unit graph at \(q=1\). The equivalence concerns
unbounded orbits. Classification of bounded cycles remains separate.
[Published first-arrival correction bound](https://doi.org/10.5281/zenodo.24284425)

More generally, for any \(q\ge1\) the same argument shows on the
full unit graph that bounded strictly positive weights exist
exactly when every individual orbit satisfies
\(S^i(x)=O_x(q^i)\). The bounded orbits satisfy both conditions.
For an injective orbit the v7 correction product compares
\(\Omega_i(x)\) directly to \(S^i(x)/x\) with constants
independent of \(i\).

For each fixed \(q\) in the range \(3/4<q\le15/16\), a bounded
strictly positive weight on the full unit graph is equivalent to
every positive orbit reaching one. A weight implies boundedness
because \(q<1\) also gives a bounded weight at one. Any positive
unit cycle other than the fixed point one has all states at
least five, so its geometric mean gain is at least \(15/16\):
each inverse correction factor is \(3x/(3x+1)\ge15/16\).
Such a cycle would violate the strict cycle condition. Conversely,
assuming all orbits reach one, each source has a finite preperiod,
and the only cycle gain is \(3/4<q\). Both conditions in the
criterion then hold. At \(q=3/4\), the fixed point one itself
and its positive side-parent term violate the strict condition.

## Logarithmic lower floors at \(q=3/2\)

On the full positive odd unit graph, a floor
\(h(x)\ge c/(\ln(x+1))^\sigma\) on one unit ball, with
\(0\le\sigma<1\), prohibits a finite upper cap on any unit ball.
Use the two-ball construction with a length-\(L\) exponent-one
chain and fixed portal and side exponents. The least positive
odd target representative has height \(O(3^L)\), since the two
balls and exponents are fixed. The exponent-one predecessors
decrease in height, so all displayed side parents \(z_i\) also
satisfy \(z_i=O(3^L)\). At \(q=3/2\) the normalized chain gain
is one. Iterating the two-parent inequality therefore contributes
a fixed positive multiple of \(\sum_{i<L}h(z_i)\), which is
\(\gg L^{1-\sigma}\). This exclusion is an elementary paper
consequence of the exact two-ball construction.
[Two-ball chain and least representatives](literature/ONE_BALL_ENDPOINT_EN.md)

In the other direction, use the prior finite atom bound
\(\rho_k\le(5/3)(3/2)^k\) in supremum norm. On every inverse-closed
unit domain there is a bounded positive weight with any lower
floor \(f(x)=\psi(\ln(x+1))\), where \(\psi\) is a finite-valued
positive nonincreasing integrable function on \([0,\infty)\).
Set \(q=3/2\) and \(h=\sum_{k\ge0}q^{-k}K^k f\).
For \(L=\lfloor\log_q(y+1)\rfloor\) and \(k\le L\), every
actual source \(x\) at depth \(k\) satisfies \(x+1\ge(y+1)/q^k\),
by \(S(x)+1\le q(x+1)\) at every step. The finite atom bound
and monotonicity of \(\psi\) give
\[
 \sum_{k=0}^{L}q^{-k}K^k f(y)
 \le \frac53\sum_{j\ge0}\psi(j\ln q).
\]
The series on the right is finite by the integral test.

For \(k>L\), the actual homogeneous gain obeys
\(q^{-k}\Omega_k(x)\le y/(q^k x)\le1/x\).
Each physical source visits a nonperiodic target at most once.
For a periodic target, its successive visits have normalized
gain ratio at most \(1/2\), as in the endpoint construction above.
Grouping by physical source bounds this entire tail by
\(2\sum_{x\ge1}\psi(\ln(x+1))/x\). The latter series is finite
by grouping \(x\) into bands \([e^j,e^{j+1})\) of uniformly
bounded reciprocal sum. This proves a uniform upper bound for
\(h\). Nonnegative summation gives \(Kh=q(h-f)\), and the
time-zero term gives \(h\ge f\).

In particular every logarithmic floor exponent \(\sigma>1\)
is attained, as is the floor of order
\(1/[\ln(x+1)(\ln\ln(x+3))^{1+\epsilon}]\) for each
\(\epsilon>0\), after changing the constant on bounded heights.
The accompanying tilted-row argument attains the exact
\(1/\ln(x+1)\) floor, up to a fixed constant. The existence
proofs use the prior finite peak certificate.
[Peak certificate and its source audit](literature/ONE_BALL_ENDPOINT_EN.md)
[Critical logarithmic floor](adversarial/CRITICAL_LOG_FLOOR_EN.md)
