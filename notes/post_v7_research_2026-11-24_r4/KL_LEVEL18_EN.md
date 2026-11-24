# Local level-18 and level-19 Krasikov row replays

24 November 2026. The finite replay uses the same positive
Krasikov–Lagarias rows and three lift minima as the earlier
[level-11 and level-14 check](../post_v7_research_2026-11-22/literature/EXACT_KL_CERTIFICATES_EN.md).
At level 18 the exponent is \(\gamma=1129/1250=0.9032\). Wren's level-18
precedent reports \(0.903270\ldots\) from a different
certificate. Müller reports a higher level-25 exponent. This
local calculation makes the slack and clock inputs reproducible
on the present workspace. [Krasikov–Lagarias, Proposition 2.1](https://arxiv.org/abs/math/0205002)
[Wren, Paper 14 v3, Table 1 and section 5](https://rstation.ai/problems/collatz/papers/14/v3)
[Müller, Proposition 3.1 and Theorem 2.3](https://doi.org/10.5281/zenodo.21643795)

The weight vector comprises \(3^{17}=129{,}140{,}163\) positive
big-endian unsigned 32-bit integers, ordered by residues
\(2,5,8,\ldots\) modulo \(3^{18}\). The three integer coefficient
numerators for the even, class-two odd, and class-eight odd
arms are \(1227946022,3312189638,6194489004\), over
\(Q=2^{32}\). Raising to the 1250th power checks that
these fractions are at most \(2^{-2\gamma},(3/4)^\gamma,
(3/2)^\gamma\) respectively.

The floating-point iteration proposes a vector after 93
iterations. The exact C++ replay recomputes every arm from
the literal residue and compares 128-bit integer products.
A separate chunked NumPy replay checks the coefficient
floors by Python integer powers, checks that its row
arithmetic fits unsigned 64-bit integers, and verifies the
normalized slack bound \(19/10^6\) by exact quotient and
remainder. Both replays give the same least integer margin.

| Quantity | Value |
|---|---:|
| Minimum and maximum weight | 585,868 and 1,073,741,823 |
| Least difference of right and left sides | \(81832818860\) at residue \(356449568\) |
| Exact minimum of the relative slack (C++) | \(250998080617/12557109983969280\) at residue \(195414035\) |
| Independently checked relative slack lower bound | \(19/10^6\) in every row |
| Certificate SHA-256 | `25f3f6861f3ab34c230409ff621086ccf1b548a3ff9b5f123664408415977476` |

For the paper deduction use \(\rho=1+19/10^6\) and
\(B=1073741823/585868\). In the
[stopped-flow estimate](PROOFS_EN.md#capped-starts-from-the-krasikov-rows)
the capacity exponent is
\[
\gamma_*=\frac{1129}{1250}+\frac{\ln(1+19/10^6)}{\ln4},
\qquad 2\gamma_*=1.806427410\ldots.
\]
The inverse cutoff is \(X/2\), so the leaves lie in
\((X/2,X]\) and the paths to their fixed branch roots have
shortcut length \(O_b(\log X)\). For moving cut roots at
most \(X/2\), the residual-mass argument also gives a
logarithmic clock uniform in the root within that cap.
These consequences follow on paper from the exact rows.

## Level 19

The same rows were generated at level 19 and
\(\gamma=909/1000=0.909\). The vector contains
\(3^{18}=387{,}420{,}489\) positive 32-bit weights.
The three coefficient numerators over \(Q=2^{32}\) are
\(1218112301,3306667673,6209073712\), in the same order.
The generator stores the iterates in single precision
at this level and proposed the vector after 78 iterations.
The two exact verifiers use the same integer arithmetic
as at level 18.

| Quantity | Value |
|---|---:|
| Minimum and maximum weight | 388,140 and 1,073,741,823 |
| Least difference of right and left sides | \(244505611939\) at residue \(242390714\) |
| Exact minimum of the relative slack (C++) | \(481773777753/19444523834802176\) at residue \(571798193\) |
| Relative slack lower bound | \(24/10^6\) |
| Certificate SHA-256 | `38b0e8219431927662cd1ce1cab768f18cb165c64a871c25a687c238b4949a87` |

For the paper arguments using the stronger local certificate set
\[
 \gamma_*=\frac{909}{1000}+\frac{\ln(1+24/10^6)}{\ln4},
 \qquad
 2\gamma_*=1.818034624265\ldots,\qquad
 B=\frac{1073741823}{388140}.
\]
The moving-root construction gives the unconditional exponent
\(2\gamma_*(1-\log_3 2)=0.670982486793\ldots\).
Earlier papers give higher exponents for predecessor counts.
The stopped-flow argument supplies the separate height and clock
conclusions needed for this pair statistic.

## Reproduction from the project root

~~~sh
notes=notes/post_v7_research_2026-11-24_r4/verification
work=work/post_v7_research_2026-11-24_r4
mkdir -p "$work"
c++ -std=c++17 -O3 -Wall -Wextra "$notes/kl_rows.cpp" -o "$work/kl_rows"
"$work/kl_rows" verify 18 1227946022 3312189638 6194489004 "$work/kl_level18_09032.bin"
.venv/bin/python -OB "$notes/replay_kl_numpy.py" "$work/kl_level18_09032.bin"
shasum -a 256 "$work/kl_level18_09032.bin"
"$work/kl_rows" verify 19 1218112301 3306667673 6209073712 "$work/kl_level19_0909.bin"
.venv/bin/python -OB "$notes/replay_kl_numpy.py" --gamma 0.909 "$work/kl_level19_0909.bin"
shasum -a 256 "$work/kl_level19_0909.bin"
~~~

If the local weight file is absent, generate it before
verification by substituting `gen` for `verify`. The files use
516,560,652 bytes at level 18 and 1,549,681,956 at level 19.
Different floating-point iteration
rounding may yield a different feasible vector. The constant
\(\rho\) used above requires the independent normalized slack
test, and the displayed \(B\) uses the recorded range of
weights. The local `.venv` invocation is for the independent
verifier's NumPy dependency.

The weight files sit under the untracked `work/` directory.
The row comparison is finite arithmetic. The paper deduction
and the new Lean declarations have separate checks.
