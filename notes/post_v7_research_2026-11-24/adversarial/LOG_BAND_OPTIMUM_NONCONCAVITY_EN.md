# The log-width optimum is subadditive and is not concave

24 November 2026. Set \(F(t)=K(e^t)\) for \(t>0\) and \(F(0)=0\). The universal comparable-band optimum is subadditive and \(1/3\)-Lipschitz. It has a strictly positive symmetric second difference of linear order at \(t=\ln2\):
\[
 \boxed{\displaystyle
 \liminf_{\epsilon\downarrow0}
 \frac{F(\ln2+\epsilon)-2F(\ln2)+F(\ln2-\epsilon)}{\epsilon}>0 .}
                                                                         \tag{1}
\]
The proof uses a finite actual inverse shape at the reference vertex 53, weighted transfer to the true union-band sinks, and a comparison for pairs from distinct branches. The reference vertex specifies the shape. The actual target of the marked catalogue is fixed and arbitrary subject to the band theorem's positive mark.
[True-sink model](TRUE_SINK_BAND_MODEL_EN.md) ·
[Strict increase of the optimum](STRICT_BAND_MONOTONICITY_EN.md)

Splitting an actual band \([X,e^{s+t}X)\) at \(e^sX\) bounds its optimum by the independently optimized subbands. Let \(X\to\infty\), with the same fixed target and normalization, to obtain \(F(s+t)\le F(s)+F(t)\). The difference between two nested-band optima is nonnegative and at most the raw mass of the added slice, whose normalized limit is one third of its logarithmic width. Thus \(0\le F(t)-F(s)\le(t-s)/3\) for \(0\le s\le t\).

## A mixed increment on a rooted inverse tree

Let \(V(B)\) be the maximum weight of an antichain in a candidate set \(B\) in a rooted tree, with nonnegative node weights and the ancestor order. If \(x\) and \(y\) are incomparable and outside \(B\), then
\[
 V(B\cup\{x,y\})+V(B)-V(B\cup\{x\})-V(B\cup\{y\})\ge0.                    \tag{2}
\]
At their least common ancestor, the improvements from adding the two vertices enter different child branches. The local optimization is the maximum of the node's candidate weight and the sum of the child values. The function taking a child sum to this maximum is convex and nondecreasing. It has nonnegative mixed increment when two nonnegative quantities are added. This inequality propagates to the root. At a higher node the only affected child has four values \(A,B_1,B_2,D\) with \(B_i\ge A\) and \(D+A\ge B_1+B_2\). Applying a function of the form \(s\mapsto\max(c,s+c')\) preserves these inequalities, by its monotonicity and convexity. This proves (2). By summing pair increments while adding candidates one at a time, (2) extends to two disjoint sets if all pairs across the sets are incomparable.

For two disjoint endpoint sets \(S,T\), remove the earlier forward vertex of every comparable pair across \(S,T\). After these removals the two surviving sets satisfy (2), with the same middle set \(B\). The original mixed increment is at least the modified increment minus the total removed endpoint weight. Indeed the decreases in \(V(B\cup S)\) and \(V(B\cup T)\) are bounded by the removed weights in their respective sets, the middle value is unchanged, and the original union value is at least the modified one. These facts pass to suprema of finite antichains by increasing finite truncations.

## The exact finite shape

For an inverse word \(w\) of odd depth \(j\) and shortcut total \(D\), call \(a_w=2^D/3^j\) its homogeneous inverse height multiplier. At the actual positive reference root \(u_0=53\), put
\[
 a=2^{57}/3^{36},\qquad L=1/a,\qquad \mu=3^{39}/2^{62}.
\]
Thus \(a<1<2a<2\). The legal unit inverse sources with \(a_w\in[a,2a]\) are exactly the following. The depths and totals specify the weights.

