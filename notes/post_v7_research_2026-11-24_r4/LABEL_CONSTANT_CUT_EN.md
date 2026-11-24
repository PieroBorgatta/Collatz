# Capped linear first-label weight with extra-depth mixing

The first-label weight \(W_w(a)\) counts band starts whose first state below \(Y\) is \(a\in[Y/2,Y)\cap B_X(w)\). Suppose \(3\nmid a\) and \(R=X/Y\to\infty\). This argument gives \(\gg R\) such starts with cutoff clock \(O(\ln R)\) and at least
\[
  \frac{\ln R}{\ln(4/3)}-O\big(\sqrt{\ln R}+1\big)
\]
low odd departures before \(a\). The constants are uniform in the label and the exit. The inputs are Weaver's Paper 12 v1, Lemma 13, Theorem 14 and Appendix A, and the extra-depth joint oscillation in Paper 37 v4, Theorem 9. The result below is a paper deduction from those inputs. [Paper 12 v1](https://rstation.ai/problems/collatz/papers/12/v1) · [Paper 37 v4](https://rstation.ai/problems/collatz/papers/37/v4)

## The selected prefix and its terminal block

Write \(n\) for the odd inverse word length, \(\theta=\log_2 3\), \(E_i\) for the sum of its first \(i\) geometric letters, and \(s=E_n\) for the prescribed central total with \(|s-2n|\le2\sqrt n\). The partial real inverse height multiplier is \(2^{E_i-\theta i}\). Use Paper 12's selected blocks up to the last selected prefix of length \(d_j\) and the final free block of length \(t=n-d_j\). All the estimates are uniform as \(n\to\infty\) through every final-generation position. In particular \(b_j/8\le t<2b_j\) and \(n<202b_j\).

Restrict each selected block of length \(b_i\) as in the existing label argument by requiring every partial total to differ from its mean by at most \(\delta b_i\), with fixed \(0<\delta<(2-\theta)/32\). This preserves a positive retained product because the added rejection probabilities are summable and each block can consist of all twos. Equations (52), (57)–(59) of Paper 12 continue to apply, using the independent tail in (57) for the new rejection. Consequently the uncut full-depth subdensity at the prescribed total retains a pointwise lower bound \(c\pi_n(s)\) on a fixed unit cylinder, with \(\pi_n(s)\gg n^{-1/2}\). The selected prefix itself satisfies \(E_i-\theta i\le s-\theta n\) for all \(i\le d_j\) at large \(n\). Its sum of completed block deviations is \(O(b_j^{3/5})\) and the extra deviation inside the final selected block is at most \(\delta b_j\), while the free block increases the total gain by at least \((2-\theta)b_j/8-2\sqrt n\).

Choose \(p=\lfloor k_j/2\rfloor\) in the final block and \(K=\lceil A\ln n\rceil\), with fixed \(A\) chosen large below. Then \(p\asymp n\), \(t-K\ge p\), and the middle length \(M=t-K-p\) is \(\asymp n\). All these facts also hold when \(t=k_j\), the earliest position in a final generation. Define \(B_N\) for an inverse word of length \(N\) as its affine offset, so for concatenated words of lengths \(N,K\),
\[
 B_{N+K}=B_N+3^N 2^{-E_N} B'_K .
\]

## A fixed positive restriction on the final letters

For the last \(K\) letters, in reverse order, require every partial excess \(\theta \ell-(E_n-E_{n-\ell})\) with \(\ell\le K\) to be at most a fixed \(H>0\). Also require their total to be at most \(C_0 K\), for a fixed \(C_0>2\). Under the fair geometric law \(P(e=a)=2^{-a}\), the walk \(2^{\theta\ell-(E_n-E_{n-\ell})}\) in the reverse direction is a mean-one martingale. The probability of a reverse excess above \(H\) is at most \(2^{-H}\). Take \(H=2\). The probability that this last block satisfies both requirements is at least \(3/4-o(1)\).

The new full-depth tail subdensity differs from the lift of its projection onto \(p\) ternary digits by \(O_A(n^{-A'})\) in joint \(L^1\) with its exact total, for every fixed \(A'>0\). Indeed regard the first \(t-K\) letters as a word observed at ternary depth \(t\). The extra \(K\) digits are \(O(\ln n)\), so Paper 37's Theorem 9 bounds its joint oscillation from depth \(p\) by \(O(n^{-A'})\). At fixed total \(\sigma\) of the first \(t-K\) letters and fixed last word \(v\), concatenation translates the residue by \(3^{t-K}2^{-\sigma}B(v)\). Such translations preserve the \(p\)-digit projection and the oscillation norm. Multiply each translated measure by the probability of \(v\) and sum the triangle inequality over \(\sigma\) and the kept \(v\), grouping by final total \(\sigma+E(v)\). This gives the stated bound with no independence assertion about the residue and the final total. The same projection estimate for the unrestricted full block is the original joint oscillation bound of Paper 12 at \((p,t)\).

