# Full inverse-tree growth and the ordinary first-hit clock

Anthony Garcia-Labiad, *The exponential growth rate of the full Collatz inverse tree*, v1. Zenodo deposit 18 November 2026 at 22:17 UTC. The result extends the author's [companion paper](https://doi.org/10.5281/zenodo.24295035), deposited at 06:23 UTC on 17 November, from the shortcut clock to separately charged ordinary odd and halving steps. I checked the exact transfer and independently recomputed three finite analytic inputs. [Main primary manuscript and source archive](https://doi.org/10.5281/zenodo.24352663)

## The conclusion and what the revision adds

Let `C(x)=3x+1` for odd positive `x`, and `C(x)=x/2` for even `x`. Put `sigma(v)=inf{j>=0:C^j(v)=1}` and `a_N=#{v:sigma(v)=N}`. Theorem 1.1 states

`lim_(N->infinity) a_N^(1/N)=gamma=(3+sqrt(21))/6`.

Corollary 5.3 asserts the same rate for the minimum and maximum live endpoint counts, taken over all positive live roots (`3` does not divide the root), after deleting the inverse edge `4 -> 1`. Successive level ratios are a different limit. The paper identifies convergence of these ratios with convergence of the level fraction `q_N` of states congruent to 2 modulo three to `1/3`, via `a_(N+2)=a_(N+1)+q_N a_N` for `N>=2`.

For the shortcut clock the companion manuscript gives `4/3` as the exponential rate of both extremal counts. For the ordinary clock it had an upper bound `gamma` but left the matching lower bound open. The 18 November paper adds absolute continuity at the new geometric gap parameter `z=gamma^(-1)=(sqrt(21)-3)/2`. Its proof uses conditional information on two consecutive ternary digits, with carry retained through convolution modulo nine. The earlier one-digit criterion of Leen has a slightly insufficient margin at that parameter. [Companion §§3 and 7](https://doi.org/10.5281/zenodo.24295035) · [Leen, *Tilted 3-adic Syracuse laws*, v1](https://doi.org/10.5281/zenodo.23268832)

## Exact finite transfer at the integer roots

In the tilted law take independent gaps with probabilities `(1−z)z^(j−1)` for `j>=1`. Let `rho=sum_(i>=1)3^(i−1)2^(-D_i)` and let `u_k` be the density of `2rho mod 3^k` on the unit residues with unit Haar normalization. The memoryless first-gap split gives the exact recurrence

`u_k(x)=z u_k(2x)+3(1−z) 1_(x mod9 in {4,7}) u_(k−1)(2(x−1)/3)`.

On an ordinary reverse state record parity and a unit residue modulo `3^k`. Every state has its doubling child. An even state whose residue is 4 or 7 modulo nine also has a live odd child, known modulo `3^(k−1)`. The finite counting row averages over the three possible lifts of that child to `3^k`. The positive vector with even entries `u_k(x)` and odd entries `z u_k(2x)` is an exact eigenvector of this finite counting operator at eigenvalue `gamma`, because `z^2=3(1−z)`. Its distortion is bounded by `gamma max u_k/min u_k`.

The count is the physical path count through ordinary depth `N` when `k=ceil(N/2)+1`. An odd reversal spends one ternary digit and requires two digits for the unit test, and two odd reversals are separated by at least one doubling. Thus every tested reverse child knows all the needed digits. At every averaging step the unused lifts have the same count as the actual remaining path. Positivity is automatic for a legal odd child of a positive even integer. The terminal integer determines its path at fixed length. The deleted edge affects roots outside `{1,2,4}` in no path, and from a root in `{1,2,4}` the explicit path to five restores the lower bound after at most five steps. A dead endpoint divisible by three can only double on further backward steps; summing live-level counts shows `t_live(N,1)<=a_N<=(N+1)t_live(N,1)`.

From this verified finite argument the principal outstanding analytic interface is `log(max u_k/min u_k)=o(k)`. With that interface the displayed first-hit and extremal `Nth`-root conclusions follow, including lower counts. [Lemma 5.2 and Corollary 5.3](https://doi.org/10.5281/zenodo.24352663)

## Analytic dependency and independent finite controls

Theorem 1.2 claims conditional chi-square information `J_n=O(n^-1.001)` at the ordinary-clock bias and hence an absolutely continuous law with finite entropy. I read the prefix injectivity and entropy bound, the modulo-nine carry convolution, the elementary phase maximization and the logarithmic averaging step in Sections 2–4. Proposition 5.1 then uses the companion Theorem 1.5 for the upper distortion bound, and companion Proposition 6.1 and Theorem 1.6 for the lower bound. These use finite-quotient entropy flattening and a reverse-entropy stopping argument. I inspected those statements, their applications and the local conditioning and power-floor conditions. The absolutely continuous root-conditioned law admits a uniformly bounded negative moment of some positive order by Proposition 6.1. Theorem 1.6 then uses the floor with child ratio at least `199/200`, which beats the required `3(1−z)`. Subexponential minimum follows from the reverse-entropy rate being zero. No complete independent formal proof or transcript of the companion's flattening argument was produced here.

The three local finite inequalities in Appendix A were independently checked in `work/post_v7_research_2026-11-22/literature/check_garcia_finite_inputs.py` (SHA-256 `97434fa56d00d21e0e2bd51a9293ad501013b63dc54747b38404ae58ed8e5ab3`). The checker used standard library integer and rational arithmetic. It did not execute the author's Arb code. It verified the following items in a run under one second on this workspace:

- All 39,366 unit child rows at depth 10 by outward rounding at precision `2^-48`. The actual certified interval for all ratios was contained in `(0.996288672,1.003151508)`, stronger than the needed `(199/200,201/200)`.
- All 1,681 grid inequalities for the two-digit entropy bound including the convex interpolation allowance. It enclosed the algebraic cosine through the cubic of `2 cos(2 pi/9)` and used positive Taylor intervals for exponentials. Each of the nine-term exponential sums was less than the required `exp(6+2241/1000)`; the added common six keeps arguments nonnegative. The minimum certified exponential-domain margin exceeded 1.0989.
- The prefix-entropy feasibility `c(1−z)log 3>log 2` and the positive surplus `Delta−[Phi(1)+(c−1)/2000]>0.004014` using rational atanh-series remainder bounds. The exponent-one-to-1.001 comparison in the manuscript uses `v−v^1.001<=0.001/e` for `0<=v<=1`.

These checks confirm the numerical premises used in the analytic argument at the new bias. They do not prove the logarithmic averaging theorem or companion flattening statement by finite enumeration. The main proof is a written preprint with computational ingredients, separate from the currently archived Lean results in this project. [Appendix A](https://doi.org/10.5281/zenodo.24352663)

## Relevance to relative inverse mass

A word with `k` odd operations and total division exponent `A` has ordinary length `N=A+k`. Garcia-Labiad's count measures a full fixed-depth integer rooted preimage set with a fixed unit filter. The relative mass in the present project gives weight `3^k/2^A` to an actual selected inverse word before division by the observed branch gain. Counting all words at a fixed ordinary depth gives useful reference growth but does not impose source height, actual first arrival with a different last parent, or an inverse prefix-free condition at the specified moving targets. No positive lower allocation at an arbitrary supplied observed segment follows from the exponential level count. The exact finite comparison provides another precedent for transferring stationary ternary laws to physical paths with the relevant residual clocks recorded.
