# The deficit of the optimum in a narrow source band

22 November 2026. In a sufficiently narrow fixed height band, an
actual inverse antichain can retain nearly all the weighted mass.
Every positive-width band still forces a strictly positive loss.
The loss is bounded by the first near-resonance of two integer
logarithms. This is a paper deduction from the fixed-mark
progression and late-height estimates.
[Comparable-band optimum](../COMPARABLE_BAND_OPTIMUM_EN.md) ·
[Actual first-exit limit](../FIRST_EXIT_TRACE_LIMIT_EN.md)

Keep the positive nonperiodic marked odd target \(y\), its excluded
parent, and the relative odd weighted density \(\Lambda>0\) from the
band optimum. Let \(R>1\), \(L=\ln R\), and write \(K(R)\) for the
unit-source optimum divided by \(y\Lambda\) in the limit. The whole
unit band has limiting mass \(y\Lambda L/3\). Set
\[
 \mathcal D(R)=L/3-K(R),\qquad
 m_s=\min\{n\ge1:\ \exists D\ge n,\quad
                    0<|n\ln3-D\ln2|<s\}.
\]
Irrationality of \(\ln3/\ln2\) makes \(m_s\) finite for every \(s>0\).
For \(0<L\le\ln(3/2)\) choose any integer \(D\) witnessing
\(m_{L/2}\). Then
\[
 \frac{L}{12R\,2^D}\ \le\ \mathcal D(R)\ \le\
 \frac{L\sqrt R}{3(1-\rho)}\rho^{m_L},\qquad
 \rho=\frac{\sqrt3}{2\sqrt2-1}<1.                    \tag{1}
\]
In particular the omitted fraction is at most
\(C\exp(-c L^{-1/\kappa})\) for \(\kappa=4.116201\) using the
published logarithm bound below, or for every \(\kappa>2\) using
Jha's externally verified preprint. The lower bound in (1) is
strict for every such \(L>0\). For a wider band its deficit is at
least the deficit of any narrower contained band. All limits fix
\(R\) before letting \(X\) grow.

## Upper bound on the deficit

In the band \([X,RX)\) take every actual marked unit odd source
whose subsequent odd states through first arrival at \(y\) avoid the
band. These sources form an antichain. Let \(S_n\) be the sum of
\(n\) independent log multipliers \(\ln3-A_i\ln2\), with
\(\Pr(A_i=a)=2^{-a}\), \(a\ge1\). Replacing the first-exit condition
at each finite-prefix time by avoidance of \([X,RX)\) gives the
limiting gain of this antichain as
\[
 \frac{y\Lambda}{3}\int_1^R
       \Pr\{z e^{S_n}\notin[1,R)\text{ for all }n\ge1\}\,\frac{dz}{z}.
\]
The finite parity test has two possible height boundaries at each
step. The same weighted progression count applies off those
boundaries. The relative late-high estimate controls all missed
returns because the band starts at \(X\). This justifies the
infinite horizon for the actual marked paths.

A return in the model forces \(|S_n|<L\). The increment word has
\(S_n=n\ln3-D'\ln2\) with \(D'\ge n\), and this is nonzero,
so \(n\ge m_L\). Exponential Markov with parameter \(1/2\)
and the geometric sum give
\[
 \Pr\{\exists n\ge m_L:S_n\ge-L\}
 \le\sqrt R\sum_{n\ge m_L}\rho^n,
 \qquad \mathbb E e^{S_1/2}=\rho.
\]
Subtracting the antichain mass from the total gives the upper bound.

## Lower bound on the deficit

Let \(n=m_{L/2}\), \(G=3^n/2^D\), and choose one composition
of \(D\) into \(n\) positive valuations. This fixes one
\((D+1)\)-bit shortcut word, including the final odd bit.
The word is realized by one exact residue modulo \(2^{D+1}\).
On it, \(U^n(v)=Gv+C\) with a fixed \(C\ge0\). Sources are
also required to be odd units and to have the given terminal mark.
Both endpoints are in the band on the interior of
\([1,R)\cap G^{-1}[1,R)\) in the coordinate \(v/X\), up to
vanishing boundary errors. The log length of this interval is
\(L-|\ln G|>L/2\). Its weighted progression count gives precisely
\[
 \frac{y\Lambda}{3\,2^D}(L-|\ln G|)
\]
as the limit of the total initial endpoint mass of the pairs.
The terminal mark is shared at the other endpoint since the
initial fixed-length paths stay above both marked targets, and
\(U^n(v)\) is a unit automatically.

