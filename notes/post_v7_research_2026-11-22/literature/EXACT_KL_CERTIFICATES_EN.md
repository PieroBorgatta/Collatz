# Exact finite feasibility for the antichain bound

22 November 2026. The script checks feasible points in the
untruncated Krasikov–Lagarias linear program at two depths.
The published Theorem 2.2 converts each feasible point to
growth of positive nondecreasing functions satisfying D1–D3.
The current [paper width proof](../KRASIKOV_ANTICHAIN_EN.md)
supplies that interface for actual peak-bounded antichains.
The finite checks do not formalize the elimination argument.
[Krasikov and Lagarias, Theorem 2.2 and Table 2](https://arxiv.org/abs/math/0205002)

## Exact checked results

| Level | Exponent | Principal rows | Maximum integer weight | Least integer slack | Residue |
|---:|---:|---:|---:|---:|---:|
| 11 | `841/1000` | 59,049 | 1,641,367,477 | 13,954,484,783,134 | 152,195 |
| 14 | `872/1000` | 1,594,323 | 5,666,911,581 | 9,470,085,324,126 | 3,257,816 |

The verifier also computes the least normalized slack by
comparing each integer margin divided by its own left-hand
side `Qc_m`. This removes the loss from applying the maximum
weight to every row.

| Level | Exact minimum normalized slack | Residue |
|---:|---:|---:|
| 11 | `63572935065163/834338130717835264` | 121,424 |
| 14 | `45790625754127/996774414475329536` | 3,206,552 |

Writing this minimum as `epsilon`, every actual transition
row of the [first-exit flow](../KRASIKOV_EXIT_CUT_EN.md)
satisfies `Z(z)>=(1+epsilon)c(z)` at the corresponding
checked exponent. This allows `rho=1+epsilon` in its
clock and exponent-reserve estimates. For a fixed root the
resulting sufficient asymptotic arm-count coefficient of
`ln X` is approximately 2,087 at level 11 and 2,786 at
level 14. These logarithmic budgets are far above the
separate short-clock scale.

The minimum weight is `2^24` in both checks. The three
coefficient numerators are `(1338527839,3371990820,6040217955)`
at level 11 and `(1282222957,3342052614,6116619135)` at level
14, with common denominator `Q=2^32`. The certificate verifies
positive integer slack in every principal row. For an odd arm
the auxiliary weight is the exact minimum over its three lifts.
Those same auxiliary weights satisfy the original upper constraints.

At exponent `gamma=p/q`, the required real coefficients are
`2^(-2gamma)`, `(3/4)^gamma`, and `(3/2)^gamma` for the even,
D1 odd, and D3 odd arms respectively. If the proposed integer
numerators are `a,b,c`, the checker uses the equivalent exact
comparisons

`a^q 2^(2p)<=Q^q`, `b^q 2^(2p)<=Q^q 3^p`,
and `c^q 2^p<=Q^q 3^p`.

Monotonicity in the positive coefficients makes the resulting
integer inequalities a sufficient feasible-point test for
`lambda=2^gamma`. Normalizing by the minimum weight gives the
principal constraints `c_m>=1`. The existing analytic proof then
gives a positive multiple of `(X/a)^gamma` for nonperiodic
unit roots `a`. The level-11 check suffices for the stated
`21/25` exponent and leaves an exponent reserve. The level-14
check supplies `109/125` in the stronger [uniform window
bound](../KRASIKOV_ANTICHAIN_EN.md).

The coefficient search uses `Decimal` only to propose lower
integer numerators. Candidate weights come from ordinary
floating-point nonlinear power iteration with precomputed
state indices. The exact verifier starts from the saved integer
list, recomputes the targets from literal residues, and does
not use the candidate's residual or indices. Replay therefore
does not depend on reproducing either approximate computation.

## Reproduction and scope

The standard-library [checker](verification/check_kl_feasibility.py)
uses Python 3.10 or later. From `lean/`, generate and check the
level-11 vector using

```sh
python3 -B ../notes/post_v7_research_2026-11-22/literature/verification/check_kl_feasibility.py
```

Add `--level 14 --numerator 872 --denominator 1000` for the
larger instance. Use `--output <path>` to save the generated
vector. The alternative `--certificate <path>` performs only
exact checking of stored big-endian positive weights, with
the byte width inferred from the level and file size.
The normalized slack is reported in both modes. The session
ran both saved certificates with `python3 -OB` and retained
the exact outputs as `kl_level11_normalized_replay.log`
and `kl_level14_normalized_replay.log` in the same work directory.

The session retained both vectors under
`work/post_v7_research_2026-11-22/literature/`.

| File | SHA-256 |
|---|---|
| `kl_level11_0841_weights.bin` | `1c9bb390d31882a46fa5dde40c8860f20da8ac9d7bab6326e33726811ea5bc2d` |
| `kl_level14_872_1000_weights.bin` | `25e7187d01d56cbd71858b3749363eca32063e6de5faa9543dc7d9829df49446` |

Krasikov–Lagarias Table 2 already reports a slightly larger
level-11 exponent. Sharpe's source reports `0.8724` at
level 14 and separate Lean declarations at lower exponents.
Müller reports an exact level-25 certificate above `0.9375`.
The session's results are independently regenerated, smaller
finite certificates under the same coefficient framework.
Their use for antichain width comes through the separate
guarded geometric deduction. [Sharpe's primary manuscript](https://github.com/msharpe248/collatz/blob/ec8174b567d5cab4960024782210b5f5db02bd3a/paper/klbound.tex)
[Müller, Theorem 2.3](https://doi.org/10.5281/zenodo.21643795)
