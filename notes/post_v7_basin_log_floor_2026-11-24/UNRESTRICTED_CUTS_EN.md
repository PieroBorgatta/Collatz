# Unrestricted prefix-free cuts through a long exponent-one fork

24 November 2026. The cutoff in the [connector-depth bound](DEPTH_EXTENSION_EN.md) matters even for genuine antichains. Fix any two unit balls, choose the portal and side exponents \(e,f\) from the [log-floor proof](BASIN_LOG_FLOOR_EN.md), and use the observed segment \(13\to5\). There is \(c>0\), independent of \(L\) and of the requested minimum source height, such that for each \(L\ge1\) some finite guarded, inverse-prefix-free catalogue entirely of deepest side sources \(z_{L-1}\) has relative gain at least \(c\). Each source first arrives at \(5\) through \(53\), since \(S(53)=5\) with valuation five and \(S(13)=5\) with valuation three.

This is a paper transfer from the earlier high first-exit residue law at the fixed nonperiodic target \(53\), and the uniform upper bound on finite Syracuse atoms. The finite stopping construction is the one used in the [comparable-band saturation proof](../post_v7_research_2026-11-24/adversarial/ASYMPTOTIC_BAND_SATURATION_EN.md), applied here to the increasingly precise portal class.

## A finite prefix-free stop of large averaged gain

Write \(q=3/2\), \(R=\max(\ell,k+L+1)\), and \(C_R=-2(2^e)^{-1}+3^R\mathbb Z_3\). Let \(\nu\) be the stationary \(3\)-adic Syracuse law of the random offset from independent positive exponents \(a\) of probability \(2^{-a}\). Put \(p=\nu(C_R)\) and \(a_R=3^R p\). The word with initial exponent \(e\) followed by \(R-1\) ones is integral on \(C_R\), so \(p\ge 2^{-e-R+1}\). The uniform fair row bound gives \(a_R\le(5/3)q^R\). Indeed the normalized fair row sums \(2^{-(D-R)}\) over the congruent depth-\(R\) words, whereas the raw row sums \(3^R2^{-D}=q^R2^{-(D-R)}\). [Uniform fair bound and its exact replay](../post_v7_log_floor_v8_audit_2026-11-24/PROOF_EN.md)

For a word \(w\) of depth \(d\), let \(D_w\) be its total valuation and \(F_w\) the composition of the contracting affine maps \(u\mapsto (3u+1)/2^a\), with the first inverse letter on the outside. Use trial depths \(0,R,\ldots,(J-1)R\), where \(J=\lceil\ln(4)/p\rceil\). Stop at the first trial where the inverse residual lies in \(C_R\), provided the prefix's total valuation is at most \(8JR\). The possible stopped words at any root form a finite prefix-free family. A proper extension of a stopped word would already have met the earlier stopping test. The cutoff on total valuation bounds the number of retained words. If a trial hits the residue after the cutoff, no later trial can have a smaller total valuation.

For a candidate word \(w\) of depth \(d\) at a trial, every earlier test uses at most \(R\) letters of the segment between its trial and \(d\), so its outcome is determined by \(w\). If the earlier tests fail and the word meets the clock cutoff, the set of roots where this word is retained is exactly \(F_w(C_R)\). This set has Haar mass \(3^{-d-R}\). The gain carried by the retained word is \(3^d2^{-D_w}\). In the independent geometric experiment the corresponding event has probability \(2^{-D_w}p\). The \(R\) letters after each trial determine its residue, and these blocks are disjoint. Hence the probability of no hit at any trial is at most \(1/4\). Also
\[
 \Pr(D_{JR}>8JR)\le\big[3(2/3)^8\big]^{JR}<1/4
\]
by the geometric moment \(\mathbb E[(3/2)^a]=3\). The function \(G_R\) that sums the retained gains at a given root is bounded and locally constant. Summing over its words gives
\[
 \int_{\mathbb Z_3}G_R(r)\,dr
   =\frac{\Pr(\text{retained stop})}{a_R}
   \ge\frac1{2a_R}
   \ge\frac3{10}q^{-R}.
\]
Haar measure has total mass one on \(\mathbb Z_3\).

## Transfer to the actual guarded catalogue

Let \(\mathcal E_X\) be the actual high first odd inverse exit cut in the unit predecessor tree of \(53\). Let \(h_{\rm can}\) be the canonical integer trace. For any fixed bounded locally constant test \(G\) supported on the units, the high first-exit residue law gives
\[
 \lim_{X\to\infty}\sum_{u\in\mathcal E_X}
      \Omega_{53}(u)G(u)=h_{\rm can}(53)\int_{\mathbb Z_3}G(r)\,dr .
\]
Here \(\Omega_{53}(u)\) is the raw gain of the first arrival of \(u\) at \(53\). The trace is positive by the uniform unit atom floor. The limit uses a fixed test and a fixed target. Its prior derivation uses the weighted stable-residue transfer and late-height bound. [Raw first-exit residue law](../post_v7_research_2026-11-24/INTEGER_TRACE_DISTRIBUTION_EN.md) · [Underlying exit law and inputs](../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md) · [El Jaouhari, Theorem A](https://doi.org/10.5281/zenodo.23377671)

Apply the limit to \(G_R\), then choose a finite subset of the exit cut that retains at least half the limiting gain. At each chosen cut vertex, the finite stopping words are actual positive integral inverse paths. Every intermediate vertex is a unit because it must admit the next inverse step, and the final one is a unit in \(C_R\). The retained portals form an actual antichain into \(53\). Distinct cut vertices already have disjoint inverse subtrees, and within each cut branch the stopping words are prefix-free.

Replace every portal \(n\) by its deepest side source \(z_{L-1}\). Each replacement is in the corresponding portal's inverse subtree and multiplies the gain by \(g_eg_fq^{L-1}\), where \(g_a=3/2^a\). Appending the edge \(53\to5\) and dividing by the observed gain \(3/8\) adds a factor \(1/4\). All marked paths retain the first-arrival, off-parent and antichain guards. Their total relative gain is at least
\[
 \frac3{80}h_{\rm can}(53)g_e g_f q^{L-1-R}.
\]
This is bounded away from zero uniformly in \(L\) for the fixed two balls. For each \(L\), the added inverse part between \(u\in\mathcal E_X\) and the final side source has depth at most \(8JR+L+1\). Since one forward odd step increases height by at most a factor two, choosing \(X\) arbitrarily large ensures any prescribed minimum source height.

The stopping portion beyond a high cut has depth \(O_e(R2^R)\). This does not bound the full connector from the fork to \(53\), which also contains the path from the high cut to \(53\). The construction for one \(L\) is independent of the others. Combining catalogues from several lengths may break prefix freedom. The positive lower bound at every individual length is compatible with the existing uniform bound for the total gain of one guarded prefix-free catalogue.
