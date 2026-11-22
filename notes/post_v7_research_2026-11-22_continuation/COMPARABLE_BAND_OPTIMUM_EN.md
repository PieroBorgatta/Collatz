# Limiting optimum of a comparable-height inverse antichain

22 November 2026. A first-exit layer is optimal among its
own subcatalogues. The optimum over arbitrary marked
antichains in one comparable source band can be larger.
This paper deduction reduces its limiting value to a
finite local optimization with a controlled truncation
error. The coefficient depends on the band and on the
chosen unit and peak restrictions. The target factor is
the weighted off-parent mean from the exact first-exit
law.
[Exact first-exit trace and notation](FIRST_EXIT_TRACE_LIMIT_EN.md)

## Statement

Fix nonperiodic \(y\), its specified odd parent \(p\),
and the marked odd sources \(A=P(y)\setminus P(p)\).
Write \(\Lambda=\beta_y-\frac{3p}{3p+1}\beta_p\) as
in the first-exit law. For fixed \(R>1\) and positive
integer \(X\), let \(G_X(R)\) be the maximum total
\(\Omega_y(v)=y/(vP_y(v))\) over finite antichains of
actual odd unit sources \(v\in[X,RX)\) in \(A\). The
partial order is forward precedence before first hit
at \(y\). Equivalently, use comparability of their
true inverse prefixes at \(y\).

There is a universal constant \(K(R)\) such that
\[
 \lim_{X\to\infty}G_X(R)=y\Lambda K(R).
\]
For any fixed \(J\ge1\) there is an explicit finite
coefficient \(K_J(R)\) with
\[
 |K_J(R)-K(R)|\le C_R\rho^J
\]
for an absolute \(\rho<1\). Each \(K_J(R)\) is a finite
sum of rational weights times logarithms of scaled
height ratios, with a fully specified finite calculation.
Fixed complete-band masks of vanishing fraction leave
the same limit. The calculation and limit also apply
with a physical ordinary peak cap \(S X\) for fixed
\(S\ge3\), or with specified fixed source residue marks.
In those cases the constant is computed with the
corresponding local filter.

In the dyadic octave without extra residue restrictions,
already with peak below \(6X\),
\[
 K(2)\ \ge\ \frac d6+\frac1{18}
                 \int_{3/2}^2 q(z)\,\frac{dz}{z}
       \ >\ \frac d6.
\]
Here \(d=\ln(4/3)\) and \(q\) is the universal first-exit
profile. The full unit first-exit layer inside this octave
has coefficient \(d/6\).

## Relative weighted count of late high vertices

