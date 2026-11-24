# A clocked Krasikov cut at the full row exponent

The stopped inverse flow retains its full exponent even when the
positive Krasikov row inequalities have no uniform strict margin.
The row probabilities already contract on every two successive
arms. This gives a logarithmic clock and transfers the reported
level-25 rows to the rich ordered-pair statistic.

## From feasible rows to short capped leaves

Fix an exponent \(0<\gamma\le1\) and a finite positive residue
weight vector \(c\) satisfying the three Krasikov–Lagarias rows.
The retained inverse arm from a class-two vertex \(z\) always
includes the endpoint \(4z\) via \(2z\). At \(z\equiv2\pmod9\)
there is also the arm to \((4z-2)/3\) via \((2z-1)/3\).
At \(z\equiv8\pmod9\) there is also the one-step arm to
\((2z-1)/3\). All retained arm endpoints are class two modulo 3.
Write \(g(z,v)\) for the homogeneous forward gain of the arm to
\(z\) from endpoint \(v\). The three possibilities are
\(1/4,3/4,3/2\), in the displayed order. The actual value \(v\)
has one of the three lifts used in the row minima. Thus
\[
Z(z)=\sum_v g(z,v)^\gamma c(v)\ge c(z).
\]
Use the transition probability \(g(z,v)^\gamma c(v)/Z(z)\).
Since \(\gamma\) and the vector are fixed, the arm numerator
is always between positive constants \(A\) and \(B\).
At a two-arm vertex each transition is at most
\(q=B/(A+B)<1\). The only one-arm vertex class is \(5\bmod 9\),
whose next endpoint is \(4z\equiv2\pmod9\), a two-arm vertex.
Along any path of \(n\) arms its weight is therefore at most
\(q^{\lfloor n/2\rfloor}\).

Start with weight one at any positive, nonperiodic class-two
root \(a\le H=X/2\). Expand the arms to the actual shortcut
edges and stop at the first inverse vertex exceeding \(H\).
Every infinite retained path would have distinct vertices and
cannot remain in the finite cap, so the stopped tree is finite
and the leaf weights sum to one. A stopped path whose shortcut
length exceeds \(2n\) had completed \(n\) arms under the cap.
There are at most \(\lfloor H\rfloor\) such compressed endpoints,
since the root is nonperiodic and each integer occurs at most
once in its inverse tree. Hence the total weight of long paths
is at most \(Hq^{\lfloor n/2\rfloor}\). For
\(n=O_{c,\gamma}(1+\log X)\) this is at most \(1/2\), uniformly
in the root \(a\le X/2\).

Separately, coefficient feasibility gives the capacity bound
\[
\prod_{\text{completed arms }z\leftarrow v}
     \frac{g(z,v)^\gamma c(v)}{Z(z)}
\le \frac{\max c}{\min c}(a/v_{\rm end})^\gamma .
\]
Indeed \(g(z,v)v\le z\), and both ratios telescope. A path
that stops on the first edge of a two-edge arm already
carries the full arm probability, and its intermediate height
is at most the full endpoint's height. So every stopped leaf
has weight at most \((\max c/\min c)(a/H)^\gamma\).
Every inverse edge increases by at most a factor of two.
The leaves lie in \((X/2,X]\), and all earlier vertices on the
inverse route are at most \(X/2\). The total short-leaf weight
at least \(1/2\) gives at least
\[
\frac{\min c}{2\max c}(H/a)^\gamma
\]
such leaves arriving at \(a\) in \(O_{c,\gamma}(1+\log X)\)
shortcut steps. The proof retains the full exponent \(\gamma\).
A separately verified strict margin can still improve
the capacity exponent by the earlier stopped-flow argument.
[Previous stopped-flow proof](../post_v7_research_2026-11-24_r4/PROOFS_EN.md#capped-starts-from-the-krasikov-rows)

[R4CutClock.lean](verification/R4CutClock.lean) checks the
two-arm probability bound, the residue after a one-arm row,
the path-product bound, and the finite surviving-mass estimate.
The construction of the stopped Collatz tree, the capacity
telescoping, and the ensuing asymptotic transfer are on paper.

## A stronger external-input exponent and a smaller wall

Use Müller's reported feasible level-25 rows at
\(\lambda=1915297/10^6\), with
\(\gamma_{25}=\log_2\lambda=0.9375681\ldots\).
The inequalities in Proposition 3.1 and Theorem 2.3 are
exactly the rows used above. The report supplies the input
feasibility. Its 282,429,536,481 row check has not been
replayed locally. The original Krasikov–Lagarias predecessor
bound alone is a count below the cap, whereas the argument
above supplies a first crossing of \(X/2\), the upper band,
and a separate uniform clock. [Krasikov–Lagarias, Proposition 2.1](https://arxiv.org/abs/math/0205002)
· [Müller, Theorem 2.3 and Proposition 3.1](https://doi.org/10.5281/zenodo.21643795)
· [Müller's source archive](https://github.com/yajm/krasikov_lagarias_lower_bound_code)

If a positive unbounded orbit exists, fix a unit \(b\) on its
forward tail. Choose \(m=2^j b\equiv2\pmod9\), \(0\le j\le5\).
Both class-two roots \(4m\) and \((4m-2)/3\) are nonperiodic
and enter \(m\) through different children. The stopped
count in each arm is \(\gg_b X^{\gamma_{25}}\). The previous
poor-arm bound discards \(O_b((1+\log X)X^{0.823122})\) seeds
in each arm whose low count to \(m\) is at most \(\lfloor h/4\rfloor\).
Every ordered cross pair of the remaining leaves first meets
at \(m\), satisfies both low-count filters, and has clocks
at most \(L\) for all large \(X\). The fixed unbounded tail
through \(b\) supplies a common admissible exit, even with
arbitrarily long travel and intervening reentries after
the first exit. It follows that, using the reported rows,
\[
R_4(X)\gg_b X^{2\log_2(1915297/10^6)}
        = X^{1.8751363\ldots}
\]
for every sufficiently large real \(X\). This strengthens the
exponent from the locally replayed rows without changing that
local verification status. The separate external analytic
result in the [quadratic limit note](../post_v7_research_2026-11-24_r4/EXTERNAL_LIMIT_EN.md)
has stronger asymptotic order and uses a different set of
external results.

The rational inequality
\[
 1915297^{20000}>10^{120000}2^{18751}
\]
implies \(2\gamma_{25}>1.8751\). The auxiliary wall
\(Y=X^{1/8}\) now suffices for the high-arm deletion, whose
main cost is \(X^{1.875}\) times a power of \(\log X\).
A pointwise merger height \(O(Y^r)\) for a fixed \(r<8\)
would exclude the high-meeting remainder at this wall.
The local comparisons in the other notes use \(Y=X^{0.173}\).
The [new local level-20 replay](LOCAL_KL_EN.md) also uses the
clocked transfer and sharpens the subsequent minimum wall.