Use these pairs as directed edges from the source to its later
endpoint. There is at most one edge out of each vertex and at most
one in, by the positive affine slope on the prescribed word. The
nonperiodic root rules out cycles. Alternate edges on each finite
path give two matchings. Assign an edge the smaller raw gain of
its two endpoints. This gain is at least the initial endpoint's
gain divided by \(R\), because the endpoint ratio is at most
\(R\) and the earlier endpoint has additional correction factors
at least one. The heavier matching accounts for at least half of
this edge weight. Every antichain omits one endpoint of each of
its edges. After the limit, the loss is at least
\(y\Lambda(L-|\ln G|)/(6R\,2^D)\), giving (1).

For the chosen range of \(L\), \(D\le2n\). Consequently the
strict lower bound also has the form
\(cL\exp(-C m_{L/2})\). Dirichlet approximation gives
\(m_{L/2}=O(1/L)\), so one may use the weaker bound
\(cL\exp(-C/L)\) without an upper irrationality measure.

## Two-logarithm input and verification status

Bondareva, Luchin, and Salikhov's Theorem 1 gives
\(|h+h_1\ln2+h_2\ln3|>H^{-4.116201}\) for sufficiently large
\(H=\max(|h_1|,|h_2|)\). Take \(h=0\), \(h_1=-D\),
\(h_2=n\). In a near resonance \(D=O(n)\), and the finite
small-coefficient forms can be absorbed into a positive lower
constant. Thus \(m_L\ge c L^{-1/4.116201}\) for all sufficiently
small \(L\). The theorem is a three-term bound although this
application uses only the two logarithms. It strengthens the
published 2014 bound at exponent \(4.1163051+\varepsilon\).
[Bondareva–Luchin–Salikhov, 2018, Theorem 1, pp. 18 and 23](https://www.mathnet.ru/eng/cheb619) ·
[Wu and Wang, 2014, Theorem 1](https://doi.org/10.1016/j.jnt.2014.03.007)

Jha's October 9 preprint gives, in its literal Lean statement,
\(|\ln3/\ln2-D/n|\ge n^{-3-\varepsilon}\) for all integers
\(D\) and every sufficiently large natural denominator \(n\).
Multiplying by \(n\ln2\) gives the separation above with
any \(\kappa>2\). The theorem covers unreduced fractions and
asserts a cutoff without an explicit numerical value. The Zenodo
deposit is v1 and the GitHub public source release is v1.1 at
`8a43e6032ae33045cd76c76b34b7383391187ed0`.
On November 20 an independent report reproduced a clean build
after modifying only the two library root globs in
`sources/lean/lakefile.toml`, at commit
`2da397ecf69ef2990b4a84805387827cc13c6181`. The report gives the
standard three axioms for the exact theorem and all 916 local
modules passing `leanchecker`. The separate successful GitHub
Actions run covers 914 modules in its actual import closure.
The author additionally reports an initially empty-kernel replay
of 116,922 declarations. The exact theorem statement, patch and
successful run metadata were inspected here. We use the published
2018 estimate separately from this unrefereed external result and
its reported Lean checks.
[Jha, Zenodo v1](https://doi.org/10.5281/zenodo.23256301) ·
[Tagged Lean statement](https://github.com/rohitkrjha/log23-measure/blob/v1.1/sources/lean/PaperStatement.lean) ·
[Independent clean-build report](https://github.com/rohitkrjha/log23-measure/issues/1) ·
[Configuration patch](https://github.com/douzebis/log23-measure/commit/2da397ecf69ef2990b4a84805387827cc13c6181) ·
[Independent hosted run](https://github.com/douzebis/blog.atlant.is/actions/runs/44687110127)

Earlier Collatz uses of the same two-logarithm separation compare
cycle multipliers close to one, or derive coefficient-stopping
restrictions. The deficit here uses all comparabilities inside a
band, with the exponent governing the first time at which a
near-identity multiplier can occur. For the separate nearby-source
application, the proportional correction along two actual paths
replaces the cycle correction.
[Simons–de Weger, 2005, Lemmas 12–13](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/117/1/82263/theoretical-and-computational-bounds-for-m-cycles-of-the-3n-1-problem) ·
[Nearby actual source clocks](../exits/UNEQUAL_CLOCK_DEPTH_FLOOR_EN.md)