| Source | Odd depth | Shortcut total |
|---:|---:|---:|
| 47 | 36 | 57 |
| 53 | 0 | 0 |
| 55 | 39 | 62 |
| 61 | 3 | 5 |
| 71 | 35 | 56 |
| 73 | 40 | 64 |
| 83 | 38 | 61 |
| 91 | 31 | 50 |
| 95 | 36 | 58 |

The main inverse chain contains, in order, \(53,61,91,71,47,83,55,73\). The source 95 branches after 91 and is incomparable with the remaining main-chain sources. The lower endpoint is 47 with multiplier \(a\) and weight \(L\). The upper endpoint is 95 with multiplier \(2a\) and weight \(L/2\). Their depth is the same. The other seven nodes form the middle set. Its optimum is 1, the root's weight. The optimum after adding only 47 is \(L\), and that after adding only 95 is \(\mu+L/2\), attained by 55 and 95. Adding both gives \(3L/2\). Thus the mixed increment is \(1-\mu>1/9\).

The table and all four optima are finite executable checks. An integral nonempty inverse word into 53 gives positive odd states, and its source is at most \(53a_w\) by the nonnegative affine offset. For \(a_w\le2\), the complete physical search therefore uses the 35 odd units at most 106. The checker follows each forward trajectory until its first 53 or 1, with a finite enforced horizon. It also confirms that 53 reaches 1 and that the same candidate set holds after enlarging the multiplier interval to \([100a/101,\,101(2a)/100]\), with all middle vertices strictly in \((101a/100,\,100(2a)/101)\). Exact normal and optimized executions produced identical output. The source SHA-256 is 84b57fa4411b982ab5a3110f3d21a6ccc867c57f346a9765b8e69f0c2a284b40 and output SHA-256 is 6798e5f6b0082bdd6d092d43e4aba4a5260a4a1f2efaf89240cca1be9091b271.
[Exact finite inverse witness replay](verification/check_band_kink.py)

## The same shape occurs on a positive ternary set

The following embedding argument applies to every fixed positive nonperiodic odd reference root \(u_0\) and finite slope ceiling \(A\). Condition a Haar root \(r\) on \(r\equiv u_0\bmod3^b\). All words of odd depth less than \(b\), including the unit test on their inverse endpoints, give the same legality as at \(u_0\). For a prefix of depth exactly \(b\) that is integral, inversion carries this full conditional ball bijectively to Haar probability on \(\mathbb Z_3\), because its forward coefficient is \(3^b\) times a ternary unit.

Let \(a_w\) be the prefix multiplier. A continuation of \(j\) odd steps can give total inverse multiplier at most \(A\) only if its homogeneous forward gain \(G_j\ge a_w/A\). For that continuation, legality on an unrestricted Haar root costs \(3^{-j}=2^{-D_j}/G_j\), before the optional unit guard. Hence the probability of any such continuation, including \(j=0\), is at most
\[
 \sum_{j\ge0}\mathbb E[
                    G_j^{-1}\mathbf1_{\{G_j\ge a_w/A\}}]
 \ \le\ \frac{(A/a_w)^{3/2}}{1-\rho_{\rm g}},\qquad
 \rho_{\rm g}=\frac{\sqrt3}{2\sqrt2-1}.
\]
Here the expectation is for independent geometric valuations and \(\mathbb E\sqrt{G_j}=\rho_{\rm g}^j\). The \(j=0\) term is the possibility of stopping at the prefix itself.

Each integral prefix at \(u_0\) has a positive odd endpoint \(v\) with \(U^b(v)=u_0\). At this fixed depth the endpoints are distinct, since the actual valuation list from any source is unique. They satisfy \(a_w\ge v/u_0\). Therefore the conditional probability of any word of depth at least \(b\) with total slope at most \(A\) is at most
\[
 \frac{A^{3/2}}{1-\rho_{\rm g}}
       \sum_{\substack{v\ {\rm odd}\\U^b(v)=u_0}}
                           (u_0/v)^{3/2}.
\]
Since \(u_0\) is nonperiodic, each fixed \(v\) appears in at most one depth. The displayed sum tends to zero by dominated convergence against the summable \(v^{-3/2}\). Take \(u_0=53\) and \(A=2\). At some fixed depth \(b>40\), the conditional bad probability is less than \(1/2\). The remaining subset \(E\) of the ternary ball has positive full-Haar measure. It has exactly the same finite shape on the stated buffered multiplier interval as the actual reference root.

