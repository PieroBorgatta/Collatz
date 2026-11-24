# Atomic log-width curvature for trace payoffs

24 November 2026. The universal comparable-band optimum with a nonnegative trace payoff has a purely atomic second derivative in logarithmic width. The curvature has finite total variation on all positive widths in the uncapped problem. The conclusion also holds through the full range of widths below a fixed ordinary cap. It applies to the actual marked optimum profiles obtained by the trace-payoff transfer, including every nonnegative continuous payoff of at most linear growth. The argument uses only integrability of the payoff in the stationary model.
[Actual trace-payoff transfer](../TRACE_PAYOFF_ANTICHAINS_EN.md) ·
[The explicit raw curvature formula and octave jump](ATOMIC_BAND_CURVATURE_EN.md)

## Weighted backward charge

Write \(F_g(t)\) for the uncapped coefficient in the actual limit at \(R=e^t\), normalized by the fixed target factor \(y\Lambda\). In the Haar ternary model let \(\varphi(r)\) be the stationary trace. Set \(w_0=g(\varphi(r))\) at a unit root and \(G=\int_{\mathbb Z_3^\times}g(\varphi)\,d\lambda_3\). A legal proper inverse word \(w\) of odd depth \(j\) and valuation total \(D\) gives a unit source residue \(r_w\), inverse height multiplier \(a_w=2^D/3^j\), and weight
\[
 w_w=\frac{g(\varphi(r_w))}{a_w}.
\]
At any fixed bound \(a_w\le e^T\), the eligible number of words is finite almost surely by the geometric expected-count bound for homogeneous inverse words. There is no proper word with \(a_w=1\).

At logarithmic root height \(x\in[0,t)\), keep proper words with \(-x\le \ln a_w<t-x\). Let \(B^-\) be the optimal weighted antichain in the resulting proper subtree. The root contributes backward charge \(c=(w_0-B^-)_+\). Including intermediate nodes as weight zero if they are ineligible makes the usual bottom-up maximum valid on each finite trie. Its value at a node is the larger of its own eligible weight and the sum of its child values. The root charge is its own positive increment over the child sum. Summing those increments over a tree gives the full optimum.

Applying this telescoping inside each true-sink component of the stationary model gives the integral of local backward charges,
\[
 F_g(t)=\frac12\int_{\mathbb Z_3^\times}
                 \int_0^t c_r(x,t-x)\,dx\,d\lambda_3(r).                 \tag{1}
\]
Indeed a charge at a source of gain \(a_w^{-1}\) relative to its terminal band sink is multiplied by that gain in the component sum. The inverse-word Haar change of variable contributes \(3^{-j}\), so the gain-weighted factor becomes \(2^{-D}\). The height change preserves \(dx\). The sink's forward survival factor now completes the event that this word ends at the unique last band time of the fair forward valuation walk. Summing over all possible last band times pays total probability one. Nonnegativity allows that sum and the integrals to be interchanged. With an ordinary cap \(3bX\), the same walk calculation pays the forward cap probability \(P_b(x)\), and the proper-subtree search keeps only backward paths obeying the cap before reaching the root. This calculation takes place in the transferred model.
[Source-local change of variables](../adversarial/TRACE_PAYOFF_BAND_STRUCTURE_EN.md) ·
[Unweighted backward charge](../BACKWARD_CHARGE_EN.md) ·
[Capped backward charge](../CAPPED_CHARGE_EN.md)

## A variation bound for adding one candidate

Fix a finite candidate trie. In one family of weighted optima, the available nodes grow with a right allowance \(u\). Every node has a fixed nonnegative weight and is either always available, always absent, or opens once as \(u\) increases. Add one specified candidate \(w\) of weight \(W=w_w\) that was previously absent, with either permanent availability or an opening at its own threshold. This change affects only the path from \(w\) to the root.

