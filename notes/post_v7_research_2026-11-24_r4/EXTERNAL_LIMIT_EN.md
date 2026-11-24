# Quadratic limit with external density and passage results

This note uses the shortcut Collatz map, the band \((X/2,X]\), and the filtered count \(R_4(X)\) defined in the main note. It gives an asymptotic using external results on natural density and capped visits. The [certificate-based lower bound and modular estimates](PROOFS_EN.md) have separate inputs.

## The imported laws

For a positive start \(u\), let \(\underline T(u)\) be the minimum of its forward orbit and let \(\tau_*(u)\) be its first visit time. Put \(p_r=\operatorname{dens}\{u:\underline T(u)=r\}\). Leen's fate–clock theorem gives these natural densities with \(\sum_r p_r=1\). Its endpoint gives tightness of
\[
 \frac{\tau_*(u)-\mu\ln u}{\sqrt{\ln u}},
 \qquad \mu=2/\ln(4/3),
\]
for uniform \(u\le X\). Part (d) of the Shape of the descent corollary supplies tightness of
\[
 \frac1{\sqrt{\ln u}}\max_{0\le j\le\tau_*(u)}
 \left(\ln\frac{T^j(u)}u+\tfrac12\ln(4/3)\,j\right).
\]
Its Every target corollary also gives the natural density \(h_T(a)\) of starts that reach a fixed positive \(a\) and the first-hit density \(h_T(a)\Phi(t)\) at the clock \(\mu\ln u+t\sigma\sqrt{\ln u}\). The corollary permits an arbitrary fixed target. These are results of the cited preprint. [Leen, *Brownian motion in Collatz orbits*](https://doi.org/10.5281/zenodo.23252395)

For fair independent parity bits, let \(K_j\) count their odd steps and let \(M=\sup_{j\ge0}3^{K_j}/2^j\). Weaver's Peak law gives the limiting joint distribution of \(u/X\), \(\underline T(u)\) and the physical peak through \(\tau_*(u)\), normalized by \(u\), on any fixed proportional interval. The limits are independent, with the position uniform on the interval, minimum distributed as \((p_r)\), and peak distributed as \(M\). The same law through the first visit to a fixed target \(a\) has unnormalized visiting mass \(h_T(a)\). The proof combines Leen's maximum-lag bound with his arithmetic-progression law for the minimum and terminal labels and an elementary finite-word peak estimate. The relevant source is the revision-4 attachment, `fixed_cycle_merger_density/proof.md`, under Peaks up to the minimum and up to a specified target. Leen's source lists the timed-passage and coalescence inputs to the relevant results. [Weaver, rStation Discussion 111](https://rstation.ai/r/collatz/posts/111) · [Pinned revision-4 archive](https://rstation.ai/api/v1/posts/zvQ9MnsKydkiDk0Y/attachment?revision=4)

Write
\[
 q_{\rm band}=\int_{1/2}^{1}\Pr(M\le 1/s)\,ds
             =\mathbb E[(1/M-1/2)_+]=\frac{\kappa}{3},
 \qquad \kappa=\mathbb E[1/M].
\]
Integrating the length of the allowed position interval at fixed \(M\ge1\) gives the positive-part expression. By the first parity bit, the maximum is \((3/2)M'\) after an odd bit and \(\max(1,M'/2)\) after an even bit, where \(M'\) has the same law as \(M\). Hence \(\kappa=\kappa/3+\tfrac12\mathbb E[\min(1,2/M)]\), which gives \(q_{\rm band}=\kappa/3>0\). For each fixed \(r\), the joint peak law gives
\[
 \frac1X\#\big\{u\in(X/2,X]:\ \underline T(u)=r,\
                 \max_{0\le j\le\tau_*(u)} T^j(u)\le X\big\}
       \longrightarrow q_{\rm band}p_r.
 \tag{1}
\]
The independent uniform position makes the equality boundary have probability zero. Formula (1) uses the band's length relative to \(X\). Weaver's exact recurrence in the same attachment gives \(\kappa=0.5929826001101895999\ldots\), so the band coefficient is \(q_{\rm band}=0.1976608667033965333\ldots\). [Weaver's enclosure for the absolute-cap coefficient](https://rstation.ai/api/v1/posts/zvQ9MnsKydkiDk0Y/attachment?revision=4)

## The maximum size of the eligible band in a single exit

Use the full undirected graph of the shortcut edges. Each of its components has a least vertex \(c\). Two vertices have the same component exactly when their forward orbits eventually intersect, since one shortcut edge preserves that equivalence and every path in the undirected graph consists of such edges. Call a component unbounded if its forward orbit from \(c\) is unbounded. This property is shared by every vertex of the component. All other components have a forward cycle reached from every vertex.

For a vertex \(r\), write \(c(r)\) for its full-component minimum. A start and its forward minimum belong to the same full component. The densities of the full components are therefore
\[
 d_c=\sum_{r:c(r)=c}p_r,\qquad \sum_c d_c=1.
\]
To see convergence of the defining natural densities, first restrict to \(r\le R\), where the sum is finite, and then use the tail \(\sum_{r>R}p_r\) from the tight minimum law. Let
\[
 d_*=\sup_{c:\,\text{unbounded component}}d_c
\]
with the empty supremum zero.

An exit w has few starts which exit before their forward minimum, uniformly in w. Put \(J_X=\lceil(\ln X)^{2/3}\rceil\). Exit by tick \(J_X\) means reaching \(w\) at a date \(j<J_X\). For each date and prescribed parity word, the map from the start to \(w\) is affine of positive slope. Thus at most \(\sum_{j<J_X}2^j=2^{J_X}-1=o(X)\) starts in one exit have such early exits. Any later exit before the minimum has \(T^j(u)>X\ge u\) for some \(J_X<j\le\tau_*(u)\). The maximum-lag statistic then exceeds \(\tfrac12\ln(4/3)J_X/\sqrt{\ln X}\), which tends to infinity. Tightness bounds these starts by \(o(X)\) over all exits. This proves a uniform \(o(X)\) error per exit. [Related component-size and sink-size arguments in Discussion 111](https://rstation.ai/api/v1/posts/zvQ9MnsKydkiDk0Y/attachment?revision=4) · [Weaver, Paper 215 v1, §8](https://rstation.ai/problems/collatz/papers/215/v1)

Fix \(R\). For every \(r\le R\) choose a finite forward coalescence of \(r\) and \(c(r)\). At large \(X\) all chosen coalescences lie in the cap. Hence all starts counted by (1) with \(c(r)=c\) and \(r\le R\) belong to the unique capped component containing \(c\). If \(c\) is from an unbounded component, this capped component ends at an exit whose future exceeds \(4X\), since every forward tail of an unbounded orbit is unbounded. If \(c\) is from a bounded component, its orbit and cycle fit inside the cap for large \(X\), so that component contains no exit. The fixed forward coalescences and the bounded cases involve only finitely many vertices for each \(R\).

Apart from the uniform error for exits before their minima, the only starts missed by this accounting have \(\underline T(u)>R\). They cost at most \(X(\sum_{r>R}p_r+o(1))\) over all exits. Let \(S_4(X)\) be the largest number of band starts in one admissible exit. At each fixed \(R\), (1) lower bounds \(S_4(X)/X\) in the limit by the largest of the ratios \(q_{\rm band}\sum_{r\le R:c(r)=c}p_r\) over the unbounded components. It upper bounds the limit superior by the same finite maximum plus \(\sum_{r>R}p_r\). The approximation to \(d_*\) is uniform in \(c\) since every missing component mass is at most this same tail. Sending \(R\to\infty\) proves
\[
 \frac{S_4(X)}X\longrightarrow q_{\rm band}d_*.
 \tag{2}
\]

## The filters preserve the quadratic leading term

For an admissible exit, first restrict to band starts that reach a minimum \(r\le R\) under the cap and in at most \(L/2\) ticks. The starts which leave before their minimum cost \(o(X)\) per exit as above. Those with small minimum and a late clock cost \(o(X)\) in total by Leen's endpoint tightness, since \(L\) is quadratic in \(\ln X\). The remaining exclusions have \(\underline T(u)>R\), costing at most \(X(\sum_{r>R}p_r+o(1))\).

Whenever two retained starts in the same exit have minima \(r,s\le R\), those minima lie in the same full component. Their fixed forward paths coalesce, and the finitely many coalescences give a common bounded clock and height for this finite collection. For large \(X\), both starts therefore reach a common vertex within the cap and at times at most \(L/2+O_R(1)\le L\) on both arms. Their first meeting is no later on either arm. This works with independent arrival clocks.

Each discarded start affects at most \(2X\) ordered pairs in its exit. Sending \(R\to\infty\) after \(X\to\infty\) shows that the clock filter removes \(o(X^2)\) pairs uniformly per exit. The two small-low-count filters also remove \(o(X^2)\) pairs, by the global separate subtraction bounds in the [paper proofs](PROOFS_EN.md#separate-subtraction-costs-and-a-fixed-meeting). Thus every admissible exit with \(B\) band starts has \(B(B-1)-o(X^2)\) filtered pairs, with uniform error. Taking the maximum and using (2) gives
\[
 \boxed{\displaystyle
 \lim_{X\to\infty}\frac{R_4(X)}{X^2}=q_{\rm band}^{\,2}d_*^{\,2}
   =\frac{\kappa^2}{9}d_*^{\,2}.}
 \tag{3}
\]
The proof uses no estimate on the future duration after leaving \([1,X]\). Other admissible exits can come from bounded components at finite caps, and the tail and early-exit bounds above already account for them. The argument holds as real \(X\to\infty\). For integer states, the cap, band and low-odd tests at \(X\) equal those at \(N=\lfloor X\rfloor\), because their endpoints can be written using the integer quantities \(u\), \(2u\) and \(3u+1\). The clock is between the clocks at \(N\) and \(N+1\) and has the same quadratic logarithmic scale. The strict future test uses \(4X\) itself. The upper argument applies to all exits, and the lower argument uses an unbounded future, so no rounding of this test is needed.

The same argument gives the limit of the sum over admissible exits,
\[
 \lim_{X\to\infty}\frac{1}{X^2}\sum_{w\ {\rm admissible}}R_4(X;w)
    =q_{\rm band}^{\,2}\sum_{c\ {\rm unbounded}}d_c^2.
\]
If \(b_w\) starts exit through \(w\) before their minima and \(B_w\) is its band population, the pair loss from these starts is bounded by \(2\sum_w b_wB_w\le2(\max_w b_w)\sum_w B_w=o(X^2)\). Late minimum visits and minima above \(R\) have the same total bounds used above. At fixed \(R\) only finitely many unbounded full components receive the remaining starts, with one exit per component. Their squared counts converge by (1), and the omitted mass vanishes as \(R\to\infty\). If \(d_*>0\), finite total mass implies a positive gap between \(d_*\) and the supremum of all smaller component densities. Thus at sufficiently large caps a maximizing exit is the exit reached by one of the finitely many unbounded components with density \(d_*\).

## Meetings above a fixed fraction of the cap

The same external maximum-lag bound gives a qualitative pair estimate for such meetings. Keep starts that reach their true minima \(r\le R\) before leaving the cap. If two such starts have a first meeting \(m\ge\eta X\) in one exit tree, then at large \(X\) both must reach \(m\) before their respective minima. Indeed both first meet no later than the fixed forward coalescence from their minima, and all the finitely many paths from those minima to coalescence have bounded heights. A visit to \(m\ge\eta X\) after date \(J_X\) and before the minimum makes the unnormalized lag at least \(\ln\eta+\tfrac12\ln(4/3)J_X\). The set of starts with any such visit has size \(o(X)\) by tightness, so their pairs cost \(o(X^2)\). All other pairs under consideration have both lengths at most \(J_X\). For each first seed, there are at most \(J_X+1\) possible meetings, and at most \(2^{J_X+1}-1\) possible other seeds by counting their short parity words. This costs \(X^{1+o(1)}\) pairs over all exits.

For the excluded starts that exit before their minima, the bound per exit is uniformly \(o(X)\). If their counts and the full start counts in the exit trees are \(b_w\) and \(B_w\), their ordered pair loss is at most \(2(\max_w b_w)\sum_w B_w=o(X^2)\). Starts with true minimum greater than \(R\) cost at most \(2X^2(\sum_{r>R}p_r+o(1))\). Send \(R\to\infty\) after \(X\to\infty\). The total number of pairs with \(m\ge\eta X\) is \(o(X^2)\), even without filtering for low odds and even summing over all exits. This argument supplies a qualitative error at quadratic scale. It leaves open a uniform power bound below \(X^{42/25}\).

## Positivity and boundedness

If an unbounded positive orbit exists, fix a successor \(b\) of one of its odd departures. It is prime to 3. Mazur's theorem for every positive target prime to 3 gives positive lower natural density of starts that reach \(2b\) in the ordinary map. Each of these orbits reaches \(b\) in the shortcut map. The ordinary visit at \(2b\) is either retained and followed by halving to \(b\), or it is precisely the omitted even state in the shortcut step into \(b\). These starts belong to the fixed unbounded component of \(b\), so its \(d_c>0\). The external theorem has the Lean declaration `CollatzPredecessorDensity.predecessors_positive_lower_density`, whose hypotheses are positivity and nondivisibility by 3. It supplies positivity, and Leen's density and time conclusions come from the separate preprint. [Mazur, *Positive Lower Density of Collatz Predecessors*](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/)

With these inputs, (3) is positive exactly when an unbounded orbit exists. Equivalently \(R_4(X)=o(X^2)\) exactly when all positive orbits are bounded. A bounded orbit can be eventually periodic on a hypothetical cycle other than the known cycle, so this criterion concerns unboundedness.

## Quadratic mass with one fixed early meeting

Fix a nonperiodic \(m\equiv2\pmod9\). Its immediate inverse children are \(a_E=2m\) and \(a_O=(2m-1)/3\). Both are units and their inverse subtrees are disjoint. For each child \(a\), the fixed-target version of the Peak law gives \(q_{\rm band} h_T(a)X+o(X)\) band starts with capped first arrival at \(a\). Joining either branch to \(m\) adds one shortcut tick and only the fixed vertex \(m\). All cross pairs first meet at \(m\). The first-hit clock corollary removes \(o(X)\) starts at each child if a clock bound \(L-1\) is imposed. Indeed for every fixed \(t\) the Gaussian comparison clock is eventually smaller than \(L-1\), and the limiting superior of the fraction omitted is bounded by \(h_T(a)(1-\Phi(t))\). Send \(t\to\infty\).

The local number of filtered cross pairs at \(m\), divided by \(X^2\), thus tends to
\[
 2q_{\rm band}^{\,2}h_T(a_E)h_T(a_O),
\]
using the same subquadratic low-count losses. For an unbounded orbit, take \(m=2^j b\equiv2\pmod9\) after choosing \(b\) as above. This gives quadratic mass at one fixed meeting in one admissible exit. The same local assertion at \(m=20\) uses the children \(40\) and \(13\) and yields a positive quadratic leading term for capped paths continuing through \(5\) to \(1\). The latter construction does not produce a \(4X\)-admissible exit at large \(X\), since its shared future is fixed and bounded.

One may also require a higher low-odd count on a positive proportion of starts in each branch. Use the absolute cap \(X/2\) in the fixed-target cap-safe law, discard starts below \(\varepsilon X\) for a fixed sufficiently small \(\varepsilon>0\), and pad the retained starts by a bounded number of even inverses into \((X/2,X]\). The map has bounded multiplicity, since each padded output has at most one start for each possible exponent of 2. All odd departures on the original capped segment are low relative to \(X\), since their shortcut images are at most \(X/2\). The first-arrival clock to a fixed child \(a\) is \((\mu+o(1))\ln u\) outside a set of natural density zero in the relative-error sense. Its exact affine product then gives
\[
 k=(1/\ln(4/3)+o(1))\ln u
\]
on these starts. As \(u\ge\varepsilon X\), the coefficient in units of \(h=\log_2 X\) is \(\ln 2/\ln(4/3)>2\). This retains quadratic many ordered cross pairs with both low counts greater than \(2h\) and clocks \(O(\log X)\).

The proof of (3) and the fixed-meeting consequences are paper deductions from the cited external results and the paper subtraction bounds. The current session did not formalize these new deductions in Lean.

## Optional strengthening using first-passage atom bounds

Valbuena's *Collatz basin densities and canonical traces from first-passage stabilization* supplies an additional external input. For a fixed \(H\), let \(F_H(u)\) be the first odd value at most \(H\) reached from \(u\), with default value 1 if no such passage occurs. This is the odd Syracuse first-passage label applied to the odd part of \(u\). Its limiting distribution in natural density exists, and its largest atom is bounded by \(\varepsilon(H)\to0\), with \(\varepsilon(H)=O((\ln H)^{-c})\) for some \(c>0\). The atom bound is in the proof of the proposition *Uniform bounds for backward basins*, where the estimate for each fixed first-passage label is obtained in relative logarithmic density. The *Natural counting and predecessor theorems* section uses Mazur's transport to identify the natural-density limit with that logarithmic limit for every fixed label. These are imported statements. They give no rate in \(X\) at a label threshold \(H\) growing with \(X\). [Valbuena, first-passage stabilization and natural-density upgrade](https://doi.org/10.5281/zenodo.23025885)

Fix \(R\) and \(H\ge R\). Keep starts that reach a true minimum at most \(R\) under the cap. A true positive minimum is odd, so \(F_H(u)\) is an actual visited value no later than the first minimum. For each of the finitely many possible actual labels \(y\le H\), the path from \(y\) to its own minimum is finite. Add to these paths the fixed coalescence paths between all pairs of minima at most \(R\) in a common full component. Let \(A(H,R)\) bound the heights of all these finite paths. A first meeting \(m>A(H,R)\) between two retained starts must precede the first odd value at most \(H\) on both arms. If it came after such a visit on either arm, it would lie on the path from that label to the minimum or on the bounded connecting path to the common vertex. The two starts therefore have the same \(F_H\) label, since their time-independent common suffix supplies their first odd passage below \(H\). An even visit below \(H\) before the meeting does not count in this label.

Over all exits, the number of ordered pairs with equal labels is at most \(X\) times the largest label count below \(X\). At this fixed \(H\) it is at most \((\varepsilon(H)+o(1))X^2\). Starts that exit before their own minimum and starts with minima greater than \(R\) cost at most \((o(1)+2\sum_{r>R}p_r)X^2\) pairs in total, by the estimates above. Taking \(R\) and then \(H\) large proves tightness of the first-meeting locations on the quadratic scale. In particular, for any diverging cutoff \(A_X\), the pairs with \(m>A_X\) contribute \(o(X^2)\), even over all admissible exits together. The finite bound \(A(H,R)\) and the density-limit errors in this argument do not give a power saving.

There is also a factorization of the contribution from a full unbounded component. For brevity write \(h_v=h_T(v)\) and let \(\mathcal C_c\) be the full component with least vertex \(c\). At a fixed \(m\in\mathcal C_c\) with \(m\equiv2\pmod3\), the cross pairs in the two immediate branches have the limiting quadratic weight \(2q_{\rm band}^{\,2}h_{2m}h_{(2m-1)/3}\), by the clock and cap arguments above. Every fixed such \(m\) has an unbounded future, so its capped predecessors belong to an admissible exit for all sufficiently large \(X\). Fixed forward coalescences connect any finite collection of such meetings to \(c\) within the cap for all large \(X\). Thus the weights of this fixed collection belong to the exit reached from \(c\).

At fixed \(R\), every other exit in that full component can contain only starts exiting before their minima or with minima greater than \(R\), once the connectors for minima at most \(R\) fit. Their largest band population is at most \(o(X)+X(\sum_{r>R}p_r+o(1))\) uniformly. The sum of their squared band populations is bounded by the largest times the total, and the total is at most \(X\). Sending \(R\) to infinity shows that all other exits contribute \(o(X^2)\) in aggregate. The argument for (2) and the uniform clock and richness deletions give the limiting quadratic mass \(q_{\rm band}^{\,2}d_c^2\) in the exit reached from \(c\), and hence the same limit over all exits in \(\mathcal C_c\). The \(4X\) test puts no restriction on these exits because their tail is unbounded. In a bounded full component, its fixed meeting ceases to belong to any exit once its fixed future fits.

The corresponding density identity can be seen directly without the cap. A nonperiodic root \(v\) has
\[
 h_v=\sum_{u:\,T(u)=v}h_u .
\]
Indeed its predecessor set is the disjoint union of the incoming predecessor sets and the root singleton. Squaring and telescoping this conservation law through its finite inverse levels produces the cross-branch terms \(2h_{2m}h_{(2m-1)/3}\) at two-child vertices. At depth \(j\) the residual is \(\sum_m h_m^2\), at most \(h_v\max_m h_m\). Valbuena's fixed-root backward-basin bound makes this maximum tend to zero as \(j\to\infty\), since each integer has at most one position in the inverse tree of a nonperiodic root. The natural-density upgrade applies to these basin densities as well. The squared root density therefore equals the sum of cross-branch terms throughout its inverse tree.

Take \(v=T^j(c)\) in an unbounded component and let \(j\to\infty\). These inverse trees increase and cover the full component. Their densities increase to \(d_c\), as can be checked first on the finitely many minimum labels \(r\le R\) in the component, which all eventually coalesce with \(c\), and then by sending \(R\to\infty\). Monotone summation gives
\[
 d_c^2=\sum_{\substack{m\in\mathcal C_c\\m\equiv2\pmod3}}
                2h_{2m}h_{(2m-1)/3}.
\]
Consequently the contribution \(q_{\rm band}^{\,2}d_c^2\) in (3) can be expressed entirely through fixed first-meeting weights. This uses the additional backward-basin bound only for the factorization and tight localization, while formula (3) itself uses the earlier inputs.
