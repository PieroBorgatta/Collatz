# Fork cuts at the logarithmic source-length boundary

24 November 2026. The [unrestricted antichain construction](UNRESTRICTED_CUTS_EN.md) also has a root-relative finite form. It uses the [uniform first-exit packets](SUFFIX_GUARDED_PACKETS_EN.md) derived from Weaver and Wren's Paper 48 and the uniform upper bound on finite Syracuse atoms. The short stopping calculation below uses independent geometric letters, with exact affine transfer to integer words.

Fix the two unit balls of precisions \(k,\ell\) and the portal and side exponents \(e,f\) as in the [log-floor proof](BASIN_LOG_FLOOR_EN.md). Let \(x=y_j\) be a mark on any supplied finite injective odd unit segment starting at \(b\), excluding its observed last parent. Put \(q=3/2\), \(L\ge1\), and \(R=\max(\ell,k+L+1)\).

**Proposition.** There is a finite inverse-prefix-free collection of actual first arrivals at \(x\), all off the observed last parent and all starting at the deepest side of a length-\(L\) fork, with
\[
  \sum_w\Gamma(w,j)\gg \frac{b}{x}\,g_e g_f 3^{L-1-R},
   \qquad g_a=3/2^a .
\]
The total valuation of each word is \(O_{e,f}(2^L+k+\ell)\). Its source \(z\) satisfies
\[
  \ln(z/x)\asymp_{e,f} 2^L+k+\ell
\]
and its ordinary Collatz peak through the first arrival at \(x\) is \(O_{e,f}(q^L z)\). Consequently for the fixed segment \(13\to5\) and fixed balls a positive lower gain is possible for every large \(L\) with \(L=\log_2\ln z+O(1)\). The conclusions apply separately at each supplied mark.

## Overlapping coarse trials with a fine terminal condition

Put \(R_0=L+1\). Let \(C_t\) be the class of \(-2(2^e)^{-1}\) modulo \(3^t\). Let \(\nu\) be the stationary Syracuse law, and put \(p_0=\nu(C_{R_0})\). Its normalized atom is at most \((5/3)q^{R_0}\) by the [uniform fair row bound](../post_v7_log_floor_v8_audit_2026-11-24/PROOF_EN.md), so \(p_0\le(5/3)2^{-R_0}\).

Use independent letters \(a_i\) with probability \(2^{-a_i}\). The literal block \((e,1,\ldots,1)\) of length \(R_0\) produces a coarse hit, since it gives an offset of class \(C_{R_0}\). Its probability is \(s=2^{-e-L}\). Test at all depths \(0\le j<N\) with \(N=\lceil24/s\rceil\). The number of occurrences of this literal block has mean \(Ns\) and variance at most \(3Ns\). For disjoint blocks the indicators are independent. For overlapping blocks with \(e\ge2\), the two successes are incompatible, since the later initial exponent would fall among the earlier ones. For \(e=1\), the joint probability at displacement \(d<R_0\) is \(s2^{-d}\), giving the stated variance bound by \(\sum_{d\ge1}2^{-d}=1\). Chebyshev's inequality bounds the chance of no true coarse hit by \(1/8\).

Use the first true coarse hit, provided its prefix has total valuation at most \(8N\). The probability \(D_N>8N\) for the total of the first \(N\) letters is at most \([3(2/3)^8]^N<1/8\), since \(\mathbb E(3/2)^a=3\). In addition require every suffix of this selected prefix to satisfy
\[
  E_{\rm suf}-(\log_2 3)|{\rm suf}|\ge -D_0
\]
for a sufficiently large constant \(D_0\) depending on \(e\). For any trial \(j\), a Chernoff bound for the positive drift of \(a-\log_2 3\) bounds the chance of a bad suffix by \(C\exp(-\theta D_0)\). In detail choose \(\theta>0\) with \(\rho=\mathbb E\exp[-\theta(a-\log_2 3)]<1\), bound a suffix of length \(t\) by \(\exp(-\theta D_0)\rho^t\), and sum \(t\ge1\). The suffix guard depends on the prefix and is independent of a coarse hit at that trial, which uses only future letters. A union bound over all \(N\) trials therefore costs at most \(C N p_0\exp(-\theta D_0)\). Since \(N p_0=O_e(1)\), one fixed \(D_0\) makes this at most \(1/8\). The probability of a retained first coarse hit is at least \(1/2\). Later coarse hits are excluded even when the first failed a guard.