At \(w\) the marginal gain of the extra candidate is the positive part of \(W\) minus the old child sum, multiplied by its availability indicator. The child sum is nondecreasing, so the marginal has range \([0,W]\) and variation at most \(2W\). If the candidate is always available the bound is \(W\). At each proper ancestor let \(A(u)\) be the old child sum and \(H(u)\) the marginal increase in that sum. Its own eligible weight \(V(u)\) is zero until opening, if there is an opening, and then fixed. The new marginal there is
\[
 \max(V,A+H)-\max(V,A)
       =(H-(V-A)_+)_+ .
\]
Clipping \((V-A)_+\) at \(W\) leaves the expression unchanged because \(0\le H\le W\). The clipped threshold is nonincreasing except for at most one upward jump and has variation at most \(3W\). Therefore each such ancestor increases the marginal's variation bound by at most \(3W\). At the root the increase in
\(d_r=\min(w_0,B^-)\) is \(\min(H,(w_0-A)_+)\). Its clipped threshold is monotone and adds at most \(W\). These estimates also hold for the decrease in root charge, since \(c=w_0-d_r\). For a word at odd depth \(j\) the resulting bound is \((3j+2)W\), or \((3j+3)W\) when the variation includes the extra boundary at \(u=0\) from extending the marginal by zero to \(u<0\). Removals are treated by taking the reverse difference. Several candidates sharing a single threshold can be added or removed in succession.

## The uncapped curvature

Fix \(T>0\). At almost every root only finitely many words can matter for \(0<t<T\). The lower logarithmic allowance \(x\) admits a left word at a positive threshold \(A_i=-\ln a_w\); the upper allowance \(u\) admits a right word at \(B_j=\ln a_w>0\). The proper deficit \(d_r(x,u)\) is a step function on this finite grid with \(d_r(0,0)=0\). Expand it in elementary indicators with coefficients
\[
 d_r(x,u)=\sum_i c_i\mathbf1_{x\ge A_i}
        +\sum_j d_j\mathbf1_{u\ge B_j}
        +\sum_{i,j}e_{ij}\mathbf1_{x\ge A_i}\mathbf1_{u\ge B_j}.
\]
The first two lists have total variation at most \(w_0\) each, by monotonicity. At fixed \(i\), the list \(e_{ij}\) gives the increments in \(u\) of the marginal when the left threshold crosses \(A_i\). The single-candidate bound and the triangle inequality give
\[
 \sum_{i,j}|e_{ij}|
      \le \sum_{w:\,a_w<1}(3|w|+2)w_w .
\]
Integrating each elementary indicator along \(u=t-x\) in (1) gives the positive part of \(t-A_i\), \(t-B_j\), or \(t-A_i-B_j\), respectively. Each contributes a second-derivative atom at its threshold, with its coefficient negated in the charge. All thresholds lie in the countable spectrum
\[
 \mathcal S=\{m\ln3-n\ln2:\ m,n\in\mathbb Z\}.
\]

The expected total variation bound is finite uniformly in \(T\). In fact the congruence change of variable gives, with \(F_j=3^j2^{-\sum_{i=1}^j E_i}\) for independent fair geometric valuations,
\[
 \int_{\mathbb Z_3^\times}
       \sum_{\substack{|w|=j\\a_w<1}}w_w\,d\lambda_3
   =G\,\Pr(F_j>1)\le G\,\rho_{\rm g}^j,\qquad
 \rho_{\rm g}=\frac{\sqrt3}{2\sqrt2-1}<1 .
\]
For this equality, the affine image of every unit source residue is an admissible Haar root in its one congruence class. All the intermediate forward residues from a unit source are units once the first valuation is applied. Combining the bounds shows that the averaged curvature is supported on \(\mathcal S\cap(0,\infty)\) and has total variation at most
\[
 G\left[1+\frac12\sum_{j\ge1}(3j+2)\rho_{\rm g}^j\right].
\]
This justifies the differentiation against test functions by an integrable bound, including the passage to all positive widths.
[Geometric expected-count bound and raw special case](ATOMIC_BAND_CURVATURE_EN.md)

## A fixed ordinary cap

Fix \(b>1\), let \(T=\ln b\) and consider \(0<t<T\). Write \(L_w=\max(0,\max_{w'\preceq w}\ln a_{w'})\). At a root of logarithmic height \(x\), the candidate \(w\) can be eligible only when \(x\ge-\ln a_w\) and \(x<T-L_w\), and when \(u\ge\ln a_w\). For almost every root the relevant words \(a_w\le b\) are finite. Thus each candidate can open once and close once as \(x\) increases, retaining its single opening condition in \(u\).

At fixed \(x\), extend the charge row \(u\mapsto c_r(x,u)\) by zero on \(u<0\). It is nonincreasing on \(u\ge0\) and takes values in \([0,w_0]\); its derivative in \(u\) has variation at most \(2w_0\). Extend the families of rows by zero outside \(0\le x\le T\). Their distributional derivatives in \(u\), viewed as signed measures indexed by \(x\), have variation in \(x\) bounded by
\[
 4w_0+2\sum_{w:\,a_w\le b}(3|w|+3)w_w .
\]
At each opening or closing this follows by applying the marginal bound including the boundary at \(u=0\). The two endpoint changes cost at most \(4w_0\).

