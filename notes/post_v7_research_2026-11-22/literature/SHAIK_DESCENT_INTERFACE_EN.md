# Shaik's polylogarithmic descent at an actual rival arrival

22 November 2026. The external result is Idris Ali Shaik's *Polylogarithmic Descent for Almost All Collatz Orbits in Natural Density*, manuscript v4.0.2 dated 4 October 2026 and Hexagon 2610.00299v1. The paper uses `T` for the shortcut map, `Col` for the ordinary map, and natural logarithms unless a base is shown. Its recent public formalization records use separate version numbers. [Primary manuscript](https://shaikidris.github.io/polylog/paper/) · [Version archive](https://doi.org/10.5281/zenodo.23132901)

## Exact input and formal scope

Put `p*=log_3 2`, `kappa*=1−H_2(p*)`, `A_FP=1/(2 kappa*)≈9.9911`, and `c*=2/log(4/3)`. Corollary 1.2 states that for every fixed `A>A_FP`, with `q=kappa* A−1/2`, some `C_A,K_A,n_A` have the following property. For sufficiently large `X`, all but at most `C_A X/(log X)^q` starts `y<=X` satisfy `y>=n_A` and have one common landing `T^k(y)=Col^l(y)<(log y)^A`. Their clocks obey `|k−c* log y|+|l−(3/2)c* log y|<=K_A sqrt(log y log log y)`. Every shortcut and ordinary iterate through the respective landing is at most `y(log y)^q`. The same witness supplies the small landing and the height guard. Proposition 7.1's reverse estimate counts failures of the joint conditions from the height guard alone. The proof of the corollary uses the shell estimate in Proposition 6.4. We checked the statement and dependence on its height and clock constants. [Section 1 and Section 6](https://shaikidris.github.io/polylog/paper/)