For each selected prefix total \(D\), the relevant final-block total is \(\tau=s-D\). The grouped positive operator in Paper 12 equation (52) at depth \(t\) makes the oscillation errors pointwise \(O(n^{-A'})\) after assembling all selected prefixes, since distinct \(D\) give distinct \(\tau\). Thus the lift of the unrestricted coarse projection retains a pointwise lower bound \(c'\pi_n(s)\) on the cylinder.

At this coarse precision the first \(p\) letters determine the residue. Discard cases where their total \(d\) has \(|d-2p|>n^{2/3}\) or where the last \(K\) letters have total \(e>C_0K\). Their unconditional probabilities are exponentially small in \(n^{1/3}\) and \(K\), respectively. Equation (52) bounds the losses pointwise after assembly by a constant times the sum of these probabilities, using disjoint values of \(\tau\) exactly as above. Enlarge \(A\) so the losses are \(o(\pi_n(s))\).

For a retained first word and each \(e\le C_0K\), the likelihood of the middle total is \(\pi_M(\tau-d-e)\). At fixed prescribed \(s\) and any selected prefix, \(\tau-2t=O(n^{3/5})\), from the sum of the geometric block windows and the central window for \(s\). Consequently \(\tau-d-e=2M+O(n^{2/3})\), uniformly in the prefix and \(e\le C_0K\). The exact adjacent ratio
\[
 \frac{\pi_M(u+1)}{\pi_M(u)}=\frac{u}{2(u+1-M)}
\]
equals \(1+O(n^{-1/3})\) throughout this range. Hence all likelihoods at such \(e\) differ by a factor \(1+o(1)\) after the at most \(C_0K=O(\ln n)\) unit shifts. Conditional only on this first \(p\)-letter word and the exact total \(\tau\), imposing the reverse bound on the last \(K\) letters therefore retains a fixed positive fraction of the weight with \(e\le C_0K\), because it retains a fixed positive unconditional probability of the last block. This is a pointwise lower comparison on the coarse residue classes. Apply the positive selected-prefix operators and then the extra-depth oscillation estimate to recover the positive lower floor for the full-depth restricted density.

## All physical heights fit a constant multiple of the source scale

For remaining suffixes of length greater than \(K\) but at most \(t\), remove any word with reverse excess above \(H\). Its unconditioned probability is \(O(q^K)\), by summing the half-moment Markov bound, where
\[
 q=\mathbb E\,2^{(\theta-e)/2}=\frac{\sqrt 3}{2^{3/2}-1}<1 .
\]
The grouped bound (52), again summing distinct totals, bounds this final loss pointwise by \(O(q^K)=o(\pi_n(s))\) after enlarging \(A\). All kept words now satisfy \(E_i-\theta i\le s-\theta n+H\) at every prefix, using the selected-prefix guard for \(i\le d_j\) and the reversed guard for the rest. Their bounded affine offsets and lower height guards are inherited from Paper 12, Lemma 13.

In the proof of Theorem 14 with odd target and threshold \(v\), the preliminary bridge root \(r\) is within fixed factors of \(v\), and \(2^{s-\theta n}\le Z/r\) at the chosen source endpoint \(Z\). The modified floor therefore gives the same number \(\gg Z/v\) of odd starts in \((Z/4,Z]\) with first odd landing \(v\). Their odd states are all at most \(2^H Z+O(v)\), by the affine formula and the new upper guard. Intervening shortcut states add at most a factor two, as they halve after the first image of each odd state. All physical states before \(v\) stay strictly above \(v\). The clock and the odd count in equation (41) retain their estimates at \(M=a=v\).

As in the first-label construction, use a bounded number of even inverse edges and one legal unit odd inverse to connect \(a\) backwards to an odd unit \(v\asymp Y\) above \(Y\). Every added vertex above \(a\) is at least \(Y\). Take \(Z=X/C\) with sufficiently large absolute \(C\), so all original paths and the bridge fit at or below \(X/2\). Pad each odd source by its unique dyadic lift in \((X/2,X]\). These lifts are distinct and add \(O(1)\) ticks. Their first state below \(Y\) is \(a\), and they first exit at \(w\) because the path from \(a\) does. All odd departures before \(a\) count as low, since their forward images are at most \(X/2\). As \(\ln(Z/v)=\ln R+O(1)\), equation (41) gives the claimed counts and clocks.

For a fixed unbounded meeting \(m\equiv2\pmod9\), take \(Y=5m\) and the two incomparable unit labels \(4m\) and \(2(4m-2)/3\) in this band, choosing \(m\) large enough. The lower bound gives separate linear shell populations through both branches with more than \(2\log_2 X\) counted odds for large \(X\). Their cross pairs supply \(R_4(X)\gg_m X^2\). This implication uses the two cited first-landing and mixing inputs.

The same two labels work at the
[arithmetic moving meeting](ARITHMETIC_FAMILIES_EN.md)
of order \(X^{\log_3 2}\), with its explicitly witnessed
strict excursion. In that case each group supplies
\(\Omega((X/Y))\) shell starts and the low counts
exceed \(h/4\) on both arms. Therefore the external inputs
also give the unconditional lower exponent
\[
 R_4(X)\gg X^{2(1-\log_3 2)}
          =X^{0.738140492\ldots}
\]
at all sufficiently large caps.

In the general short-incomparable-label comparison,
the lower bound in (2b) can use \(X^2/Y^2\) in place of
\(X^2/(Y^2(1+\ln(X/Y)))\), using this same input and
the same clock allowance. The separate balanced-spine
example shows why a matching flat upper bound on one
label weight, or on one label-pair weight, is too strong
at some wider cutoffs. [Comparison and examples](LABEL_AMPLIFICATION_EN.md)
