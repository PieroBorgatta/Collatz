# Proofs for the capped rich-pair count

Use the shortcut map \(T\) and the cutoff \(X\) in the main note. A predecessor segment of an exit-tree vertex, or a segment through its first visit to a fixed target, is an injective finite positive path. Write \(P(u,y)\) for the product of \(1+1/(3a)\) over its odd departures \(a\). If the path from \(u\) to \(y\) takes \(d\) shortcut ticks and has \(j\) odd departures, then
\[
 y=3^j 2^{-d}uP(u,y),\qquad 1\le P(u,y)\le e^{27}.
\]
Multiplication of the shortcut step identities gives the equality. The upper bound follows from the finite injective reciprocal budget in v7. That result applies to paths with even endpoints as well. The square-root predecessor estimate has a separate Lean declaration below. The marked strengthening, stopped flow and pair estimates are paper deductions. [Local Lean reciprocal-budget declaration](../../lean/CollatzShadowing/OrbitReciprocal.lean#L475) · [Published reciprocal budget and correction envelope](https://doi.org/10.5281/zenodo.24284425)

## Predecessor bound

Let \(N=\lfloor X\rfloor\) and \(J=\lfloor N/2\rfloor\). Reverse edges are \(E(p)=2p\) and \(O(p)=(2p-1)/3\), the latter available at \(p\equiv2\pmod3\). An \(O\)-edge is low exactly when \(p\le J\). Temporarily suppress all low \(O\)-edges. There is at most one free continuation at each vertex, \(E\) for \(p\le J\) and \(O\) for \(p>J\) if integral. The free trunk first doubles until it reaches \(p>J\) or stops. Every inverse odd step thereafter stays at or above \(A=(2J+1)/3\), as does every following even step.

To bound the free clock, consider the real partial map defined by \(E\) on \([A,J]\) and \(O\) on \([J+1,N]\). It is injective and maps to \([A,N]\) for large \(N\). The two images are disjoint since \(2A>(2N-1)/3\). For \(n\) ticks the map has at most \(n+1\) nonempty real itinerary intervals. Indeed the previous image intervals are pairwise disjoint, and at most one can split when intersected with the two new domains across the single gap. Trimming or removing the other intervals does not increase their number.

On an actual integer itinerary of length \(n\) in this interval, if \(j\) steps are odd,
\[
 3^j \ge 2^n(A/N)\exp(-n/(3A)).
\]
This follows from the product identity and \(P\le\exp(n/(3A))\) for these heights. For \(n=\lceil2\log_2 N\rceil\) the right side exceeds \(N\) for large \(N\). The starting integer of each such word lies in a single residue class modulo \(3^j\), from the affine formula after \(n\) inverse steps. Thus the word admits at most one starting integer in \([A,N]\). A simple free trunk of length \(\ell\ge n\) within \([A,N]\) has \(\ell-n+1\) distinct starts for its \(n\)-tick windows, so \(\ell\le2n\). The initial doubling part adds \(O(1+\log X)\) ticks. The constant extends over the remaining bounded range of \(X\) by finiteness. This clock bound uses the whole available exit tree.

The integer-cap clock is also checked in Lean. The declaration \( \texttt{simple\_free\_trunk\_length\_le\_log} \) gives at most \(3\lfloor\log_2 N\rfloor+9\) steps for a simple path with these two uncounted transitions, for \(N\ge16\). It uses rational affine interval iterations, the same ternary congruence and sliding-window count, and a rational correction bound with window size \(\lfloor\log_2 N\rfloor+4\). The passage from these free trunks to the weighted predecessor count is the separate argument below. [Checked free-trunk clock](verification/R4IntervalCells.lean)

For a fixed \(0<s\le1/2\) let \(f_s(y)=(X/y)^s\). Compress a free trunk by listing only the children reached from it by one low \(O\)-edge. Initially the branchpoints are \(2^i y\) with \(i\) in one parity class, since multiplication by 2 swaps the nonzero classes modulo 3. If a final doubling vertex \(p\le J\) has residue 2, the free successor \(2p>J\) has residue 1 and the trunk stops there. Otherwise the entered high part has at most one later low branchpoint \(q\). Such a \(q\) satisfies \(A\le q\le J\) and \(q\equiv2\pmod3\), so \(2q>J\) has residue 1 and stops the trunk. The next absent initial branchpoint would have been \(2p\). The inequality \(q\ge p/2\) bounds its weight by the unused geometric tail.
\[
 f_s(q)\le 4^s f_s(2p)\le \frac{f_s(2p)}{1-4^{-s}}.
\]
If the initial \(y>J\), a possible late branchpoint has \(q\ge y/3\) and \(f_s(q)\le3^s f_s(y)\le f_s(y)/(1-4^{-s})\). If \(3\mid y\), no low edge occurs on its free trunk.

For each compressed child \(u=O(q)\), the exact odd step gives
\[
 \frac{f_s(u)}{P(u,y)^s}
 = \frac{(3/2)^s f_s(q)}{P(q,y)^s}
 \le (3/2)^s f_s(q).
\]
The total on the left is therefore at most \(K_s f_s(y)\), with
\[
 K_s=\frac{(3/2)^s}{1-4^{-s}}.
\]
The correction products telescope along compressed edges. Accordingly the sum of \(f_s(u)/P(u,y)^s\) over the endpoints of the \(k\)-th low edges is at most \(K_s^k f_s(y)\), counting the root at generation zero. Since \(f_s\ge1\) and \(P\le e^{27}\), the same generation has cardinality at most \(e^{27s} K_s^k f_s(y)\). Every predecessor at low count \(k\) lies on the free trunk from its generation-\(k\) endpoint. Summing over the generations and using the uniform free clock gives
\[
 N_X(y;k)\le C_s(1+\log X)(X/y)^s K_s^k .
\]
At \(s=1/2\), \(K_s=\sqrt6\), which gives the proposed unclocked bound.

The Lean declaration \( \texttt{card\_predecessorsAtMost\_le} \) checks the square-root bound for all integer caps, with the explicit right side
\[
 2\bigl(3\lfloor\log_2 N\rfloor+10\bigr)\sqrt{\exp(27)}\sqrt{N/y}\,(\sqrt 6)^k.
\]
It assumes \(1\le y\le N\) and that some forward iterate of \(y\) exceeds \(N\), as occurs for every vertex in an exit tree. A separate equivalence identifies its finite predecessor set with actual capped forward paths and the low-departure count. For real \(X\) use \(N=\lfloor X\rfloor\), which leaves all integer membership tests unchanged, and enlarge the displayed right side by using \(X\). [Checked predecessor bound](verification/R4PredecessorBound.lean) · [Checked physical count convention](verification/R4ExitCompression.lean)

## Residue weights improve the low-count bounds

For unit residues modulo 3 use \(c(2)=1\) and \(c(1)=2^{-s}\). Assign weight zero to class 0 when propagating towards another low edge. Such an endpoint has no further odd predecessors, and its free trunk is still included in the final count. Every compressed low child is at height at most \((2J-1)/3<N/3\). Write
\[
 c=2^{-s},\qquad z=4^{-s},\qquad \ell=(3/4)^s .
\]

Consider a trunk rooted at a unit \(y\le N/3\). If it has any initial low branchpoints through dyadic doubling, the first is \(q_0=y\) in class 2 and \(q_0=2y\) in class 1. Thus \(f_s(q_0)=c(y\bmod3)f_s(y)\). The ensuing initial branchpoints are \(q_i=4^i q_0\). Their odd children's residues rotate as \(1,2,0\) because the branchpoints rotate as \(2,8,5\bmod9\). Up to the common factor \((3/2)^s\), the marked row sum divided by the weight at \(y\) is bounded by the sum of the rotation \((c,1,0)\) with geometric weights \(z^i\). This uses the same factor \(P^{-s}\) as in the unmarked row.

If there are \(n\ge1\) initial branchpoints and a late branchpoint \(q\), the final initial doubling vertex is twice \(q_{n-1}\) and at most \(J\). So \(q_{n-1}\le N/4\) and \(q\ge N/3\). The late branchpoint contributes at most \(\ell z^{n-1}\) in these units. If the last initial low child is \(u=(2q_{n-1}-1)/3\) in class 2, the first high vertex is \(4q_{n-1}\) and its odd child is \(4u+1\) in class 0. From that child the free continuation only doubles, ending without a late branchpoint. Hence the last initial mark must be \(c\) or \(0\) when the late term occurs. With no initial branchpoint, \(q\ge N/3\ge y\) and its normalized contribution is at most \(1/c=2^s\).

For \(n=3t+d\) with \(d=1,2,3\), the sum through \(n\) with the late term is a convex combination of the infinite rotation sum and the sum through \(d\) with the late term. The weights of the combination are \(1-z^{3t}\) and \(z^{3t}\). The largest infinite numerator is \(c+z\), since \(c(1+z)>1\) for \(0<s\le1/2\) and the other numerators are \(1+cz^2\) and \(cz+z^2\). With the last-mark restriction, the largest one-, two- and three-term sums including their late term are respectively \(c+\ell\), \(1+\ell z\), and \(c+z+\ell z^2\). Without a late term the infinite sum bounds every truncated rotation. Thus one can use
\[
 K_s^\dagger=(3/2)^s
 \max\left\{ 2^s,\frac{c+z}{1-z^3},c+\ell,1+\ell z,c+z+\ell z^2\right\}.
\]

For an arbitrary root \(y\le X\), use the original unmarked row for the first compressed step. All later continuing unit parents lie below \(N/3\) and satisfy the marked bound with \(K_s^\dagger\). For each final generation, use the unmarked row again to include terminal class-zero children as well as any unit children. A unit's mark is at least \(2^{-s}\), and the correction products telescope as above. These first and last rows cost a constant depending only on \(s\). Since \(K_s^\dagger>1\), summing the generations and their free trunks gives
\[
 N_X(y;k)\le C_s^\dagger(1+\log X)(X/y)^s(K_s^\dagger)^k.
\]

The strict rational bounds below suffice for the improvements used here. For each row write \(s=p/q\), take \(D=10^6\), and bracket \(c\) between \(A_0/D\) and \((A_0+1)/D\). Bound \(\ell<B_0/D\) and \((3/2)^s<C_0/D\). These inequalities follow by raising the rational quantities to \(q\) and comparing with \(2^{-p},(3/4)^p,(3/2)^p\), respectively. Substitute the upper endpoints in the maximum except in \(1/c\), where the lower endpoint supplies the upper bound.

| \(s\) | \(A_0\) | \(B_0\) | \(C_0\) | Strict upper bound for \(K_s^\dagger\) |
|---|---:|---:|---:|---:|
| \(3/20\) | 901250 | 957766 | 1062708 | \(4\) |
| \(1/2\) | 707106 | 866026 | 1224745 | \(193/100\) |
| \(2/5\) | 757858 | 891302 | 1176080 | \(97/50\) |

The exponent comparisons involving the last row use
\((97/50)^{23}<2^{22}\), \((97/50)^{245}<2^{236}\), and \((97/50)^{35}<2^{34}\). These are exact rational inequalities.

## Capped starts from the Krasikov rows

For a fixed nonperiodic class-two unit \(a\), the certified Krasikov rows retain inverse arms to \(4z\) through \(2z\), to \((4z-2)/3\) through \((2z-1)/3\) when \(z\equiv2\pmod9\), and directly to \((2z-1)/3\) when \(z\equiv8\pmod9\). The endpoint classes remain 2 modulo 3. For the homogeneous forward gain \(g\) on a retained arm \(z\leftarrow v\), assign certified weight \(w\le g^\gamma\) and normalize the row by \(Z(z)=\sum_v w(z,v)c(v)\). The exact replay gives \(Z(z)\ge\rho c(z)\) with fixed \(\rho>1\), using the minimum over the three possible finer lifts for each side arm. Complete rows are checked numerically with exact integer arithmetic. [Krasikov and Lagarias, Proposition 2.1](https://arxiv.org/abs/math/0205002) · [Stopped flow and height localization](../post_v7_research_2026-11-22/KRASIKOV_EXIT_CUT_EN.md)

With \(B=\max c/\min c\), the weight at an endpoint \(v\) after \(n\) arms is at most \(B\rho^{-n}(a/v)^\gamma\), by telescoping the row coefficients and using the positive correction product. This also holds at an intermediate vertex in arm \(n\), given that vertex the weight of the child endpoint, since its height is no larger. The height along arm \(n\) is at most \(4^n a\). Thus the capacity also has the bound \(B(a/v)^{\gamma_*}\) with
\[
 \gamma_*=\gamma+\frac{\ln\rho}{\ln4}.
\]

Stop at the first inverse shortcut vertex above \(H=X/2\). These leaves are distinct, in \((X/2,X]\), and all preceding vertices have height at most \(X/2\). Any inverse edge increases by at most a factor of two, so the leaves lie within \(X\). Nonperiodicity ensures that vertices have a unique inverse position. The stopped tree is finite, its interior has no dead ends, and its leaf weights sum to one. The weight that could exit after \(2n\) shortcut ticks is bounded by the weight at full arm \(n\) endpoints still below \(H\), at most
\[
 B\rho^{-n} a^\gamma \sum_{1\le v\le H}v^{-\gamma}
 \le B\rho^{-n} a^\gamma H^{1-\gamma}/(1-\gamma).
\]
Choose \(n=O_a(1+\log X)\) so this is at most one half. The resulting short leaves number at least \((H/a)^{\gamma_*}/(2B)\). Their forward routes to \(a\) stay within \(X\). Both the accumulated clock and the height bound concern the expanded shortcut tree.

A unit root of class one can be reached in one more step by starting the construction at \(2a\). For any fixed periodic unit target \(b\), a nonperiodic class-two predecessor can be chosen as \(2^t b\) above the maximum height of the fixed cycle, increasing \(t\) once if its class requires it. This appends a fixed chain of halvings. A prior path to the new root cannot contain a later vertex of the chain, since that would make the new root periodic. In particular target 5 is a nonperiodic class-two root even though it converges to 1.

The level-11 certificate at \(841/1000\) already suffices for the requested lower exponent \(42/25\). Independently replayed at level 14, the certificate at \(109/125\) has \(1,594,323\) rows, \(B=5666911581/16777216<338\) and \(\rho-1=45790625754127/996774414475329536\), giving \(2\gamma_*=1.744066\ldots\). From `lean/` the exact replays are

```sh
python3 -OB ../notes/post_v7_research_2026-11-22/literature/verification/check_kl_feasibility.py --level 11 --numerator 841 --denominator 1000 --certificate ../work/post_v7_research_2026-11-22/literature/kl_level11_0841_weights.bin
python3 -OB ../notes/post_v7_research_2026-11-22/literature/verification/check_kl_feasibility.py --level 14 --numerator 872 --denominator 1000 --certificate ../work/post_v7_research_2026-11-22/literature/kl_level14_872_1000_weights.bin
```

The same deductions apply at the larger exponents supplied by the local replays through level 20. Their row counts, checked constants and reproduction commands are recorded separately. All subsequent appearances of \(\gamma_*\) use the exponent and strict slack of the selected certificate. [Local row replays through level 20](KL_LEVEL18_EN.md)

Strict slack in a supplied coefficient vector is convenient but can also be supplied by lowering the exponent. Suppose positive periodic coefficients \(c\) satisfy a feasible row \(\sum_v g(z,v)^\gamma c(v)\ge c(z)\) at every retained state \(z\). Fix \(0<\theta<1\), and put \(\widetilde c=c^\theta\), \(\widetilde\gamma=\theta\gamma\). Then
\[
 \sum_v g(z,v)^{\widetilde\gamma}\widetilde c(v)
 \ge \left(\sum_v g(z,v)^\gamma c(v)\right)^\theta
 \ge \widetilde c(z).
\]
The first inequality is strict when two positive arms are present, by the strict subadditivity of \(x^\theta\). The finitely many residue lifts and gain types give a common normalized factor \(\widetilde\rho>1\) at such rows. The only one-arm states have \(z\equiv5\pmod9\), and their sole arm ends at \(4z\equiv2\pmod9\), a two-arm state. Consequently an \(n\)-arm path spends at least \(\lfloor n/2\rfloor\) departures at two-arm rows. After row normalization the capacity bound becomes \(B^\theta\widetilde\rho^{-\lfloor n/2\rfloor}(a/v)^{\widetilde\gamma}\). The same stopping argument now gives \(\Omega_a(X^{\widetilde\gamma})\) upper-band leaves in \(O_a(\log X)\) shortcut ticks. This deduction requires feasibility at the larger exponent and accounts for the clock separately from a capped predecessor census.

## Separate subtraction costs and a fixed meeting

Suppose a positive orbit is unbounded. It eventually has an odd departure because successive halvings alone cannot continue. Its next vertex \(b\) is a unit and has an unbounded future. Fix that \(b\). For \(X\) sufficiently large, the short stopped leaves at \(b\) or \(2b\) belong to a single first-exit tree. Their entire paths to \(b\) stay within \(X\), and the first exit from \(b\) is followed at some finite time by a state strictly above \(4X\), allowing all interim reentries. Two distinct leaves have a unique first meeting \(m\) by the time they get to \(b\). Their local clocks are \(O_b(1+\log X)\) and eventually at most \(L\), regardless of the time spent on the shared tail.

Let \(D=O_b(1+\log X)\) be the local clock on this selected family. To bound pairs lost by one poor arm, choose the other seed from at most \(X\) possibilities and one of its at most \(D+1\) ancestors before or at \(b\). A branch with \(k\le\lfloor h/8\rfloor\) has at most \(N_X(m;\lfloor h/8\rfloor)\) candidate starts. By the square-root bound and \(m\ge1\), the ordered loss, including both orientations, is
\[
 O_b\big((1+h)^2 X^{3/2+(\log_2 6)/16}\big).
\]
The exponent is \(1.661561\ldots\). Using the marked estimate at \(s=3/20\) with \(K_s^\dagger<4\) improves it to \(7/5\).

For the distinct small-total loss, sum over all \(m\le X\) and the possible first-arm counts \(j=0,\ldots,q\), where \(q=\lfloor h/2\rfloor\). Bounding one count by \(j\) and the other by \(q-j\) gives
\[
 \sum_{m\le X}\sum_{j=0}^{q}N_X(m;j)N_X(m;q-j)
 \le C(1+h)^2(q+1)X(\sqrt6)^q \sum_{m\le X}m^{-1}
 =O\big((1+h)^4 X^{1+(\log_2 6)/4}\big).
\]
This exponent is \(1.646241\ldots\). Using the marked estimate at \(s=1/2\) improves it to \(1+\tfrac12\log_2(193/100)<3/2\). These bounds overcount the respective bad sets. Each is of smaller order than \(X^{42/25}\) and in particular than \(X^{2\gamma_*}\). Subtracting them from the ordered count of the selected leaves proves the lower implication with \(c_b>0\) uniform in \(X\). The same loss exponents apply over all exits together when the chosen other seed is followed for at most \(L\) ticks instead of \(D\), at the cost of one extra power of \(1+h\) in the poor-arm estimate.

In fact one can require the same fixed meeting for all the constructed pairs. Choose \(m=2^j b\equiv2\pmod9\) with \(0\le j\le5\), possible since 2 generates the units modulo 9. The fixed class-two roots
\[
 U=4m,\qquad V=(4m-2)/3
\]
enter \(m\) via different immediate predecessors, \(2m\) and \((2m-1)/3\). Their capped stopped antichains each have cardinality \(\Omega_b(X^{\gamma_*})\), and distinct inverse subtrees ensure that all cross pairs first meet at \(m\). Discarding starts with low count at most \(\lfloor h/4\rfloor\) on each arm costs \(O_b((1+h)X^{1/2+(\log_2 6)/8})\) starts, with exponent \(0.823121\ldots<21/25\). Both individual counts then exceed \(\lfloor h/4\rfloor\), which implies the original two tests. The marked estimate at \(s=2/5\) allows individual low counts exceeding \(\lfloor 0.46h\rfloor\) at exponent \(21/25\), or \(\lfloor 0.49h\rfloor\) at exponent \(109/125\). For example the former comparison reads \(2/5+(23/50)\log_2(97/50)<21/25\).

The cross pairs belong to the single admissible exit reached from \(b\). Taking \(m=20\), \(U=80\), \(V=26\) gives the same local abundance and clocks for the common convergent target \(20\to10\to5\). The suffix after 5 has peak 8. At large caps this construction concerns capped pairs leading to a common target.

## High meetings and bounds on their pair weights

Both rich branches must enter \(m\) through different
children. Once \(h\ge8\), this excludes \(m\equiv5\bmod9\),
since its odd child is a multiple of three, so that entire
arm has at most one odd departure. If \(m>X/16\), it also
excludes \(m\equiv8\bmod9\). On the even arm the first
two inverse states must be \(2m,4m\). The odd child of
\(4m\) is a multiple of three, while the even child \(8m\)
has residue one modulo three. Its only possible child
would be \(16m>X\). Thus this arm also has at most one
odd departure. These restrictions leave the high CRT class
\(m\equiv2\bmod9\), and they do not change the support exponent.

Write \(a=\log_2 3\), \(H_2\) for binary entropy, and \(\alpha=aH_2(1/a)=1.505644\ldots\). If \(m\ge\eta X\) supports a retained pair, one of its two branches has more than \(h/4\) low odd departures. Stop that inverse word at its \(r\)-th total odd step, with \(r=\lceil h/4\rceil\), at a vertex \(u\le X\). Its length \(d\) obeys
\[
 2^d=3^r(u/m)P(u,m)\le 3^r e^{27}/\eta.
\]
For each \(d\), there are at most \(\binom{d-1}{r-1}\) words. Each gives one class for \(m\bmod 3^r\), from the endpoint identity \(3^r u=2^d m-C\) with an integer dependent on the word. The number of high meeting points is therefore at most
\[
 (1+X/3^r)\binom{\lfloor ar+\log_2(e^{27}/\eta)\rfloor}{r}
 =O_\eta(X^{1-(a-\alpha)/4}).
\]
The finite bound is also checked in Lean by \(\texttt{card\_high\_roots\_of\_rich\_pairs\_le}\). At integer cap \(N\), the sum test guarantees a branch with at least \(r=\lfloor\lfloor\log_2 N\rfloor/4\rfloor+1\) low odd departures. The proof starts from the physical arms of such pairs over all admissible exits, extracts the correct odd-terminated suffix, uses the reciprocal correction and counts the ternary registry. The entropy step below is a paper deduction. [Lean-checked finite high-meeting bound](verification/R4HighMeetings.lean)

The bounded shift in the binomial argument is absorbed using the entropy bound and differentiability of entropy at \(1/a\). The exponent is \(0.9801703468\ldots\). Lean also checks a slightly weaker power estimate in the form \(|\mathcal M|^{52}\le K_\eta N^{51}\) for the high-meeting set \(\mathcal M\). It uses \(3^{41}<2^{65}\), the term of the binomial theorem at \(17/10\), and \((947/1000)^{13}<1/2\). If two backwards words both reach their endpoints from one \(m\), their residue classes can nest. When compatible, their intersection is one class modulo the larger of the two ternary moduli.

There is a sharper clock constant for these high suffixes.
Every state \(v\) on an inverse word with at most \(r\) odd
steps satisfies \(v+1\ge(2/3)^r(m+1)\), since an odd
inverse multiplies the shift by \(2/3\) and a doubling
increases it. When \(r\le h/a\), every departure is at
least a constant times \(\eta X^{1/a}\). Thus its product
satisfies \(\ln P=O_\eta(hX^{-1/a})\), and the length
bound sharpens to \(d\le ar+\log_2(1/\eta)+o_\eta(1)\).
This leaves the exponent unchanged and identifies the small
constant shifts in the finite registry that apply to high caps.

The physical cap gives a stronger prefactor using the finite
ballot estimate in Shaik's Lemma A.3. For every length-\(t\)
prefix in inverse order, with \(j\) odd steps, the product
identity and its cap give \(j\ln3-t\ln2\ge\ln\eta-27\).
Apply the lemma with fixed barrier \(28+\ln(1/\eta)\) to
the binary inverse words of length \(d\). Their number is
\(O_\eta(d^{-3/2}2^{H_2(1/a)d})\). For a word ending at its
\(r\)-th odd step, summing over \(r\le d\le ar+O_\eta(1)\)
gives \(O_\eta(r^{-3/2}2^{\alpha r})\). The root count is
therefore \(O_\eta(X^{1-(a-\alpha)/4}/h^{3/2})\), or
\(O_\eta(X^{H_2(1/a)}/h^{3/2})\) after the moderate-arm
deletion below. This uses the external finite-word lemma,
without a probabilistic assumption about actual starts.
[Shaik, Lemma A.3](https://shaikidris.github.io/polylog/paper/)

Both word constraints can also be imposed exactly on a finite ternary
registry. Let \(E_r(m)\) be the least number of even inverse steps in
a word from \(m\) through its \(r\)-th odd step, ignoring heights.
Set \(E_0=0\) and use the recurrence
\[
 E_r(m)=\min_{g\ge0:\,2^g m\equiv2\,\mathrm{mod}\,3}
 \left[g+E_{r-1}\big((2^{g+1}m-1)/3\big)\right].
\]
It depends only on \(m\bmod3^r\). Restrict the first gap to \(g=0\)
or \(g>0\) to obtain the two different first children. A unit can
always take a legal odd inverse step to another unit after at most
three even steps. If a unit of class two must take an even step first,
at most four even steps are needed for its first odd step. Thus each
minimum can be taken over \(0\le g\le3r+1\).

At \(r=17\), the individual odd-first and even-first sets at even
budget \(\lfloor ar\rfloor-r+4\) contain 13,779,958 and 17,255,147
residues. Their intersection contains 1,179,177. At budget
\(\lfloor ar\rfloor-r+40\), all 28,697,814 residues with an odd
child have representatives in both sets. These are finite residue
counts. They omit the height restrictions and give no uniform joint
exponent. An independent word enumeration agrees for 32 smaller
registry rows. [Exact registry](../../work/post_v7_research_2026-11-24_r4/joint_inverse_words_exact.csv) · [Residue recurrence](../../work/post_v7_research_2026-11-24_r4/joint_inverse_words.cpp) · [Word replay](../../work/post_v7_research_2026-11-24_r4/check_joint_inverse_words.py)

There is an explicit obstruction to a fixed per-block discount based
only on congruences. For a fixed block length \(B\) in odd steps, take
\(g=6\cdot3^B\). The two gap lists \((0,g)\), \((g,0)\) start in
different children. They have the same multiplier and cost, and
their output difference, up to sign, is
\(2(2^g-1)/9\). The valuation \(v_3(2^g-1)=B+2\) follows by lifting
the exponent from \(4-1=3\). The two initial residue conditions
agree modulo 9. Their outputs then agree modulo \(3^B\) in every
lift, and the common output residue traverses every class modulo
\(3^B\) as the input runs through that class modulo 9. Thus any
single compatible continuation over the next \(B\) odd steps can
be used for both. This example spends \(g\) steps before the block
and ignores height. An improved high-meeting exponent would need
to use that cost, the cap, or other dependence across blocks.

Fixed continuations can remain compatible even with a physical
cap. The initial inverse routes \(O,E,O\) and \(E,E,O,O\)
from \(m\equiv2\pmod9\) end at \(x=(8m-7)/9\) and \(2x+1\).
Take the same \(n\) odd inverse steps on both, preserving
that affine relation. For fixed \(B\), let \(c=3^{B+1}-1\)
and then take gap lists \((c,1)\) and \((c,0)\). Their
outputs differ by \(2(2^{c+1}+1)/9\), of valuation \(B\).
The two post-coast divisibility tests agree because the
first values still satisfy the relation \(y=2x+1\) and
\(3^{B+2}\mid 2^{c+1}+1\). Lifting \(m\) sets any desired
common residue for the following \(B\) odd steps. For a
fixed length budget on those steps, choose \(n\) large
enough that the shrinkage \((2/3)^n\) pays for every
later doubling. CRT then places \(m\) in \((X/5,X/4]\)
with \(m\equiv-1\pmod{256}\), making the whole prefix
capped and its common future pass \(4X\). This is a statement
about finite initial prefixes, with a prior cost depending on
\(B\). It still leaves an amortized cost estimate open.

For a precise joint counting target, sample each gap with probability
\((1-z)z^g\), \(0<z<1\), and let \(\nu_0,\nu_+\) be the two
unnormalized residue laws according as the first gap is zero or
positive. An admissible length of at most \(ar+C\) gives an even
budget at most \((a-1)r+C\). Each residue in the joint support
has mass at least \((1-z)^r z^{(a-1)r+C}\) under both laws. With
\(f(z)=-\log_2(1-z)-(a-1)\log_2 z\), the joint count is at most
\[
 z^{-2C} 2^{2f(z)r}\sum_{m\bmod3^r}\nu_0(m)\nu_+(m).
\]
At \(z=0.45\), a bound of order \(3^{-r}\) for this mixed
collision sum would improve the single-word exponent. The
finite registry and the block example do not supply this bound.
Writing \(E_r=\sum_m(\nu_0(m)+\nu_+(m))^2\), the mixed
sum equals
\((1-z^2)(E_r-\frac{1-z}{1+z}E_{r-1})/2\).
The matching first gaps give the subtracted diagonal term.
For distinct first gaps \(g,g+k\), multiplying both output
residues by \(2^g\) reduces their collision to gaps \(0,k\).
Summing \(z^{2g}\) gives the displayed factor. The target
therefore concerns the increment with the diagonal removed.
The most efficient tilt for a single word, \(z=(a-1)/a\),
already has a large atom in the mixed sum. At the residue
\(-1/4\) the gap lists \((0,1,0,\ldots)\) and
\((2,0,0,\ldots)\) both reach the shifted fixed point
\(-1\) after their second odd step. Thus the mixed sum
is at least \(z^3(1-z)^{2r}\). At this tilt its base is
\(0.39807\ldots>2^{-\alpha}\), so the product bound at
the single-word tilt cannot improve the exponent.

For the registry alone, before adding the physical prefix
barrier, Leen's external entropy-dimension theorem improves
the single-word prefactor at the balanced length. Take
\(z=(a-1)/a\), so the
single-gap entropy \(H(G)=\alpha\ln2<\ln3\). For the truncated
geometric law \(U_j\) modulo \(3^j\), conditioning on the first
gap gives
\(H(U_j)-H(U_{j-1})=H(G)-H(G\mid U_j)\).
The conditional entropies decrease, and Leen's limit
\(H(U_j)/j\to H(G)\) makes them tend to zero. The overlap
\(\sum_m\min(\nu_0(m),\nu_+(m))\) tends to zero as well,
by bounding it by the conditional entropy of the first-gap
indicator divided by \(2\ln2\).

For a uniformly chosen word of \(r\) gaps with sum at most
\(K=(a-1)r+O(1)\), the first \(j\) gaps converge in total
variation to the geometric law for each fixed \(j\). The
probability of a prescribed prefix of sum \(s\) is exactly
\(\binom{r-j+K-s}{r-j}/\binom{r+K}{r}\), with the stated
limit and total limiting mass one. Reduction modulo \(3^j\)
can only increase the overlap of the two first-gap sublaws.
Each jointly feasible residue modulo \(3^r\) contributes at
least \(1/\binom{r+K}{r}\) to their overlap before reduction.
Taking \(r\to\infty\) and then \(j\to\infty\) bounds the
joint count by \(o(\binom{r+K}{r})=o(2^{\alpha r}/\sqrt r)\).
When both branches reach \(r=\lfloor h/a\rfloor\) in the high
band, this improves the prefactor to
\(o_\eta(X^{H_2(1/a)}/\sqrt h)\). It gives no smaller power.
For the original richness tests, split according as the
larger odd count is at least \(h/4+t\) or smaller. The first
group admits the single-word count at \(r=\lceil h/4+t\rceil\),
gaining \(2^{-(a-\alpha)t}\). In the second group both arms
admit \(r=\lfloor h/4-t\rfloor\), by the sum condition.
Use the mixed overlap for both words. Let \(t\to\infty\)
slowly enough that its loss \(2^{(a-\alpha)t}\) is dominated
by the vanishing joint-to-single ratio, uniformly for
\(r\ge h/8\). This gives
\(o_\eta(X^{1-(a-\alpha)/4}/\sqrt h)\) for the original high
support as well.
[Leen, *Tilted 3-adic Syracuse laws*, Theorem C](https://doi.org/10.5281/zenodo.23268832)

The marked predecessor estimate at \(s=2/5\) bounds the number of pairs at high meetings with at least one arm having \(k\le\lfloor 0.70h\rfloor\) by
\[
 O_\eta\big(X^{1+(7/10)\log_2(97/50)}(1+h)^3\big)=o(X^{42/25}).
\]
Charge to the other start and one of its at most \(L+1\) possible meeting ancestors, using bounded \((X/m)^s\). On the surviving high meetings take \(r=\lfloor h/a\rfloor\) in the modular estimate, since even a single surviving arm has more than \(0.70h\) low odds. This gives \(O_\eta(X^{H_2(1/a)})\) meetings, with exponent \(0.949956\ldots\).

The same method gives a sublinear support bound down to the moving cutoff \(m\ge X^{193/200}\). In this range, delete pairs with either \(k_i\le\lfloor 13h/20\rfloor\). The marked row with \(s=2/5\) and \(K_s^\dagger<2\), including the factor \((X/m)^s\le X^{7/500}\), makes their cost \(O(X^{208/125}(1+h)^3)=o(X^{42/25})\). The remaining arms permit \(r=\lfloor h/a\rfloor\), since \(1/a<13/20\). The suffix clock satisfies \(D\le(207/200)h+O(1)\), and \(X/3^r<3\). The individual term of the binomial expansion at \(z=25/16\) gives
\[
 \binom D r \le (1+z)^D z^{-r}
   =O\!\left(X^{(207/200)\log_2(41/16)-(1/a)\log_2(25/16)}\right).
\]
The exponent is strictly below one, by \(3^{63}<2^{100}\) and \((41/16)^{207}<2^{200}(25/16)^{126}\). This only bounds the number of meetings after the indicated deletions.

### Arithmetic stress test after the \(0.70h\) deletion

Use the maximal-\(r\) high meeting construction in the arithmetic note, with \(r=(\log_3 2)h+O_\eta(1)\). The roots \(z_U=O^r(U)\) and \(z_V=O^r(V)\) have height \(\Theta_\eta(X^{\log_3 2})\) and class 2 modulo 3. Below either one, use an upper-band short-clock cut at \(X/2\). The 81-row sparse-odd bound in the arithmetic note applies at these root heights. It leaves \(\Omega_\eta(X^{\gamma_*(1-\log_3 2)})\) cut leaves after discarding paths with at most \(\lfloor h/4\rfloor\) low departures on the graft alone. After appending the stems into \(m\), both low counts exceed \(0.88h\) for all sufficiently large \(X\), since the stems contribute \(r-2\) and \(r+1\). Thus a single high meeting supports polynomially many ordered pairs even after the moderate-count deletion. The graft clocks and the stems both cost \(O_\eta(\log X)\). [Arithmetic construction and exact sparse-odd rows](ARITHMETIC_FAMILIES_EN.md)

There are also upper-band seeds on both branches that pass the \(0.70h\) test and whose paths have no deep dip. From a graft root \(z\) of class 2 modulo 3, take zero, one or two principal \(4\)-multiplications until \(p\equiv2\pmod9\), then use the expanding side arm to \((4p-2)/3\). This block uses at most six shortcut inverse edges. For \(z\ge8\), its completed endpoint is between \((5/4)z\) and \((64/3)z\), higher than every intermediate vertex. Its minimum is at least \((2z-1)/3\). Repeat the block and stop at the first physical vertex above \(X/2\). Because the block endpoints expand geometrically, this takes \(O_\eta(\log X)\) ticks. At least \(\log_{64/3}(X/(2z))-1\) whole blocks were completed, each giving one low odd departure. The new branch minima are still \(\gg_\eta X^{\log_3 2}\). Including the stems, the coefficient of \(h\) on either branch is at least
\[
 \log_3 2+\frac{1-\log_3 2}{\log_2(64/3)}>0.70
\]
up to a bounded additive error. For the strict inequality, \(\log_3 2>0.63\), \(1-\log_3 2>0.368\), and \(\log_2(64/3)<4.5\) follow by integer powers. These are still distinct branches into \(m\), and their shared future passes \(4X\) as before. This pair is retained by the moderate-count test but removed by the no-deep-dip estimate below at the stated choices of \(Y\).

There is also a direct per-exit bound for arms with no deep dip. Let \(Y\ge L\). Call an arm \(Y\)-high if every departure along it is at least \(Y\). Then \(1\le P\le \exp(L/(3Y))\). At fixed \(d\le L\) and meeting \(m\), the possible values of \(j\) number \(O(1)\) by the identity \(d-aj=\log_2(u/m)+\log_2 P\) and \(u\in(X/2,X]\). For each \(j\), all such seeds lie in an interval of \(O(1+LX/Y)\) integers near \(2^d m/3^j\), since the homogeneous value is at most \(e^{1/3}X\) whenever the interval is nonempty. A fixed \(m\) thus has \(O(L(1+LX/Y))\) such arms. Charge such a pair to the other seed and one of its at most \(L+1\) possible meeting ancestors. Over one exit or over all exits together the cost is
\[
 O(XL^2+X^2 L^3/Y).
\]
For \(Y=X^\tau\) with \(\tau>2-2\gamma_*\), this cost is \(o(X^{2\gamma_*})\). Any pair left over has a departure below \(Y\) on both arms. Mark all vertices below \(Y\) in each exit tree and retain the union of their paths to the exit root. A surviving meeting has a marked witness in each of its two inverse child subtrees, since each witness occurs strictly before the first meeting. It is therefore a binary branching vertex of that union. In a finite nonempty binary tree the number of vertices with two children equals the number of leaves minus one, by counting edges. Every leaf of the union is marked. Summing over exit trees bounds the number of possible meetings by \(\lfloor Y\rfloor\) at all heights. The number of band starts feeding each branch remains uncontrolled by these estimates. [Lean-checked abstract marked-tree count](verification/R4MarkedTree.lean)
