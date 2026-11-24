# High-precision terms in the Syracuse correlation renewal

24 November 2026. Sultanow's repository manuscript v4m, commit
`f86426955777e5af89ba43ae61d75c9f34daa849` at 10:10:01 UTC on
23 November, adds a first-hit decomposition of the Syracuse correlation
energy. Its equal-total component admits a bound after summing the energy's
displacement weights. Consequently only ternary precisions logarithmic in
the total depth need further control in its near-resonance sum. The
regular term and low-precision terms remain open.
[Sultanow, pinned v4m Appendix F](https://github.com/Sultanow/collatz/blob/f86426955777e5af89ba43ae61d75c9f34daa849/07%20Basins%20of%20Attraction/docs/main.tex) ·
[Earlier fixed-displacement spacing](../../post_v7_research_2026-11-22/literature/SULTANOW_CORRELATION_EN.md)

## The stated renewal

Let \(A,B\) be independent words of \(k\) geometric valuations,
with letter probabilities \(2^{-a}\), totals \(D_A,D_B\), and
Syracuse offsets \(\beta_A,\beta_B\). For even nonzero \(d\) put
\(g_d(x)=2^d x+(2^d-1)/3\). Use the manuscript's notation
\[
 w_d(k,r)=3^k\Pr\{D_A-D_B\equiv d\pmod{2\cdot3^{r-1}},\quad
                  \beta_B\equiv g_d(\beta_A)\pmod{3^{k+r}}\}
 \quad (r\ge1).
\]
For \(r=0\) omit the clock congruence. The energy mixture is
\(w_E(k,r)=\sum_{d\in 2\mathbb Z\setminus\{0\}}2^{-|d|}w_d(k,r)\).
Sultanow's Proposition *First-hit decomposition* splits a word
at its first match of the descending precision \(N-k\). If the
split occurs at clock \(k'\), its affine state is the identity
modulo \(3^{N-k'}\). Any remaining inverse step divides by three
at most once, so the continuation uses the corresponding identity
kernel through the final precision. Thus its first-hit mass
\(F_E(k,r)\) is at most \(w_E(k,r)\), and
\[
 E_{N+1}=F_E(N,0)+\sum_{r=1}^N F_E(N-r,r)H_2(r),
\]
where \(H_2(r)\) is the squared density of the finite Syracuse law,
integrated against Haar measure. This is an exact positive identity.

## The exact-total term after summing displacements

For a word \(A\), let \(C_A=2^{D_A}\beta_A\) and
\(X_A=2^{D_A}+3C_A\). The numerators \(X_A\) are distinct over
all length-\(k\) words, including different totals. Decode the
strictly decreasing powers of two from the low end, repeatedly
removing the term with its known odd coefficient. On the exact
clock difference \(D_A-D_B=d\), multiplication of the offset
congruence by \(3\cdot2^{D_B}\) gives precisely
\(X_A\equiv X_B\pmod{Q_r}\), where \(Q_r=3^{k+r+1}\).
This multiplication works for either sign of \(d\).

For an ordered pair on that exact clock difference the mixture
weight, before \(3^k\) normalization, is
\[
 2^{-|d|}2^{-D_A-D_B}=4^{-\max(D_A,D_B)}.
\]
Charge each unordered pair to its larger numeric numerator \(X_A\).
There are at most \(X_A/Q_r\) smaller positive numerators in its
congruence class, and each pair has weight at most \(4^{-D_A}\),
regardless of which total is larger. The evenness and nonzero
constraints on \(d\) only remove pairs. The earlier tilted
moment identity \(\sum_A4^{-D_A}X_A=k+1\) gives
\[
 w_E^{=}(k,r)\le 2\,3^k Q_r^{-1}\sum_A 4^{-D_A}X_A
                  =2(k+1)3^{-r-1}.                            \tag{1}
\]
The factor two restores the ordered pairs. In the moment identity,
\(\sum_A4^{-D_A}2^{D_A}=1\). For the remaining term use the
independent law \(3\cdot4^{-a}\) on each letter. The mean of
\(2^a/3\) under this law is one, so
\(\mathbb E(C_A/3^k)=k/3\) by summing over suffix positions.

## The clock-alias term

If the total difference is congruent to \(d\) in the stated
modulus and is unequal to \(d\), then
\(|D_A-D_B-d|\ge2\cdot3^{r-1}\). At least one of
\(|d|,D_A-k,D_B-k\) is at least \(3^{r-1}\). For the first
possibility sum the geometric \(2^{-|d|}\) weights. For the
other two, the elementary geometric moment
\(\mathbb E(3/2)^{a-1}=2\) gives a Markov bound for the word
excess. Discarding the offset congruence in both cases yields
\[
 w_E^{\ne}(k,r)\le C\,6^k(2/3)^{3^{r-1}}                  \tag{2}
\]
with an absolute constant. This includes the zero-length
word by its direct interpretation.

## Consequence for high precision

The elementary second-moment estimate in the previous session is
\(H_2(r)\le24r(1+r/3)+2\) for \(r\ge1\). Set
\(r_0=1+\lceil2\log_3(N+2)\rceil\). Then for all \(N\ge1\)
\[
 \sum_{r_0\le r\le N}F_E(N-r,r)H_2(r)
 \ll (N+1)\sum_{r\ge r_0}(r+1)^2 3^{-r}
       +N^3\,6^N(2/3)^{(N+2)^2}
 \ll \frac{(1+\ln(N+2))^2}{N+1}.                            \tag{3}
\]
An empty range contributes zero. This is an aggregate estimate at
finite depth and retains the actual mixture normalization. V4m's
large-deviation lemma separately establishes decay for fixed \(d\)
in a far regime linear in the word length. The threshold in (3)
uses the exact-total cancellation across mixed displacements and
is logarithmic. It gives no bound for \(F_E(N,0)\), nor for the
remaining \(1\le r<r_0\) terms.
[Elementary second moment](../../post_v7_research_2026-11-22/TERNARY_DEPTH_AND_FIXED_TOTAL_EN.md)

For any fixed \(u>0\), the same calculation at
\[
 r_1=1+\left\lceil\log_3\!\left[
       (N+2)(1+\ln(N+2))^{2+u}\right]\right\rceil
\]
bounds the sum over \(r\ge r_1\) by
\(O_u((1+\ln(N+2))^{-u})\). Its exact-total term is
\(O((N+1)(r_1+1)^2/3^{r_1})\), while its alias term is
smaller than every inverse power of \(N\).

## Scope of the current manuscript claims

The broad decorrelation conjecture still uses one pair of constants
\(A,B\) for every integer translate and every fixed affine isometry.
The previous counterexample therefore still applies to this draft.
The special family \(g_d\) does not contain those integer translations.
The draft displays an identity for the ratio of the *total* correlations
in terms of a single weighted residue-class average. That identity
alone gives neither an equivalence with summable convergence of the
whole class distribution nor a criterion for the *regular* killed
term \(F_E(N,0)\). A direct sufficient criterion for the regular term
would be a uniform bound on the sum of positive one-step biases of
its surviving paths. Indeed, their normalized distribution at each
step weights the six classes by the row sums, after which the killed
mass is removed. Such a bound would have to be proved for the
precision-dependent killed process. The numerical Run O measures
finite-depth behavior and does not provide this uniform estimate.
[Earlier integer-translation obstruction](../../post_v7_research_2026-11-22/literature/SULTANOW_CORRELATION_EN.md)

## Finite replay

The standard-library check verified direct congruence against
numerator spacing at depths one through four and extra precisions
one through four, using all words with total at most fourteen.
It checked numerator injectivity, the applicable finite tilted
sum and the weighted pair bound. For example, at depth four
there were 524, 145, 36 and 7 unordered exact-total pairs at the
four successive precisions. An independent recursion over the
truncated alphabet \(\{1,2,3\}\) also checked the rational first-hit
identity through depth four for each even displacement from
\(-8\) through \(8\). The replay is a finite arithmetic check
and the estimates above are paper proofs.
[Replay](../../../work/post_v7_research_2026-11-24/literature/check_sultanow_renewal.py)