## Adjacent thin slices at an octave

At a fixed \(\epsilon>0\), use the scaled slices
\[
 S=[1,e^\epsilon),\qquad
 B=[e^\epsilon,2),\qquad
 T=[2,2e^\epsilon).
\]
Apply the marked band theorem to the union, middle, and two overlapping bands. They have logarithmic lengths \(t+\epsilon,t-\epsilon,t,t\) with \(t=\ln2\). Hence their mixed increment tends, after normalization, to the numerator in (1).

All four finite optimizations decompose over the true last vertices of the union band. Comparabilities stay within these rooted groups even when a subband excludes the root itself. In each group use the union-band model and permit candidates from only the indicated slices. At fixed finite backward clock and finite future parity horizon this follows from the same ternary and dyadic transfer as the true-sink formula. Removing the backward cutoff loses only raw sources with a later union-band visit at a long clock. The relative late-height bound tends to zero. Removing the future cutoff gives the actual sink property by the same argument. Thus the model group contributions are integrated with density \(\frac12q_{2e^\epsilon}(z)\,dz/z\,d\lambda_3(r)\) against the relative inverse optimum. For sets using all ternary digits this is understood by increasing finite truncations of the actual optima, then integration of the limiting model.

For all sufficiently small \(\epsilon\), take \(r\in E\) and \(z=e^u/a\), \(0<u<\epsilon\). The two endpoint words of multipliers \(a,2a\) lie in \(S,T\) respectively. All other candidates in the union lie in \(B\), by the buffered checks. The root is inside \(B\). These groups contribute the mixed amount \(1-\mu>1/9\), with their two endpoint vertices incomparable. Also \(q_{2e^\epsilon}(z)\ge q(z)\). The latter is bounded below on this compact region, for example by a fixed first sufficiently large valuation followed by Doob's bound from below \(1/4\). Thus these groups contribute at least \(c\epsilon\) for one \(c>0\).

It remains to bound adverse groups from comparable pairs across \(S,T\). Let \(m_\epsilon\) be the minimum odd depth \(j\ge1\) such that some integer \(D\ge j\) has
\[
 \bigl|\,|j\ln3-D\ln2|-\ln2\,\bigr|\le2\epsilon .
\]
Then \(m_\epsilon\to\infty\) as \(\epsilon\downarrow0\), because no positive odd depth has homogeneous ratio exactly 2 or \(1/2\), and at any bounded depth only finitely many \(D\)'s can lie in this interval. To remove the earlier forward endpoints of any cross-slice comparable pairs, it suffices in the limiting model to charge starts in \(S\) or \(T\) which see the opposite slice later. Use a fixed shortcut cutoff first. The affine error tends to zero with increasing \(X\), so any counted pair requires odd depth at least \(m_\epsilon\). In both directions the forward gain at the paired endpoint is bounded below by an absolute positive constant. The fair probability is therefore \(O(\sum_{j\ge m_\epsilon}\rho_{\rm g}^j)\) by the half moment. The relative spatial transfer gives this bound times the combined slice log length \(2\epsilon\) for the normalized raw mass of the endpoints to delete. Send the fixed shortcut cutoff to infinity using the relative late-height bound at the fixed \(\epsilon\). Equivalently the same endpoint mass is obtained by summing in each union-sink group, since all endpoints of a comparable pair have that same sink.

The deletion loses at most \(O(\epsilon\rho_{\rm g}^{m_\epsilon})=o(\epsilon)\) from the mixed increment. The positive groups on \(E\) are unaffected. All other groups after deletion have nonnegative contribution by (2). This proves (1) and hence rules out concavity.


