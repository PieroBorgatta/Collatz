# The tradeoff between reciprocal gain and cardinality

24 November 2026. A joint objective has an exact comparable-band limit for every fixed first-arrival mark. The coefficient distinguishes reciprocal gain from ordinary source count. Its derivative determines the asymptotic cardinality of every nearly optimal actual catalogue. Unlike the log-width curvature, the curvature in the count multiplier is absolutely continuous. At ratios up to two, the reciprocal optimizer attains the full asymptotic cardinality. Four checked positive-measure shapes give a genuine tradeoff at every ratio above \(68719476736/31381059609<11/5\).

[True-sink model](TRUE_SINK_BAND_MODEL_EN.md) ·
[Marked cardinality](MARKED_ANTICHAIN_CARDINALITY_EN.md) ·
[Raw-optimizer rigidity](RAW_OPTIMIZER_TRACE_RIGIDITY_EN.md)

## The correction-weight law of a fixed mark

Fix a nonperiodic actual positive odd unit \(y\), and a full or off-parent first-arrival mark \(A\) of odd-relative natural density \(\Delta>0\). Write \(\beta(v)=1/P_y(v)\) for its correction discount at a marked source and \(\Lambda\) for the odd-relative natural mean of \(1_A\beta\). The fixed first-arrival packing bound gives \(\beta\in[e^{-27},1]\).

There is a probability measure \(\mu\) on this interval such that \(\beta(v)\), on large naturally sampled marked odd sources, converges weakly to \(\mu\). It is independent in the limit of any fixed binary departure prefix, fixed ternary residue, and scaled real height in a fixed band. To see this, for fixed \(B\ge y\) partition marked sources by their first odd landing \(a\le B\). This is a finite stable label, and the natural fixed-residue transfer applies to each label. At a source in that class the correction factorizes as \(\beta(v)=\beta(a)/P_a(v)\). The preceding distinct path has all its odd states above \(B\), so the uniform high reciprocal packing bounds \(1-1/P_a(v)\) by \(O(B^{-\eta})\). The law obtained by using the finite-valued label \(\beta(a)\) has weak limits as \(B\to\infty\), since any two such approximations of the same \(\beta(v)\) differ uniformly by the sum of their errors. The corresponding weighted tests of a finite residue factor in the same way. Multiplying by a continuous test of scaled height follows by summation by parts or interval partitions. In particular \(\int\beta\,d\mu=\Lambda/\Delta\).

[Fixed stable residue transfer](../literature/RELATIVE_RESIDUE_TRANSFER_EN.md) ·
[Uniform high reciprocal packing](../../post_v7_research_2026-11-22_continuation/adversarial/SHARP_COMMON_CLOCK_HEIGHT_RATIO_EN.md)

## A differentiable optimizing curve

Let \(A_X\) range over all actual marked odd-unit antichains in \([X,RX)\). For fixed \(R>1\) and count multiplier \(\theta\ge0\), define
\[
 Q_X(\theta)=\frac1{y\Delta}\max_{A_X}
             \sum_{v\in A_X}\bigl(\Omega_y(v)+\theta y/X\bigr).
\]
The same definition works on a small open interval of negative parameters, say \(\theta>-e^{-27}/(2R)\), where all individual rewards remain positive.

For a model true band sink of height \(z\in[1,R)\) and unit residue \(r\), let \(\mathcal T(z,r)\) be the model inverse candidate tree. Its root is allowed. Each legal word \(w\) with scaled height \(za_w\in[1,R)\) has reciprocal gain \(G_w=1/a_w\). The optimum over its prefix-free families is
\[
 \Phi_\theta(z,r,\beta)=\max_ST_S,\qquad
 T_S=\beta\sum_{w\in S}G_w+\theta z\,|S|.
\]
With \(q_R(z)\) the fair forward walk's probability of no later return to \([1,R)\),
\[
 Q(\theta):=\lim_{X\to\infty}Q_X(\theta)
    =\tfrac12\int_1^R q_R(z)
       \int_{\mathbb Z_3^\times}\int\Phi_\theta(z,r,\beta)\,d\mu(\beta)
       \,d\lambda_3(r)\,\frac{dz}{z}.                                      \tag{1}
\]
Both \(Q_X\) and (1) also admit a fixed ordinary cap \(3bX\), \(b\ge R\). In (1) use the joint forward cap and no-return probability and restrict the inverse prefixes by the same cap.

