# A positive absolute density threshold for the sibling comparison

22 November 2026. Weaver's paper 202 supplies counterfamilies to the
archived uniform sibling comparison, conditional on its stated analytic
inputs. Their absolute densities tend to zero. The density-thresholded
version has a different logical status. Assuming only positive lower
natural predecessor density for each nonperiodic odd unit, it is
equivalent to boundedness of every forward orbit. This uses a finite-seed
filter that follows from Tao's published logarithmic first-passage
comparison. All deductions in this note are on paper.
[Paper 202, Corollary 2 and Section 6](https://rstation.ai/problems/collatz/papers/202/v1)
[Historical hypothesis H](../post_v6_reset_2026-09-26/NEW_DIRECTION_IT.md)

## The finite-seed filter from logarithmic passage

For any odd target `x`, let `P(x)` be the ordinary predecessor basin,
with a visit at time zero permitted. Let `d_*(x)` be its lower natural
density. There are absolute `c,C>0` such that if `P(x)` has no member
at most `M`, its upper logarithmic density is at most `C (ln M)^(-c)`.
In particular for every `delta>0` there is a finite `M_delta` such that
every odd `x` with `d_*(x)>=delta` lies on the ordinary forward orbit
of some `n<=M_delta`.

Use Tao's odd first-passage map at threshold `t`, denoted `L_t`, with
failed passage recorded as a separate absorbing symbol. The convention
in Proposition 1.11 is to use `1` on failure. Its explicit failure
bound shows the total variation comparison remains valid with a
separate symbol. For `t>=M`, first passage composes as
`L_M(L_t(n))=L_M(n)`, with time zero included at both thresholds.
For `alpha=1.001` put `y_i=M^(alpha^i)`, `i>=1`, and let `Z_i` be
logarithmically sampled odd integers in `[y_i,y_(i+1))`. Endpoint
rounding of the logarithmic weights costs `O(1/y_i)` and can be
absorbed. Proposition 1.11 at `t=M^(alpha^(i-1))`, followed by the
deterministic map `L_M`, gives

`TV(L_M(Z_i), L_M(Z_(i+1))) <= C (alpha^(i-1) ln M)^(-c)`.

The sum over `i` is `O((ln M)^(-c))`, with constant independent of
the endpoint index. The neighboring failure probabilities in Tao's
original convention are `O(t^(-c))`, and are included here.
[Tao, Proposition 1.11 and definitions (1.18)–(1.20)](https://arxiv.org/html/1909.03562v7)

The initial window has no large landing point mass. Take the clock
`R=floor(ln M/(10 ln 2))` from Tao's proof. With probability
`1-O(M^(-c_1))`, first passage takes at most `R` odd steps and its
valuation total is at most `3R`. The first assertion is the argument
for (1.19) in Section 5. The second follows from the total variation
estimate (5.4) for the first `R` geometric gaps and their upper tail.
For any specified landing state, an exact word of total at most
`3R` gives at most one positive source by the affine identity.
There are at most `2^(3R)` such words, including the empty word.
The largest logarithmic sampling atom in the first window is
`O(1/(M^alpha ln M))`. Thus the contribution of all qualifying words
to one point is `O(M^(0.3-alpha)/ln M)`. Including the exceptional
paths makes every landing atom, including failure, at most
`O(M^(-c_2))` for some `c_2>0`. The TV sum then gives
`O((ln M)^(-c))` for each atom of every `L_M(Z_i)`.
[Tao, Section 5, (5.1)–(5.5)](https://arxiv.org/html/1909.03562v7)

If `P(x)` misses `[1,M]`, an odd source in `P(x)` cannot enter
`[1,M]` before its first visit to `x`. Thus its landing at `M` is
the one specified state `L_M(x)`, or the same failure symbol.
The basin receives at most the atom bound in every logarithmic
window. Sum the full windows and bound the last partial window by
its full mass. Its right endpoint is at most `X^alpha` at overall
cutoff `X`. This gives the stated upper logarithmic density on odd
sources under their relative normalization. For ordinary sources,
write each source uniquely as `2^a` times an odd source, noting that
membership of an odd target basin is invariant under these lifts.
The harmonic weights split with factors `2^(-a)`, and
`sum_(a>=0) 2^(-a)=2` cancels the asymptotic half-density of odds.
This gives the same bound up to an absolute constant for all sources.
Partial summation gives `d_*(P)<=upper_log_density(P)` for any set,
so choosing `M` with `C(ln M)^(-c)<delta` proves the filter.

Valbuena's Proposition 9 already gives this logarithmic filter,
with the same passage-window proof in its first part. Weaver's
Theorem 11 proves a stronger octave and all-log-power bound using
later relative passage. Paper 202 already states the finite-seed
conclusion by invoking that theorem. The threshold equivalence
below needs only Valbuena's logarithmic estimate and individual
positivity.
[Valbuena's archive, basin-density paper, Proposition 9](https://doi.org/10.5281/zenodo.23025885)
[Pinned TeX, Proposition 9](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex#L841-L927)
[Weaver, paper 12, Theorem 11](https://rstation.ai/problems/collatz/papers/12)
[Weaver, paper 202, Section 6](https://rstation.ai/problems/collatz/papers/202/v1)

## Equivalence for the thresholded comparison

Assume `d_*(x)>0` at each nonperiodic positive odd unit. The uniform
unit floor invoked by paper 202 is sufficient. This implication
only uses positivity at those individual units. For any fixed
`0<=p<=1`, consider the assertion that for each `delta>0` some
`c_delta>0` satisfies

`d_*(h(x)) >= c_delta d_*(x)/(1+ln x)^p`

whenever `x,h(x)` are nonperiodic odd units and `d_*(x)>=delta`.
Here `h(x)` equals `4x+1` in residue class 1 and `16x+5` in residue
class 2 modulo three. In both cases `S(h(x))=S(x)`.

If every forward orbit is bounded, the finite-seed filter confines
the high-density states to a finite union of finite orbits. Every
sibling tested on this finite domain has positive density by the
positivity assumption. Taking the finite minimum of the positive
ratios proves the assertion, including for `p=0`. If the domain is
empty any positive constant works.

If an unbounded orbit exists, pass to a positive odd unit `b` on it.
Its successive odd states `n_j` are all distinct, since a repeat
would make the forward orbit eventually periodic. They all inherit
`d_*(n_j)>=d_*(b)>0`. Each sibling `h(n_j)` is a unit and is not on
this spine. Indeed `S(h(n_j))=n_(j+1)` would imply `h(n_j)=n_j`
if the sibling were a spine state, whereas it is larger. Its future
joins the infinite injective spine, excluding a return. The sibling
seeds are distinct by their different successors. A trajectory cannot
visit two distinct siblings, since after one visit all subsequent
odd states lie on the spine. Hence their ordinary predecessor basins
are pairwise disjoint, including time zero.

For the fixed threshold `delta=d_*(b)`, finite superadditivity of
lower density would give, for all `J`,

`1 >= sum_(j=0)^J d_*(h(n_j))
   >= c_delta delta sum_(j=0)^J (1+ln n_j)^(-p)`.

Since `S(x)<=2x` for every positive odd `x`, the final sum is bounded
below by `sum_(j=0)^J (1+ln b+j ln2)^(-p)` and diverges for `p<=1`.
This rules out the thresholded assertion whenever there is an
unbounded orbit. Its proof on the positive-density domain would
therefore settle precisely the divergence part of the Collatz
problem under the given positivity input. Other bounded cycles
remain outside that equivalence.