## An explicit positive constant

The positive ternary subset can be certified at depth \(b=207\). The independent bounded-source replay follows all 1,500,000 odd sources at most \(3,000,000\) until 53 or 1. The maximum depth to one of these two endpoints is 206, and 53 is nonperiodic by the first finite checker. Thus the sum over actual depth-207 sources in the embedding estimate has only \(v>3,000,000\).

Use the same conditional continuation proof with moment \(9/10\) in place of \(1/2\). Its geometric moment is
\(\rho_{9/10}=3^{9/10}/(2^{19/10}-1)<269/273\).
The resulting conditional bad probability for \(A=2\) is bounded by
\[
 \frac{106^{19/10}}{1-\rho_{9/10}}
         \sum_{\substack{v>3,000,000\\v\ {\rm odd}}}v^{-19/10}
 \ \le\ \frac{7200\,(273/4)\,(5/9)}{600000}
 \ <\frac12 .
\]
The odd tail follows by integration from \(2,999,999\) with spacing two. The constants use the exact integer comparisons
\(2^{19/10}>373/100\), \(3^{9/10}<269/100\),
\(106^{19/10}<7200\), and \(2999999^{9/10}>600000\), each checked by taking tenth powers. Therefore \(\lambda_3(E)>\frac12\,3^{-207}\). The bounded-source replay is exact integer arithmetic with explicit overflow and iteration guards. Its source SHA-256 is 53e2e7775d9de43b4cb56a41212173e4c30d8dd8f7f09b1a531748b5e00706b3 and output SHA-256 is 19fb6a813e3211b906e505cf94d2b373448592962c19640c33f8186e2ccd5e53.
[Exact bounded-source guard replay](verification/check_kink_ball_guard.cpp)

For \(z<4/3\) the exponent-four first step falls below \(1/4\), and Doob's inequality gives \(q(z)\ge 3/64\). With the finite shape margin, the positive groups contribute at least \(3^{-207}\epsilon/768\). For \(\epsilon<\ln(101/100)\) every paired forward gain is at least \(1/3\), so the deletion mass is at most \(24\epsilon(19/20)^{m_\epsilon}\) by the geometric half moment. At \(0<\epsilon<1/(8\cdot3^{5000})\) no odd depth \(j\le5000\) can meet the paired gain condition. Indeed \(3^j/2^{D+1}\) or \(3^j/2^{D-1}\) would have logarithm of magnitude at most \(2\epsilon\). Each is a ratio of distinct positive integers whose maximum is at most \(2\cdot3^{5000}\) when the ratio is within a factor two of one. Its log magnitude is at least \(1/(2\cdot3^{5000})\), a contradiction. Finally \(24(19/20)^{5000}<3^{-207}/1536\) by exact integer powers. Thus throughout that explicit interval the symmetric second difference is at least \(3^{-207}\epsilon/1536\). Sending \(\epsilon\) down to zero gives the larger lower bound \(3^{-207}/768\) for the liminf in (1).

The local composition rule used in (2) is checked separately in Lean 4.29.1. It verifies the addition of valid value quadruples, propagation through the maximum with a fixed node weight, the split-child increment, and the finite inequality \(1-\mu>1/9\). The five reported declarations use only the displayed standard axioms propext, Classical.choice and Quot.sound. Source SHA-256 is 316e551867c960d33c36bbc150e3dd7bae2a425628a1b95cea5dfc0caf6fb770 and successful axiom report SHA-256 is e1d1ed5f14f15cc1081b95b35a74bcddd6301490b9c5f7322d94bcd78c11cf5e. The rooted-tree interpretation, positive ternary embedding, and actual limiting transfer use the paper proof.
[Lean mixed increment declarations](verification/BandMixedIncrement.lean)

## Strict subadditivity at the octave split