For the transfer, truncate each actual true sink's inverse component to odd distance \(J\), then approximate that sink by a finite future test of length \(H\ge J\). Every included inverse word has bounded exponent total for these fixed \(R,J\). On a fixed prefix its actual relative gains are exactly \(G_w\), while its membership converges to the homogeneous test away from finitely many scaled boundaries. The actual reward of a selected word, relative to \(y/(zX)\), is exactly \(\beta(u)G_w+\theta z\), with \(u=zX\) the true terminal sink. No replacement of source corrections by the root correction is needed here because raw gains multiply exactly along the orbit. For each fixed finite model, the marked root law in the preceding section retains \(\beta\) and yields that truncation of (1). Each absolute local objective is bounded by a constant depending on \(R,\theta\) times the raw mass of its candidates. A source lost at inverse depth greater than \(J\), or grouped into a false provisional sink of future horizon \(H\), has a later actual high state past that horizon. Thus the relative late-height theorem bounds the discarded contribution uniformly in the iterated limits. For the cap one uses the same late-height estimate for falsely retained sources. This is the comparable-band proof with a bounded correction label and a bounded comparable-height count payoff. In the resulting model the expected number of candidate words is finite for fixed \(R\), by the geometric expected-count bound.

For fixed \(r,\beta\), and a fixed configuration of its candidates, the optimizer can fail to be unique only when a tie compares an eligible node with a proper antichain below it. Divide out the node's raw gain. The resulting raw gains of every proper inverse word are \(3^j/2^D\) with \(j\ge1\), so their finite sum cannot equal one by reducing the common-denominator numerator modulo three. Thus a local tie with equal counts cannot occur for any \(\theta\). A tie with different counts takes the form
\[
                              \theta=\frac{\beta c}{z},
                    \qquad c\in\mathbb Q\setminus\{0\}.
\]
Here the factor \(G_u\) of the intermediate node \(u\) can be absorbed into the rational \(c\); it is independent of \(z\). There are only countably many choices of words and finite configurations. For each fixed nonzero \(\theta\), the possible tied \(z\)'s form a null set for fixed \(r,\beta\). At \(\theta=0\) no ties occur. A bottom-up maximum proves uniqueness throughout almost every component. If the candidate trie includes nodes of zero weight solely to connect branches, no choice of such ineligible nodes enters the comparison.

The maximized value in a finite component is convex in \(\theta\) and its derivative at a point of unique choice is \(z|S_\theta|\). The expected number bound justifies differentiation through (1), so \(Q\) is differentiable and its derivative is continuous. Its convex second-derivative measure is absolutely continuous. Indeed for every fixed \(z,r,\beta\) the local envelope has finitely many slope jumps, all at values \(\beta c/z\). Integrating over \(z\), every one of the countably many nonzero rational families assigns zero mass to each Lebesgue-null set of parameters. Finite average count justifies summing the finite positive slope jumps and interchanging this sum with the integrals.

For any sequence of actual catalogues with mixed objective within \(o(y\Delta)\) of \(Q_X(\theta)y\Delta\), let \(n_X\) be its cardinality. Comparing its affine objective at \(\theta\pm t\) with the optimum bounds \(n_X/(\Delta X)\) between the lower and upper difference quotients of \(Q_X\), with an \(o(1)/t\) error. First take \(X\to\infty\) and then \(t\to0\). Consequently
\[
       \frac{n_X}{\Delta X}\longrightarrow Q'(\theta).
\]
Subtracting the count contribution gives the limiting reciprocal gain of the same catalogues. This is a statement about actual nearly optimal choices, including when multiple actual optimizers exist at a finite scale. The formula at zero is \(Q(0)=(\Lambda/\Delta)K(R)\). If instead the added count reward of \(v\) is \(\theta y\beta(v)/X\), it is correction-weighted. On a fixed inverse truncation the source and terminal corrections differ by \(o(1)\) uniformly, since each intermediate height is a positive fixed fraction of \(X\). Thus the same limit, now normalized by \(y\Lambda\), is the universal curve given by \(\mu\) a point mass at one in (1).

## When the count coefficient reaches its maximal slope

