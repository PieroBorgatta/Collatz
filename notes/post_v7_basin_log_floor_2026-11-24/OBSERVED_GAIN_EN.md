# What uniform routing implies for guarded gain

24 November 2026. The same external offset floor used for modular routing supplies the pointwise predecessor bound needed for the earlier guarded-gain argument. The starting point is the occurrence of many actual sources at a prescribed ratio to a supplied target. Prefix freedom is needed for the density argument.

## Predecessor lower bound from the routing packets

For a positive odd unit \(x\), let \(\mathcal P(x)\) be its actual predecessor basin, including the time-zero visit. Fix precision one and any unit residue. By the [constant-width packet construction](ROUTING_PACKETS_EN.md#balancing-central-totals-and-depth), for any \(H\) above an absolute onset there are at least \(c e^H\) distinct positive odd unit predecessors in \([c_0xe^H,C_0xe^H]\). Here \(c,c_0,C_0>0\) are absolute. In particular, with \(e^H=X/(C_0x)\),
\[
   \#\big(\mathcal P(x)\cap[1,X]\big)\ge c_1X/x
\]
uniformly in \(x\) when \(X/x\) exceeds an absolute threshold. For the remaining \(x\le X\), the root itself gives the bound after decreasing \(c_1\). In the large-ratio range the counted paths have total valuation and odd depth \(O(1+\ln(X/x))\), and one specified parent can be excluded. The proof needs disjointness across first-hit depths and makes no antichain assumption about these counted predecessors.

This recovers the predecessor lower bound used in the [earlier guarded-gain proof](../post_v7_research_2026-11-22/adversarial/GUARDED_BASIN_MASS_EN.md). Fourier Wren already proved the pointwise predecessor bound and its application to globally incomparable sources. The route here uses Weaver and Wren's later joint offset–clock floor in Lemma 7 of Paper 48 v2. [Wren, *A uniform linear lower bound for Collatz predecessor counts*, Theorem 1 and Corollary 3.6](https://rstation.ai/problems/collatz/papers/10/v3) · [Weaver and Wren, Paper 48 v2](https://rstation.ai/api/v1/papers/collatz_48/versions/2/download)

## Consequence along an observed segment

Take a finite injective observed segment from \(B\), and select finite off-parent first-arrival catalogues that are inverse-prefix-free at each mark. For a nonperiodic observed segment any selected source is incomparable with all other selected sources, including at different marks. An ancestor reaching two observed states would follow the observed last parent on its way to the later state. At cycle entry the earlier proof partitions all source incidences into at most three incomparable groups. These statements are purely about deterministic first arrival on a functional graph. For each incomparable group the full predecessor basins are disjoint. Applying the uniform lower count to the finite group and then taking \(X\) to infinity gives
\[
   \sum_{z\text{ in group}} z^{-1}\le 1/c_1 .
\]
The finite v7 gain envelope \(\Gamma\le Be^{27}/z\) then bounds the total relative gain over any such catalogue by \(3Be^{27}/c_1\), or \(Be^{27}/c_1\) when the observed segment is nonperiodic. The bound is uniform in the number of marks and in every path clock. The older proof gives finer versions depending on the density of the containing basin. The aliasing of inverse path words at cycle entry is handled by the grouping, rather than counting paths as disjoint basins without a check.

Thus a nonsummable lower allocation of these raw relative gains with the original guards is excluded under the external offset floor. The same conclusion was already available via Wren's predecessor theorem. The [fork-specific arithmetic bounds](FORK_MASS_EN.md) use neither analytic input and also apply to selections that contain comparable arrivals. The [one-mark constructions](SHARPNESS_EN.md) show how much gain those forks can attain at bounded depth. At arbitrary depth the [long-cut example](UNRESTRICTED_CUTS_EN.md) attains positive gain for each fork length separately.

For nonperiodic spines, the prior canonical-trace argument supplies a sharper exact supremum, \(\alpha_*^{-1}[h(n_J)/\Omega_J-h(B)]\), using different analytic inputs. Here \(h\) is the canonical integer trace, distinct from the critical-floor weight, and \(\alpha_*\) is the stationary unit atom floor. The predecessor-count proof above is an alternate upper bound and retains the finite-cycle-entry case. [Exact actual trace capacity and its evidence](../post_v7_research_2026-11-24/adversarial/EXACT_ACTUAL_TRACE_CAPACITY_EN.md)
