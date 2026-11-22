# Actual first arrivals realize a fixed fraction of the trace increment

22 November 2026. Paper deduction using the external canonical trace
and its uniform unit floor. On a finite nonperiodic observed segment,
the supremum of its guarded off-parent relative gain is comparable
to the exact increment of the canonical trace divided by observed
gain. The lower bound produces actual catalogues at the supplied
targets, with no adaptability assumption on their future. Its size
depends on the trace increment of those targets.

## Inputs and statement

Use the positive odd unit map `S`, and write `omega(v)=3/2^a(v)`
for the gain from a parent `v` to `S(v)`. Let `rho_k(u)` be the
full raw inverse gain at exact depth `k` into `u`, including odd
nonunit sources. For positive odd targets, the normalized geometric
ternary rows equal these sums of actual gains. Let `h(u)` be the
canonical trace, assumed to satisfy for every positive odd unit

`h(u)=lim_(K→∞) (1/K) sum_(k=0)^(K-1) rho_k(u)`,

`h(u)=sum_(v unit, S(v)=u) omega(v) h(v)`, and `h(u)>=alpha>0`.

These are the interfaces of Valbuena's trace theorem and its
combination with the uniform Syracuse atom floor in Weaver's
Known Theorem 6 and Corollary 7. The nonunit trace is zero. The
unit floor is a separate external analytic input.
[Weaver, paper 12, Section 8 and Corollary 7](https://rstation.ai/problems/collatz/papers/12)
[Valbuena's archive, basin-density paper, Theorems 8, 14, 16](https://doi.org/10.5281/zenodo.23025885)
[El Jaouhari, uniform Syracuse atoms](https://doi.org/10.5281/zenodo.23377671)

Let `n_0=b,...,n_J` be an actual unit segment of distinct states, all
with no positive return. Let `Omega_j` be the homogeneous gain from
`b` to `n_j`, including `Omega_0=1`. At each `j>=1` allow arbitrary
finite inverse-prefix-free catalogues of actual unit sources with
nonempty first-arrival words to `n_j`, where the test includes time
zero. The last parent must differ from `n_(j-1)`. Let `G_J` be the
supremum of `sum_(j,w) Omega(w)/Omega_j` over those catalogues.
Then

`(h(n_J)/Omega_J-h(b))/2 <= G_J <= (h(n_J)/Omega_J-h(b))/alpha`.

The statement makes no assertion about the numeric size of the
increment on a hypothetical escaping orbit. No external theorem
or limit was formally replayed in this work.

## Upper bound

At a nonperiodic root, expanding the harmonic equation over a
finite inverse tree gives a weighted cut inequality. For any
finite inverse-prefix-free family from that root `u`, including
the possible empty word, the sum of `Omega(w)h(source(w))`
is at most `h(u)`. This follows by iterating the positive harmonic
row and charging at each branching vertex the sum of the used
children's terms, bounded by its own trace. It also follows from
finite additivity of the canonical inverse cylinder measure.

Write `B_j` for the positive odd unit parents of `n_j` except
`n_(j-1)`. Partition the selected words by their last parent,
then apply the cut inequality at each `u in B_j` to the residual
words into `u`. The full weighted row is bounded by

`sum_(u in B_j) omega(u) h(u)=h(n_j)-omega(n_(j-1)) h(n_(j-1))`.

By the floor, the unweighted row is at most `1/alpha` times the
same expression. Divide by `Omega_j` and sum over `j`. The right
side telescopes since `Omega_j=omega(n_(j-1)) Omega_(j-1)`.

## Lower bound with actual unit sources

Let `U_k(u)` be the depth-`k` raw row restricted to unit sources,
with `U_0(u)=1`. A full depth-`k+1` word enters a unit on its
first odd step because `3v+1` is prime to three. The residue of
that unit `x` determines the exact complete incoming one-step
raw row. If `x=1 mod 3` the integral exponents are even and their
gains sum to 1. If `x=2 mod 3` they are odd and their gains sum
to 2. In both cases every integral positive parent is odd and
has the stated exponent because `x` is odd. Consequently

`rho_(k+1)(u)=sum_(x unit, S^k(x)=u) Omega_k(x) rho_1(x) <= 2 U_k(u)`.

The Cesàro trace therefore implies `sup_k U_k(u)>=h(u)/2`.
For each individual `u`, choose a finite set at a single depth
approaching this lower value as closely as desired. The row may
be countable because valuations are unbounded. Its nonnegative
weights permit finite truncation. Every selected source really
hits `u` at that depth. Since `n_j` has no positive return and
`S(u)=n_j`, appending this last step gives a first arrival at
`n_j`, including time zero. At a common last parent the depth
chosen is fixed, so the resulting words are inverse-prefix-free.
At different last parents the inverse words diverge immediately.

For each `j`, take a finite subset of `B_j` whose harmonic mass
approximates `sum_(u in B_j) omega(u)h(u)`. Use the selected
single-depth families and their last steps simultaneously.
Summing the resulting gains and letting the finitely many
approximation errors decrease proves the lower bound. The choice
of inverse depths may depend on every individual last parent.

## Implication for the lower-mass program

Under these inputs a lower bound for the trace increment at the
supplied moving targets is already sufficient for a genuine gain
lower bound, up to the factor two. Conversely any attainable
gain forces an increment of at least `alpha` times its size.
The cancellation is a weighted increment along the same observed
segment. A lower bound on individual full inverse rows into
`n_j` need not survive the removal of the observed last parent.
In particular the absolute gain of constructed catalogues on
varying seeds does not show increasing trace increments on a
fixed escaping orbit. Its relative first-arrival correction is
already contained in the exact normalization by `Omega_j`.

At nonperiodic roots Valbuena's trace identity additionally gives
`h(u)=kappa u beta_u`, with `kappa=ln(4/3)/2` and `beta_u`
the scale-normalized weighted natural density of its predecessors.
Writing `P_J=n_J/(b Omega_J)` therefore gives the exact identity

`h(n_J)/Omega_J-h(b)=kappa b (P_J beta_(n_J)-beta_b)`.

The increment is itself uniformly bounded by `kappa b exp(27)`
under those inputs since `beta_(n_J)<=1` and the observed path
has the proven correction bound. With the natural-density partition
at nonperiodic targets from the same external source, the harmonic
row also compares this increment to the unweighted difference
`d(n_J)-d(b)`. In fact `exp(-27) d(u)<=beta_u<=d(u)` and
`omega(u)u/n_j=3u/(3u+1)` lies in `[3/4,1]` for each parent
of `n_j`. The difference of densities is the sum of their
off-parent basin densities, and the trace increment lies between
`(3/4) kappa b exp(-27)` and `kappa b exp(27)` times that
difference. This last comparison uses the external countable
partition, as opposed to only the positive harmonic rows in the
gain bounds.
[Weaver, paper 12, equations (23), (24), and (27)](https://rstation.ai/problems/collatz/papers/12)

## The full comparison after deleting rare source masks

Assume additionally the Leen and Shaik inputs of the
[density-marked construction](literature/OFF_PARENT_DENSITY_CATALOGUES_EN.md).
For each source band prescribe a common parity mask whose fair
fraction tends to zero. Let \(G^{\rm out}_J\) denote the guarded
supremum with sources outside these masks. Then, with absolute
positive constants apart from the external trace floor,
\[
 c b\,[d(n_J)-d(b)]\ \le\ G^{\rm out}_J\ \le\ G_J\
 \le\ (\kappa e^{27}/\alpha)b\,[d(n_J)-d(b)].
\]
The lower bound uses one sufficiently large common peak cutoff and
actual antichains, with ordinary clocks in the stated Gaussian
windows for each fixed target. The upper bound uses harmonicity,
the unit floor, and \(h(u)\le\kappa u\,d(u)\). For each finite
family of off-parent basins, disjointness and finite additivity
bound its summed densities by \(d(n_j)-d(n_{j-1})\).
The same bound holds for the nonnegative series by increasing
finite subsets. Thus this upper comparison does not need
countable additivity of the predecessor-density partition.
In particular the deletion of any one common
zero-fraction mask schedule preserves a fixed fraction of the full
supremum under these inputs. The cutoff onset can depend on the
finite observed segment and on the masks.

For an infinite injective nonperiodic segment the same upper
comparison bounds the total remaining gain beyond time \(K\),
with the original normalizers, by
\[
 (\kappa e^{27}/\alpha)b\,[d_\infty-d(n_K)],
 \qquad d_\infty=\lim_j d(n_j).
\]
Indeed the row comparison uses the original
\(n_j/\Omega_j=bP_j\le b e^{27}\) at every index \(j>K\).
Sum the corresponding density differences. The nested
densities converge in \([0,1]\). Thus the analytic trace and
floor imply a vanishing upper bound for the gain of the tail,
even if the supplied path is infinite and unbounded. The
quantitative onset for the masked lower comparison is a
separate finite-scale problem.