The cap factor \(P_b(x)=\Pr(M\le T-x)\) is monotone with variation at most one. Here \(M=\sup_{j\ge0}\ln F_j\) is attained at a finite clock almost surely, so its law is concentrated on a countable set. Multiplying the measure-valued rows by \(P_b(x)\) adds variation at most \(2w_0\). It keeps their \(x\) and \(u\) derivatives purely atomic on their respective grids, including the countably many jumps of the cap factor. More formally the mixed derivative of \(P_b(x)c_r(x,u)\) is a finite signed measure on \((x,u)\) supported on its jump pairs. Pushing it forward under \((x,u)\mapsto x+u\) gives the second derivative of the corresponding integral from (1). This follows by applying the mixed derivative to a test function of \(x+u\), whose mixed partial is its second derivative.

The expected bound is again finite, now using
\[
 \int\sum_{\substack{|w|=j\\a_w\le b}}w_w\,d\lambda_3
    =G\,\Pr(F_j\ge 1/b)\le G b^{1/2}\rho_{\rm g}^j.
\]
The capped curvature is therefore purely atomic with finite total variation on \((0,T)\). The \(x\)-grid comes from the lower height tests, the upper cap tests, and the forward cap factor. The \(u\)-grid comes from the upper band tests. Thus the atom locations lie in \(\mathcal S\cup(T+\mathcal S)\). The proof establishes the form and variation of the curvature measure. Its individual atoms for a general trace payoff may require separate analysis.
[Pure-step cap distribution in the raw case](ATOMIC_BAND_CURVATURE_EN.md)

This is a paper deduction from the actual trace-payoff transfer and the weighted stationary inverse model. The tree argument does not require a full-band first moment for the actual integer trace.

## Exact formula and dyadic sign without a cap

There is also a weighted version of the two-slice formula for the height of each atom. At \(t>0\), let \(\Delta^g_{a,e^ta}(r)\) be the mixed increment of the rooted inverse optimum when adding the two endpoint sets \(a_w=a\) and \(a_w=e^ta\) to the middle \(a<a_w<e^ta\). Use the same weights \(w_w\) and allow the empty word with \(a_w=1\) and root weight \(w_0\). Let \(q_R(z)\) be the probability that the fair valuation walk from \(z\) never returns to \([1,R)\) at a positive time. Then
\[
 F_g''\{t\}=\frac12\int_{\mathbb Z_3^\times}
       \sum_{a\in[e^{-t},1]}q_{e^t}(1/a)
              \Delta^g_{a,e^ta}(r)\,d\lambda_3(r),                     \tag{2}
\]
with the sum over possible inverse multipliers. The bound
\(\lvert\Delta^g_{a,e^ta}\rvert\le\sum_{a_w=a}w_w\) follows from monotonicity and the loss bound on deleting candidates. The expected sum of those weights over all \(a\) is at most \(G\sum_{j\ge0}\Pr(F_j\ge1)\), hence is finite.

For the two thin endpoint slices of width \(\epsilon\), delete endpoint vertices more than \(L\) odd departures from their true union-band sink. The model's source-local change of variable bounds their weighted cost by
\[
 O_t\!\left(G\epsilon\sum_{j>L}\Pr(F_j\ge e^{-t-1})\right)
 =O_t(G\epsilon\rho_{\rm g}^L).
\]
This uses the total length \(2\epsilon\) of those slices and the gain requirement for a later visit to the union. For either of the two endpoints retained after deletion, the valuation total as well as its depth is bounded. A pair of those multipliers can occur in the opposite slices for arbitrarily small \(\epsilon\) only when their ratio is exactly \(e^t\). At a tied pair the relevant roots have height \(e^\xi/a\), \(0<\xi<\epsilon\). Their sink factor tends to \(q_{e^t}(1/a)\), since no proper forward gain equals either endpoint multiplier, by prime factorization. Finite forward truncation proves this first for a bounded number of times, and the uniform geometric late-return bound removes that truncation. At almost every ternary root the buffered candidate list is finite, so each tied mixed increment converges to its exact endpoint value. The endpoint weights give the same integrable majorant as above. Integrating in \(\xi\) and taking \(L\to\infty\) proves (2) by the two-slice argument. The normalized symmetric second difference gives exactly the atom because the curvature is a locally finite measure.