The split \(K(4)<2K(2)\) is strict. Use the same finite-shape embedding at the nonperiodic reference root 5 and multiplier ceiling 4. The only possible physical unit sources then lie among the odd units at most 20. The sources \(7,11,17,13\) follow that order to 5, with successive exponents \(1,1,2,3\). The source 19 first goes \(19\to29\to11\), giving inverse multiplier \(2^{10}/3^5>4\) into 5. The source 1 is fixed. Thus the entire slope-limited shape is the one inverse chain \(5,13,17,11,7\). Its multipliers from 5 are respectively \(1,8/3,32/9,64/27,128/81\).

Choose the scaled root height \(z\) in a fixed subinterval of \((1,9/8)\) and restrict its ternary coordinate to the positive embedding set. The chain lies wholly in the union \([1,4)\). The first subband \([1,2)\) contains 5 and 7, and has optimum 1. The other subband \([2,4)\) contains 13, 17 and 11, and has optimum \(27/64\). The whole chain has optimum 1. The two separate optima therefore count a positive excess on this group. The full union sink probability is positive there. At all other roots the whole optimum is at most the sum of the two local optima, by restriction to the two disjoint candidate sets. Integrating the groups proves the strict inequality. Continuity gives strictness for pairs of log widths in a neighborhood of this split.

## Where negative curvature can occur

There is an explicit difference-of-convex decomposition on the open half-line. For the forward log walk \(S_j=\sum_{i=1}^j(\ln3-A_i\ln2)\), let
\[
 \mathfrak n=\tfrac13\sum_{j\ge1}\mathcal L(|S_j|),\qquad
 H(t)=\int_{(0,\infty)}(t-u)_+\,d\mathfrak n(u).
\]
This is a locally finite measure, since \(\Pr(|S_j|\le T)\le e^{T/2}\rho_{\rm g}^j\). Thus \(H\) is finite and convex on every compact width interval.

For any \(t>\epsilon>0\), repeat the two-slice argument with the upper slice at log height \(t\). At a fixed forward odd depth \(j\), the length of initial log heights whose two endpoints lie in opposite slices is exactly \((\epsilon-|t-|S_j||)_+\). This follows by intersecting two intervals of length \(\epsilon\), with the start in the lower slice for positive log displacement and in the upper slice for negative displacement. Use a finite shortcut cutoff and the marked spatial limit, with normalized odd-unit factor \(1/3\). The relative late-height limit removes the finite cutoff after the upper union bound. The normalized cost of removing earlier comparable endpoints is therefore at most
\[
 \int(\epsilon-|t-u|)_+\,d\mathfrak n(u)
 =H(t+\epsilon)-2H(t)+H(t-\epsilon).
\]
The mixed-increment inequality implies that \(F+H\) is midpoint convex and continuous, hence convex. The distributional curvature of \(F\) is a locally finite signed measure with negative part dominated by \(\mathfrak n\). Any negative jump occurs at a comparable separation \(|j\ln3-D\ln2|\), \(D\ge j\ge1\).

The one-sided derivatives of \(F\) exist at every positive width by this decomposition. In particular (1) gives the genuine upward slope jump
\[
 F'_+(\ln2)-F'_-(\ln2)\ \ge\ 3^{-207}/768.
\]
There is no atom of the comparable-separation measure at \(\ln2\).

In fact every slope jump is confined to the additive logarithmic spectrum
\[
 \mathcal S=\{|m\ln3-d_2\ln2|>0:m,d_2\in\mathbb Z\}.
\]
Fix \(t\notin\mathcal S\) and a depth bound \(L\). In the common union-sink model, temporarily remove endpoint-slice candidates whose inverse distance from their own sink exceeds \(L\) odd steps. Their source paths have a positive-time visit to the union at an odd depth greater than \(L\). The normalized raw cost is \(O_t(\epsilon\rho_{\rm g}^L)\), by applying the same marked fair-bit estimate on the two endpoint slices and bounding a gain of at least \(e^{-(t+1)}\) at such a visit. The argument uses a finite shortcut cutoff first and then the relative late-height estimate. The mixed increment changes in absolute value by at most twice the deletion cost, since the same two endpoint sets are deleted in the union and the two subbands.

