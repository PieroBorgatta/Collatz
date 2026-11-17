# Reading boundary for the sharper reciprocal/product claim

17 November 2026. Source: Nikzad–Frinkle–Bagherzadeh,
hexagon2611.00033v1, <https://hexagonmath.org/pdf/2611.00033>.
This note records an external claim's dependencies, not an imported theorem.

Theorem2.22 genuinely addresses finite shortcut paths with distinct input
states>1 and arbitrary endpoint/future. Its proof invokes a once-counted
orbit product. Corollary2.21 separately treats entry into the verified
range, a high cycle, and an injective high orbit; it does not assume that
all starts terminate.

The exact unverified finite premises are equations34–35:

- Termination and `H(y)<=2456` for every `1<=y<=D`,
  `D=28019077177231758495`.
- `rho(z)<=2^61/(3^32*993)` for every `1<=z<2^32`.
- Appendix1 additionally uses the exact finite upper count in equation164:
  `sum_{m=61}^{1000} C_hat_m/2^m<3/32`. The printed Mathematica dynamic
  program uses an upward-rounded grid, an absorbing overflow state and
  odd-count cap38. I read its one-sided rounding argument and source;
  I did not execute it or reproduce the two records.

Here the paper's `H` counts ordinary Collatz operations up to first
arrival at 1; it is a delay bound, not a bound on the maximum orbit value.
The source explicitly says the two records are assumed (page 33) and
repeats the operation-count convention on page 100.

Consequently the sharp `<1` reciprocal and `<4/3` product conclusions
remain externally unverified here. Theorem2.16 separately gives a coarser
finite-path bound by canonical endpoint counting and Holder; it does not
use those records. Its paper proof is a relevant qualitative and
quantitative precedent, distinct from local Lean verification.