When \(t=k\ln2\), \(k\) a positive integer, the endpoint words in distinct sets have the same odd depth. Thus every pair across the two sets is incomparable. The mixed increment of the optimum is nonnegative for such pairs, by the rooted-tree convex maximum rule, independently of the nonnegative weights. It follows from (2) that every dyadic log width has nonnegative curvature mass for every transferred payoff covered here.
[Raw two-slice formula and the incomparable-pair rule](../adversarial/LOG_BAND_OPTIMUM_NONCONCAVITY_EN.md) ·
[Weighted source-local cost](../adversarial/TRACE_PAYOFF_BAND_STRUCTURE_EN.md)

## Finite-depth approximation in variation

For any fixed \(T\), restrict the backward charges to inverse words of odd depth at most \(N\). For almost every root these give the true charge and curvature on \(0<t<T\) for all sufficiently large \(N\), by the word-count bound. Differences of the local curvature measures are bounded by twice the corresponding integrable variation majorants above. Thus the averaged finite-depth curvature converges in total variation on this interval. This applies with or without a fixed cap.

An exponential rate follows if \(g(\varphi)\in L^p\) on the units for any \(p>1\). Let \(\alpha=1-1/p\) and \(h=-\ln\rho_{\rm g}>0\). A difference is possible only on the event that some legal word of depth \(>N\) has \(a_w\le e^T\), of Haar measure \(O_T(\rho_{\rm g}^N)\). In the capped case use \(T=\ln b\) for this event. By Hölder, the contribution of the root term on this event is at most \(O_{T,p}(\|g(\varphi)\|_p\rho_{\rm g}^{\alpha N})\). For words at depth \(j\), the Haar \(L^p\) norm of the weight extended by zero outside its domain is \(a_w^{-1}3^{-j/p}\|g(\varphi)\|_p\). Summing these norms over all valuation words at that depth gives exactly \(3^{\alpha j}\|g(\varphi)\|_p\). Use Hölder and this bound for \(j\le hN/(2\ln 3)\), then use the unrestricted expected weighted bound \(G e^{T/2}\rho_{\rm g}^j\) for the remaining terms. The sum is bounded by
\[
 O_{T,p}\!\left(
   (1+N)^2\|g(\varphi)\|_p
      \exp\{-N\min(\alpha h/2,h^2/(2\ln3))\}
          \right).
\]
The assumed \(L^p\) condition follows for at-most-linear payoffs from the stationary density bound for \(1<p<2\). At each fixed depth and width range there are only finitely many relevant valuation words. Approximating their payoff weights by a finite ternary function in \(L^1\) then converges in variation, since the step grid is fixed and each finite optimum is a continuous Lipschitz function of the weights. The capped forward mask is unchanged in that approximation.
[Stationary density regularity](https://doi.org/10.5281/zenodo.23377671)

## Endpoint slopes and net curvature

For the uncapped profiles of at-most-linear payoffs, \(F_g\) is nondecreasing and \(G/2\)-Lipschitz. Compare the two bands within their common true-sink model. Adding a source slice increases the optimum by at most its total payoff weight, which is \(G/2\) times its logarithmic width by the source-local change of variable. Also \(F_g\) is bounded, because the unit trace floor and the linear growth of \(g\) bound the payoff by a constant times the harmonic payoff. A full-band harmonic antichain has at most the mass of the full high exit cut.

At almost every ternary root no proper candidate is eligible for all sufficiently small \(t\), since finitely many words have \(a_w\le2\) and none of the proper words has \(a_w=1\). Dividing (1) by \(t\) and using \(c_r\le w_0\) gives the initial right slope \(G/2\). Finite total variation of the slopes ensures a derivative limit at infinity; boundedness and monotonicity force that limit to be zero. In particular the global signed curvature has total mass \(-G/2\). The capped initial slope is \((G/2)\Pr(M<\ln b)\), because the right limit of the cap mask at \(x=0\) uses the strict inequality.
[Harmonic saturation and payoff limit](../TRACE_PAYOFF_ANTICHAINS_EN.md)

## Exact finite replay

An independent arithmetic check used 500 fixed-seed finite weighted trees, including coincident thresholds and zero weights. It compared direct root charges before and after adding a candidate, then compared the exact rational height integral to the reconstruction from the mixed-step coefficients at 19 widths in both the capped and uncapped models. Both normal and optimized Python completed with identical output. The source SHA-256 is `b3a244362e378f992f852c6345476092473822ad47ee7c26c1fb708fb90ee221`. This checks the finite step algebra used in the proof.
[Exact finite weighted step-grid replay](verification/check_weighted_curvature_grid.py)

## An explicit octave jump with a small harmonic reward

For \(g_\theta(t)=1+\theta t\), the root-71 shape yields an explicit positive octave atom throughout
\[
 0\le\theta\le\frac{13}{8192\cdot3^8},\qquad
 F_{g_\theta}''\{\ln2\}\ \ge\ \frac{13}{262144\cdot3^7}.
\]
Use the certified ternary set of Haar measure at least \(3/(8\cdot3^8)\) for the root-71 shape. Its tied multipliers at width two are \(a=64/81\) (source 55) and \(2a=128/81\) (source 109). The middle candidates are the chain at 71, 83, 73 and 97. The two-source improvement compares 55, which passes through 83 and is comparable to that middle chain, with 109 in the other branch. The middle raw value is 1, that with the lower endpoint is \(81/64\), that with the upper endpoint is \(243/256+81/128\), and that with both is \(81/64+81/128\). Thus the local raw mixed increment is \(13/256\).

Intersect the certified set with \(s(r)\le8\cdot3^8\). Since \(\int s\,d\lambda_3=1\), at most \(1/(8\cdot3^8)\) of its Haar measure is lost. For any of the four subproblems the added harmonic reward is nonnegative and at most \(\theta s(r)\), by the harmonic prefix-free bound. Thus the local mixed increment decreases by at most \(2\theta s(r)\), leaving at least \(13/512\) in the displayed range. At the tied height \(1/a=81/64\), choosing first valuation four brings the forward walk below \(1/4\). The probability of thereafter staying below one is at least \(3/4\) by the mean-one maximum bound, so \(q_2(1/a)\ge3/64\). Every other term at the dyadic width in (2) is nonnegative. Integrating the witness with its odd factor \(1/2\) gives the bound.
[Root-71 exact finite shape and ternary ball](ATOMIC_BAND_CURVATURE_EN.md) ·
[Earlier small-reward octave witness](../adversarial/TRACE_PAYOFF_BAND_STRUCTURE_EN.md)

## The cap at a fixed multiple of the band edge

There is also a global atomic curvature theorem along the family with ordinary cap \(3cRX\) and band \([X,RX)\) for any fixed \(c\ge1\). Write \(\widetilde F_{g,c}(t)=\Xi_g(e^t;ce^t)\). At logarithmic source position \(x\) put \(u=t-x\). A backward word meets the upper band test and the ordinary cap when
\[
 u\ge \max(0,\ln a_w,L_w-\ln c),
 \qquad L_w=\max(0,\max_{w'\preceq w}\ln a_{w'}),
\]
apart from null boundaries. Its other height test is \(x\ge-\ln a_w\). In the backward-charge integral the forward survival factor is \(P_c(u)=\Pr(M\le u+\ln c)\), because the future path from the charge vertex must stay below the ordinary cap. This factor follows from the same change of variables from true-sink components as in (1).

At fixed \(x\) the charge subject to the candidate thresholds above is nonincreasing in \(u\ge0\) and takes values in \([0,w_0]\). Multiplying by \(P_c(u)\) and extending by zero below zero gives a row with derivative variation at most \(3w_0\). As \(x\) increases, only words with \(a_w<1\) open, each once. The candidate-specific opening threshold in \(u\) is allowed in the single-candidate bound. Multiplying a candidate marginal by \(P_c(u)\) adds at most its supremum \(w_w\) to its variation. Thus the expected total variation across the changes of the derivative rows is bounded by
\[
 \int\sum_{a_w<1}(3|w|+4)w_w\,d\lambda_3,
\]
finite uniformly in \(t\), together with a finite root boundary contribution. The cap function has an atomic derivative since the fair log-walk maximum \(M\) is attained at a finite time almost surely. Restricting at first to a fixed range of \(t\) makes each word grid locally finite almost surely. Pushing the mixed derivative forward by \((x,u)\mapsto x+u\) proves that \(\widetilde F_{g,c}''\) is purely atomic with finite total variation on the full positive half-line, supported on \(\mathcal S\cup(-\ln(c)+\mathcal S)\).

The initial right slope is \(G\Pr(M\le\ln c)/2\) by local finiteness and right continuity. At \(c=1\) this is \(Gq(1)/2\), since no positive clock has log gain zero. The curve is nondecreasing and bounded for at-most-linear payoffs, by the harmonic budget, so its limiting slope at infinity is zero. Its global signed curvature therefore has mass \(-G\Pr(M\le\ln c)/2\).
[Band-edge cap and sharp harmonic saturation](SATURATED_SINK_LAW_EN.md)
