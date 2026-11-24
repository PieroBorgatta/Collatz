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

## Certified numerical interval

Let \(G_J(r)\) be the largest nonempty unit-ending inverse gain through odd depth \(J\), zero if there is no such word. Let \(S_{J+1}(r)\) be the sum of squares of gains of all legal inverse words at depth \(J+1\), allowing nonunit endpoints in this sum. Both functions are constant on classes modulo \(3^{J+1}\). Conditional on one full ternary class at that precision, the affine endpoint of each legal depth-\((J+1)\) word is Haar-uniform on all of \(\mathbb Z_3\). The inverse first-crossing bound from Weaver #177 has a factor \(2/3\) when the endpoint must be a unit. In fact each first crossing word has a unit endpoint on two thirds of its integral root cylinder. The geometric-product mean-one martingale gives the remaining squared inverse-threshold bound. The inclusion of the empty continuation when its gain qualifies also costs only its unit probability \(2/3\). Thus for a word of gain \(G_w\) the conditional probability of achieving gain at least \(x\), including any extension, is at most \((2/3)(G_w/x)^2\). For \(G_J(r)<x\le1\), a union bound controls the chance of a later crossing by \(B(r)/x^2\), with \(B=(2/3)S_{J+1}\). Integrating the positive lower estimate for avoidance gives
\[
 \tfrac12\int_{\mathbb Z_3^\times}
       \int_{G_J(r)}^1 (1-B(r)/x^2)_+\,dx\,d\lambda_3(r)
 \le W_\infty
 \le\tfrac12\int_{\mathbb Z_3^\times}(1-G_J(r))_+\,d\lambda_3(r).
\]
Interpret the inner integral as zero if its lower endpoint exceeds one. For \(a=\max(G_J,\sqrt B)<1\), this integral equals \(1+B-a-B/a\), with value one when \(a=0\).

The finite calculation encloses each ternary row outward on the integer lattice of mesh \(2^{-38}\). For the squared row, separate the first exponent \(1\), when legal, from the sequence of exponents \(e\ge2\). This gives the exact recursion \(4S_{j+1}(r)=9\,1_{2r\equiv1(3)}S_j((2r-1)/3)+S_{j+1}(2r)\). Apply the corresponding maximum recursion \(2G_{j+1}(r)=\max(3H_j((2r-1)/3)1_{2r\equiv1(3)},G_{j+1}(2r))\) with \(H_j=\max(1,G_j)\) on units and \(0\) elsewhere. Start with \(S_0=1\) and \(G_0=0\). A term with a false indicator is absent. On unit classes the map \(r\mapsto2r\) forms one finite cycle, and a bounded interval can be rolled backward repeatedly along it. The squared row is bounded by its modulus, since its full Haar mean is one. The largest gain at depth \(j\) is at most \(2^j\). These bounds initialize the interval iteration. The replay also verifies positivity, nonunit support and the squared row mean enclosure. For the lower integral it uses the outward upper bounds on both \(B\) and \(G\), an upward integer square root for the lower integration boundary, and upward rounding for \(B/a\).

At \(J=12\), with \(3^{13}=1{,}594{,}323\) ternary classes, exact outward arithmetic gives
\[
          0.088369454442\ \le W_\infty\le\ 0.090285237102 .
\]
The finite arithmetic source SHA-256 is e8312d55c672ddcae77a53842d2522cb61175e3dbdd588012425c2df5f8e771d. The complete rows from \(J=0\) to \(12\) have output SHA-256 1a6c1a503e438d54f2ba86a5f48b06111a9b7a5fcc593298cdfff455bb6af139. The limiting statement uses the paper transfer and the cited crossing bound, while the numerical enclosure uses this exact finite replay. A separate direct rational evaluation of every residue and exponent period through depth four agrees with the outward intervals.
[Outward interval replay](verification/cardinality_limit_intervals.cpp)

## Nearest inverse ratios and the two curvature signs

For a ternary unit root \(r\), let \(L(r)>1\) be the reciprocal of the largest proper inverse multiplier below one, with \(L(r)=\infty\) when there is none. Let \(C(r)>1\) be the smallest proper inverse multiplier above one. The expansion certificate gives \(C(r)\le16/3\). Both finite extrema are attained almost everywhere. For a compact positive multiplier interval the expected number of eligible words of depth \(j\) decays exponentially in \(j\), since the ternary integrality weight \(3^{-j}\) is the fair word probability \(2^{-D(w)}\) divided by the forward multiplier, which is bounded away from zero on the interval. Bounded depth and bounded multiplier also bound the valuation total. There is no nonempty multiplier equal to one.

For each root, absence of a smaller predecessor in \([1,R)\) at scaled height \(z\) is equivalent up to boundaries to \(z<L(r)\). Absence of a larger predecessor is equivalent to \(z>R/C(r)\). Thus (1) is exactly
\[
 W(R)=\tfrac12\int_{\mathbb Z_3^\times}
       \bigl(\min(R,L(r))-\max(1,R/C(r))\bigr)_+\,d\lambda_3(r).
                                                                         \tag{3}
\]
When \(L(r)<\infty\), use a nearest smaller predecessor with multiplier \(1/L(r)\). The universal expansion certificate from its unit residual gives a proper new multiplier above \(1/L(r)\) and at most \(16/(3L(r))\). By maximality of the smaller multiplier this one must exceed one. Therefore \(L(r)C(r)\le16/3\). This also proves the finite ratio saturation directly in the uncapped limiting model. Contributions with finite \(L\) vanish past the saturation ratio, while those with \(L=\infty\) become exactly linear in \(R\).