A remaining endpoint from either slice has inverse depth at most \(L\), and both its height and the common sink height lie in \([1,e^{t+\epsilon})\). The possible exponents are therefore bounded in terms of \(L,t\). There are finitely many ratios of the two homogeneous multipliers of such endpoints, and none has logarithmic absolute value \(t\). For sufficiently small \(\epsilon\), no surviving group contains candidates in both endpoint slices. Its mixed increment is then zero regardless of the middle candidates. Let first \(\epsilon\) tend to zero and then \(L\) tend to infinity. The slope jump is zero at every \(t\notin\mathcal S\). The right-only charge formula gives the stronger conclusion that the curvature is purely atomic.

## A formula for each slope jump

For a unit ternary root \(r\), let \(\Delta_{a,b}(r)\) denote the same local mixed increment of the optimum, with candidate middle multipliers \(a<a_w<b\) and the two endpoint sets \(a_w=a\) and \(a_w=b\). A gain is \(1/a_w\). The future avoidance function \(q_R(z)\) can be evaluated also at \(z=R\), by checking just the positive times. For every \(t>0\), the slope jump has the expression
\[
 F'_+(t)-F'_-(t)
 =\tfrac12\int_{\mathbb Z_3^\times}
       \sum_a q_{e^t}(1/a)\Delta_{a,e^t a}(r)\,d\lambda_3(r),             \tag{3}
\]
where the sum is over possible inverse multipliers \(a\in[e^{-t},1]\) for which \(e^t a\) is also an inverse multiplier. Missing endpoint sets give a zero term. The sum is absolutely integrable. Each mixed increment is bounded by the total weight of its lower endpoint set, and those sets are disjoint as \(a\) varies. The expected total weight of inverse words with multiplier in \([e^{-t},1]\) is at most \(\sum_{j\ge0}\Pr(G_j\ge1)\), by the same Haar change of variables as for the band model.

To verify (3), first limit the two endpoint sets to inverse depth at most \(L\) while leaving the middle unchanged. Their finitely many multiplier pairs can occupy both thin slices as \(\epsilon\downarrow0\) only if their ratio equals \(e^t\). For a tied pair \(a,b=e^t a\) the relevant root heights are \(z=e^u/a\), \(0\le u<\epsilon\). The middle and endpoint membership then agree with the displayed multiplier tests once \(\epsilon\) is sufficiently small at any fixed root with a finite candidate shape. Such a shape holds almost everywhere, since the expected candidate count in any fixed multiplier interval bounded above and away from zero is finite by the geometric moment. The same conclusion follows by using a larger fixed background interval before taking the limit.

At this root height the future test has no ambiguous finite positive-time boundary. A future forward multiplier \(G_j\), \(j\ge1\), is never equal to \(a\) or \(b\), since each is an inverse multiplier of the form \(2^D/3^m\) and \(3^{j+m}\ne2^{D+D_j}\). Thus \(q_{e^{t+\epsilon}}(e^u/a)\) tends to \(q_{e^t}(1/a)\) uniformly for \(0\le u<\epsilon\) by finite-clock approximation and the uniform fair late bound. Integrating \(du\) gives the right side of (3) for the depth-limited endpoint sets. The error divided by \(\epsilon\) tends to zero as \(L\to\infty\), by the preceding late-endpoint estimate. Absolute integrability of the exact sum also allows this limit on the right.

For every positive integer \(k\), paired multipliers at width \(t=k\ln2\) have equal odd depth, so they are incomparable. Their mixed increments are nonnegative. Thus no dyadic log width has a downward slope jump, while the explicit witness at \(k=1\) gives a strict upward jump.

## A smaller explicit ternary ball from the first gain crossing