The [Palomar v4 record](https://palomar-registry.org/entry?id=PALOMAR-2026-08-26-000005&version=4) advertises four selected Lean roots at commit `39a6ba1940a1523e7491e32889f61afd235bb8df` using Lean 4.33.0. The relevant `CollatzFirstPassage.fixed_polylogarithmic_common_landing_centered_clocks_exact_rate` permits `Ctar(log y)^A` for the landing and uses `y(floor(log_2 y)+2)^q` for the heights. Its upper exponent `q` is the exact rate. Those normalizations suffice below, since the strict source-to-target power margin absorbs fixed constants and powers of logarithms. These are the printed-versus-registered differences stated in manuscript Section 8. The registered statement also specifies the canonical `ell=rawTime y k` and takes any `c>c*` and `beta>0` as parameters. The registry and author cite Comparator and NanoDa replay and standard axioms. We inspected the pinned statement and proof wrapper. This session made no independent build or transitive axiom replay. The earlier single-root archive at `0ba971783d12` has a weaker scope. [Pinned challenge](https://github.com/shaikidris/FirstPassageLinearTransport-Palomar/blob/39a6ba1940a1523e7491e32889f61afd235bb8df/Challenge.lean) · [Pinned solution](https://github.com/shaikidris/FirstPassageLinearTransport-Palomar/blob/39a6ba1940a1523e7491e32889f61afd235bb8df/Solution.lean) · [Author's exact declaration map](https://shaikidris.github.io/code/)

## One-block transport for a logarithmically sparse target

This is an auxiliary paper argument that gives one way of consuming the preceding input. It is independent of the linear or quadratic finite Syracuse moment theorem. Let a fixed target set `E` satisfy `#(E intersect [1,Y])=O(Y/(log Y)^q)` for `q>5/2`, and write `F(v)=T^M(v)` for `v in [2^M,2^(M+1))`. Then the fractions of sources in each band satisfying `F(v) in E` form a summable sequence in `M`. The proof also supplies the target power bound for every fixed `theta> (log_2 3)/2`, outside a summably sparse exceptional set.

The first `M` bits of each band run through all `2^M` fair words exactly once. If `k` counts their ones and `B_M` is the additive offset, then `F(v)=(3^k/2^M)v+B_M`. Read the bits chronologically to get `B_0=0` and `B_(i+1)=a_b B_i+b/2`, with `a_0=1/2`, `a_1=3/2`. For every `0<s<1`, subadditivity of `x^s` and strict concavity give

`E[B_(i+1)^s] <= lambda_s E[B_i^s]+2^(-s-1)`,

`lambda_s=((1/2)^s+(3/2)^s)/2<1`.

Thus `E[B_M^s]` is bounded uniformly in `M`. Fix `eta` with `1<eta<q−3/2`, and choose `s<1` sufficiently close to one that `eta*s>1`. The band fraction with `B_M>M^eta` is `O(M^(-eta*s))`. Restrict further to `|k−M/2|<=sqrt(2M log M)`. The omitted fraction is at most `2M^(-4)` by Hoeffding. In this window `Q=3^k` grows exponentially and all retained endpoints lie in `[Q,3Q)` for large `M`. Also `F(v)<=v^(theta_0)` for any fixed `theta_0>(log_2 3)/2` once `M` is large, by taking a strict margin over `k/M=(1/2)+o(1)`.

Fix a word with `j` initial zeros before its first one. Beginning there, the `k` odd departures and their following zero strings encode a positive composition of total `D=M−j` into `k` lengths. The last length stops at the end of the block, regardless of the parity of its endpoint. In reverse order their numerator `C=2^D B_M` is injective at fixed `k,D` by the standard repeated two-adic decoding. For fixed endpoint `y`, the relation `C=2^D y mod 3^k` holds because the first `j` steps divide the starting value by `2^j`. Since `0<=C<=2^D M^eta`, at most `1+2^D M^eta/Q` admissible words of this cohort map to `y`. The parity bijection gives at most one source per word. This is a necessary congruence count, so no extra terminal parity assumption is made on the fragment.

For every `k` in the retained window, the count of bad endpoints in `[Q,3Q)` is `O(Q M^(-q))`. After dividing by `2^M`, the total contribution over the initial zero counts `j` is at most

`O(M^(eta-q) + M^(1-q)Q 2^(-M))`.

The first term uses `sum_j 2^-j<=2`. The second is exponentially small uniformly in the window, since `k/M` tends to `1/2` and `log_2 3/2<1`. There are `O(sqrt(M log M))` count cohorts. The total bad fraction is thus bounded by a sum of three summable terms, including `O(M^(eta-q+1/2) sqrt(log M))`. This proves the auxiliary transport assertion. For odd sources, only `j=0` occurs.

Shaik's earlier *Quantitative Endpoint Transport* uses the same block map `F` and also retains arbitrary targets. Its Sections 2–5 transport a target power saving by fixed-total endpoint fibers, conditional Rényi bounds and Hölder. The short argument above concerns specified logarithmic savings and uses a real offset cutoff. The application below uses the subsequent height-controlled landing of a rival and the physical observed target. [Shaik, CET v2.2.0, Theorem 5.3](https://shaikidris.github.io/cet/paper/)

## Consequence for high actual targets

Take any fixed `theta>(log_2 3)/2`. Select a `theta_0` strictly between that value and `theta`, and choose the polylogarithmic exponent so that `q>5/2`. For a retained source `v` and an actual rival word of odd-step length `k_w`, gain `3^k_w/2^A_w`, and target `n_j>=v^theta`, suppose the word is deep in the sense `3^k_w>2^floor(log_2 n_j)`. The exact affine formula forces `A_w>=M`. Indeed, if `N=floor(log_2 n_j)`, then

`2^(M+N) < 3^k_w 2^M <= 2^A_w n_j < 2^(A_w+N+1)`.

At time `M`, the still-physical rival is at `y=F(v)<=v^theta_0<n_j`, so `A_w>M`. The complete Shaik landing segment has all its intermediate values at most `y(log y)^q<n_j` for large `M`. Consequently the polylogarithmic landing occurs before the rival's actual first arrival at the given target. The word follows the same deterministic path throughout. The distinction between its odd-step and shortcut clock is retained. No parameter chooses a new target or gives a lower number of actual arrivals.

The exceptionally rare source bands can be paid using the project's source multiplicity at most two and relative charge `Gamma<=b exp(27)/v`. A separate shallow theorem pays the shallow complement. A surviving source whose actual target is below `v^theta` is outside the height conclusion. This argument also leaves open whether the early small landing supplies a smaller unit companion or forces convergence of any exceptional spine.

## Consequences for the depth and for distinct observed targets

The proof of Shaik's Proposition 6.4 uses the ordinary witness time `l=k+s`, where `s` is the number of odd shortcut departures through time `k`. It follows from the pair of centered clock estimates that the second block before its polylogarithmic landing contains `(c*/2) log y+O(sqrt(log y log log y))` odd departures. The first `M` departures contain `M/2+O(sqrt(M log M))` odds and give `log y=a_0 log v+O(sqrt(log v log log v))` with `a_0=(log_2 3)/2`. Since `1/log 2+c* a_0=c*`, the total number of odd departures from `v` to that landing is

`(c*/2) log v + O_A(sqrt(log v log log v))`.

The number of shortcut steps to the same landing is `c* log v + O_A(sqrt(log v log log v))`. If its value is `z`, then after it every odd shortcut departure multiplies `x+1` by `3/2` and each even departure decreases `x+1`. Therefore the remaining number of odd departures before `n_j` is at least `log((n_j+1)/(z+1))/log(3/2)`. The full depth satisfies

`k_w >= log(v)/log(4/3) + log(n_j+1)/log(3/2) - O_A(sqrt(log v log log v))`.

This lower bound is meaningful with `n_j>=v^theta` and already includes the time used to reach the small landing. It imposes no bound on how long a rival is allowed to take after its early landing. [Shaik, after Eq. (6.33)](https://shaikidris.github.io/polylog/paper/)

Halving an even `z` until its odd part gives a positive odd unit `u`. The source band restriction guarantees odd departures before `z`, so its value has been prime to three since before the landing. All these halving steps remain below `n_j`. The suffix from `u` retains the same actual first arrival at `n_j` and the same different final odd parent. For a fixed source band, there are only `O_A(M^A)` possible such odd sources `u`, since `u<=z=O_A(M^A)`. Source multiplicity for the observed segment now bounds the number of distinct target indices that can receive any of these retained high arrivals by `O_A(M^A)`, with the pointwise multiplicity factor one on an infinite injective observed orbit. Different original sources may use the same `u`. The estimate constrains target incidence and supplies no reciprocal mass upper bound for that re-anchored family by itself.
