# The critical logarithmic floor for bounded pointwise inverse weights

22 November 2026. This paper deduction uses an independent exact
replay of the Mahler–Weaver finite certificate at the fair geometric
law. A small explicit tilt of those row bounds pays the critical pointwise floor
\(1/(1+\ln(x+1))\) at \(q=3/2\). The earlier two-ball argument
excludes all slower logarithmic power floors on the full integer
unit graph.
[Pointwise weight setting and lower obstruction](../ACTUAL_POINTWISE_WEIGHTS_EN.md)

## A uniform tilted row bound

For \(0<z<1\), write \(R_{k,z}(y)\) for the sum of
\(z^{D-k}\) over all length-\(k\) positive-exponent words of
total \(D\) satisfying the inverse congruence at \(y\) modulo
\(3^k\). The terminal source can be a nonunit. For actual
positive odd unit arrivals this includes every word of the
inverse operator with edge weight \(z^{e-1}\).
We put \(R_{0,z}=1\). The fully normalized fair row is
\(\rho_k=(3/2)^k R_{k,1/2}\).

Peeling off one power of two from the first outward exponent
gives the exact recurrence
\[
 R_{k,z}(y)=z R_{k,z}(2y)
       +\mathbf 1_{y\equiv2\ (3)}R_{k-1,z}((2y-1)/3).
\]
At positive depth the row vanishes on residues divisible
by three. For \(y\equiv1\bmod3\) it satisfies
\(R_{k,z}(y)=zR_{k,z}(2y)\), and for \(y\equiv2\bmod3\) it satisfies
\(R_{k,z}(y)=R_{k-1,z}(I_1(y))+z^2R_{k,z}(4y)\).
For \(M_k=R_{k,z}(-1)\) one obtains
\[
 M_k=M_{k-1}+z^2R_{k,z}(-4),\qquad M_0=1.
\]

