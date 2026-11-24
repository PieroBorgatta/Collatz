# Occupation of a high band by the actual canonical inverse ray

24 November 2026. The full visit count on the canonical inverse
ray has a limiting distribution in each fixed comparable band.
The limit starts at the first-exit height law and then follows
independent geometric valuations. The proof controls the probability
of any late visit using harmonic first-exit weights. Convergence of
the uncapped first moment requires a further uniform tail estimate.
[Integer trace on first-exit cuts](../INTEGER_TRACE_DISTRIBUTION_EN.md) ·
[Weaver, microscopic occupation, Paper 18 v1](https://rstation.ai/problems/collatz/papers/18/v1)

Fix a nonperiodic odd unit target \(y\), and either its full
predecessor mark or its off-parent mark with positive trace budget
\(C\). Write \(d=\ln(4/3)\). The canonical inverse ray has transition
probabilities \(\omega(v)h(v)/h(u)\) for unit parents \(U(v)=u\).
For an off-parent mark condition on the allowed first step.
A finite legal path from \(y\) to \(v\) has probability
\(\Omega_y(v)h(v)/C\) when it respects that first step.
There is at most one such path for any \(v\), by deterministic
first arrival and nonperiodicity.
[Valbuena, canonical harmonic trace](https://doi.org/10.5281/zenodo.23025885)

For fixed \(R>1\) let \(N_X\) count all of this ray's vertices
in \([X,RX)\). The count is finite for each integer \(X\), since
all vertices are distinct. Let \(Z\ge1\) have density
\[
          \frac{q(z)}{d}\,\frac{dz}z,
\]
where \(q\) is the first-exit function. Independently take
geometric valuations \(A_1,A_2,\ldots\) with probabilities \(2^{-e}\)
and set \(F_0=1\), \(F_j=3^j2^{-\sum_{i\le j}A_i}\).
Then
\[
 N_X\ \longrightarrow\
      N_R=\sum_{j\ge0}\mathbf1_{\{1\le Z/F_j<R\}}
       \quad\text{in total variation}.                              \tag{1}
\]
The limiting count has exponential tails and mean \(\ln R/d\).

## Local continuation at the first inverse exit

Let \(u\) be the first inverse-ray vertex at height at least \(X\).
This exit always occurs because the ray never repeats.
Its harmonic law, including scaled height and root residue, tends
to the product of \(q(z)\,dz/(d\,z)\) with the stationary
Syracuse law \(\varphi(r)\,dr\), using the first-exit trace
approximation.

To retain a fixed subsequent outward word \(w\) of odd depth \(j\)
and total \(D\), its contribution at an exit \(u\) is
\[
 C^{-1}\Omega_y(u)\frac{3^j}{2^D}h(v_w(u)),
\]
on the unit congruence classes where the inverse word is valid.
The leaf trace can be replaced in this sum by the finite lower
model \(\alpha_*g_m(v_w(u))\) of the integer distribution note.
In fact the sum of the nonnegative replacement error for this
word is bounded by the sum, over all exit roots, of
\[
 C^{-1}\Omega_y(u)
       \big[h(u)-L_{j,E}(\alpha_*g_m)(u)\big],
\]
for any fixed \(E\) large enough to include the word.
This uses positive harmonicity and allows all depth-\(j\)
words with valuations at most \(E\) on the right.
Its limiting bound tends to zero as \(E,m\to\infty\),
because \(\int L_{j,E}(\alpha_*g_m)
=(1-2^{-E})^j\int\alpha_*g_m\to1\).

The remaining test is a fixed finite residue and height test,
to which the raw first-exit law applies.
The change of variables from the inverse leaf residue to
the root residue gives a Haar factor \(3^{-j}\).
Multiplying by the gain leaves \(2^{-D}\), and the unit
leaf density integrates to one. Since \(y\Lambda=2C/d\),
the limiting height measure for this word is therefore
\[
                     2^{-D}\frac{q(z)}d\,\frac{dz}z .
\]
The countable word probabilities sum to one. This proves
the joint local continuation law, first at fixed finite
depth and then for any bounded test of those finitely many
steps. For a fixed word the scaled integer heights along it
converge to the corresponding homogeneous heights, with
zero-measure boundary ties.
[Finite trace approximation and inverse transfer](../INTEGER_TRACE_DISTRIBUTION_EN.md)

## Control of late visits in harmonic probability

Fix \(K>R\). If the inverse ray later returns to a band
vertex \(v\in[X,RX)\) after its first inverse exit \(u_K\)
at height at least \(KX\), harmonicity and the actual
first-arrival product give
\[
 h(u_K)\ge\Omega_{u_K}(v)h(v)
         \ge \frac{\alpha_* K}{R e^{27}} .
\]
The correction bound applies because the segment from
\(v\) to \(u_K\) is an actual injective first-arrival
segment. The harmonic distribution of \(h(u_K)\) at
this first cut is tight as \(X\to\infty\). More precisely,
using the stationary \(L^p\) density for any fixed
\(1<p<2\), this event has limiting superior probability
\(O_R(K^{1-p})\). The factor arises from
\(\int_{\varphi\ge t}\varphi\le t^{1-p}\int\varphi^p\);
one can enlarge the event by lowering the threshold
slightly before applying weak convergence of harmonic
cut measures.
[Published first-arrival correction](https://doi.org/10.5281/zenodo.24284425) ·
[El Jaouhari, Haar density and its integrability](https://doi.org/10.5281/zenodo.23377671)

If a late band visit occurs before the first exit
at \(KX\), then the inverse tree at the first \(X\)-exit
has an actual \(KX\)-capped branch of the corresponding
length. For each fixed depth \(J\) existence of such a
branch is a finite ternary test with scaled-height cells,
since the total valuation is bounded by
\(J\log_2 3+\log_2(2K)\) for large \(X\).
The harmonic cut approximation applies to its
indicator. At a fixed root height \(z\in[1,K)\),
the Haar probability of a nonempty capped depth-\(J\)
frontier is at most \(K^{3/2}\rho_{\rm g}^J\),
with \(\rho_{\rm g}<1\) as in the frontier note.
Hölder's inequality under the density \(\varphi\)
then bounds the corresponding conditional harmonic
limit by
\[
 \|\varphi\|_p
       (K^{3/2}\rho_{\rm g}^J)^{1-1/p}.
\]
This bound is uniform in \(z\) and is integrated
against the first-exit height law. Combining the two
cases, the limiting superior probability that a
band visit occurs at inverse depth at least \(J\)
after the first \(X\)-exit is at most
\[
 O_R(K^{1-p})+
 \|\varphi\|_p(K^{3/2}\rho_{\rm g}^J)^{1-1/p}.
\]
Let \(J\) and then \(K\) tend to infinity. Together
with the finite continuation law, this proves (1).
[Capped frontier bounds](CAPPED_FRONTIER_COUNTS_EN.md)

## Mean of the model and the remaining integer question

The model tail is exponential, since a visit at depth
\(j\) requires \(F_j\ge1/R\) and
\(\mathbb E F_j^{1/2}=\rho_{\rm g}^j\).
For its mean, put \(S_j=\ln F_j\). For any
\(t\in[0,\ln R)\), the forward walk \(t+S_j\)
has a unique last index with nonnegative height.
The increments after that time are independent for
each fixed \(j\), hence
\[
 \sum_{j\ge0}\mathbb E[
     \mathbf1_{\{t+S_j\ge0\}}q(e^{t+S_j})]=1.
\]
Integrate in \(t\) and substitute \(\ln z=t+S_j\)
in the contribution of each \(j\). Tonelli's theorem
gives \(\mathbb E N_R=\ln R/d\).

The actual harmonic first moment is exactly
\[
 \mathbb E N_X=C^{-1}
    \sum_{\substack{v\in[X,RX)\\v\text{ marked odd unit}}}
                  \Omega_y(v)h(v).
\]
Thus (1) gives a sharp lower limiting mean and
convergence for every fixed bounded truncation.
The full first moment equals the model limit if and
only if these integer counts are uniformly integrable.
The preceding late-visit argument controls a probability,
where each ray is charged once. It does not control
the number of visits on the exceptional rays.

A deterministic estimate illustrates the distinction.
If a depth-\(J\) inverse path from an \(X\)-exit \(u\)
remains below \(KX\), choose one unused unit parent
of valuation at most six at each vertex on that path.
There are at least two such parents at every unit,
so an unused choice is always possible. The side words
are prefix-free and each carries raw gain at least
\(3/(64Ke^{27})\) into \(u\). Positivity therefore
gives \(h(u)\ge 3\alpha_*J/(64Ke^{27})\).
Using this length bound against the harmonic cut
weight would require a raw second moment of the
exit trace. Its stationary counterpart is infinite.
The present law does not make that estimate.

The result is a fixed-mark canonical version of
microscopic occupation. Paper 18 gives rapid
total-variation convergence for a natural-density
pre-low count and explicitly separates its unclipped
mean and actual late returns. The canonical law here
has no prescribed low cutoff. Its probability argument
uses the actual first-exit harmonic normalization,
while the first-moment issue remains.

## Reduction to valuation-one crossings

The remaining first-moment question can be confined to
one binary source class. Let \(D_X(R)\) count the
visits in \([X,RX)\) at which the inverse ray enters
an odd source \(v\) with \(a(v)=\nu_2(3v+1)=1\).
These are exactly the downward inverse steps with
endpoint in the band. The bounded local continuation
and late-visit arguments above also give joint
total-variation convergence of \((N_X,D_X(R))\).
A first exit at \(X\) cannot have come from a
downward inverse step. The model count keeps the
term at \(j\ge1\) only when \(A_j=1\). Reversing the
finite word in the last-high identity replaces this
condition with the first forward valuation being one.
That first step multiplies height by \(3/2\), so when
the initial log height is nonnegative the last-high
index is at least one. The same integration therefore
gives the limiting mean \(\ln R/(2d)\) for \(D_X(R)\).

For a deterministic bound, fix a realization of the
inverse ray and let \(I=[\ln(X/2),\ln(2RX)]\), with
\(X\) large enough that \(y<X/2\). At any level of \(I\),
the net number of outward crossings is exactly one.
This follows by telescoping the indicators that the
successive distinct integer vertices exceed the level.
Every inverse departure from \([X,RX)\) crosses at
least \(\ln(5/4)\) units of log height inside \(I\).
A downward step has multiplier at most \(2/3\), and
an upward step from \(u\ge4\) has multiplier at least
\(5/4\). Every downward crossing of \(I\) comes from a
valuation-one edge with its endpoint in \([X/4,2RX)\),
since \((2u-1)/3\ge u/2\) for \(u\ge2\).
Integrating the absolute crossing count over \(I\) gives
\[
 N_X\ln(5/4)\le \ln(4R)\bigl(1+2D_{X/4}(8R)\bigr).
\]
Conversely \(D_X(R)\le N_X\). Any fixed enlargement
of a comparable band is covered by finitely many
bands of an arbitrarily prescribed fixed ratio
\(R_0>1\). Thus uniform integrability of the complete
occupation counts for all ratios is equivalent to
uniform integrability of the valuation-one counts for
any one prescribed ratio. Finite sums preserve uniform
integrability, so this implication requires no
independence between the covering bands.

Equivalently, it is enough to have first-moment
convergence for the number of inward crossings of
one moving level \(X\). That count is the
valuation-one count on \(((2X-1)/3,X]\). Integer
rounding and either endpoint convention give the same
limiting law, by the zero-measure boundaries in the
model and the late-visit bounds. For the equivalence of
uniform integrability, one can instead cover any band
by finitely many of these inward-crossing intervals
with overlaps and use the same raywise domination.
The required first-moment statement is
\[
 \lim_{X\to\infty}\frac1C
 \sum_{\substack{(2X-1)/3<v\le X,\ a(v)=1\\
                 v\text{ marked odd unit}}}
         \Omega_y(v)h(v)
       =\frac{\ln(3/2)}{2d}.
\]
This is a single fixed-mark upward-crossing condition
on the forward valuation-one class. The exact signed
crossing identity alone does not bound its excess.
[Signed trace flux for the entire positive graph](../adversarial/TRACE_FLUX_AND_INTEGRABILITY_EN.md)

## A finite bound on individual cylinder mass

Let \(\mathcal A\) be any verified marked unit
antichain with every source \(w\ge X\), and
write \(G=\sum_{w\in\mathcal A}\Omega_y(w)\).
Assume \(Y\) exceeds the largest odd height on
every path in the certificate. Then
\[
 \sup_{\substack{v\ge Y\\v\text{ marked odd unit}}}
   \frac{\Omega_y(v)h(v)}{C}
 \le 1-\frac{\alpha_*G}{C}+\frac{\alpha_*y}{CX}.
\]
Indeed the mass of canonical rays missing the
entire certificate is at most \(1-\alpha_*G/C\).
At each selected \(w\), the excess
\(\Omega_y(w)(h(w)-\alpha_*)\) is at most
\(C-\alpha_*G\), since these nonnegative
excesses sum to at most that quantity.
Also \(\Omega_y(w)\le y/X\). A later vertex
\(v\ge Y\) cannot be on a certificate path.
Its whole cylinder must either lie in a selected
cylinder or miss them all, by the tree order.
This proves the finite inequality.

Sharp all-height saturation makes this maximum
tend to zero for every fixed mark. The
published first-arrival bound then also gives
\(h(v)/v\to0\) uniformly at high \(v\) in that
mark. Uniform decay in a fixed backward basin
and nonatomicity of the canonical boundary
already follow from Valbuena's Proposition 9.
The inequality here gives a direct upper
certificate from any finite antichain with
large raw gain and verified path peaks. It
does not sum the probabilities of many
distinct high cylinder events along one ray.
[Valbuena, Proposition 9](https://doi.org/10.5281/zenodo.23025885) ·
[Sharp actual trace capacity](../adversarial/EXACT_ACTUAL_TRACE_CAPACITY_EN.md)
