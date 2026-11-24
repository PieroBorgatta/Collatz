# Exact limiting cardinality of marked antichains

24 November 2026. The cardinality optimum has a simpler local description than the reciprocal-gain optimum. At any fixed comparable height ratio it counts the candidate vertices with no earlier candidate predecessor. Sending the ratio to infinity yields an exact linear asymptotic for the largest actual marked antichain below a single upper height.
[Actual comparable bands and relative late heights](../../post_v7_research_2026-11-22_continuation/COMPARABLE_BAND_OPTIMUM_EN.md) ·
[Weaver, inverse gain and conditional ternary crossing](https://rstation.ai/problems/collatz/papers/177)

Fix a nonperiodic actual positive odd unit target \(y\), and either its full predecessor mark or its mark excluding a specified parent. Let \(\Delta>0\) be the mark's natural density among the positive odds. Use only odd unit sources. For \(R>1\), write \(N_X(R)\) for the maximum cardinality of a marked antichain in \([X,RX)\), and define
\[
 W(R)=\lim_{X\to\infty}\frac{N_X(R)}{\Delta X}.
\]
Then \(W(R)\) exists and has a backward-only formula. For a ternary unit root \(r\), a legal inverse word \(w\) has homogeneous inverse height multiplier \(a_w=2^{D(w)}/3^{|w|}\). With \(r\) Haar-uniform on all of \(\mathbb Z_3\),
\[
 W(R)=\tfrac12\int_1^R
   \Pr_r\!\left\{3\nmid r,\
       \text{no nonempty legal unit word }w\text{ has }za_w\in[1,R)\right\}\,dz.
                                                                         \tag{1}
\]

## Cardinality chooses all leaves of the candidate forest

In the actual finite marked candidate forest, replace any selected candidate by a furthest eligible inverse descendant of it when such a descendant exists. The set of all candidates with no proper eligible inverse predecessor is an antichain. Every candidate has at least one leaf predecessor, counting itself if it is a leaf, because the candidate set is finite. For incomparable candidates these leaf sets are disjoint. Thus the number of leaves is an upper bound for any antichain and is attained by all leaves.

Test first for an inverse predecessor at shortcut distance at most \(J\). It is a fixed dyadic valuation word in forward order and an exact finite ternary test at the root in inverse order. Its actual affine heights converge uniformly to the corresponding homogeneous heights, away from the finite seams. The predecessors inherit the mark. Indeed a visit to the fixed target or excluded parent before the high vertex would force a return along the prescribed suffix, contradicting nonperiodicity. The fixed-residue spatial law for the natural mark gives (1) at finite \(J\), using the factor \(1/2\) for odd roots and keeping the ternary unit constraint explicit.

A false leaf at horizon \(J\) has a nearest eligible inverse predecessor somewhere on an actual branch, at distance greater than \(J\). Choose one such predecessor for each false leaf. The choice is injective because a given earlier source has a unique next eligible band state. These chosen sources all have a later high state after \(J\). The relative late-height theorem makes their count divided by \(X\) tend to zero as \(J\to\infty\) after \(X\to\infty\). The gain version of that theorem also suffices, since each source in the fixed band has gain at least \(y/(RXe^{27})\). Sending \(J\to\infty\) gives (1).

The same argument works under an actual ordinary cap \(3bX\) with \(b\ge R\). At the root multiply the integrand by the independent forward cap probability \(q_b(z)\), and in the backward test keep only words all of whose inverse intermediate odd heights are below \(b\). Each fixed finite version is a mixed dyadic-ternary test. The forward late-height estimate handles the discarded cap failures. The correspondingly capped forest has the same nearest-predecessor injection.

## An exact coefficient below one upper height

Let \(G_{\rm prop}(r)\) be the supremum of gains \(1/a_w\) of all nonempty legal unit words from \(r\). Substituting \(z=Rx\) in (1) and sending \(R\to\infty\) shows
\[
 \lim_{R\to\infty}\frac{W(R)}R
    =W_\infty:=\tfrac12\int_{\mathbb Z_3^\times}
                      (1-G_{\rm prop}(r))_+\,d\lambda_3(r).
                                                                         \tag{2}
\]
For each \(x>0\), the band condition becomes \(xa_w\in[1/R,1)\); the lower boundary disappears monotonically. Integrate the limiting leaf indicator in \(x\in(0,1)\). The possible equality at \(x=G_{\rm prop}(r)\) has zero real measure. Dominated convergence proves (2).

In fact the same coefficient holds in a single limit. Let \(N_{\le V}\) be the largest actual marked unit antichain with source height below \(V\). For each fixed \(R>1\) its optimum differs from the optimum restricted to \([V/R,V)\) by at most \(V/R+1\), since only the smaller sources are removed. First take \(V\to\infty\) and then \(R\to\infty\) to get
\[
 \lim_{V\to\infty}\frac{N_{\le V}}{\Delta V}=W_\infty .
\]
In particular this is an actual linear antichain asymptotic for the fixed marked target.

The constant satisfies \(0<W_\infty\le31/288\). For positivity, use the ternary reference root 1 and a multiplier ceiling \(5/4\). An integral word with multiplier at most \(5/4\) must have physical source at most \(5/4\), hence source 1. Its nonempty words repeat the fixed odd cycle, with multiplier at least \(4/3\). Thus the exact reference shape has no nonempty such word. The conditional first-gain-crossing argument embeds this absence on a positive ternary set. The reference root is periodic, but in the sum controlling deeper prefixes a fixed physical source contributes its first-arrival gain multiplied by \((3/4)^k\) after \(k\) further cycle laps. Its squared gain tends to zero and is bounded by \(v^{-2}\). Dominated convergence gives the same positive embedding as for a nonperiodic reference root. There \(G_{\rm prop}\le4/5\), giving a positive integral.

For the upper bound use the least legal unit exponent on each residue modulo nine. For residues \(1,2,4,5,7,8\) these exponents are respectively \(2,1,2,3,4,1\). The four positive contributions to \(1-G_{\rm prop}\), bounded using just those parents, are at most \(1/4,1/4,5/8,13/16\). Each residue has Haar mass \(1/9\), and the factor \(1/2\) gives \(31/288\).

With a fixed physical cap \(3cV\), \(c\ge1\), the same single-limit argument gives an explicit integral. Its integrand at \(x\in(0,1)\) is \(q_c(x)/2\) times the Haar probability of a unit root with no nonempty legal unit word whose final scaled height \(xa_w\) is below 1 and whose inverse prefixes all remain below \(c\). This is the capped version of (1) after replacing \(b\) by \(cR\), with the same small-source deletion bound.

## The exact source-ratio cutoff is \(16/3\)

A finite ternary certificate shows that every unit root modulo 81 has a legal unit inverse word with at most three odd steps and total valuation at most seven satisfying both conditions:
\[
 1<a_w\le16/3,\qquad a_{w'}\le16/3
       \quad\text{for every nonempty prefix }w'\text{ of }w.
\]
To verify this, enumerate the positive exponent compositions, retaining those whose prefix slopes meet the inequality. Their affine offsets modulo \(3^{j+1}\) give the exact integrality and unit tests at odd depth \(j\). The replay covers all 54 unit classes and finds \(16/3\) as the largest least covered expansion. Its source SHA-256 is 86819abeb13175d02546df8683474cff16d70d422c29e77677541ef51425a704 and matching normal and optimized output SHA-256 is 37852a44248ab16277bc6a2c3cd88e3a8a2ba31634634f8fc69cd9bfea28a9ab.
[Exact 54-class ratio replay](verification/check_cardinality_ratio.py)

For a positive actual odd unit \(u\ge17\), these words give a larger actual unit ancestor. The smallest possible final multiplier above one in the enumeration is at least \(32/27\), and the forward affine offset is at most \((3/2)^3-1=19/8\). Thus the inverse endpoint is at least \((32/27)(u-19/8)>u\). Each inverse prefix endpoint is at most \((16/3)u-1/3\), because the final inverse step in that prefix subtracts \(1/3\). If \(u\le3V/16\), all such endpoints are below \(V\) and each ordinary odd image is at most \(3V\). For the finitely many \(1<u<17\), the direct unit expanding exponents in the range two through five give the same assertions once \(V>160\). The odd fixed root 1 is outside the predecessor mark of any nonperiodic target.

Every such larger ancestor inherits the mark of \(u\). In the capped version it also meets the cap \(3cV\), \(c\ge1\), since the newly attached prefix has peak at most \(3V\) and the suffix of \(u\) already met the cap. Consequently every leaf of the full actual marked candidate set below \(V\) lies above \(3V/16\) for sufficiently large \(V\). The leaf antichain is therefore contained in \([V/R,V)\) whenever \(R\ge16/3\). For every such \(R\), the finite restricted and full cardinality maxima are exactly equal, and \(W(R)/R=W_\infty\). The capped analogue has the same exact saturation ratio.

For sharpness, use the nonperiodic reference root 7. The only nonempty legal unit word with inverse multiplier at most \(16/3\) comes from 37 and has multiplier exactly \(16/3\). Indeed its physical source must be at most \(7(16/3)<38\), and the same finite replay checks all such odd units. Embed the reference shape on a positive ternary set. For any \(1<R<16/3\), take a fixed subinterval of scaled heights \(x\in(3/16,1/R)\) at those residues. It has a positive model density of lower sources with no inverse candidate below \(V\). Also require that every later odd state before the target remain below \(V/R\). The fair odd walk gives positive conditional probability to this requirement, for example at least \(1-Rx\) by Doob's bound. Finite dyadic and ternary transfer, with the same late-source and backward-leaf truncations, gives a positive natural density of these actual marked low sources. For the backward test one can use any common lower cutoff below the chosen interval and require genuine leaf status in that entire comparable band. This is sufficient to exclude all comparabilities with the upper catalogue. The added lower leaves are pairwise incomparable and have no forward visits to the upper band. They can therefore be added to every upper-band optimizer, proving strict inequality from full width for \(R<16/3\). Their future is also beneath the peak cap \(3cV\). Choosing the interval between any two distinct lower boundaries above \(3/16\) proves strict increase of the upper-normalized cardinality coefficient until saturation, for capped as well as uncapped width.
