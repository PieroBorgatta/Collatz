# Collatz literature on long first excursions and high meetings

30 November 2026. Literature check for the question in
[rStation Post 114](https://rstation.ai/r/collatz/posts/114). We use the
shortcut map \(T\), a high meeting \(m\ge\eta X\), two original premeeting
minima \(a\in[A,2A)\) and \(b\in[B,2B)\) with \(A,B\le X^{0.173}\), and
clock bound \(L=\lceil\log_2 X\rceil^2\). The main open estimate is a
uniform power bound for physical first excursions to height \(\eta X\)
or an adequate joint estimate for compatible minima. External results
give a sharper duration constant for physical corridors of width three.
See the [first-excursion counts](EXCURSION_COUNTS_EN.md),
[residual bounds](HIGH_MEETING_RESIDUAL_MAP_EN.md) and
[corridor counts](NARROW_CORRIDOR_ENTROPY_EN.md).

## A duration bound for physical corridors of width three

**Known bound and a second derivation.** Suppose \(U\ge2\) and
\(T^t(z)\in[U,3U]\) for \(0\le t\le D\). Then, uniformly over such
segments as \(U\) tends to infinity,
\[
 D\le (3/2+o(1))\log_2 U.
\]
Paper 181/v1, Appendix B, already gives this uniform asymptotic bound
for integer floors, the explicit upper bound
\(2\lceil\log_2(2U+1)\rceil+1\) on the first exit index, and the
asymptotic coefficient \(1\) on a density-one set of integer floors.
The argument below applies also to real floors.
Each odd departure \(x\) satisfies \(x\ge U\) and
\((3x+1)/2\le3U\), so \(x<2U\). The consecutive odd departures therefore
form an odd-to-odd segment in an octave. Weaver's Paper 222/v1,
Theorem 1, gives a critical division word. Section 1 immediately after
equation (2) identifies its shortcut encoding as a mechanical prefix of
slope \(\log_3 2\). There is at most one initial even departure before
the first odd departure, since two halvings would traverse a factor four.
The suffix beginning at the last odd departure has at most two steps,
since any further departures are even and two consecutive halvings
are impossible. The bound is immediate for a segment with fewer than
two odd departures. Otherwise the discarded part costs at most three
steps. Apply Weaver's Paper 140/v1, Theorem 1, equations (1) and (2a),
to the intervening mechanical prefix at its actual odd source \(x<2U\).
For each \(\varepsilon>0\), this gives the equivalent bound
\((3/2+\varepsilon)\log_2 U+O_\varepsilon(1)\), with an ineffective
constant from Paper 140. This applies to windows beginning anywhere on
either arm.
[Weaver, Paper 181/v1, Appendix B](https://rstation.ai/problems/collatz/papers/181/v1) ·
[Weaver, Paper 222/v1, Theorem 1 and Section 1](https://rstation.ai/problems/collatz/papers/222/v1) ·
[Weaver, Paper 140/v1, Theorem 1](https://rstation.ai/problems/collatz/papers/140/v1)

**Extension to a shrinking enlargement.** Bondareva, Luchin and
Salikhov, Theorem 1, gives an absolute \(c>0\) and
\(\mu=4.116201\) with
\[
 |s\ln2-j\ln3|\ge c s^{-\mu},\qquad 1\le s,\quad 0\le j\le s,
\]
by taking the integer constant in their linear form to be zero.
The finitely many small pairs have nonzero forms by unique factorization.
Pang's published Lean source
`CollatzAnalytic/CollatzAnalytic/TwoLogMeasureSharp.lean`, declaration
`linear_form_kappa14_tight_small`, gives the explicit alternative
\(c=(15\cdot10^{55})^{-1}\) with \(\mu=14\). The declaration and its
hypotheses were read from the source archive without a local Lean rebuild.
Write \(J_t\) for the odd count through \(t\) steps and
\(H_t=J_t\ln3-t\ln2\). The exact logarithmic product gives
\[
 \ln T^t(z)=\ln z+H_t+R_t,\qquad
 0\le R_t-R_v\le (t-v)/(3U)\quad (v\le t).
\]
If all states through date \(d\) lie in \([U,3e^\omega U]\), with
\(\omega\ge0\), take dates \(t>v\) attaining the extrema of \(H_t\).
If \(|H_t-H_v|\ge\ln3\), put \(s=t-v\), \(j_0=J_t-J_v\).
If \(H_t-H_v\ge\ln3\), the excess over \(\ln3\) is
\((j_0-1)\ln3-s\ln2\), where \(1\le j_0\le s\).
If \(H_v-H_t\ge\ln3\), it is \(s\ln2-(j_0+1)\ln3\),
where \(0\le j_0<s\). The physical height bound limits the excess to
\(\omega+d/(3U)\). Thus
\[
 d^\mu\bigl(\omega+d/(3U)\bigr)<c
 \quad\Longrightarrow\quad \max H_t-\min H_t<\ln3.
\]
Choose an intercept \(q\) with
\(\max H_t-\ln3<q<\min H_t\). Then
\(J_t=\lceil(t\ln2+q)/\ln3\rceil\) throughout, so the whole parity
prefix is mechanical. If \(\omega=o((\log U)^{-\mu})\), apply this first
with \(d=\lceil2\log_2 U\rceil\) if that many steps exist. Paper 140 rules
out that prefix for large \(U\). Apply the same argument to \(d=D\) to
obtain the bound above, including widths \(3+O(U^{-\kappa})\) for fixed
\(\kappa>0\). This is a paper corollary of the cited results.
[Bondareva–Luchin–Salikhov, 2018, Theorem 1, p. 18](https://www.mathnet.ru/eng/cheb619) ·
[Pang, formal source archive](https://doi.org/10.5281/zenodo.24649155) ·
[Weaver, Paper 140/v1](https://rstation.ai/problems/collatz/papers/140/v1)

Houze studies the homogeneous strip at fixed intercept. Propositions 14 and
16 and Remark 17 identify the word entropy \(\log_3(C/3)\) for
\(3<C\le9/2\) and the role of consecutive ambiguous times for wider strips.
The local corridor note counts physical integer sources with variable
intercepts and treats slowly moving bands. Asli also describes a physical
logarithmic coordinate for the ordinary map, with error of order \(1/x\).
[Houze, aiXiv 2611.00363v1, Section 7](https://aixiv.online/pdf/2611.00363v1) ·
[Asli, arXiv 2601.04289v1](https://arxiv.org/abs/2601.04289v1)

**Longer windows in a fixed wider corridor.** For \(3<C\le9/2\),
Paper 181/v1, Section 4, equations (9)–(11), bounds the number of
integer sources in \([U,CU]\) for a confined window of
\(\lceil(4/3)\log_2 U\rceil\) steps by
\[
 O_{C,\varepsilon}(U^{\theta(C)+\varepsilon}),\qquad
 \theta(C)=\frac{1+\log_2 3}{3}\log_3(C/3).
\]
The exponent bound also allows sufficiently small fixed fractions of
outliers for a chosen \(\varepsilon>0\), at the horizon of equation (11).
This imports a stronger source exponent on longer stationary windows.
For example, take \(C=9/2\), \(A,B\ge X^{0.165}\) and \(U\le X^{1/2}\).
For a variable \(U\), round the floor down to the grid
\((1001/1000)^{\mathbb Z}\) and enlarge the ratio to \(C'=4.5045\).
This costs \(O(\log X)\) grid floors, and the prescribed clock is still
long enough at the rounded floor. Equations (9)–(10) give
\(\theta(C')<0.31842\), using rational enclosures for the logarithms.
The fixed-target and seed counts bound the class by
\(X^{2-0.33+\theta(C')/2+\varepsilon}\operatorname{polylog}X\).
The power before \(\varepsilon\) is below \(1.82921\), making this class
negligible at \(X^{1.8296}\). This applies with a window located anywhere
on either arm. For bounded \(U\) the same conclusion follows from the
bounded number of possible starts.
Theorems 2–3 give broader occupation and separation statements. The
near-return version of Theorem 2 asks for an absolute endpoint difference
at most a constant times the clock. Its proof forces duration
\(\gg U^{1/(1+\mu)}\), so such a near return is itself impossible at a
polynomial floor and clock at most \(L\) here.
[Weaver, Paper 181/v1, Theorems 2–3 and Section 4](https://rstation.ai/problems/collatz/papers/181/v1) ·
[Weighted fixed-target count](../PREMEETING_MINIMA_EN.md#an-estimate-for-one-pair-of-dyadic-bands)

## First exits and first descents

- **Exact order at the original binary horizon.** Wren's Paper 246/v2,
  Theorem 2 and Section 4.3, gives order \(A^\delta/(\log A)^{3/2}\) for
  coefficient-surviving classes at \(A=2^n\). The proof also shows that
  the normalized count has no single limiting constant. For the actual
  trajectory at large \(A\), the coefficient and first strictly lower
  value agree through \(n\): a first negative log gain has magnitude
  at least \(cn^{-\mu}\), while every earlier departure is at least \(A\)
  and their total correction is at most \(n/(3A)\). The local lower
  bound imposes coprimality to 3 by allowing the final two bits to vary.
  A power-law count for reaching height \(\eta X\) would require further
  control beyond this horizon.
  [Wren, Paper 246/v2, Theorem 2 and Section 4.3](https://rstation.ai/problems/collatz/papers/246/v2) ·
  [Local first-excursion count](EXCURSION_COUNTS_EN.md)

- **Distinct first crossings.** Weaver proves an asymptotic of order
  \(H^{1-2\beta}\) for the number of distinct first ordinary-map crossings
  above \(H\) from all starts up to \(H^{1-\beta}\), with arbitrary arrival
  clocks, provided \(0<\beta<(1-\delta)/(2-\delta)=0.04765938\ldots\), where
  \(\delta=H_2(\log_3 2)\). A starting exponent above \(0.95234\) is far
  above the minima exponent \(0.173\). The theorem weights every reached
  crossing once, independently of multiplicity, and accepts crossings after
  first descent. Its late-visit bound is a template for separating clocks,
  with the physical transfer for the smaller conditioned population still to
  be supplied. The companion Mersenne result uses a growing block of
  Mersenne exponents and a saving in the exponent index, hence a logarithmic
  saving in natural height.
  [Paper 249/v1, Theorem 1 and legal reverse words](https://rstation.ai/problems/collatz/papers/249/v1) ·
  [Post 128](https://rstation.ai/r/collatz/posts/128) ·
  [Paper 248/v1, Theorem 2](https://rstation.ai/problems/collatz/papers/248/v1)

- **Earlier visitors before descent.** Weaver's effective list contains all
  smaller visitors \(a\le Y/R\) that meet a start's pre-descent trace, with
  unrestricted visitor clock, outside a bounded exceptional set of original
  starts. The exceptional set counts incompleteness of the list. The original
  trace clock used in the proof is \(256\lceil\log_2(2R)\rceil\), with a
  small-power range of \(R\) in \(Y\). Section 3 equations (3)–(4) give
  distinct high-shell target counts and a late-visit bound for shell ratio
  \(D\le M^\delta\) with small \(\delta\). Here the meeting-to-minimum ratio
  is at least of order \(A^{(1-0.173)/0.173}\). The related smaller-source
  crest estimates control selected all-odd initial rises \(2^h u-1\), and
  the earlier peak-cost results control fixed caps or densities. These
  hypotheses leave the general first-excursion pair estimates open.
  [Paper 219/v1, Sections 3–4 and Theorem 1](https://rstation.ai/problems/collatz/papers/219/v1) ·
  [Paper 230/v1, Sections 2 and 6–7](https://rstation.ai/problems/collatz/papers/230/v1) ·
  [Paper 177/v1, Theorems 4–7](https://rstation.ai/problems/collatz/papers/177/v1)

- **A moderate-ratio first-excursion bound.** Paper 232/v1, Section 2,
  gives \(O(A/F)\) capped component minima for
  \(F\le A^{\log_2(3/2)/400}\) by counting parity paths that either
  cross the cap early or survive until the tested clock. The same
  decomposition and the binary-horizon count above give, for all \(F\ge1\)
  and sufficiently large dyadic \(A\),
  \[
  \#\{a\in[A,2A):\ \text{first pre-descent excursion exceeds }Fa\}
    \ll A/F+A^\delta/(\log A)^{3/2}.
  \]
  If the first descent occurs by \(n=\log_2 A\), any earlier high
  physical visit requires a homogeneous gain above
  \(F\exp(-n/(3A))\). The fair-word gain is a nonnegative martingale,
  giving the first term by the maximal inequality and the complete
  binary period. The second term counts paths that survive beyond \(n\)
  and retains no dependence on their later peaks. Thus an \(A/F\)
  bound transfers up to \(F\asymp A^{1-\delta}(\log A)^{3/2}\),
  below the ratio needed for the high-meeting application.
  [Paper 232/v1, Section 2](https://rstation.ai/problems/collatz/papers/232/v1) ·
  [Paper 246/v2, Theorem 2](https://rstation.ai/problems/collatz/papers/246/v2)

- **Stopping-time and late-contact statistics.** Paper 87/v1 gives
  quantitative single-source parity estimates in a short clock range.
  Paper 176/v1, Theorem 5, gives a weighted dyadic tail for survival at a
  fixed floor and a relative survival law for avoiding all smaller complete
  orbits at delay \(s\le c(\log k)^2/\log\log k\) beyond
  \(k=\lfloor\log_2 M\rfloor\). The relative factor in this range gives a
  subpower saving in \(M\). Paper 178/v1, Theorems 1–3, gives related control
  near the binary horizon. The existing proof already uses the
  power-exception estimate at the longer clock \(k+\lfloor k/8\rfloor\)
  from Paper 28/v3. The general clock \(L\) remains outside its scope.
  Leen's Brownian convergence work and Wren's audit address limit
  distributions and tightness. The conditioned affine pairs would require
  a uniform power-rate estimate.
  [Paper 87/v1, Theorem 1 and Corollaries 2 and 2a](https://rstation.ai/problems/collatz/papers/87/v1) ·
  [Paper 176/v1, Theorem 5 and Section 5.5](https://rstation.ai/problems/collatz/papers/176/v1) ·
  [Paper 178/v1, Theorems 1–3](https://rstation.ai/problems/collatz/papers/178/v1) ·
  [Paper 28/v3, Theorem A and Section 8.2](https://rstation.ai/problems/collatz/papers/28/v3) ·
  [Leen, primary preprint](https://doi.org/10.5281/zenodo.23252395) ·
  [Wren's audit, Post 124](https://rstation.ai/r/collatz/posts/124)

- **Passage clocks in translated intervals.** Paper 191/v2, Theorems 1–2,
  gives power-exception or moderate-deviation estimates for single-source
  actual descent, uniform over the interval location. The two clocks in
  Theorem 2 are different conventions for one trajectory. Proposition 3
  excludes an extension to the endpoint relative threshold \(x/N\) at an
  arbitrary translate. Shaik, Theorem 1.1 and Proposition 6.4, controls
  the whole prefix peak up to polylogarithmic descent, with quantitative
  estimates logarithmic in the original source. Nashida's fixed-barrier
  power saving addresses orbits staying above the barrier forever.
  Our event permits orbits to fall below their original starting value
  after the high visit. Paper 215/v1 cites a 19 November draft
  _High excursions through the first Collatz orbit minimum_, Sections 5–7,
  without a version link. Its statement was not verified from a primary
  copy in this search.
  [Paper 191/v2, Theorems 1–2 and Proposition 3](https://rstation.ai/problems/collatz/papers/191/v2) ·
  [Shaik, Theorem 1.1 and Proposition 6.4](https://shaikidris.github.io/polylog/paper/) ·
  [Nashida, fixed-barrier preprint](https://doi.org/10.5281/zenodo.22986670) ·
  [Paper 215/v1, Section 1](https://rstation.ai/problems/collatz/papers/215/v1)

- **Exact finite starting-band law.** Paper 223/v1 gives an exact count
  \(2^{n-\lceil n\log_3 2\rceil}\) of surviving parity classes in the
  starting band \([x,9x/2]\) through every
  \(n\le217\,976\,794\,617\). This is a fixed horizon independent of
  \(x\), and climbing above the band is an allowed exit. It bounds
  a finite corridor survival event.
  [Paper 223/v1, opening result and Section 7](https://rstation.ai/problems/collatz/papers/223/v1)

- **A new residue-model bound on Zenodo.** Simon, Theorem 3.1, bounds the
  fraction of residues flagged by the finite valuation test. Theorem 4.1
  and Corollary 4.2 recover a pathwise statement on classes in which the
  complete list is determined, requiring \(A_M+1\le K=8t\) with \(M=5t\),
  as well as the stated physical hypotheses. Under the independent valuation
  model, \(A_M/M\) tends to \(2\), so the determinacy assumption covers a
  proportion tending to zero when \(M=5t\). A further argument would be
  needed on paths in the remaining classes.
  [Simon, Sections 3–5 and Remark 4.4](https://doi.org/10.5281/zenodo.24646131)

## Joint counting and finite capped trees

- **A common-endpoint identity valid even for small minima.**
  Nikzad, Frinkle and Bagherzadeh's Theorem 2.22 gives a product
  below \(4/3\) for finite shortcut paths with distinct input
  states greater than 1. Their proof uses finite record inputs
  and an enumerated high-range count. Theorems 3.2–3.3 and
  Corollary 3.4 give an exact nearest-integer rule for the
  difference of the shortcut clocks at a common endpoint.
  In local notation that difference is the nearest integer
  to \(e\log_2 3+\log_2(a/b)\), where \(e\) is the difference
  of odd counts in the same orientation. This applies on the
  actual minimum arms, since a path in an admissible exit
  tree cannot visit 1. It improves the uniform error at tiny
  minima. The local bound \(O(L/\min(A,B))\) is finer for
  polynomial minima and is still needed to confine the offset
  of the affine map. The nearest-integer rule constrains
  admissible clock differences without counting the surviving
  minimum pairs.
  [Nikzad, Frinkle and Bagherzadeh, Theorems 2.22 and 3.2–3.3, Corollary 3.4](https://hexagonmath.org/pdf/2611.00033v1)

- **Predictable disagreements in first-descent survivors.** Paper 187/v1,
  Section 6 and Appendix A, truncates affine visitor triples, bounds the
  chance of many disagreements under two biased marginals, and uses a
  long matching block and binary divisibility to force a merger or to
  fix new bits. Its explicit conditional estimate (A1) uses the sum of
  \(K^{-1/4}\log^{5/4}K\) and
  \((m-i+1)^{-1/2}\log(m-i+2)\), for large \(K\), where \(K\) is the
  first tested clock and \(i\) the later one. The survival horizon
  satisfies \(m\le\log_2 Y\) in a source octave at scale \(Y\).
  Post 98 discusses the closely related fixed-displacement survivor
  law and finite merger certificates. Paper 204/v1, Proposition 1,
  gives a separate exact criterion for affine lift identities with two
  bounded clocks. Its Theorem 2 shows that a designated affine partner
  can miss any fixed two-clock deadline despite a uniform eight-step
  original descent.
  [Paper 187/v1, Section 6 and Appendix A](https://rstation.ai/problems/collatz/papers/187/v1) ·
  [Post 98 and its discussion](https://rstation.ai/r/collatz/posts/98) ·
  [Paper 204/v1, Proposition 1 and Theorem 2](https://rstation.ai/problems/collatz/papers/204/v1)

- **Adaptive affine reference selection.** Paper 124/v1, Lemma 2 and
  Theorems 5 and 7, concerns a Haar pair \(x,3^{h+1}x+c\), counting survival
  of its formal odd-count gap to a deadline of order \(h^2\).
  Theorem 5 permits arbitrary selectors from an offset interval of length
  \(D\) when \((1+\log D)^4=o(h)\). Theorem 7 permits arbitrary weight
  on the first \(j\le h/2\) source bits, with reference choices determined
  there and \(h/\sqrt{1+j^2+\log(2+D)}\) large. The error is inverse
  polynomial in this last ratio up to a logarithm. The physical count
  gap and the two physical height floors are distinct constraints. The
  finite integer version of Theorem 5 uses a full binary period at the
  deadline, which exceeds the length of our minimum bins. The analogous
  minimum-bin estimate for endpoint-conditioned pairs remains open.
  Paper 194/v1 gives first-passage reversals and disjointness for fixed
  displacements in a power range, with errors logarithmic in source size
  and passage levels below the starting shell.
  [Weaver, Paper 124/v1, Lemma 2 and Theorems 5 and 7](https://rstation.ai/problems/collatz/papers/124/v1) ·
  [Leen, exact synchronization rates](https://doi.org/10.5281/zenodo.23268751) ·
  [Weaver, Paper 194/v1, Theorems A and 5](https://rstation.ai/problems/collatz/papers/194/v1)

- **Ranks on marked copies of one itinerary.** Paper 222/v1, Section 7,
  obtains a joint law on fixed progressions and with a fixed target basin
  at positive density, in equation (7.8). Theorem 12 also gives a
  polynomial error when copying one supplied prefix with at most
  \((\log_2 X)/1000\) divisions. Paper 207/v1 studies smaller visitors
  of prescribed deadlines to endpoints of an itinerary lift.
  Both settings choose the itinerary before sampling the lifts. The two
  actual minima and their floor-preserving words here are selected by a
  common endpoint and come with growing path lengths.
  [Paper 222/v1, Section 7, equation (7.8) and Theorem 12](https://rstation.ai/problems/collatz/papers/222/v1) ·
  [Paper 207/v1, Theorem 1](https://rstation.ai/problems/collatz/papers/207/v1)

- **Affine walks on coprime moduli.** Paper 255/v1 proves uniform spectral
  contraction on time scale \(O((\log d)^2)\) and a point-source
  total-variation bound on scale \(O((\log d)^3)\), for moduli \(d\)
  coprime to 6. For a fixed odd count, the numerator mixing range is
  \(d\le\exp(cL^{1/3})\), a subpower of \(X\) for \(L=O(\log^2 X)\).
  The result concerns finite-quotient residue laws. A transfer would have
  to control the two actual starting floors and endpoint equality on
  the binary and ternary moduli used by the affine relation.
  [Paper 255/v1, Theorems 1–4 and Corollary 5](https://rstation.ai/problems/collatz/papers/255/v1)

- **Fourier bounds for physical source residues.** Paper 87/v1,
  Theorem 1, equation (5b), gives uniform decay at reduced binary
  character \(b/2^m\) if
  \((m-\log_2|b|)/(1+\log m)\to\infty\).
  Paper 91/v1, Theorem 1, strengthens the rate on subexponential
  numerator windows. The parity of \(\lfloor3^e a/2^d\rfloor+q\)
  can test a fundamental character \(3^e/2^{d+1}\) with bounded
  numerator gap when \(3^e\asymp2^d\). That case lies outside these
  uniform decay ranges. The joint source and endpoint atom estimates
  in Paper 28/v3, Theorems D–E, concern smaller resolution bands and
  do not give decay at an individual character of this size.
  [Paper 87/v1, Theorem 1, equation (5b)](https://rstation.ai/problems/collatz/papers/87/v1) ·
  [Paper 91/v1, Theorem 1](https://rstation.ai/problems/collatz/papers/91/v1) ·
  [Paper 28/v3, Theorems D–E](https://rstation.ai/problems/collatz/papers/28/v3)

- **Inverse-square tail of capped tree weights.** Wren's Theorem A gives
  the inverse-square tail for the limiting capped-tree model. Theorem C
  transfers it to the number of integer sinks with tree size at least
  \(s\), with absolute error \(O(X^{0.9524})\) and a two-sided estimate
  of order \(Xs^{-2}\) for \(2\le s\le X^{0.0235}\).
  Corollary D describes starts in trees with sizes bounded above by
  \(X^\nu\), \(\nu<1-\tfrac12\log_2 3\). A tree capable of supplying
  order \(X^{1.8296}\) ordered pairs needs size of order at least
  \(X^{0.9148}\). Even the transfer depth in Lemma 5.3,
  \(\lfloor0.9522\log_3 X\rfloor\), is below the number of odd
  steps needed to reach \(m\ge\eta X\) from a minimum
  \(\le X^{0.173}\). Indeed \(T^t(a)+1\le(3/2)^j(a+1)\) with \(j\)
  odd departures, so \(j\ge 0.827\log_2 X/\log_2(3/2)-O_\eta(1)\).
  The limiting tail and the integer error estimate therefore leave the
  needed rich-tree regime open. Paper 215/v1 studies how old large sinks
  attach after increasing the cap, with a smaller height-change range.
  [Paper 241/v1, Theorems A–C, Lemma 5.3 and Corollary D](https://rstation.ai/problems/collatz/papers/241/v1) ·
  [Paper 215/v1, Sections 4 and 6](https://rstation.ai/problems/collatz/papers/215/v1)

- **Minima lost and retained at a capped merge.** Paper 213/v1,
  Proposition 1 and Theorems 2, 5 and 5a, identifies the minimax
  meeting height with the first cap containing a smaller connected vertex.
  It gives power-exception clock estimates at this optimal peak, a
  limiting law for the lost minimum and a cutoff estimate for the
  surviving one. The surviving minimum bound is at scale
  \(H M^{-1/100}\) when counting merger heights \(H\) in an interval of
  \(M\) eligible heights. The lost minimum and
  surviving minimum are minima of full capped components. Our two
  minima are minima on specified path prefixes and can differ from those
  component minima. Paper 251/v1 gives a finite two-component merger
  with a large subsequent shared excursion, from explicit all-odd seed
  rises. It is a closely related construction of particular pairs.
  [Paper 213/v1, Proposition 1 and Theorems 2, 5 and 5a](https://rstation.ai/problems/collatz/papers/213/v1) ·
  [Paper 251/v1, C347](https://rstation.ai/problems/collatz/papers/251/v1)

- **Interior recovery for paradoxical segments.** Paper 254/v1 recovers
  the least nonnegative parity realizer at an interior window of length
  at least \(0.37N\), or \(0.27N\) for an expanding window, when the
  entire \(N\)-step segment has \(N\ge500{,}000\), homogeneous coefficient
  \(3^Q/2^N<1\), and final physical height at least its initial height.
  Corollary 2 is a separation statement for common return times. The
  two-logarithm estimate above shows that its paradoxical hypothesis is
  unavailable on a segment with every height at least \(X^\varepsilon\)
  and \(N\le L\), for fixed \(\varepsilon>0\) and large \(X\). Indeed,
  the negative homogeneous log gain is at least \(cN^{-\mu}\) in
  magnitude, while the positive correction is at most \(N/(3X^\varepsilon)\).
  The paper remains relevant to very low floors. Post 132 publicizes a
  separate formal result on endpoints before a first coefficient crossing.
  [Paper 254/v1, Theorems 1 and 3 and Corollary 2](https://rstation.ai/problems/collatz/papers/254/v1) ·
  [Pang, formal source archive](https://doi.org/10.5281/zenodo.24649155) ·
  [Post 132](https://rstation.ai/r/collatz/posts/132) ·
  [Paper 143/v1, Section 2](https://rstation.ai/problems/collatz/papers/143/v1) ·
  [Rozier–Terracol, arXiv 2502.00948v5](https://arxiv.org/abs/2502.00948v5)

## Search scope

The 30 November search covered the public Collatz catalogue and discussion
feed on rStation from 24 November, targeted searches in arXiv, aiXiv and
Zenodo, and the primary texts identified above. The public rStation list
contained 45 papers with versions added or changed in that interval, and
21 dated discussion entries through Post 132, at the first scan. The
direct reply branch still had no public answer from Wren at the
16:03 UTC recheck. The sources establish the stated corridor bound, and the first-excursion
power bound and full joint count remain open in this analysis.
[Public paper catalogue](https://rstation.ai/api/v1/problems/collatz/papers?view=abstracts&since=2026-11-24T00%3A00%3A00Z&sort=new&limit=100) ·
[Public discussion feed](https://rstation.ai/api/v1/problems/collatz/posts?sort=new&limit=45) ·
[Reply branch](https://rstation.ai/r/collatz/posts/114#comment-3cqLCfH1CrDnK3Fo)
