# Coalescence height under restrictions on the two parity words

Use the positive shortcut map \(T\). Take two labels \(a,b\in[Y/2,Y)\) with simple prefixes to a first common vertex \(m\). Both prefixes are nonempty and disjoint before \(m\). Their merger cap \(H\) is the largest vertex on either prefix, including \(m\). The gated problem imposes \(m\ge\eta H\) and a shared future state strictly above \(4H\), for fixed \(0<\eta<1/4\). The results below give bounds on prefixes and apply whether or not this shared overshoot occurs.

The earlier reduction needs a uniform height bound \(m\ll Y^{r+o(1)}\) for such gated pairs, with \(r<(2-2\gamma_*)^{-1}=5.815075311\ldots\) at the replayed level-20 exponent. In fact, choosing \(Y=X^\tau\) with \(2-2\gamma_*<\tau<1/r\) deletes the high-meeting remainder after the no-deep-dip estimate. The order \(Y^r\) is a pointwise statement over both labels and all allowed branch clocks. [Earlier weighted reduction](../post_v7_research_2026-11-24_r4/EXIT_WEIGHT_EN.md#relation-to-the-maximum-excursion-exponent)

Write \(\sigma=\log_2 3\) and \(\alpha=\sigma-1=\log_2(3/2)\). A finite injective positive shortcut segment of length \(d\), with \(j\) odd departures, has identity
\[
 T^d(x)=3^j2^{-d}xP,\qquad
 P=\prod_{\substack{0\le t<d\\T^t(x)\ {\rm odd}}}
       \left(1+\frac{1}{3T^t(x)}\right).
\]
Use \(1\le P\le e^{27}\) from the existing v7 finite reciprocal budget. The deductions below are on paper. [Checked finite reciprocal budget](../../lean/CollatzShadowing/OrbitReciprocal.lean#L475)

## A deterministic bound for a bounded number of parity disagreements

Align the two words at their terminal meeting. First suppose they have the same length \(d\). Let \(B\ge1\) count the indices at which their two departure parities differ. A run of \(s\) equal parities, starting at distinct \(u,v\), forces \(2^s\mid u-v\). Indeed the difference after the run is \(3^j2^{-s}(u-v)\) and is integral. Hence \(s\le\log_2|u-v|\). In the shifted variable \(x+1\), every step increases by a factor at most \(3/2\), so a run starting at maximum \(Z\) reaches height at most \((Z+1)^\sigma\). The mismatch step following a run contributes one more factor at most \(3/2\).

The final departure parities must differ. Two distinct vertices cannot have the same image under the same branch of \(T\). Thus there are \(B\) blocks, each of which has a common-parity run followed by one mismatch. Iterating the preceding bound gives
\[
 m\ll_B (1+Y)^{\sigma^B}.
 \tag{1}
\]
The same iteration bounds every intermediate aligned height by the right side of (1). At a comparable merger cap, each equal-parity run has length at most \(\log_2H\), so \(d\le B(1+\log_2H)=O_{B,\eta}(1+\log m)\). These facts need no input from the future of \(m\).

Suppose more generally that the maximum ratio of the two initial values in either direction is at most \(R\), fixed. At every aligned date that ratio is at most \(R3^B e^{27}\), using the affine product identity and the fact that the odd counts have differed by at most \(B\) so far. The common parity map is increasing affine with a nonnegative offset. During the initial common-parity run it can only move the ratio of the two values toward one.

Choose an aligned date minimizing the larger state from the start through the date of the first mismatch, and re-root both prefixes there. Denote the new larger start by \(Z\le Y\), allowing the convention \(Y=\max(a,b)\) in the general ratio case. The ratio bound \(R\) is preserved. Up to the first mismatch, each re-rooted path stays above or at \(Z/R\). If either path later dips below \(Z/R\), both states there are \(O_{B,R}(Z)\) and at least one mismatch has already occurred. Formula (1) applied to the remaining suffix gives \(m\ll_{B,R}(1+Z)^{\sigma^{B-1}}\).

In the other case both re-rooted paths stay above or at \(Z/R\), and their logarithmic corrections are \(O_{B,\eta,R}((1+\log m)/Z)\). If \(Z=O_{B,\eta,R}(1+\log m)\), applying (1) from the new starts makes \(m\ll_{B,\eta,R}(1+\log m)^{\sigma^B}\), which bounds \(m\) by a constant. For larger \(Z\), the common endpoint identity gives
\[
 \frac{u}{v}=3^{j_v-j_u}\exp(\log P_v-\log P_u)
 \tag{2}
\]
for the new starts and their suffix odd counts. The difference \(j_v-j_u\) has the same parity as \(B\). If \(B\) is even and \(R<9\), equation (2) forces \(j_v=j_u\) as soon as \(Z\) exceeds a sufficiently large constant times \(1+\log m\). Then \(|u-v|=O_{B,\eta,R}(1+\log m)\). The first common run after re-rooting costs a factor at most \(O((1+\log m)^\alpha)\) in height, by its binary divisibility. The \(B-1\) following blocks give
\[
 m\ll_{B,\eta,R}
            (1+Y)^{\sigma^{B-1}}
            (1+\log Y)^{\alpha\sigma^{B-1}} .
 \tag{3}
\]
Here (1) absorbs \(\log m\) into \(O_B(1+\log Y)\). If \(B\) is odd and \(R<3\), apply (2) at the original aligned starts. Its left side lies in \([1/R,R]\), so \(|\log P_u-\log P_v|\) is bounded below by \(\ln(3/R)>0\). At least one path visits a state \(O_{B,\eta,R}(1+\log m)\) before the meeting, and the other aligned state is comparable. Formula (1) applied from these states again bounds \(m\) by a constant.

For equal-clock shell labels this proves \(m\ll_\eta Y^{\sigma^3}(1+\log Y)^{\alpha\sigma^3}\) when \(B\le5\). The even cases use (3) and the odd cases are bounded. The power \(\sigma^3=3.981594\ldots\) is strictly below the target.

With unequal clocks, discard the excess initial steps of the longer branch to align the two arrivals. Let \(B\) count disagreements in these equal-length suffix words. From their common endpoint, (2) gives an aligned ratio at most \(3^B e^{27}\), regardless of the length and heights on the discarded prefix. One aligned start is the original shorter-clock label, so the other is \(O_B(Y)\). Thus (1) gives the same bound \(m\ll_B(1+Y)^{\sigma^B}\) for arbitrary clock differences. In particular \(B\le3\) suffices to beat the target. If the original clock difference is at most two, the new ratio is at most \(8+o(1)<9\), using the halving lower bound and the shifted factor \(3/2\) upper bound. Formula (3) then covers even \(B\le4\). For arbitrary clock differences, (3) applies if the aligned starts have a fixed ratio bound \(R<9\) and \(B\) is even, or if the aligned suffixes have equal total odd counts. In the latter case one can use the general bound \(R=3^B e^{27}\) in the re-root argument, since (2) already has \(j_v=j_u\).

The ratio guard in the odd case matters. Let \(r\equiv80\pmod{256}\) be large and \(m=(63\cdot3^{r+1}-1)/4\), so \(m\equiv-1\pmod{256}\). Take the two immediate children \(2m,(2m-1)/3\), double both and apply \(r\) successive odd inverses to both. The results are \(A=189\cdot2^r-1\) and \(b=63\cdot2^r-1\). The shell labels \(A,2b\) have clocks \(r+2,r+3\) and one end-aligned mismatch, at the final step. Their two incoming children differ. Both paths are capped by \(H=4m\), and \(T^8(m)>4H\). Their meeting has order \(Y^\sigma\) for \(Y=A+1\). The aligned starts \(A,b\) have ratio tending to 3. Applying one additional odd inverse to \(A\) gives \(2b+1\) and extends its clock by one. The adjacent labels \(2b+1,2b\) lie in one shell and now have two mismatches, at their first and last steps, with equal clocks \(r+3\). This witnesses the leading power \(Y^\sigma\) in (3) for \(B=2\). [Underlying arithmetic family](../post_v7_research_2026-11-24_r4/ARITHMETIC_FAMILIES_EN.md#a-gated-merger-above-the-all-odd-power-benchmark)

## More flexible alignment and a finite replay

The shared runs argument also applies to an alignment allowing single-letter insertions or deletions alongside substitutions. At a common letter, advance both paths. At an insertion or deletion, advance only one. At a substitution, advance both by different parities. Each edit costs at most a factor \(3/2\) in the maximum shifted height. The final alignment operation is an edit, since a simultaneous step of equal parity cannot produce a first intersection. Hence an edit budget \(B\) still gives (1), irrespective of relative clock. At aligned dates the factor \(R3^B e^{27}\) in the comparability argument can be replaced by \(R2^B3^B e^{27}\), because the elapsed lengths now differ by at most \(B\) as well. If the total clocks and total odd counts agree, the proof of (3) applies with the edit budget \(B\). For equal-clock shell starts the odd-count difference must vanish in the large-height, no-dip case by (2), so (3) holds for up to four edits. An odd edit budget can include halving insertions or deletions, and does not specify the parity of the total odd-count difference.

The edit budget also admits a finite count without the comparable-cap hypothesis. Fix a seed and both meeting clocks, each at most \(L\). Its full parity word and meeting are then determined. An edit script with \(j\) edits has at most \(4^j\) specifications of the edit types, including the inserted bit. Once the edits are specified, the known word length fixes the sum of the \(j+1\) gaps of common letters, which is at most \(L\). There are therefore at most \(\binom{L+j}{j}\) gap lists. The other word is reconstructed and the other seed is unique for the fixed meeting, since the affine map of a specified parity word is injective. Over all exits this bounds the ordered pairs of band seeds with edit budget \(B\) by
\[
 X(L+1)^2\sum_{j\le B}4^j\binom{L+j}{j}.
 \tag{4}
\]
The same count with \(Y\) in place of \(X\) applies to incomparable first low labels and their label-to-meeting words. Weighting each by the earlier \(O(L^2X/Y)\) first-label bound gives at most \(O(X^2 L^6/Y)\) times the sum in (4). With \(h=\log_2X\), \(L=\lceil h\rceil^2\) and \(B=\lfloor c h/\log_2 h\rfloor\), this sum is \(X^{c+o(1)}\), by the elementary binomial estimate. Thus the direct seed cost beats \(X^{2\gamma_*}\) for \(c<2\gamma_*-1\), while the label-weighted cost at \(Y=X^{0.173}\) beats it for \(c<0.173-(2-2\gamma_*)\). These are paper bounds on restricted pairs.

An independent replay recomputed the prior finite gated witness words by exact shortcut arithmetic. For \(Y=2^h\), \(h=24,\ldots,31\), the end-aligned Hamming distances were \(6,1,1,1,1,1,1,1\), and the edit distances were \(9,3,4,4,4,3,3,6\). Their peaks and incomparable gated merges were verified. The same script checks the two CRT variants above at \(r=80,336,592\). These witnesses illustrate the bounded-word regime. [Standalone finite replay and exact constants](verification/check_coalescence.py) · [Prior gated witness search](../../work/post_v7_research_2026-11-24_r4/GATED_HIGH_MERGER_EXT_EN.md)

## Long opposite-parity runs

There is an elementary restriction that allows the number of individual disagreements to grow. Align the branches backwards from their meeting, discarding any excess initial clock. Suppose the aligned words have at most \(R\) maximal intervals of opposite bits. On such an interval every aligned date has one odd and one even departure. The final aligned date is opposite, since the two branches enter \(m\) through distinct children.

Put \(p=\tfrac12(\log_2 x+\log_2 y)\), \(d=\tfrac12|\log_2 x-\log_2 y|\), and \(\kappa=(2-\sigma)/\sigma\). Thus \(0\le d\le p\) and \(p+d\) is the logarithm of the larger state. On an opposite interval of length \(t\), the two homogeneous gains have product \((3/4)^t\). Their odd-count difference is at most \(t\) in absolute value. The bounded corrections give
\[
 p'=p-(1-\sigma/2)t+O(1),\qquad
 |d'-d|\le \sigma t/2+O(1).
\]
In particular \(p'\le p-\kappa|d'-d|+O(1)\). On a common interval of length \(\ell\), divisibility of the difference gives \(\ell\le p+d\). The same homogeneous gain acts on both sides, so
\[
 p'\le \sigma p+\alpha d+O(1),\qquad d'=d+O(1).
\]

Apply these bounds backwards to an upper potential \(A p+B d+O(1)\) for \(\log_2m\). Adding one opposite interval followed by one common interval gives the upper potential
\[
 A\sigma p+\max_{d'}\big((A\alpha+B)d'-A\sigma\kappa |d'-d|\big)+O(1),
\]
where \(0\le d'\le p-\kappa|d'-d|+O(1)\) since \(d'\le p'\). In the cases below the function increases up to \(d\). For \(d'>d\) it is affine. If \(A\alpha+B\le A\sigma\kappa\) the maximum occurs at \(d\). If \(A\alpha+B>A\sigma\kappa\) it occurs at \((p+\kappa d)/(1+\kappa)+O(1)\). The comparisons used are \(0<\alpha-\kappa<\sigma\kappa\) and \(\sigma^2-1-\kappa>\sigma^2\kappa\). They follow from \(\sigma^2>2\), \(\sigma^2-\sigma-1<0\), and \(\sigma^3-\sigma^2-1>0\), respectively. All follow from \(19/12<\sigma<317/200\).

The final opposite interval alone has potential \(p-\kappa d+O(1)\), since \(d=0\) at the shared endpoint. Adding one opposite-common pair before it gives \(\sigma p+(\alpha-\kappa)d+O(1)\). Adding a second pair gives \((\sigma^3-1)(p+\kappa d)+O(1)\), so this is the potential after the initial common interval for \(R\le3\).

There is a stronger result at a comparable merger cap. The final opposite interval of length \(t\) begins at heights at most \(H\). Its product identity gives \(m^2\le e^{54}H^2(3/4)^t\), so \(m\ge\eta H\) forces \(t=O_\eta(1)\). Its initial imbalance is then \(O_\eta(1)\), as is the imbalance at the start of the preceding common interval. This improves the potential for one opposite-common pair before the final opposite interval to \(\sigma p-\sigma\kappa d+O_\eta(1)\). Adding a second pair gives \(\sigma^2p+\sigma(\alpha-\kappa)d+O_\eta(1)\). Adding a third gives \((\sigma^4-\sigma)(p+\kappa d)+O_\eta(1)\), using the same affine maximum.

For unequal clocks let \(K=(j_{\rm short}-j_{\rm long})_+\) for the total odd counts on the aligned suffixes, naming the branch with the discarded excess clock “long.” The common endpoint identity at the aligned starts yields
\[
 p+\kappa d\le\log_2Y+K+O(1),\qquad
 p+d\le\log_2Y+\sigma K+O(1).
\]
This uses the original shorter label at most \(Y\), and \(1+\kappa=2/\sigma\). If the long branch's aligned start is smaller, the term from its negative odd-count imbalance can only reduce the two bounds.

Apply the initial common-interval bound to the potentials above. With at most three opposite runs one obtains
\[
 \log_2m\le(\sigma^3-1)\big(\sigma\log_2Y+(1+\alpha\sigma)K\big)+O(1).
\]
With the comparable cap this improves to
\[
 \log_2m\le\sigma^3\log_2Y+(\sigma^4-\sigma)K+O_\eta(1).
\]
With at most four opposite runs and the comparable cap, the bound is
\[
 \log_2m\le(\sigma^4-\sigma)\big(\sigma\log_2Y+(1+\alpha\sigma)K\big)+O_\eta(1).
\]
The three leading powers at \(K=0\) are \(4.725714701\ldots\), \(3.981594011\ldots\), and \(7.490\ldots\). The comparable-cap bounds still give \(m=o(X)\) for three runs at the local wall \(Y=X^{0.173}\) when \(K\le(19/50)\log_2Y\), or for four runs at the external wall \(Y=X^{1/8}\) when \(K\le(\log_2Y)/18\). At the wider external wall \(Y=X^{0.131}\) four runs allow \(K\le(\log_2Y)/64\). These strict comparisons follow from \(s=317/200>\sigma\) and are checked exactly. [Standalone rational comparison](verification/check_coalescence.py)

The comparable-cap potentials also retain separate powers of the two start heights. For equal clocks let \(A\) and \(B\) be the larger and smaller label. Before the initial common interval put \(p=(\log_2 A+\log_2 B)/2\) and \(d=(\log_2 A-\log_2 B)/2\). For at most three opposite runs the resulting bound is \(m\ll_\eta A^{\sigma^3-1}B\). For at most four it is
\[
 m\ll_\eta A^{(\sigma^4-\sigma)(\alpha+1/\sigma)}
              B^{(\sigma^4-\sigma)\alpha/\sigma}.
\]
At unequal clocks the same right sides can be multiplied by \(2^{\alpha P|\Delta d|}\), where \(P\) is the exponent of the larger label. Indeed stripping the excess clock increases at most one aligned start by this shifted growth factor before taking its power. For equal clocks, the four-run bound is \(O_\eta((AB^{1-\delta})^{5.81})\) when \(B\le A^{1/25}\), where \(\delta=H_2(1/\sigma)\) is the sparse-crossing exponent. The rational comparison needs only \(1-\delta>1/25\), from \(1-H_2(p)\ge2(p-1/2)^2/\ln2\), \(p>200/317\), and \(\ln2<7/10\). Thus very unequal labels in this four-run class satisfy the local asymmetric height target. At the external comparison, this class satisfies that target for every ratio of equal-clock labels. [Adaptive wall and weighted height target](ADAPTIVE_CUT_EN.md)

The same calculation permits a growing number of opposite runs at very unequal label scales. Put \(\Phi=p+\kappa d\) and \(\mu=\sigma+\alpha^2\). One opposite interval followed by a common interval gives \(\Phi'\le\mu\Phi+C\) with an absolute \(C\). In the affine maximum this uses \(\alpha+\kappa>\sigma\kappa\), and the saturated coefficient is \((\sigma+\alpha+\kappa)/(1+\kappa)=\mu\). Apply this to the intervals preceding the last three opposite runs and then the three-run potential without the comparable cap. For every number \(R\) of opposite runs,
\[
 \log_2m\ll \mu^R(1+\log_2 b_{\rm short}+K),
\]
with an absolute implied constant and \(b_{\rm short}\) the original shorter-clock label. The geometric sum absorbs the additive constants uniformly in \(R\). If this label is at most \(\exp((\log A)^\theta)\) and \(K\le(\log_2 A)^\theta\), where \(A\) is the larger label, then \(R\le c_0\log_\mu\log_2 A\) with \(\theta+c_0<1\) gives \(m=A^{o(1)}\). This estimate still allows arbitrary excess clock on the longer branch. It requires the compressed interval count and the aligned odd imbalance together.

The number of disagreements really can grow inside this class. Fix an integer \(t\ge1\), let \(r=3^{2t}\) and \(\ell=3^{t-1}-1\), and choose the least positive \(Q\) satisfying
\[
 Q2^r\equiv-1\pmod{3^t},\qquad Q3^{r+1}\equiv-3\pmod{1024}.
\]
Put \(m=(Q3^{r+1}-1)/4\), so \(m\equiv-1\pmod{256}\). From the two children of \(m\), a common inverse doubling followed by \(r\) odd inverses gives \(A=3b+2\) and \(b=Q2^r-1\). Double each \(\ell\) more times, to \(U=2^\ell A\) and \(V=2^\ell b\). Then \(V-1\) and \(U-2\) are divisible by \(3^t\), because \(2^{\ell+1}+1\equiv0\pmod{3^t}\). Repeat the inverse letters \(OE\) on \(U\) and \(EO\) on \(V\), each \(t\) times. The first block acts as \(z\mapsto2+(4/3)(z-2)\), the second as \(z\mapsto1+(4/3)(z-1)\). The divisibility proves all these inverses are legal. Their endpoints \(u,v\) have ratio tending to 3, so \(u,2v\) are in the same shell with \(Y=u+1\). The one extra halving of \(2v\) is discarded on alignment. The overlap then has one opposite interval of length \(2t\) and the final single mismatch, with \(K\le1\). The added heights are \(o(m)\), so \(H=4m\), and \(T^8(m)>4H\). Since \(Q\le1024\cdot3^t\) and \(\ell=o(r)\), the construction gives \(m=Y^{\sigma+o(1)}\). [Finite replay for the first four depths](verification/check_coalescence.py)

There is also an all-height counting bound for few opposite runs. A length-\(D\) discrepancy mask with \(j\) runs of ones is specified by \(2j\) distinct boundary positions among \(D+1\). For a fixed longer seed and both clocks, this mask reconstructs the shorter parity word, which fixes the shorter seed at the known meeting. Allowing both orientations, the ordered count among band seeds is at most \(2X(L+1)^2\sum_{j\le R}\binom{L+1}{2j}\). The same count uses \(Y\) for the label words. This controls some words with many disagreements without a condition on their odd imbalance. For \(R=\lfloor a h/\log_2h\rfloor\), the sum is \(X^{2a+o(1)}\). The cost after label weighting is \(O(X^2 L^6/Y)\) times this sum, giving a saving whenever \(2a<\tau-(2-\xi)\).

### Equal total odd counts at the first and last runs

Suppose the two aligned suffixes have equal total odd counts. If all their states are at least \(Y^\theta\) and their clocks are \(O((1+\log Y)^2)\), the correction difference at their aligned starts is \(O((1+\log Y)^2/Y^\theta)\). Their start difference is therefore \(O(Y^{1-\theta}(1+\log Y)^2)\), by the common endpoint identity. The first common interval can increase \(p\) by at most \(\alpha(1-\theta)\log_2Y+O(\log(2+\log Y))\), and the initial imbalance is \(O(1)\). At a comparable cap, four opposite intervals therefore give
\[
 m\ll_\eta Y^{(\sigma^4-\sigma)(1+\alpha(1-\theta))+o(1)} .
\]
At \(\theta=2/3\) the exponent is below \(5.648\), sufficient for the local wall \(Y=X^{0.173}\).

There is an additional saving when the final opposite interval itself has equal odd counts. Its length is \(O_\eta(1)\), so its two affine maps have the same multiplier and one of finitely many offsets. Their equal endpoint forces an initial state difference bounded in terms of \(\eta\). That difference is \(3^j q\) for the preceding common interval, with \(q\ne0\) an integer. Thus \(j=O_\eta(1)\), and this last common interval can contribute only a constant height factor. The first backwards potential for an opposite-common pair followed by the final opposite interval is now \(p-\kappa d+O_\eta(1)\). Three more updates give \((\sigma^3-1)(\sigma+\alpha^2)(p+\kappa d)+O_\eta(1)\), with \(\alpha+\kappa>\sigma\kappa\) in the last update. With both balances and the same lower height guard, five opposite intervals therefore give
\[
 m\ll_\eta
 Y^{(\sigma^3-1)(\sigma+\alpha^2)(1+\alpha(1-\theta))+o(1)} .
\]
At \(\theta=1/2\) the exponent is below \(7.428\), sufficient even for the wider external wall \(Y=X^{0.131}\).

Final-interval balance can occur, though it restricts the ratio \(m/H\). To check it independently of the cap, represent the two inverse states after \(n\) complementary steps as \((2^n m-C_x)/3^{j_x}\) and \((2^n m-C_y)/3^{j_y}\). Choose the first odd inverse on the second branch. Until the first balance, put \(g=j_y-j_x>0\) and \(D=(C_y-C_x)/3^{j_x}\). The common ternary congruence is equivalent to \(D\) being integral. Starting from \((g,D)=(1,1)\), an odd inverse on the second branch gives \((g+1,2D+3^g)\). An odd inverse on the first gives \((g-1,(2D-1)/3)\), allowed exactly when \(D\equiv2\pmod3\). Exact recursion finds the first possible \(g=0\) at length 46.

One can also minimize the greatest homogeneous height factor on such a reversing pair. At \((n,g,D)\) the larger factor is \(2^n/3^{(n-g)/2}\). Keep the least previous maximum for each state and discard a state if its maximum exceeds the witnessed value \(2^{35}/3^{13}\). The length-46 example attains this factor, and a balance at length \(2j\) needs at least \((4/3)^j\), which gives a finite stopping condition. An exact pruned replay verifies that no smaller factor is possible. All inverse offsets \(C_x,C_y\) are nonnegative, so the displayed balanced witness has \(H\le(2^{35}/3^{13})m\) and its dyadic future congruence gives a strict gate. Conversely, for fixed \(\eta\) the terminal run has bounded length and its actual heights differ from the homogeneous ones by \(O_\eta(1)\). Balance for arbitrarily large \(m\) then requires \(\eta\le3^{13}/2^{35}\). [Finite ternary registry, sharp homogeneous factor and gated replay](verification/check_coalescence.py)

### A ternary exceptional set for four opposite intervals

A fixed comparable cap also controls the final common run when the last opposite run is unbalanced. The last opposite run has \(O_\eta(1)\) letters. Reversing its two words from \(m\) gives two affine functions of \(m\), so their starting difference is one of finitely many fixed rational affine forms \(\Delta=F_\omega(m)\). This difference is a nonzero integer at an actual pair. The previous common run contains at most \(v_3(\Delta)\) odd steps, since its output difference is \(3^j q\) with \(q\ne0\) integral. Its logarithmic growth is at most \(\alpha v_3(\Delta)+O(1)\).

For four opposite intervals, replace the last common run's full growth in the backwards potential by this additive term. The potential for the last opposite-common pair and the final opposite run becomes \(p-\kappa d+\alpha v_3(\Delta)+O_\eta(1)\). Two more updates and the initial common run therefore give
\[
 \log_2m\le
 (\sigma^3-1)\big(\sigma\log_2Y+(1+\alpha\sigma)K\big)
       +\alpha v_3(\Delta)+O_\eta(1).
\]
The same bound covers fewer intervals. At \(Y=X^{0.173}\) with \(K\le(\log_2Y)/200\), the case \(v_3(\Delta)\le(12/25)\log_3m\) gives \(m=O_\eta(X^{0.999730})\), by moving the last term to the left and using the exact upper bound \(\sigma<317/200\). In the other case, each nonconstant \(F_\omega\) restricts high \(m\asymp X\) to at most one class modulo \(3^{\lfloor(12/25)\log_3 X\rfloor-O_\eta(1)}\), by clearing its fixed denominator and dividing out the fixed ternary valuation of its slope. A nonzero constant form cannot be exceptional at large \(X\). Thus the remaining high meetings under these restrictions occupy \(O_\eta(X^{13/25})\) positions. This counts meeting locations and leaves their weights open. [Exact upper power](verification/check_coalescence.py)

For \(H<16m\) and labels \(Y=o(m)\), the form simplifies. A two-child meeting has \(m\equiv2\bmod3\). If \(m\equiv5\bmod9\), its odd child is divisible by three and can only double in reverse, so cannot reach a low label. If \(m\equiv8\bmod9\), its even arm is forced through \(2m\) and \(4m\). An odd inverse of \(4m\) is divisible by three and already has height of order \(m\). An even inverse leads to \(8m\equiv1\bmod3\), whose only possible predecessor \(16m\) is outside the cap. Hence \(m\equiv2\bmod9\). A second consecutive opposite step in reverse would require the odd child of \(m\) to admit an odd inverse, which is impossible in this residue class. The last opposite run is one step and \(\Delta=(4m+1)/3\), up to sign.

## Pointwise bounds with a fixed number of alignment edits

The \(p\)-adic Subspace Theorem gives a stronger height bound for a fixed edit budget. For at most six edits and original starts at most \(Y\), it gives
\[
 m\ll Y^{23/4}.
 \tag{5}
\]
This also holds for at most six disagreements after alignment at equal remaining clocks, including arbitrary initial clock excess. The statement needs neither a comparable cap nor a shared future overshoot. At \(Y=X^{0.173}\), the right side is \(O(X^{0.99475})\), below every fixed positive fraction of \(X\). This proof uses an external theorem and exact rational comparisons.

### Normalized differences at the beginnings of common runs

Use an alignment with the fewest edits and match a common leading letter whenever possible. An optimal alignment can always take a common leading letter first. To see this, take any optimal alignment. If the two leading letters are paired, remove that pair. Otherwise one is first paired with a gap. Remove it and replace any pairing of the other leading letter with a later letter by a gap at that later letter. The removal saves one edit and the replacement adds at most one. The distance between the two tails is therefore at most the original distance, and restoring their common leading letter gives the other inequality.

Write \(B\) for the number of edits and index the common runs before the edits by \(i=0,\ldots,B-1\). Write \(x_i,y_i\) for the two values at the beginning of run \(i\), and \(\ell_i\) for its length. Every aligned date has a homogeneous ratio \(\rho\) determined by the remaining word lengths and odd counts. Specifically \(\rho=2^{d_x-d_y}3^{j_y-j_x}\) when the remaining lengths are \(d_x,d_y\) and odd counts are \(j_x,j_y\). At most \(B\) edits remain, so all such \(\rho\) lie in a fixed finite set depending on \(B\). The common endpoint gives
\[
 x/y=\rho\exp(\log P_y-\log P_x)
 \tag{6}
\]
at that date. Hence both states are comparable by a constant depending only on \(B\). This also applies after removing the excess clock from the longer arm in an end-aligned Hamming comparison.

Re-root at the aligned date minimizing the larger state before the first edit. Its larger value is \(Z\ll_B Y\). If the larger state drops below \(Z\) after the first edit, a bound for \(B-1\) edits can be applied from that point. Otherwise both states stay \(\gg_B Z\) throughout. Work in this latter case. Formula (1) from the new starts bounds all remaining path states by \(O_B(Z^{\sigma^B})\). Every common run has length at most the binary logarithm of its starting height, so the whole remaining alignment has \(O_B(1+\log Z)\) steps. For each run start \(j\), let \(W_j\) be the minimum of the larger state over all aligned dates from the start of that run through the meeting. Thus \(W_j\ge Z\).

The initial difference \(\Delta_i=x_i-y_i\) in a common run is \(2^{\ell_i}q_i\) for some nonzero integer \(q_i\). At its end the difference is \(3^{j_i}q_i\), where \(j_i\) counts the odd letters in this common run. The next letters at an edit must differ unless one word is exhausted. Thus \(q_i\) is odd up to a possible last nonempty common run, after which there can be no further common runs.

For a fixed set \(I\) of run indices with \(\rho_i\ne1\), anchor at \(j=\min I\), and let \(D_i,J_i\) denote the length and odd count on the first branch from the start of run \(j\) to run \(i\). Put \(c_i=1-\rho_i^{-1}\), a nonzero fixed rational after the ratios are specified. All individual states from run \(j\) onwards are \(\gg_B W_j\). Equation (6) and the first branch's height product give
\[
 A_i=\frac{2^{D_i+\ell_i}q_i}{3^{J_i}c_i}
     =x_j\big(1+O_B((1+\log Z)/W_j)\big).
 \tag{7}
\]
This relation applies even when intervening runs have \(\rho=1\). It uses the multiplier along one branch throughout.

### The subspace estimate

Consider a sequence with \(Z\to\infty\) and assume each run in \(I\) has length tending to infinity. Fix the finitely many ordered ratios by passing to a subsequence. Choose \(S\) to include the real place, 2, 3, and every prime dividing the numerator or denominator of a \(c_i\). Clear a common denominator of the \(A_i\) using an \(S\)-unit, and call the resulting integer coordinates \(z_i\). They have height \(\max|z_i|\ll Z^{C_B}\) because all relevant clocks are \(O_B(\log Z)\). At each finite place in \(S\) take the coordinate forms. At the real place take \(z_j\) and \(z_i-z_j\) for \(i\ne j\). These are linearly independent forms. From (7) and cancellation of the \(S\)-unit factors in the product of absolute values,
\[
 \prod_{v\in S}\prod_{i\in I}|L_{v,i}(\mathbf z)|_v
 \ll_B\left(\frac{1+\log Z}{W_j}\right)^{|I|-1}
                   \prod_{i\in I}|q_i|.
\]
If the last product is at most \(W_j^{|I|-1}Z^{-\varepsilon}\), for any fixed \(\varepsilon>0\), the product of forms is bounded by a fixed negative power of the height. Schlickewei's \(p\)-adic Subspace Theorem puts these vectors in finitely many proper subspaces. Apply it to the primitive vector obtained by dividing by the coordinate gcd. This decreases both the height and the product of forms, since the product at the places in \(S\) of an integer scalar's absolute values is at least one. Zero real difference forms lie in the respective fixed hyperplanes. [Schlickewei's theorem as stated by Evertse, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf)

Each fixed proper subspace containing such integer vectors imposes a fixed nonzero rational linear relation on them. Their binary valuations have, apart from the common denominator, the form
\[
 v_2(z_i)=D_i+\ell_i-v_2(c_i)+v_2(q_i)+\text{common term}.
\]
Between selected indices \(a<b\) one has \(D_b\ge D_a+\ell_a\). All earlier selected \(q_i\) are odd because their common runs precede another selected run. A possible even \(q_i\) in the final selected run only increases its valuation. Thus the successive binary valuation gaps grow without bound with the later selected lengths. After any fixed nonzero coefficient scaling, a linear relation would have a unique term of least binary valuation, which is impossible. It follows that, for every fixed \(\varepsilon>0\),
\[
 \prod_{i\in I}|q_i|\ge W_{\min I}^{|I|-1}Z^{-\varepsilon}
 \tag{8}
\]
eventually on such a sequence.

### Limiting inequalities and exact exponent comparisons

Let \(r\) be a subsequential limit of \(\log m/\log Z\), and choose a further subsequence so \(\lambda_i=\lim \ell_i/\log_2 Z\) exists for every \(i\). These quantities are bounded by the coarse height and clock estimates. Work with
\[
 s=317/200>\sigma,\qquad c=s-1,\qquad
 R_i=1+c\sum_{t<i}\lambda_t,\qquad u_i=R_i-\lambda_i .
\]
The comparison \(3^{200}<2^{317}\) proves the strict logarithm bound. Along the sequence \(R_i\) bounds the exponent of the larger state at the start of run \(i\). In particular \(u_i\ge0\), the limiting exponent of \(|q_i|\) is at most \(u_i\), and \(r\le R_B\).

Let \(F_k\) be a proved uniform exponent for at most \(k<B\) edits. For \(i\ge1\), consider an aligned date attaining \(W_i\). At least \(i\) edits have already happened, so the suffix from that date gives \(m\ll_B W_i^{F_{B-i}}\), choosing the \(F_k\) increasing. If an arm has already reached the meeting at that date, \(W_i\ge m\) directly. Thus the limiting exponent of \(W_i\) is at least
\[
 w_i=\max(1,r/F_{B-i})\quad (i\ge1),\qquad w_0=1.
\]
Without prior suffix bounds one can always take all \(w_i=1\). When \(\rho_i=1\), equation (6) makes \(|x_i-y_i|\ll (1+\log Z)\max(x_i,y_i)/W_i\), giving \(u_i\ge w_i\). When \(\lambda_i=0\), the same conclusion holds from \(u_i=R_i\) and \(W_i\le\max(x_i,y_i)\). For any subset \(I\) of all indices, apply (8) to its remaining indices with \(\lambda_i>0\) and \(\rho_i\ne1\). Their lengths tend to infinity. The other indices already pay at least \(w_i\). Since \(w_i\) is nondecreasing, these facts imply
\[
 \sum_{i\in I}u_i\ge(|I|-1)w_{\min I}\qquad (I\ne\varnothing).
 \tag{9}
\]
The cases of zero or one remaining index use nonnegativity and require no subspace estimate.

First use \(w_i=1\) in (9) and take the subset with \(u_i<1\). It gives \(\sum_i(1-u_i)_+\le1\). The recurrence \(R_{i+1}-1=s(R_i-1)+c(1-u_i)\) gives \(r\le1+c s^{B-1}\). The same argument with any rational \(s>\sigma\) works for fixed \(B\). Inductively, a later dip has only \(B-1\) edits and cannot increase this exponent. For the refined comparisons one can take
\[
 F_1=317/200,\quad F_2=241/125,\quad
 F_3=247/100,\quad F_4=333/100.
\]
The first follows directly from (1), and the others exceed the corresponding bound \(1+c s^{B-1}\). The strict margins turn the limiting statements into uniform bounds with these exponents.

For \(B\ge5\), give the triple \(\{i,i+1,i+2\}\) in (9) weight \(a_i\) for \(i=B-3,\ldots,2\), defined backwards by \(a_i=s^{B-3-i}-a_{i+1}-a_{i+2}\) with \(a_{B-2}=a_{B-1}=0\). In increasing order of \(B-3-i\) the weights are the coefficients of \((1-z)/((1-sz)(1-z^3))\), and are positive. Indeed each coefficient is a sum of paired powers \(s^{k}-s^{k-1}\), with a possible extra term 1. Complete the weighted sum with the following base inequalities, using \(w_0=1\).

| Subset in (9) | Weight |
|---|---:|
| \(\{0,1\}\) | \(s^{B-2}-s^{B-3}+a_2\) |
| \(\{0,1,2\}\) | \(s^{B-3}-s^{B-4}+a_3\) |
| \(\{0,1,2,3\}\) | \(s^{B-4}-a_2-a_3\) |

The last weight equals \((s-1)s^{B-5}+a_4\), taking \(a_4=0\) when necessary. Add \((s^{B-1}-s^{B-2})u_0\ge0\). The resulting coefficients on the left are \(s^{B-1-i}\) at \(u_i\). Using \(r\le s^B-c\sum_i s^{B-1-i}u_i\) on this bound gives
\[
 r\le
 \frac{s^B-c(s^{B-2}+s^{B-3}+s^{B-4}-2a_2-a_3)}
      {1+2c\displaystyle\sum_{i=2}^{B-3} a_i/F_{B-i}} .
\]
A later dip is covered by \(F_{B-1}\). Any \(F_B\) strictly above both the displayed ratio and \(F_{B-1}\) is therefore a uniform exponent. The following comparisons use exact rational arithmetic. [Standalone computation of the positive combinations](verification/check_coalescence.py)

| Budget \(B\) | Rational upper bound on the limiting exponent | Uniform exponent \(F_B\) |
|---:|---:|---:|
| 5 | \(39198340965983/8960000000000\) | \(4.38\) |
| 6 | \(433437021190014607/75551680000000000\) | \(5.75\) |
| 7 | \(9645889435358128020587/1265753586080000000000\) | \(7.63\) |
| 8 | \(73863525255596111398099817/7340913707895027200000000\) | \(10.07\) |

In an end-aligned Hamming comparison these bounds only need the smaller clock's label as the height scale. Once excess initial steps are discarded, the two new starting heights are comparable by (2). If \(a\) is the longer-clock label, \(b\) the shorter-clock one, and \(G=3^{j_0}2^{-d_0}\) the homogeneous gain on the discarded \(d_0\)-step prefix with \(j_0\) odd steps, their aligned maximum is \(O_B(1+\min(b,aG))\). Thus \(m\ll_B(1+\min(b,aG))^{F_B}\). If \(b\) is also the smaller label \(B_0\le A^{59/100}\), where \(A\) is the larger one, eight disagreements already give \(m\ll (A B_0^{1-\delta})^{5.81}\), using \(1-\delta>1/25\). There is no restriction on the excess clock in that orientation. If the smaller label belongs to the longer-clock arm, the same conclusion holds with \(B_0\le A^{1/2}\) and \(G\le A^{2/25}\), since \((10.07-5.81/25)/2+10.07(2/25)=5.7244<5.81\). These are restricted cases of the local asymmetric height target.

If the two aligned suffixes have equal length and equal total odd count at the start, the first common run can be removed at a polylogarithmic height cost. A later dip is already covered by one fewer edit. Otherwise \(\rho_0=1\) and (6) bounds the starting difference by \(O_B(1+\log Z)\), so the first common run has \(O_B(\log(2+\log Z))\) steps. Immediately after the first edit the larger state is at most \(Z(1+\log Z)^{O_B(1)}\). Thus \(Y^{23/4}\) also bounds seven edits with this balance, by applying the valid six-edit exponent \(287/50\). Eight balanced edits give \(m\ll Y^{7.632}\) by applying the seven-edit exponent \(7.63\). The independent transfer of Müller's reported level-25 rows gives a conditional comparison exponent \(>1.8751\). It permits \(Y=X^{1/8}\), and also \(Y=X^{0.131}\), for which both of these last bounds are \(o(X)\). The larger wall leaves more room in the label codebook estimate. This external comparison and the locally replayed level-20 comparison have separate inputs. [Clocked transfer of the reported level-25 rows](CLOCKED_KL_EN.md) · [Exact rational check](verification/check_coalescence.py)

The balance follows automatically for comparable actual premeeting minima with equal clocks. If the two minima \(a,b\) lie in \([Y/2,Y]\) and their remaining clocks agree and are at most \(L\), each suffix correction has logarithm at most \(2L/(3Y)\). For \(Y\) larger than a sufficiently large absolute multiple of \(L\), (2) forces equal odd counts and then gives \(|a-b|=O(L)\). Binary divisibility bounds the first common run by \(O(\log(2+L))\). If \(Y=O(L)\), the coarse bound (1) already makes \(m\) polylogarithmic in \(X\) for a fixed edit budget. Thus for these comparable minima the seven-edit bound clears the local asymmetric target for comparable labels, and the eight-edit bound clears its external comparison. [Weighted bounds from premeeting minima](PREMEETING_MINIMA_EN.md) · [Comparable-label exponents in the adaptive cut](ADAPTIVE_CUT_EN.md#a-necessary-condition-for-heavy-high-meetings)

For the same comparable minima and equal clocks, floor preservation also improves the opposite-run bound. Put \(C=\log_2(Y/2)\) and \(q=p-C\). Both states stay at least \(Y/2\), so \(d\le q\). An opposite run has the old inequality with \(q\) in place of \(p\). A common run has \(q'\le\sigma q+\alpha d+\alpha C+O(1)\). For a potential \(Aq+Bd+DC\), the update across a preceding opposite and common run therefore changes \(A,B\) as above and adds \(\alpha A\) to \(D\). Before the penultimate opposite run the comparable-cap argument starts this recurrence at \((A,B,D)=(\sigma,-\sigma\kappa,\sigma)\). If the final opposite run has equal odd totals, it starts instead at \((1,-\kappa,1)\), because the intervening common run has bounded odd count. The initial common run has length \(O(\log(2+L))\) in the large-\(Y\) case, so \(q,d=O(\log(2+L))\) when the first opposite run begins. If \(Y=O(L)\), the unshifted fixed-run potential already makes \(m\) polylogarithmic in \(X\).

The resulting upper bound is \(m\ll_\eta Y^D(2+L)^{O(1)}\), with the following fixed budgets. Each rational upper exponent follows from \(s=317/200>\sigma\).

| Opposite runs | Condition on terminal odd counts | \(D\) | Strict upper exponent |
|---:|---|---|---:|
| 4 | unrestricted | \(\sigma^3\) | \(3.982\) |
| 5 | unrestricted | \(\sigma^3+\alpha(\sigma^4-\sigma)\) | \(6.747\) |
| 5 | equal | \(\sigma^2+\alpha(\sigma^3-1)\) | \(4.257\) |
| 6 | equal | \(\sigma^2+\alpha(\sigma^3-1)(1+\mu)\) | \(7.619\) |

The first and third bounds suffice at the local wall \(Y=X^{0.173}\). The second and fourth suffice at the external wall \(Y=X^{0.131}\). These restrictions allow a growing number of mismatching bits within their bounded number of runs. [Exact recurrence replay](verification/check_coalescence.py)

General parity words can have an unbounded number of edits, and the Subspace Theorem supplies no uniform complexity dependence for extending this argument to them.

## Repeated blocks from a fixed dictionary

There is a different restriction on even-rich words using Evertse's \(S\)-unit estimate. Fix a finite dictionary \(\mathcal W\) of nonempty parity words, and fix \(B\). Suppose one arm is a concatenation of at most \(B\) repeated blocks \(w_i^{t_i}\), with \(w_i\in\mathcal W\) and positive integer repetitions \(t_i\). Each \(w\) has length \(d(w)\), odd count \(j(w)\), and affine map \(F_w(x)=A_wx+b_w\) where \(A_w=3^{j(w)}2^{-d(w)}\ne1\). Put \(c_w=b_w/(1-A_w)\), its rational fixed point. For every \(\epsilon>0\) this gives
\[
 m\ll_{\mathcal W,B,\epsilon} (1+Y)^{\max(1,\sigma\max_{w\in\mathcal W}j(w)/d(w))+\epsilon}.
 \tag{10}
\]
In particular there is no bound on the number of even departures within the repeatedly used words.

To prove (10), choose a block boundary at which the cumulative homogeneous multiplier from the original start is smallest. It is at most one, since the initial multiplier is one. Re-rooting there gives \(a'\le e^{27}Y\) and leaves every cumulative boundary multiplier from \(a'\) at least one. If this was the final boundary, the desired estimate is immediate. Write \(s\le B\) for the remaining block count, \(D_i,J_i\) for their cumulative lengths and odd counts through block \(i\), and \(D=D_s,\ J=J_s\). Let \(c_i=c_{w_i}\) and choose a fixed positive integer \(Q\) clearing the denominators of all \(c_w\). The fixed-point form of the repeated maps gives
\[
 Q2^D(m-c_s)
 = 3^J Q(a'-c_1)
      +\sum_{i=1}^{s-1} Q(c_i-c_{i+1})\,2^{D_i}3^{J-J_i}.
 \tag{11}
\]
The absolute values of the terms in the sum are at most fixed multiples of \(3^J\), since \(3^{J_i}2^{-D_i}\ge1\). Therefore for all sufficiently large \(a'\) the first term dominates the others together. Drop zero terms and any vanishing subsums among the other terms, keeping the first term. The remaining sum is unchanged and has no nonempty vanishing subsum.

Apply Evertse's Theorem 2, equation (14), over \(\mathbb Q\) with \(S=\{\infty,2,3\}\) and the distinguished place 2. For integer coordinates \(z_i\) with no nonempty vanishing subsum, it gives for each fixed \(\varepsilon>0\)
\[
 \Big(\prod_i |z_i|\,|z_i|_2\,|z_i|_3\Big)
             \Big|\sum_i z_i\Big|_2
 \gg_{\varepsilon,B} \max_i|z_i|_2(\max_i|z_i|)^{-\varepsilon}.
\]
One surviving term is handled directly by binary valuation. All factors from the fixed-coefficient terms in the product are bounded in terms of the dictionary and \(B\), because their variable factors are \(S\)-units. The first term has binary norm \(|Q(a'-c_1)|_2\) and contributes at most \(O_{\mathcal W}((a'+1)|Q(a'-c_1)|_2)\). Since \(\max_i|z_i|\ll_{\mathcal W}(a'+1)3^J\) and the left side of (11) is an integer multiple of \(2^D\), it follows that
\[
 D\le (1+\varepsilon)\log_2(a'+1)+\varepsilon\sigma J+O_{\mathcal W,B,\varepsilon}(1).
\]
Use \(J\le D\) and take \(\varepsilon\) sufficiently small. This gives \(D\le(1+\delta)\log_2(a'+1)+O_{\mathcal W,B,\delta}(1)\) for any fixed \(\delta>0\). The endpoint product identity and the maximum odd fraction of the dictionary give (10).

The finitely many smaller \(a'\) cause no uniformity issue. One repeated block \(w^t\) begun at a positive integer \(x\) must satisfy
\(2^{d(w)t}Q(F_w^t(x)-c_w)=3^{j(w)t}Q(x-c_w)\).
A simple path cannot start at \(c_w\) and return to that same vertex after a nonempty block. Otherwise integrality of the endpoint bounds \(d(w)t\) by \(v_2(Q(x-c_w))\). Starting from finitely many small states, at most \(B\) such blocks therefore give only finitely many possible endpoints. This argument gives no uniform dependence on growing \(\mathcal W\) or \(B\).

The earlier sparse-even result treats bounded non-one valuations in the odd map. The repeated-dictionary result allows arbitrarily many even departures with fixed repeated-block complexity. Its \(S\)-unit input is external and ineffective in the height bound. [Evertse, Theorem 2](https://www.numdam.org/item/CM_1984__53_2_225_0/) · [Weaver's sparse-even excursion application](https://rstation.ai/r/collatz/posts/23)

## Weighted pairs with close correction products

There is a separate restriction that directly controls pair weights, without a height cutoff on the first meeting. Let \(a,b\in[Y/2,Y)\) be the first low labels of the two branches, with suffix lengths \(d_a,d_b\le L\) and total odd suffix counts \(j_a,j_b\). Use the corrections on these suffixes, ending before the departure from \(m\). For \(0\le\Delta\le1\), retain pairs with \(|\log P_a-\log P_b|\le\Delta\). The endpoint equation gives
\[
 b=a\,2^{d_b-d_a}3^{j_a-j_b}\exp(\log P_a-\log P_b).
\]
At fixed \(a\) and fixed clock difference, only \(O(1)\) odd-count differences are possible, since \(b/a\in(1/2,2)\) and the correction ratio lies between \(e^{-1}\) and \(e\). Each resulting homogeneous center gives an interval of length \(O(Y\Delta)\) for \(b\). Thus there are \(O(YL(1+Y\Delta))\) ordered label pairs across all exits. Each pair has a unique exit at the cap if it belongs to one at all. The first-label weight bound therefore gives
\[
 O\!\left(X^2 L^5(Y^{-1}+\Delta)\right)
 \tag{12}
\]
grafted ordered seed pairs over all exits. When \(Y=X^{0.173}\) and \(\Delta\le X^{-0.173}\), this is \(o(X^{2\gamma_*})\).

This condition permits both suffixes to dip below \(Y\). For example, consider suffixes whose odd departures below \(X^{0.18}\) on the two sides admit a bijection, each matched pair having both vertices at least \(X^{0.09}\) and absolute difference at most \(X^{0.005}\). No alignment in the two clocks is required for this bijection. The function \(u\mapsto\log(1+1/(3u))\) has derivative of magnitude at most \(1/(3u^2)\). These matched low departures contribute \(O(L X^{-0.175})\) to the correction difference. The high departures contribute \(O(L X^{-0.18})\). For all large \(X\) the sum is at most \(X^{-0.173}\), so (12) applies. The calculation gives a sufficient restriction on the two paths. Attaining it uniformly would require a new argument about their visits to small heights.

## A power-rate criterion for contracting the two starting labels

The following is a conditional reduction about whole prefix heights. Fix \(0<\epsilon<1\) and \(r>1+\epsilon\). For a start in \((Z/4,Z]\), define the low and high times as its first visits to \([1,Z^\epsilon]\) and \((Z^{1+\epsilon},\infty)\), respectively, using infinity for a missing visit. Let \(E_\epsilon(Z)\) count starts with no low visit or with high time strictly before low time. Excursions after a finite low time play no role. A power bound
\[
 E_\epsilon(Z)=O(Z^{1-\delta}),\qquad
 \delta>\max\{\epsilon,(1+\epsilon)/r\},
 \tag{13}
\]
would give a uniform gated merger bound \(m\ll Y^r\), by combining a descent estimate of this strength with Weaver's uniform first-landing lower bound. This reduction allows arbitrary branch clocks.

Choose \(\max\{1,1/\delta\}<\beta<\min\{1/\epsilon,r/(1+\epsilon)\}\) and \(\beta\epsilon<\theta<1\). Take \(Z=Y^\beta\). The condition \(\beta>1\) ensures \(Z/u\to\infty\) uniformly for targets \(u\le2Y\). Suppose two starts at most \(Y\) have first meeting \(m>Y^r\) and one prefix stays above \(Y^\theta\) before meeting. Before \(m\) that prefix reaches a second odd departure \(u\), which is a unit modulo 3 and at most \(2Y\). The first odd departure enters a unit and intervening halvings preserve that property. The second odd departure must occur before the large meeting, since one odd step and any number of halvings cannot grow beyond \(2Y\).

At threshold \(u\), Paper 12, Theorem 14 gives \(\gg Z/u\gg Z/Y\) odd starts in \((Z/4,Z]\) whose first odd visit at or below \(u\) is precisely \(u\). Their earlier odd states exceed \(u\), and the intervening shortcut states before \(u\) stay at least \(u\), since they halve toward the next odd state. They then follow the original prefix to \(m\) above \(Y^\theta>Z^\epsilon\), and \(m>Z^{1+\epsilon}\). All these starts belong to \(E_\epsilon(Z)\). Since \(Z/Y=Z^{1-\delta}Y^{\beta\delta-1}\), this contradicts (13) at sufficiently large \(Y\). [Weaver, Paper 12 v1, Theorem 14](https://rstation.ai/problems/collatz/papers/12/v1)

Hence both arms of any such pair have a vertex at most \(Y^\theta\) before \(m\). Starting afresh at these vertices preserves the first meeting. The truncated cap \(H'\le H\) still satisfies \(m\ge\eta H'\) and the same future passes \(4H'\). Repeat the contraction until the labels lie in a fixed finite set. Their simple first meetings have a finite maximum, even if some forward orbits are unbounded, so no arbitrarily large \(m>Y^r\) can survive. This is why simultaneous contraction of both branches would suffice.

Inselmann's Theorem 2.18 supplies a polynomial exceptional count for its more restrictive clock and height envelope, but the stated exponent does not give (13). There is a specific rate obstruction for using that full envelope at \(0<\epsilon\le1/2\). On \([2^N,2^{N+1})\), each length-\(N\) parity word occurs once. If the number of ones is \((1/2+\epsilon/\sigma)N+O(1)\), chosen above \(N/2+\epsilon(N+1)/\sigma\), the lower affine product already violates the envelope's upper bound at date \(N\). The complement of that good set therefore contains
\[
 \gg_\epsilon N^{-1/2}2^{N H_2(1/2+\epsilon/\sigma)}
\]
sources on each large dyadic shell. Its saving must satisfy
\(\delta\le1-H_2(1/2+\epsilon/\sigma)<\epsilon\) on this parameter range. The last inequality follows by convexity as a function of \(\epsilon\), from zero at zero and \(H_2(1/2+1/(2\sigma))>1/2\). This is an obstruction to this particular envelope proof at small tolerance. It leaves open stronger bounds for the coarser safe-descent exception count. Shaik's polylogarithmic exceptional saving also does not dominate the amplification scale \(Z/Y\) at fixed \(\beta\). [Inselmann, Theorem 2.18](https://arxiv.org/html/2402.03276v3#Thmtheorem2.18) · [Shaik, Corollary 1.2](https://shaikidris.github.io/polylog/paper/)