At each trial word \(w\), the earlier coarse tests are determined by \(w\) and by the terminal coarse class \(C_{R_0}\). In fact an earlier residual comes from the terminal residual by applying the affine map of the intervening suffix, so modulo \(3^{R_0}\) it depends on at most that many digits of the terminal residual. This remains true even for overlapping trials. The total and suffix guards depend on \(w\) alone. Replace the terminal coarse condition by \(C_R\subset C_{R_0}\) while leaving the earlier coarse tests unchanged. For each qualifying word the set of roots retaining this refined stop is exactly \(F_w(C_R)\). The word collection at each root remains prefix-free. If a retained word were a prefix of a later retained one, the earlier coarse hit would already disqualify the later one.

Let \(G\) sum the gains of all refined stopped words at a root. It is supported on units and is a bounded function of the root modulo \(3^\kappa\), with \(\kappa=N-1+R\). The cap \(8N\) makes the list finite. For a word \(w\) of depth \(d\) and total \(D\), its term contributes \(3^d2^{-D}\cdot3^{-d-R}=3^{-R}2^{-D}\) to the Haar integral. In the geometric experiment its corresponding coarse stop has probability \(p_0 2^{-D}\). Thus
\[
 \int_{\mathbb Z_3}G(r)\,dr
    =\frac{3^{-R}}{p_0}\Pr(\text{retained coarse hit})
    \ge \frac3{10}\,2^{L+1} 3^{-R}.
\]
The integral uses Haar probability on all of \(\mathbb Z_3\).

## Transfer by one common first-exit cut

Take \(X=x\exp[A(\kappa+1)]\) for a sufficiently large absolute \(A\). Use one common uniform first-exit packet from the prescribed off-parent mark of \(x\), valid for every unit class modulo \(3^\kappa\). Its endpoints \(u\in(X,6X)\) form an antichain at the common exit threshold \(X\). All earlier odd heights are at most \(X/2\), with total valuation \(O(1+\ln(X/x))\). The guard excludes the possible periodic entrance as well as the observed parent. The raw gain in each class is at least \(c3^{-\kappa}\), so the packet has
\[
  \sum_u \Omega_x(u)G(u)\ge c\int_{\mathbb Z_3}G(r)\,dr .
\]
At each \(u\), append its finite refined-stopping words, obtaining an actual portal antichain at \(x\). Successive integrality follows from the full affine congruence. Oddness, positivity and legality follow at every inverse edge. The endpoints are units, and intermediate states are units because the subsequent inverse step exists.

Replace each portal by the corresponding deepest side source \(z\). The replacements keep the antichain and the off-parent first-arrival guard. The raw gain multiplies by \(g_eg_fq^{L-1}\). The observed denominator satisfies \(1/\Omega_j\ge b/x\) since its correction is at least one. Combining these facts with the integral gives the proposition's lower gain.

The path from \(u\) to the portal has inverse total at most \(8N\), and the fork adds \(e+f+L-1\). These and the first-exit packet give the stated clock. Every source is between \(X2^{-(N+L)}\) and \(6X\,2^{8N+e+f}\). The lower inequality uses \(S(v)\le2v\) on the at most \(N+L\) odd steps from the side source to \(u\), and the upper uses \(I_a(v)\le2^a v\). With \(A>\ln2\) these bounds give \(\ln(z/x)\asymp_{e,f} N+R\).