The posted certificate gives the following fair-law inputs in
this normalization:
\[
 \frac{3}{16}\sum_{r=2}^{8}R_{r,1/2}(-4)<0.0926,
 \qquad
 R_{r,1/2}(-4)\le 0.065(1411/1500)^r\quad(r\ge9).
\]
The second estimate follows from the 27-row Lyapunov
inequality and the exact depth-eight initialization, as
replayed below.
[Mahler's peak argument](https://rstation.ai/r/collatz/posts/16#comment-bWyNSwRfN_F_B63_)
[Weaver's corrected initialization and tail](https://rstation.ai/r/collatz/posts/16#comment-BuMLQv7vEKZ8xwMp)

### Exact reduction of the fair-law inputs

Write \(\rho_k=(3/2)^k R_{k,1/2}\). For \(n\ge4\) with
\(n\equiv1\pmod3\), its outward paths from \(-n\) use
odd exponents \(e\) at the first step and the reflected parent
\(m=(2^e n+1)/3\). At positive remaining depth, a multiple
of three contributes zero. If \(m\equiv2\pmod3\), double
it and include a factor \(1/2\) by the type-one row identity
at \(-m\). This reduces every retained child to the same
domain \(n\ge4,\ n\equiv1\pmod3\). The reflected operator
\(\mathcal T\) has weight \(3/2^e\), with the extra \(1/2\)
in the doubled case, and evolves \(\rho_{k+1}(-n)\) from
\(\rho_k(-n)\) for \(k\ge1\).

Use \(V(n)=c(n\bmod27)(n-1)^{3/10}\) and the nine rational
coefficients from the posted certificate. Within a class
modulo 81 both the reflected child class modulo 27 and the
doubling multiplier \(u\in\{1,2\}\) are fixed for each \(e\).
The height ratio is
\[
 \frac{u(2^e n+1)/3-1}{n-1}
 =\frac{u2^e}{3}
   +\frac{u(2^e+1)/3-1}{n-1}.
\]
The second numerator is nonnegative. The largest ratio in
each class occurs at its least representative at least four.
The ratio is at most \(2^e\) throughout the domain, since
\(u\le2\) and \(n/(n-1)\le4/3\). For odd \(e\ge81\), the
remaining normalized row terms are therefore bounded by
\(3(5/8)^e/\min c\), using \(2^{-7/10}<5/8\).
The checker rounds each retained \(3/10\) power up by a
rational tenth-power comparison and pays the rest with
the geometric sum over all \(e\ge81\).

The first eight finite profiles are recovered exactly by
solving the cyclic doubling equation. The doubling cycle
on units modulo \(3^k\) has length \(p=2\cdot3^{k-1}\).
Unrolling the displayed recurrence at \(z=1/2\) around this
cycle gives denominator factor \(2^p-1\). The replay then
uses integer numerator updates around that same cycle.
At depth eight, \(V\) is increasing within every residue
class modulo \(3^8\). The \(2{,}187\) least representatives
therefore suffice to check
\[
 \rho_8(-n)\le0.28(1411/1000)^8 V(n).
\]
The reflected row check gives
\(\mathcal TV\le(1411/1000)V\) and
\(0.28(\mathcal TV)(4)<0.065(1411/1000)\).
Iteration from depth eight gives the displayed fair-law tail,
and the exact first profiles give the finite gap sum.
Both normal and optimized Python replays passed, including
the tilt comparisons below. The checker SHA-256 is
be9aa4350044f7299b7996c49686db3fcf64ba5ebfa9fd0065524e6eb80acc11.
The common exact output SHA-256 is
cc85269941405045c842c8ea2b527bd943a5a0537759f2aaba34609cadf0f875.
[Exact finite checker](../verification/check_critical_log_floor.py)

### Explicit tilt and maximum

Take \(z=50009/100000\) and \(\delta=1/1000\).
The inequality \(z\le(1/2)^{1-\delta}(3/5)^\delta\)
and Hölder's inequality on the same admissible words give
\[
 R_{r,z}(-4)\le R_{r,1/2}(-4)^{1-\delta}
                        R_{r,3/5}(-4)^\delta.
\]
The second row is at most \((5/2)^r\) by summing all words.
For \(r\le8\), a unit path with every exponent at most six
exists by the elementary unit-parent congruences. It gives
\(R_{r,1/2}(-4)\ge2^{-5r}\). Thus the tilt increases each
of these finite rows by a factor at most
\(80^{8/1000}<1.04\). For \(r\ge9\), the fair-law tail and
Hölder give \(R_{r,z}(-4)\le0.066(0.943)^r\).
All constant comparisons here reduce to raising positive
rationals to the 1,000th power. In particular
\[
 z+z^2+z^2(1-z^2)
 \left(\frac{1.04\cdot0.0926}{3/16}
             +\frac{0.066(0.943)^9}{1-0.943}\right)<1.
\]
Write \(\varepsilon_r=z^2(1-z^2)R_{r,z}(-4)\) for \(r\ge2\).
The last inequality gives \(z+z^2+\sum_{r\ge2}\varepsilon_r<1\).

The maximum at depth \(k\) is \(M_k\). Here is the exact
induction in the tilted normalization. Type one cannot
maximize because its value is \(z\) times a type-two value,
and \(k=1\) follows by summing the exponents of either parity.
For a type-two residue let \(s=\nu_3(y+1)\), truncated at
\(k\). If \(s=1<k\), the \(I_1(y)\) term is zero or type
one. If \(M_k^*\) is the maximum at depth \(k\), then
\[
 R_{k,z}(y)\le zM_{k-1}+z^2M_k^*\le (z+z^2)M_k^*.
\]
In particular such a residue cannot maximize.

For \(2\le s<k\), the inputs \(4y\) and \(-4\) have exactly
the same admissible prefixes of depth \(s-1\). Their inverse
endpoints under each common prefix agree modulo three.
For every positive depth \(m<k\), the preceding maximum
and the type-one identity give
\[
 R_{m,z}(u)\le (1-z^2)M_m R_{1,z}(u\bmod3),
\]
since \(R_{1,z}\) on classes \(0,1,2\) takes values
\(0,z/(1-z^2),1/(1-z^2)\). Applying this after the shared
prefixes proves \(z^2 R_{k,z}(4y)\le\varepsilon_s M_k\).
The \(I_1(y)\) input has valuation \(s-1\) for its translate
by one. Induction on depth bounds its normalized row by
\(z+z^2+\sum_{r=2}^{s-1}\varepsilon_r\). Hence
\(R_{k,z}(y)\le (z+z^2+\sum_{r=2}^s\varepsilon_r)M_k<M_k\).
The only remaining maximizing class is \(-1\).
With \(M_k^*=M_k\), the \(s=1\) estimate gives the asserted
relative gap for use at the next depth. This completes the
induction. The recurrence for \(M_k\) and the summed bound
on \(R_{k,z}(-4)\) now give an explicit uniform bound. Since
\(M_1=1/(1-z^2)\) and
\((1-z^2)z^2\sum_{r\ge2}R_{r,z}(-4)<1-z-z^2\),
\[
 \sup_{k,y}R_{k,z}(y)
 <\frac{2-z-z^2}{1-z^2}
 =1+\frac1{1+z}<\frac53.
\]

For the geometric law \(\Pr(e=a)=(1-z)z^{a-1}\), this
also gives the exact maximizing residue \(-1\) and the
finite atom growth base \(3(1-z)\) at the specified tilt.
Indeed the fully normalized row is
\([3(1-z)]^kR_{k,z}\) and \(1\le M_k<5/3\).
Leen's Theorems A–E concern absolute continuity, entropy
dimension, \(L^2\) behavior and Fourier decay for tilted
laws. Weaver's paper 135 concerns the entropy threshold.
The local proof uses the fair-law maximum mechanism due
to Mahler and Weaver and the interpolation above.
[Leen, Tilted 3-adic Syracuse laws, v1](https://doi.org/10.5281/zenodo.23268832)
[Weaver, critical tilted entropy, v1](https://rstation.ai/problems/collatz/papers/135/v1)

## Bounded Green weight at the critical floor

Use \(q=3/2\), \(g=\log_2 3\), and put
\(f(x)=1/(1+\ln(x+1))\). Consider
\[
 h(y)=\sum_{k\ge0}q^{-k}K^k f(y)
\]
on any inverse-closed positive odd unit domain. For an
actual depth-\(k\) word from \(x\) to \(y\), write
\(E=D-k\) for its number of extra division ticks and
\(L=\log_q(y+1)>1\). Its normalized gain is \(2^{-E}\).

The shifted positive height grows by at most \(q\) at
each odd step. It also satisfies
\(\ln(y+1)\le g^{E+1}\ln(x+1)\). Indeed a run of \(r\)
ones has shifted growth factor \(q^r\) and requires
\(2^r\mid x_0+1\) at its start. Its output satisfies
\(x_r+1\le(x_0+1)^g\). Separate the at most \(E+1\) such
runs at the non-one steps, whose shifted heights are
nonincreasing.

For \(k\le L\) put \(t=L-k+1\). The two height bounds yield
\[
 f(x)\le C\min(g^E/L,\ 1/t).
\]
Set \(\theta=\ln(2z)/\ln g\in(0,1)\). Dividing by
\((2z)^E\) pays the extra cost of the tilt. The increasing
and decreasing functions of \(g^E\) in the minimum meet
at \(g^E=L/t\), giving
\[
 (2z)^{-E} f(x)\le C L^{-\theta}t^{\theta-1}.
\]
The uniform tilted row bound and the sum over \(k\le L\)
therefore cost a constant, since the power sum of
\(t^{\theta-1}\) is \(O(L^\theta)\).

For \(L<k\le L+(2/\ln q)\ln(L+2)\), use the same bound with
\(t=1\), using \(f\le1\) in the second part of the minimum.
This interval costs \(O(L^{-\theta}\ln(L+2))\).
Beyond it, the elementary positive-target estimate
\(K^k1(y)\le(6k+2)y+1\) pays the unweighted tail after
discount by \(q^{-k}\). Its geometric sum is bounded
uniformly in \(y\) because \(y+1=q^L\) and the extra
discount is at most \((L+2)^{-2}\).
[Elementary positive-target row estimate](../literature/ONE_BALL_ENDPOINT_EN.md)

Thus \(h\) is bounded and \(h\ge f>0\). Nonnegative
summation gives \(Kh=q(h-f)\).

## Quantitative decay for nearby power floors

For \(1\le\sigma<1+\theta\), run the same Green series with
\(f_\sigma(x)=(1+\ln(x+1))^{-\sigma}\). The early term after
tilt extraction is at most \(C L^{-\theta}t^{\theta-\sigma}\).
Indeed the two bounds before extraction are
\(g^{\sigma E}/L^\sigma\) and \(t^{-\sigma}\), and the first
still increases after extraction since \(\sigma>\theta\).
The power sum is \(O(L^{1+\theta-\sigma})\).
The middle term is \(O(L^{-\theta}\ln(L+2))\) and the late
term is \(O(L^{-1})\). Both are \(O(L^{1-\sigma})\) in this
range. The constructed weight therefore obeys
\[
 f_\sigma(y)\le h_\sigma(y)
       \le C_\sigma(1+\ln(y+1))^{1-\sigma}.
\]

For the full integer unit graph, the two-ball chain shows that
this upper order is required along a sequence in any assigned
target ball for a weight with lower floor \(c f_\sigma\) in a
source ball. Its least odd representatives \(n_L\) have
height comparable to \(3^L\). The upper bound follows from the
modulus, and \(3^L\mid 2^e n_L+2\) with positive numerator
gives the lower bound for fixed portal exponent \(e\).
All side parents have height \(O(3^L)\), and the chain contributes
at least a constant times \(L(1+L)^{-\sigma}\) at \(n_L\).
This is of order \((1+\ln(n_L+1))^{1-\sigma}\).

On the full graph there is a corresponding criterion for any
positive nonincreasing finite-valued log profile \(\psi\).
A lower floor \(h(x)\ge c\psi(\ln(x+1))\) on a source ball and
a finite upper cap on a target ball are possible at \(q=3/2\)
exactly when \(\psi(t)=O(1/t)\) as \(t\to\infty\).
For necessity, the same two-ball chain contributes at least
a fixed multiple of \(L\psi(C_0+C_1 L)\) for every chain
length \(L\). A cap bounds these products and monotonicity
extends the bound to all sufficiently large \(t\). For
sufficiency, a constant multiple of the constructed \(h\)
dominates the prescribed floor globally. In particular the
sharp logarithmic power threshold is one. The sufficiency
proof consists of the finite exact certificate replay and the
paper interpolation above.

If the upper condition instead requires \(h(y)\to0\) in
physical height on the target ball, the precise condition
is \(\psi(t)=o(1/t)\). The same least target representatives
tend to infinity with the chain length, so the necessary
products \(L\psi(C_0+C_1L)\) must tend to zero. Conversely,
form the Green sum with input \(f_\psi(x)=\psi(\ln(x+1))\).
For every \(\epsilon>0\), its part from sufficiently large
sources is at most \(\epsilon h(y)\). Its contribution
from the remaining finitely many sources tends to zero by
the fixed-source Green bound
\(G_x(y)\le4(\ln(x+1)/\ln(y+1))^{\ln 2/\ln g}\).
This gives decay on the whole domain. In particular a
bounded critical-floor weight on the full graph has
limit inferior zero and positive limit superior in every
unit ball, by the two-ball obstruction and the same chain.
[Fixed-source Green bound](../ACTUAL_POINTWISE_WEIGHTS_EN.md)
