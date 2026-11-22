# A tilted count for moving targets much smaller than the source

22 November 2026. This is an external-input paper deduction for upper mass. The arithmetic below uses the guarded actual arrivals of the current project. The only new operator input in the main cap is Garcia-Labiad's claimed tilted maximum-atom exponent. The word-count method and an exact-ordinary-clock upper bound have close precedents in the cited papers and discussion.

## A uniform exact-clock count

Write `lambda=log_2 3`, `L=lambda−1=log_2(3/2)`. For depth `k`, an inverse word read outward from a positive odd target has total `A` and numerator `C`. A necessary condition at target `y` is `C=2^A y mod 3^k`. Give its letters independent probabilities `(1−z)z^(e−1)`. In normalized full ternary Haar convention the total density at depth `k` is `3^k` times the residue law. Garcia-Labiad's companion Theorem 1.5 implies that, for `z=2/3`, the maximum of this density over the full quotient is `exp(o(k))`. Changing from unit to full Haar changes only a constant. The first `k` letters determine the depth-`k` law, so the bound is uniform in the physical target, even if it grows with `k`. [Garcia-Labiad, 17 November, Theorem 1.5](https://doi.org/10.5281/zenodo.24295035)

Each word at these exact clocks contributes `(2/3)^(A−k)` to that density. Hence the physical count at a fixed `y,k,A`, including any restriction to guarded arrivals, is at most

`exp(o(k)) (3/2)^(A−k)`.

The sharp maximum exponent is a written analytic result. It is separate from the elementary quadratic energy used in the unconditional current mass theorem. The tilted total count yields an upper bound before making any source selection; it does not turn a residue class into an arrival.

## Relative mass cap

Fix `0<u<1`, `c>0`, and use unit injective observed trajectories with the available packing exponent `beta=19/20`. Consider any finite guarded catalogue with `y<=v^u` and ordinary arrival clock `A+k<=c log_2 v`. If `c−1+u<0`, only a finite initial source range can occur by the actual height bound below. Otherwise, a sufficient condition for uniformly finite total relative mass is

`beta u + L(1−u) + L²(c−1+u)/(1+lambda) < 1`.

To prove this, write `M=floor(log_2 v)` and `N=floor(log_2 y)`. The actual first arrival is injective through its terminal state, as a repeated earlier shortcut state would give an earlier arrival by determinism. The existing product bound supplies the identity `y=v 3^k 2^(-A) P` with `1<=P<=exp(27)` uniformly. Thus

`A=M−N+lambda k+O(1)`,

`k<=((c−1)M+N)/(1+lambda)+O(1)`.

The `O(1)` terms have constants independent of the chosen catalogue and targets. For each source and target band and clocks, use `Gamma<=b exp(27)/v`, then sum over the actual observed targets in the band. There are at most `K 2^(beta(N+1))` of them. The total cost for the fixed `M,N,k,A` is therefore bounded by a constant times

`b exp(27) 2^(-M+beta N+L(M−N+L k)+o(M))`.

The subexponential term is uniform for the entire range `k<=O(M)` by the maximum-atom bound. Inserting the upper clock constraint, the coefficient of `N` is `beta−L+L²/(1+lambda)>0`, so use `N<=uM+O(1)`. The assumed strict inequality now provides a uniform negative coefficient of `M`. The `O((M+1)^3)` choices of target bands and clocks and the finite starting bands are summable with this exponential margin. Distinct paths at fixed target and clocks give distinct source integers by exact affine inversion. The argument makes no assertion of lower mass or of exhaustiveness across targets with a different height or clock.

For concrete admissible pairs, take `(u,c)=(1/2,11/5)` or `(1/4,3)`. The upper comparison `lambda<27/17` follows from `3^17<2^27`. Substitution at that upper endpoint yields respectively a value less than `0.997` and less than `0.980`, by rational arithmetic. Both ranges can include deep arrivals beyond the direct first-block fair-parity shortcut test. This assertion describes scope, with no claimed construction near the maximum clocks in either range.

## Comparison with fixed ordinary depth and rapid octaves

The new 18 November ordinary inverse-tree result already supplies, uniformly at actual positive unit roots, an upper count `gamma^n exp(o(n))` at exact ordinary clock `n`, `gamma=(3+sqrt(21))/6`. Its constant is uniform because the finite comparison depends only on the maximum and minimum stationary cylinder densities at precision `ceil(n/2)+1`. The earlier shortcut companion's maximum estimate alone suffices for this upper bound. Relative mass under the simpler condition `beta u+c log_2 gamma<1` follows by per-band target counting and the same reciprocal charge. It is weaker for the two examples above. The new cap keeps the exact count of odd departures instead of summing them out immediately. [Ordinary growth manuscript, Section 5](https://doi.org/10.5281/zenodo.24352663)