For the peak, every earlier odd state \(v\) between \(u\) and its portal \(n\) has \(v\le e^{27}2^{D_0}n\). Indeed its forward arrival from \(n\) is a suffix of the stopped inverse word, whose gain is at most \(2^{D_0}\). The actual correction is at most \(e^{27}\) by v7, since this path reaches the nonperiodic exit vertex \(u\) and cannot repeat before it. All earlier odd states between \(x\) and \(u\) are smaller than \(u\). The fork itself has odd heights at most a fixed multiple of \(n+z\). Its affine identity gives \(n\ll_{e,f}q^{L-1}z\), and all ordinary heights are at most four times the largest odd height. This proves the peak bound. [Published correction budget](https://doi.org/10.5281/zenodo.24284425)

For fixed balls and fixed \(x\), the total gain stays bounded below uniformly in \(L\), with sources spanning at most \(O(2^L)\) dyadic bands. The [reciprocal progression bound](FORK_MASS_EN.md) forces \(\gg 2^L\) distinct occupied bands for any such fixed-mark lower gain. This gives a matching order for the number of bands in this construction.

The worst connector depth is also sharp in order at a fixed mark. In the [depth bound](DEPTH_EXTENSION_EN.md), take \(H=\max(k+L,D)\) and \(C=1\), where \(D\) is the maximum connector odd depth of a finite catalogue. A relative gain bounded below by a fixed positive constant forces \(H\gg 2^L\) with fixed mark and balls, hence \(D\gg 2^L\) at large \(L\). The present construction has even its maximum total valuation \(O(2^L)\). For a sufficiently small fixed required gain, both the least possible maximum connector depth and the least possible maximum total valuation are therefore of order \(2^L\).

## Exact criterion for binade-dependent lengths with comparable sources

Let \((\lambda_M)\) be any sequence of positive integers, and require each selected word of source binade \(M\) to exhibit a fork of length at least \(\lambda_M\). For fixed side precision \(k\), the [length-envelope upper bound](FORK_MASS_EN.md) gives uniform total relative gain whenever \(\sum_M2^{-\lambda_M}<\infty\), without an analytic input. Conversely under the suffix packet estimate, if the series diverges, finite guarded first-arrival catalogues with the prescribed lengths have arbitrarily large gain at the fixed mark \(13\to5\) when comparable sources are allowed.

In fact one may realize the claimed order of gain in any sufficiently large individual binade \(M\) whenever \(1\le L\le aM\) for a small fixed \(a>0\). Write the exact deepest-side formula as
\[
 z=\beta_L n+b_L,\qquad
 \beta_L=\frac{2^{e+f}}9(2/3)^{L-1},\qquad
 b_L=\frac{2^{f+1}}9(2/3)^{L-1}-\frac{2^f+1}3 .
\]
Set \(Y=2^M/\beta_L\). Apply the [proportional-shell packet](SUFFIX_GUARDED_PACKETS_EN.md#a-prescribed-proportional-shell) with endpoints \(n\in(5Y/4,7Y/4)\), root \(5\), excluded parent \(13\), and the portal class \(C_R\) at precision \(R=\max(\ell,k+L+1)\). The onset is satisfied since \(\ln(Y/5)\ge M\ln2-O_{e,f}(1)\) and \(R\le L+O_{k,\ell}(1)\). The bounded offset \(b_L\) puts all deepest sides in \([2^M,2^{M+1})\) for large \(M\). Attaching the fork preserves the antichain within the packet and multiplies its raw gain by \(g_eg_fq^{L-1}\). The packet's raw gain is \(\gg3^{-R}\), so the sides contribute relative gain \(\gg 2^{-L}\) with the mark and balls fixed.

If \(\sum_M 2^{-\lambda_M}=\infty\), the binades with \(\lambda_M>aM\) contribute a summable tail. In each remaining sufficiently large binade use \(L=\lambda_M\). Distinct binades already have disjoint source sets. Finite unions of these catalogues give arbitrarily large total gain at the same guarded mark. For example, a schedule \(\lambda_M=\log_2(M+1)+c\log_2\log_2(M+2)+O(1)\) permits a uniform total for \(c>1\) and fails for \(c\le1\) in the class allowing comparable sources. The union across binades can break prefix freedom, and the [uniform antichain budget](../post_v7_research_2026-11-22/adversarial/GUARDED_BASIN_MASS_EN.md) still applies to guarded antichains.

## Exact finite replay

The [overlapping-stop replay](verification/check_overlapping_stop.py) enumerates 17,496 finite ternary roots at small precisions. It compares direct stepwise inverse tests with the affine description of every selected stop, checks prefix freedom, and sums the gains as exact rational numbers. This replay covers those finite identities. The probability tail and the transfer from first-exit packets are paper deductions.

From the repository root:

```sh
python3 notes/post_v7_basin_log_floor_2026-11-24/verification/check_overlapping_stop.py
```