For a Haar-uniform ternary root, the chance of any integral nonempty inverse word of gain at least \(x>1\) is at most \(x^{-2}\). Retain only the first gain-crossing prefixes of valuation words. An integral continuation requires its prefix to be integral, and a prefix of odd depth \(n\) has Haar legality probability \(3^{-n}\). Under the independent geometric exponent law its probability is \(2^{-D}\), so summing Haar masses over the first-crossing prefixes is \(\mathbb E[G_\tau^{-1};\tau<\infty]\). This is at most \(x^{-1}\Pr(\tau<\infty)\le x^{-2}\) by Doob's inequality for the mean-one multiplier. For \(x\le1\), \(x^{-2}\) is already a trivial upper bound, including the empty word.

Apply this after each integral prefix of depth \(b\) inside the ball \(r\equiv53\bmod3^b\). The chance any deeper word has total inverse multiplier at most 2 is at most \(\sum_{U^b(v)=53}(2/a_w)^2\). At \(b=43\), replay all positive odd \(v\le100000\) until 1 or 53. The exact partial sum uses the actual multipliers \(a_w=2^D/3^{43}\) for 560 first-arrival prefixes. The missing sum is at most \(5618/99999\) since \(a_w\ge v/53\), using the reciprocal-square integral over the odd tail. The combined sum is strictly below \(7/8\). This gives \(\lambda_3(E)>3^{-43}/8\) for the same finite witness. Normal and optimized output matched. The source SHA-256 is 25cca42133e5df3c182ce23923f159eee54ddf741e3d2f11187ade787eb0671c and output SHA-256 is 28655ddca5058485e439d7fd63e3d51768492dd1f8d540354e2ec083b026bd89.
[Exact depth-43 crossing guard](verification/check_kink_crossing_guard.py)

The resulting lower bound for the octave slope jump is \(3^{-43}/3072\). The same comparison of distinct powers of two and three rules out comparable endpoints of odd depth at most 1300 for \(\epsilon<1/(8\cdot3^{1300})\). The deletion mass is then below \(3^{-43}\epsilon/6144\), using \(24(19/20)^{1300}<3^{-43}/6144\), also checked exactly. Thus the symmetric second difference is at least \(3^{-43}\epsilon/6144\) throughout that interval.

## Two further dyadic corners

Formula (3) and the same finite-shape embedding give strict upward jumps at \(t=\ln4\) and \(t=\ln16\). All summands at these dyadic widths are nonnegative, so one positive finite reference shape suffices in each case. The additional exact replay checks the complete legal candidate set between the two endpoint multipliers, using the finite physical bound \(v\le b u_0\).

| Width \(R=e^t\) | Reference root | Lower multiplier \(a\) | Middle count | Local mixed increment |
|---:|---:|---:|---:|---:|
| 4 | 1399 | \(8/9\) | 9 | \(113012407/1073741824\) |
| 16 | 283 | \(524288/531441\) | 468 | \(885735/536870912\) |

The upper endpoint multiplier is \(Ra\). Both reference roots reach 1. Enlarge the finite multiplier ceiling slightly above \(Ra\), embed its entire exact integer shape on a positive ternary set, then let the slice width shrink. The finite exact middle and endpoint sets in the table are unchanged at the tie. The forward avoidance probability is positive at the tied height \(1/a\). The new source SHA-256 is defeeef7b662032fe678d085faff62773d233f5704901fc43af339271f38ca3b and the matching normal and optimized output SHA-256 is 0a071533bbbf58ef9faf1b3daa451e60feb80c74fc8e79d96ab619ce11375c61.
[Additional exact dyadic witnesses](verification/check_more_dyadic_kinks.py)

The inverse-gain crossing estimate and the conditional Haar transformation after a fixed integer inverse prefix already appear for the reference ball around 1 in Weaver's inverse-gain argument. The use here is the exact nonperiodic integer shape at a specified multiplier interval and the positive mixed-optimum increment at its tied endpoints.
[Weaver, Paper 177 v1, Inverse gains and the existence of an anchor](https://rstation.ai/problems/collatz/papers/177)