Every integrand in (3) is piecewise linear in \(R\), with distributional second derivative
\[
 -\delta_L-C^{-1}\delta_C+C^{-1}\delta_{LC}
\]
when \(L<\infty\), and \(-C^{-1}\delta_C\) otherwise. Their total variation is at most three. Thus \(W''\) is a finite signed purely atomic measure, since all thresholds belong to the countable multiplicative group generated by two and three. All dyadic thresholds \(2^k>1\) have nonnegative atoms. Indeed neither \(L\) nor \(C\) can be dyadic because their finite values have a nonzero power of three.

The atom at \(R=2\) is strictly positive. At the reference root 449, the only legal proper unit words with multiplier in \([64/81,128/81]\) come from sources 353 and 707 and have multipliers at the respective endpoints. They have common odd depth four and respective valuation totals six and seven. Their completeness is a finite check since a physical source for this multiplier range is at most \(449(128/81)\). The reference orbit reaches one without returning to 449. Condition the ternary root on \(449\bmod 3^{15}\). Words of depth below 15 retain their unit status, while each integral word of depth 15 maps the class onto full Haar measure. By the conditional first-crossing argument the probability of any unit inverse word of depth at least 15 with multiplier at most \(128/81\) is bounded by
\[
  \tfrac23(128/81)^2\sum_{|w|=15}G_w^2 .
\]
The sum is over integral prefixes, without restricting their endpoint to be a unit. The factor \(2/3\) also applies when a unit residual could make the empty continuation, since this costs its Haar unit probability. The exact replay finds 117 prefixes at physical sources at most 200,000. For larger sources use \(G_w\le449/v\) and the reciprocal-square odd tail. The resulting conditional probability bound is
\[
 \frac{999517257795596939404249}{1108048853047201813757952}<\frac{15}{16}.
\]
Therefore \(L=81/64\) and \(C=128/81\) on a set of Haar mass at least \(3^{-15}/16\). Its contribution is a positive slope jump at \(LC=2\), giving
\[
                      W''(\{2\})\ge\frac1{725594112}.
\]
The normal and optimized finite runs give identical output SHA-256 bbb3aac68ab4da60d15c90f818c7aaf0734d6911650db6422d42376086d9ce03. The source SHA-256 is e0f5d4d8a712aa18e907cd1a4849fe5c76fee0ddd565446ad8f68410cdc87d5d.
[Exact nearest-neighbor replay](verification/check_cardinality_kink.py) ·
[Independent atomic curvature law for reciprocal weights](../literature/ATOMIC_BAND_CURVATURE_EN.md)

There is also a strictly negative slope jump at \(R_*=16/3\). On \(r\equiv7\bmod9\), the exponent-two inverse endpoint is a nonunit and the exponent-four endpoint is a unit. The least proper unit multiplier at odd depth one is therefore \(16/3\). The squared-gain sum over integral words of depth one is \(3/5\) at roots of class one modulo three, \(12/5\) at class two, and zero on nonunits. For a root \(7\bmod9\) the legal first exponents have classes \(2,4,6\bmod6\), whose inverse residuals are respectively \(0,1,2\bmod3\). The depth-two squared sum is consequently
\[
 S_2(7)=\frac{9}{1-4^{-6}}\left(\frac35\,4^{-4}+
                              \frac{12}{5}\,4^{-6}\right)=\frac{12}{455}.
\]
Conditioning modulo nine and using the conditional first crossing as above, the probability of any depth-\(\ge2\) unit word of multiplier at most \(16/3\) is at most \((2/3)(16/3)^2S_2(7)=2048/4095\). Thus \(G_{\rm prop}=3/16\) on a fixed set of Haar mass at least \(m_*=2047/36855\).

For any \(1<R_1<R_2\le R_*\), apply the lower-leaf addition argument to scaled heights \(x\in(1/R_2,1/R_1)\) on that ternary set. For each first valuation \(e\ge2\), Doob's bound gives conditional probability at least \(1-3/2^e\) that all positive-time multipliers remain below one. Summing over these first valuations gives probability at least \(1/4\). At a scaled source \(x\le1/R_1\) this requires all later odd states to remain below \(V/R_1\), with the actual late-height estimate handling the finite-to-infinite passage. The addition argument and the upper bound from deleting only those unit sources give
\[
 \frac{m_*}{8}\left(\frac1{R_1}-\frac1{R_2}\right)
 \le \frac{W(R_2)}{R_2}-\frac{W(R_1)}{R_1}
 \le \frac13\left(\frac1{R_1}-\frac1{R_2}\right).
\]
The same bounds hold for every fixed ordinary cap \(3cV\) with \(c\ge1\). At \(R_*\), the uncapped normalized function has right slope zero and strictly positive left slope. Its unnormalized derivative therefore jumps down by at least \(m_*/(8R_*)=2047/1572480\). In particular neither the cardinality width nor its upper-height-normalized version is convex or concave on the whole interval \(R>1\).