At a model node within the band at scaled height \(x\), any \(k\ge2\) eligible proper leaves have relative raw gains strictly greater than \(x/R\) each. The mixed objective of such a family minus that of the node alone is therefore greater than
\[
             \beta(kx/R-1)+\theta x(k-1).
\]
If \(\theta\ge\max(0,1-2/R)\), this lower expression is nonnegative. When \(kx/R<1\), use \(\beta\le1\), \(x\ge1\), and \(k/R-1+(1-2/R)(k-1)=(k-2)(1-1/R)\). The other case is immediate. Thus the objective cannot select one node when two or more eligible leaves below it could be kept. Induction in the finite component shows every optimizer then has the maximum cardinality. On a unary terminal component a tie between choices of the same count is decided by larger raw gain.

In particular all \(R\le2\) have \(Q'(0)=W(R)\). Every asymptotically reciprocal-optimal actual catalogue already has asymptotically maximal cardinality in these bands. For arbitrary \(R\), \(Q'(\theta)=W(R)\) for all \(\theta\ge\max(0,1-2/R)\). The cap version has the corresponding capped width as its limiting slope. At finite physical scale, \(\theta\ge1\) already enforces exact maximum cardinality because replacing a node by two eligible descendants loses at most \(y/X\) in raw gain and gains at least that amount in count reward, in addition to the strictly positive raw gain of the replacements.

## A strict tradeoff at ratio \(11/4\)

Consider the reference root 29 and the inverse multiplier interval \([9/10,11/4]\). The proper unit candidates in that interval come from exactly three actual sources:
\[
 59:\ (1,4,1,2,1),\quad
 67:\ (1,4,1),\quad
 77:\ (3).
\]
Their respective ratios are \(512/243,\ 64/27,\ 8/3\). This is a complete finite check because any reference source in the interval is at most \(29(11/4)\). The reference root reaches one. The conditional first-crossing proof at precision \(3^7\) ensures the same shape on a set of Haar mass at least \(3^{-7}/4\). The finite replay bounds the conditional chance of an extra word of odd depth at least seven and multiplier at most \(11/4\) by less than \(3/4\). It finds 102 integral depth-seven prefixes through source 50,000 and uses a reciprocal-square tail beyond that threshold. The exact conditional bound is \(7121364804191737/10307715351969792\). Normal and optimized output SHA-256 is a4d5e54331e5a719ee220589759aeea2113bb5e743b846ef633984938c3b533c, and source SHA-256 is e27e1837df2047bf25d737ed97c728b4acb5a8c8c9616edf557cc6108805ca1d.