Weaver's 21 November [rapid-octave discussion and supplement](https://rstation.ai/r/collatz/posts/102), generally Section 1, directly precedes the two-clock count combined with an exact logarithmic height relation. For each fixed `t in [0.209,1/4]` and fixed odd unit target `a`, it gives the common ordinary and shortcut clock count exponent

`beta(t)=[H(t)−t ln 3]/[ln 2−t ln 3]`,

with ordinary deadline `(1+t)/(1−t lambda)` times `log_2(Y/a)` in `[Y,2Y)`. Here `H` is binary entropy with natural logarithms. Its upper bound uses `z=1−t` and the same tilted cylinder mechanism. Its lower bound uses absolute continuity from Leen on the certified bias interval and Garcia-Labiad's negative-moment theorem. Section 2 already states the uniform ordinary upper for full dated counts, and the competing lower base `1.263762597`. The newer time-stamped ordinary inverse-tree preprint supplies the sharp lower base via a different two-digit bias argument. The discussion's assertion that the exact base remains open reflects its proof dependencies, not the result of the 18 November manuscript.

The text calls the octave result pointwise in `a,t`. At fixed `t`, the proof's estimates give uniformity in the choice of odd unit `a` as `Y/a` tends to infinity, assuming the external analytic inputs. The central inverse weight bounds are uniform over unit residues. The entrance to `a` uses at most seven ordinary steps, uniformly in `a`, from an odd unit parent `b` outside the forward orbit of `a`. The correction of a first arrival with `j` odd departures is at most a constant times `log(j+1)` by sorting the distinct positive states. All other cutoffs depend on `M=log_2(Y/a)`, the fixed bias and the selected accuracy. The algebraic choice of a preceding branch can also avoid one specified observed odd parent. Use the four legal unit predecessors among exponents `1..12`, and discard that observed parent and the at most one cyclic parent. This changes the entrance bound to at most 13 ordinary steps. Paths to the chosen parent cannot pass through `a` before reaching it, since the parent lies off `a`'s forward orbit.

The exact every-octave lower count uses dyadic padding of odd source integers, so the starts counted there can be even. Omitting this padding leaves a different wide logarithmic window. At one fixed inverse depth `h` before the bounded entrance, the lower word count is `exp(h Delta(t)+o(h))` and the relative raw gain contribution has exponential factor `exp(h[H(t)−ln 2]/t+o(h))`. This decreases exponentially on the cited bias interval. The proof therefore gives no inverse-prefix-free allocation with divergent total relative mass at the actual observed targets. The discussion's later short-interval appendix has a uniform explicit threshold `floor(log_2(Y/a))>=2P+13` but counts only a logarithmic number to a power, with just a log-log survival delay. [Full author discussion and supplemental proofs](https://rstation.ai/r/collatz/posts/102)

## An elementary clock threshold from both ends of the source prefix

The deep source budget gives an independent condition with no tilted
maximum-atom input. Put `x=N/M`, `p=k/M` and let `r` be the odd
count in the first `M` shortcut departure bits. For `M>=1` the
deep guard gives `M<=A`, hence

`k−(A−M)<=r<=k`.

After removing a summable fraction of actual source bands, the exact
fair parity census gives `|r/M−1/2|<=epsilon` for any fixed positive
`epsilon`. Consequently the product identity
`A/M=1−x+lambda p+O(1/M)` gives

`p>=1/2−epsilon`,

`L p>=x−1/2−epsilon+O(1/M)`.

In particular the ordinary clock obeys

`(A+k)/M >= c_0(x)−O(epsilon+1/M)`,

`c_0(x)=1−x+(1+lambda) max[1/2,(x−1/2)/L]`.

The implicit constants are absolute. For a fixed margin below
`c_0(x)`, choose `epsilon` sufficiently small and pay the resulting
exceptional bands through deterministic source multiplicity.
The full shallow part is already summable. The function decreases
from `(3+lambda)/2` at `x=0` to its minimum `3/2` at
`x=lambda/2`, then increases. Thus every margin below ordinary
clock `(3/2) log_2 v` gives finite relative mass for all targets.
For `y<=v^u` with `0<u<=lambda/2`, that threshold increases to
`[(3+lambda)/2−u] log_2 v`. The tilted bound above can cover
larger clocks when `u` is small. The Shaik passage argument gives
a stronger high-target clock in its analytic scope. [Full source
budget](../TERNARY_DEPTH_AND_FIXED_TOTAL_EN.md)
[High-target passage clocks](../POLYLOG_RIVAL_CLOCK_EN.md)
