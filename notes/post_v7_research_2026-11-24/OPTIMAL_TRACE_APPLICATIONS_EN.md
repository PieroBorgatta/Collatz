# Trace limits for optimal catalogues on actual supplied orbits

24 November 2026. The comparable-band optimum determines
the limiting canonical trace increment of an actual observed
segment, with a universal coefficient. Weighted optimizers
also realize the canonical law on each fixed inverse
cylinder. The infinite-segment passage on a fixed source
band uses a tight minimum estimate and the disjoint actual
marks. It does not need a uniform positive lower bound on
the canonical trace of each unit source.
[Comparable-band coefficient](../post_v7_research_2026-11-22_continuation/COMPARABLE_BAND_OPTIMUM_EN.md) ·
[Prior first-exit mass](../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md) ·
[Canonical weighted density and harmonicity](https://doi.org/10.5281/zenodo.23025885)

## Exact coefficient on a supplied segment

Take an actual positive odd sequence \(n_0=b,n_1,\ldots\)
of successive \(U\) iterates, with no repetition or
periodic target in the segment. Put
\(\Omega_j=\Omega_{n_j}(b)\) and
\(A_j=P(n_j)\setminus P(n_{j-1})\).
For \(j\ge1\), let \(G_X^j(R)\) be the maximum actual
marked gain for odd unit sources in \([X,RX)\),
where \(X>\max(n_j,n_{j-1})\).
One may impose the same physical cap \(3aX\),
\(a\ge R\), throughout.

The sets \(A_j\) are disjoint, and members of distinct
sets cannot stand in a forward ancestor relation.
Indeed \(A_j\) is backward closed: if a source
that reaches \(v\in A_j\) meets \(n_{j-1}\)
later than \(v\), then \(v\in P(n_{j-1})\);
if it meets \(n_{j-1}\) earlier than \(v\), it
hits \(n_j\) before \(v\) and again after \(v\),
forcing a positive return of the nonperiodic
\(n_j\). Thus combining optimal catalogues for
different marks preserves their incomparability.
Their normalized objective is the sum of the
separately optimized \(G_X^j(R)/\Omega_j\).

Let \(h\) be the canonical trace in the
normalization \(h(y)=dy\beta_y/2\) for
nonperiodic odd roots, \(d=\ln(4/3)\).
The off-parent weighted mean satisfies
\[
 \Lambda_j=\beta_{n_j}
      -\frac{3n_{j-1}}{3n_{j-1}+1}\,\beta_{n_{j-1}}.
\]
Hence, for every finite supplied segment,
\[
 \lim_{X\to\infty}\sum_{j=1}^{l} G_X^j(R)/\Omega_j
 =\frac{2K(R)}{d}
   \left[\frac{h(n_l)}{\Omega_l}-h(b)\right].
\]
The same formula uses \(K(R;a)\) when capped.
The sum telescopes because the last homogeneous
edge multiplies \(\Omega_{j-1}\) to give \(\Omega_j\).
The numerator and denominator compare exact actual
paths. In the first octave the corresponding
unit first-exit factor is \(1/3\); the unrestricted
unit band optimum factor is \(2K(2)/d\).
[Capped coefficient](CAPPED_CHARGE_EN.md) ·
[Weaver, Equations (23)–(24), (27)](https://rstation.ai/problems/collatz/papers/12/v1)

## Infinite segment, with a uniform source-tail estimate

Suppose the supplied sequence is infinite and
injective. Write \(A_\infty=\bigcup_{j\ge0}P(n_j)\).
It is forward and backward invariant on odd
starts, because the prescribed segment is
infinite. Fix an odd cutoff \(B\). Every odd
\(u\le B\) in \(A_\infty\) has some finite index
at which it reaches \(n_j\). Take \(l(B)\) to
include all these finitely many indices. If a
source in \(A_\infty\) ever has an odd state at
most \(B\), then it belongs to \(P(n_{l(B)})\).
Consequently
\[
 A_\infty\setminus P(n_{l(B)})\subseteq
             \{v:P_B(v)\text{ fails}\}.
\]
No general countable additivity of natural
density is needed. The tight-minimum law now
pays the normalized reciprocal weight of these
sources uniformly in a fixed comparable band.

For a quantitative version use the written
minimum-tail consequence of relative scalar
passage. It also follows by applying positive
adjacent transport to the failure indicator
at cutoff \(B\), defined to vanish below \(B\).
At an intermediate cutoff \(x\ge B\), on
successful passage the label is preserved.
Failed passage to \(x\) has power-small
proportion at an adjacent source scale by the
short fair-prefix crossing. The two comparable
successful expectations have the common
nonnegative landing functional. Telescope
multiplicative errors and the additive
\((\ln x)^{-D}+x^{-\xi}\) over geometric log
scales, starting at \(B^\alpha\). This yields
\[
 \sup_{u\ge B^\alpha}\mathbb P_{[u,2u),\,\mathrm{odd}}
               \{P_B(v)\text{ fails}\}
     \ll_D (\ln B)^{-D}+B^{-\xi}.
\]
The exact exponent choice is immaterial for the
uniform tail at fixed \(R\).
[Leen, relative scalar passage](https://doi.org/10.5281/zenodo.23046896) ·
[Short actual crossing and untimed transfer](literature/UNTIMED_PEAK_TRANSFER_EN.md) ·
[Minimum-tail precedent, Weaver, post 18](https://rstation.ai/problems/collatz/posts/18)

Every measured source occurs in at most one
marked catalogue. Its gain after normalization
is at most
\[
 \frac{\Omega_{n_j}(v)}{\Omega_j}
 \le \frac{n_j}{v\Omega_j}
 =\frac{b P_{n_j}(b)}v
 \le \frac{b e^{27}}v .
\]
For fixed band ratio \(R\), the contribution
of all \(j>l(B)\) is therefore uniformly
\(O_{D,R}(b[(\ln B)^{-D}+B^{-\xi}])\) for
large enough \(X\). This pays all sources in
the tail, including those whose target index
grows with \(X\). In the finite-scale sum omit
pairs with \(\max(n_j,n_{j-1})\ge X\);
there are finitely many included pairs at
each \(X\). Every fixed pair is eventually
included. The finite-segment equality and
the uniform tail allow exchange of these
limits. With or without the common cap, the
sum for the infinite segment has limit
\[
 \frac{2K(R)}{d}
       \left[\lim_j \frac{h(n_j)}{\Omega_j}-h(b)\right],
\]
with the corresponding cap substitution.
The trace ratio is nondecreasing and bounded
by \(db e^{27}/2\), by the first-arrival
correction and \(\beta\le1\).
The same procedure works for the full high
first-exit cut: first keep a fixed comparable
band, then send its ratio to infinity. The
discarded reciprocal tail is \(O(b/R)\)
since any first odd exit has \(U(v)<X\),
and the marked source sets are disjoint.
[Published correction estimate](https://doi.org/10.5281/zenodo.24284425) ·
[Full-cut reciprocal tail](../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md)

## Inverse-cylinder frequencies in every asymptotically optimal catalogue

Fix \(y,p\) and an inverse odd depth \(k\).
A fixed legal inverse prefix \(w\) of length
\(k\) starting at \(y\), off \(p\), ends at \(u\).
Its cylinder of actual starts with that suffix
to \(y\) is exactly \(P(u)\), by nonperiodicity.
The weights in it factor as
\(\Omega_y(u)\Omega_u(v)\). Distinct cylinders
at this depth have disjoint predecessor sets
and are pairwise incomparable. Their
comparable-band optimum separately has limit
\[
 \frac{2K(R)}{d}\,\Omega_y(u) h(u),
\]
using the same proof for the single predecessor
mark \(P(u)\). A unit restriction is still in
force at each source. If \(u\) is nonunit its
only odd predecessor is \(u\), so its
coefficient is zero. A fixed capped suffix has
finite known peak, so the physical cap
calculation obeys the same factorization for
large \(X\).

The total mass of starts in \([X,RX)\) that
reach \(y\) in fewer than \(k\) odd steps is
\(O_{k,R,y}((\ln X)^k/X)\). For a fixed odd
depth \(j<k\), the correction identity and
\(P_y(v)\le e^{27}\) imply total valuation
\(D=O_{k,R,y}(\ln X)\). There are at most
\(O_k((\ln X)^k)\) such words and each
determines at most one positive source.
Their gains are at most \(y/X\).

Combining the independent cylinder optima
gives a genuine antichain. Conversely any
antichain loses only the above negligible
amount when its shallow starts are discarded.
For every catalogue whose gap from the optimum
tends to zero, the total deficits in its
cylinder masses, relative to each cylinder's
independent finite optimum, therefore tend to
zero. In particular each fixed cylinder's
mass has the stated limit regardless of ties.
Canonical odd-parent harmonicity sums these
limits to
\((2K(R)/d)[h(y)-\omega(p)h(p)]\) at every
fixed inverse depth. For a positive increment,
normalize by the total mass. Convergence on
finite subsets of cylinders with complement
mass arbitrarily small now gives total-variation
convergence of the first \(k\) inverse letters
to the canonical trace law. This is a property
of all asymptotically optimal unweighted-gain
catalogues in the band. The earlier analogous
law chooses the specific first-exit layer.
[Prior first-exit cylinder law](../post_v7_research_2026-11-22_continuation/literature/HEIGHT_EXIT_CYLINDER_LAW_EN.md)