At \(R=11/4\), every root height \(1<z<33/32\) retains those three candidates and no other. The 59-word extends the 67-word in the inverse direction, while the 77-word is in a separate branch. The proper antichain of best raw gain has two sources and gain \(243/512+3/8=435/512\). The root alone therefore maximizes raw gain, while the max-count choice has cardinality two. The forward sink probability is positive across this interval. Its positivity follows by prescribing a large first valuation to fall below \(1/2\), then applying the mean-one multiplier maximal bound to stay below one. Independence of the forward, ternary and correction labels proves \(Q'(0)<W(11/4)\) for every fixed mark of positive density. These components switch at \(\theta=77\beta/(512z)\), contributing positive absolutely continuous curvature on the count-multiplier axis. Their inverse intermediate heights are below \(4X\), so the witness also works with any ordinary cap at least \(12X\).

[Exact shape and conditional bound](verification/check_mixed_count_tradeoff.py) ·
[Conditional first gain crossing, Weaver #177](https://rstation.ai/problems/collatz/papers/177)

## A narrower strict regime below \(11/5\)

At reference root 2011, the only proper unit candidates with multiplier in \([99/100,11/5]\) are 2681, 4235, and 4399, with ratios
\[
     4/3,\qquad 512/243,\qquad
     R_0=68719476736/31381059609<11/5.
\]
The first is a common inverse prefix of the other two, which are incomparable. Their combined gain \(63995967513/68719476736\) lies strictly between \(3/4\) and one. Thus the root is the unique raw optimizer and the two leaves give the maximum count, whenever the whole shape is present. It is present for every \(R_0<R\le11/5\) on the nonempty height interval \(1<z<\min(R/R_0,100/99)\), subject to the ternary guard below.

Use precision \(3^{23}\) at root 2011. The exact inverse recursion counts all integral depth-23 sources at most 80,000,000 using 164,055 visited prefixes. A current positive odd endpoint \(u\) after \(j\) inverse steps satisfies
\[
            u+1\le(3/2)^{23-j}(80{,}000{,}000+1)
\]
as a necessary condition for completing to this source ceiling, since every inverse step has \(I_e(u)+1\ge(2/3)(u+1)\). The recursion applies this exact bound and uses valuation totals to accumulate the squared gains of all 3,162 final sources. For larger sources use the reciprocal-square tail. As above, the conditional probability of a depth-\(\ge23\) unit word with multiplier at most \(11/5\) is bounded by \((2/3)(11/5)^2\) times the full squared sum. The certified upper bound is
\[
          \frac{9233826783882636463118590416572750511191}
               {15211807012591162783726028240006519193600}<\frac23 .
\]
The root is nonperiodic, so the bounded-source shape is complete and each integral endpoint has a unique word to the root. All its specified candidates have depth below 23. Hence the ternary event realizing this shape has Haar mass at least \(3^{-23}/3\). The strict count loss of raw optimizers follows, for every fixed mark of positive density, over the whole displayed interval of ratios. The theorem locates the infimum of strict-tradeoff ratios in \([2,R_0]\). Its exact value remains open here.

The normal and optimized Python replay outputs agree. Source SHA-256 is 8f12fd1e8ed499697eda0fd2e1f1528177c2cc1ed4b331b06f9b68b725ef0201 and output SHA-256 is 37de4871964aee8b0395a368ea36800a9f5904b479845ed3693aae68f2505e4a.
[Exact narrow witness](verification/check_mixed_narrow_tradeoff.py)

## Overlapping strict regimes through arbitrarily large ratios

The same proof can retain the whole inverse shape up to a fixed ceiling \(B\), allowing also words below multiplier one in the verified shape. Let \(a_-\) be the largest multiplier below one, taking \(a_-=0\) if no such word appears. Let \(B_0\le B\) be the smallest multiplier ceiling at which the proper right-hand inverse subtree attains cardinality at least two. If the largest raw gain over right-hand proper choices through \(B\) is less than one, then the raw optimizer is the root and its count is strictly deficient whenever
\[
                 B_0<R<B/a_- .
\]
Here \(B/0=\infty\). In fact choose root height
\[
       \max(1,R/B)<z<\min(R/B_0,1/a_-).
\]
Below \(z\) all left candidates are excluded by the lower band edge, while the upper multiplier cutoff \(R/z\) lies between \(B_0\) and \(B\). This interval of root heights is nonempty. The forward sink probability is positive at each such height.

The four checked profiles below satisfy these conditions on positive Haar sets. Each guard is the same conditional squared-gain test used above, with a verified bad bound below \(3/4\) and the indicated ternary depth. The bounded-source check here includes all proper unit candidates with multiplier at most \(B\), so its nearest-left exclusion is complete.

| Reference | Ternary depth | \(B\) | \(a_-\) | Raw proper gain through \(B\) | Strict width interval |
|---:|---:|---:|---:|---:|---:|
| 2011 | 23 | \(11/5\) | \(8/9\) | \(63995967513/68719476736\) | \((R_0,99/40)\) |
| 1309 | 16 | \(17/6\) | \(8/9\) | \(459/512\) | \((64/27,51/16)\) |
| 65 | 12 | \(7/2\) | \(2/3\) | \(225/256\) | \((256/81,21/4)\) |
| 5 | 8 | \(17/4\) | \(0\) | \(891/1024\) | \((1024/243,\infty)\) |

The intervals overlap. Consequently \(Q'(0)<W(R)\) for every \(R>R_0\), including for arbitrarily wide fixed bands. These are uncapped results. At each fixed \(R\) their proof also holds once the fixed cap is large enough to contain all intermediate heights of the corresponding finite witness. Normal and optimized certificate output SHA-256 is a18faea28bbb2e0806934408dcf735e586c655c356c43bce54d21e6bf49080ec and source SHA-256 is 55d71689f488d1c0d896fe2367ac8b39f4f70dca8de396f26ba9e39a335fc83f.
[Exact coverage replay](verification/check_mixed_tradeoff_coverage.py)