Let \(L_{X,J}\) be the starts in the band and mark whose
paths have an odd state at least \(X\) after shortcut
clock \(J\) and at or before the first \(y\). Then
\[
 \limsup_{X\to\infty}\frac1y
            \sum_{v\in L_{X,J}}\Omega_y(v)
       \le C_R\Lambda\rho^J.
\]
The qualitative height-process proof of the first-exit
law reduces every such return, up to \(o_R(X)\)
exceptions, to a time \(J<j\le\lfloor\log_2X/2\rfloor\)
with \(F_j\ge1/(2R)\). To get a relative bound, first
restrict \(J<j\le J_1\) with \(J_1\) fixed. This parity
event is a finite union of fixed parity classes, so
weighted spatial mixing bounds its limiting \(w(v)/X\)
mass by
\[
 C_R\Lambda\,\Pr\{\exists j>J:F_j\ge1/(2R)\}
     \le C_R\Lambda\rho^J .
\]
Conditioning fair bits to first bit one costs at most
two. Times \(j>J_1\) through the actual midpoint
precision have unconditioned weighted mass divided
by \(y\) at most \(C_R\rho^{J_1}\), by \(w\le1\) and
the exact fair count on full dyadic bands. Let
\(X\to\infty\), then \(J_1\to\infty\).
[Primary height process](https://doi.org/10.5281/zenodo.23269488) ·
[Late states on the fixed mark](FIRST_EXIT_TRACE_LIMIT_EN.md)

## Short comparison forest

For fixed \(J\), keep the marked odd unit starts in the
band with no odd state at least \(X\) at any shortcut
clock \(J<j\le2J\). For large \(X\) every fixed comparison
and filter here precedes the first hit of \(y,p\), by
\(T^j(v)\ge v2^{-j}\). Link each kept vertex to its first
other kept vertex in its next \(J\) shortcut states, if
one exists. This graph is a rooted forest, with all
arrows toward a sink. Determinism gives at most one
outgoing arrow. A directed cycle would repeat a vertex
before its nonperiodic target.

The cumulative shortcut clock along any chain is at
most \(J\). Otherwise its first cumulative clock
exceeding \(J\) is at most \(2J\) and reaches another
kept high odd vertex, violating the initial finite
filter. Conversely, if two kept starts are comparable
within shortcut time \(J\), the nearest-vertex links
connect them, since the farther vertex remains available
until it is reached. Thus the forest order is exactly
comparability within the short horizon.

Let \(G_{X,J}(R)\) maximize the true gain on antichains
in this forest. A true antichain becomes a forest
antichain after deleting \(L_{X,J}\), which pays the
finite eligibility filter. A forest antichain becomes
a true antichain after deleting \(L_{X,J}\), because
every missed comparison has a later high odd state at
shortcut time greater than \(J\). Accordingly
\[
 |G_X(R)-G_{X,J}(R)|\le \sum_{v\in L_{X,J}}\Omega_y(v).
\]
For a peak cap \(S X\) evaluate the starting height and
all ordinary odd images \(3T^j(v)+1\) with \(0\le j\le J\)
and \(T^j(v)\) odd. All other ordinary values are even
halves or the target. On deleting \(L_{X,J}\) every later
odd state is an integer below \(X\), so its ordinary image
is below \(3X\le S X\). The same comparison inequality
holds with the capped eligibility tests.

## Computing a fixed-horizon coefficient

Use \(Q=2^{3J+1}3^{J+1}\), enlarged by any fixed source
residue modulus in the chosen filter. For a potential sink
\(x\in[X,RX)\), enumerate every inverse shortcut word of
length \(\ell\le J\), including length zero. Its integral
candidate is
\[
 v=(2^\ell x-C)/3^m
\]
where \(m,C\) are the word's odd count and affine numerator
for \(T^\ell\). Integrality, the actual parity word of
length \(\ell\), and all its further fixed tests are
determined by \(x\bmod Q\) and finitely many height
inequalities. The modulus contains \(3^{m+1}\) for
integrality and the candidate's unit test, and enough
two-adic digits for its forward parity. The latter
is checked directly from the candidate residue, including
the \(3J+1\) bits sufficient for all forward tests.
When a fixed extra source residue is used, multiply \(Q\)
by its modulus so the candidate residues still follow
after dividing by \(3^m\). The shortcut affine expression
then checks the finite prefix against the candidate exactly.

All fixed-height inequalities have normalized boundaries
on \(x/X\in[1,R)\), from rational factors with \(O_J(1/X)\)
affine errors. Exclude small fixed neighborhoods of these
finitely many boundaries and shrink them after the limit.
On each remaining interval and each \(x\bmod Q\), the
entire rooted component, or failure to be a sink, stabilizes.
To see sufficiency, determine every candidate's kept
status and next kept vertex up to time \(J\), using the
finite tests along their next \(3J\) shortcut departures.
Keep those whose links go to \(x\). Every real component
vertex is in this list by the span bound. For any marked
sink, the candidates connected to it share its mark, because
their initial paths to it never meet \(y,p\). This also
shows that its near-sink membership tests require no
unobserved terminal information.

For each fixed component the optimal value is given by
the elementary recursion, also used for bounded-depth
Collatz antichains in Mahler’s work,
\[
 \mathcal F(v)=\max\left\{\Omega_y(v),
                            \sum_{\text{children }u}\mathcal F(u)\right\}.
\]
A candidate at inverse shortcut depth \(\ell\) with \(m\)
odd letters has exact weight \(\Omega_y(v)=3^m2^{-\ell}\Omega_y(x)\),
by concatenating actual first-arrival prefixes. This also
controls the small affine error in the normalized height.
If \(z=x/X\) is in a fixed interval with fixed residue,
each ratio \(v/X\) is \(a_v z+O_J(X^{-1})\) for a fixed
positive rational \(a_v\). In units \(yw(x)/X\), the
optimal component value therefore has the form
\(c_{\gamma,I}/z+O_{J,R}(1/X)\) with an explicit
nonnegative rational \(c_{\gamma,I}\), zero if the sink
fails the tests. The recursion for \(c_{\gamma,I}\) uses
weights \(1/a_v\). Summing over sinks and applying
weighted spatial mixing class by class gives
\[
 \lim_{X\to\infty}G_{X,J}(R)=y\Lambda K_J(R),\qquad
 K_J(R)=\frac1Q\sum_{\substack{\gamma\bmod Q\\\gamma\ {\rm odd}}}
            \sum_{I=(a,b)}c_{\gamma,I}\ln(b/a).
\]
Intervals not supporting a component contribute zero.
The weighted measure of any fixed odd residue class per
scaled length is \(\Lambda/Q\).

The error inequality and the late-return estimate make
the \(K_J(R)\) Cauchy with the stated error, using any
fixed nonempty mark with \(\Lambda>0\) for that inference.
For such a reference mark one may use \(y=5,p=3\) and the
positive individual predecessor density of the actual
alternate parent \(13\). Positive weighted density then
follows from the uniform correction bound. When a particular
mark has \(\Lambda=0\) its entire comparable-height
weighted mass tends to zero by its weighted mean. Removing
masks changes any optimal mass by at most \(y/X\) times
their forbidden count in the band.
[Mahler, Section 3 and Corollary 3.6](https://rstation.ai/problems/collatz/papers/10/v3)
[Fixed-root positive predecessor density](https://rstation.ai/problems/collatz/papers/12/v1)

## A strict improvement over the first-exit cut

Start with the whole unit first-exit layer in \([X,2X)\).
At a cut source \(u>(3X+1)/2\) with \(u\equiv2\) or
\(8\bmod9\), replace \(u\) by the odd unit
\(v=(2u-1)/3\). It is still in the octave and has the
actual next odd state \(u\). The guard persists since
\(v,u>X>\max(y,p)\). Its gain is \(3/2\) times the
old gain because its exact first valuation is one.
Distinct original cut nodes have mutually incomparable
inverse subtrees, so all the replacements give another
antichain. In detail, comparability with a node in
another such subtree would imply comparability of
the original cuts on one deterministic trajectory.
Their ordinary peak is bounded by \(6X\), since
\(3v+1=2u\) and the original path has first odd image
\(3u+1<6X\).

The weighted first-exit law with two fixed classes
modulo nine gives the replaced subset a raw limit
\[
 \frac{y\Lambda}{9}\int_{3/2}^2 q(z)\,\frac{dz}{z}.
\]
The finite-residue argument in that proof applies
verbatim with modulus nine. The achieved increase
is one half of this quantity. The integral is
strictly positive by the geometric initial valuation
and the almost surely finite future maximum. This
proves the coefficient lower bound. It also shows
that the explicit first-exit limit and the unrestricted
band optimum measure different choices of catalogues.
