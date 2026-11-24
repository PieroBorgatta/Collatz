# Local level-20 rows at \(\gamma=2287/2500\)

The local refinement raises the feasible row exponent from \(0.914\)
to \(2287/2500=0.9148\). The existing level-20 vector initialized the
proposal. The new generator uses one packed array with twenty bits
per retained class-two or class-eight row. It lowers a coordinate
only when its current inequality misses the prescribed margin, and
recovers the one-arm rows at export. The generator reported no
remaining updates after 54 passes. The integer replays, using the
full vector including the one-arm class, establish feasibility.
A fresh run of the retained generator also stopped after 54 passes
and reproduced the certificate byte for byte.

The coefficient numerators over \(2^{32}\) are \(1208357330\),
\(3301154913\), and \(6223692759\) for the even, class-two odd,
and class-eight odd arms. The Python verifier checks each exact floor
by raising to 2500 and comparing integers. The C++ replay evaluates
the literal residue inequalities in unsigned 128-bit arithmetic.
The independent chunked NumPy replay uses array indices and the
three-lift minima and checks its 64-bit arithmetic bounds.

| Recorded quantity | Exact value |
|---|---:|
| Number of rows | 1,162,261,467 |
| Certificate bytes | 4,649,045,868 |
| Minimum and maximum weights | 257,303 and 1,073,741,823 |
| Least integer margin and residue | 13,425,649,326 at residue 643,427,708 |
| Minimum relative margin and residue | \(25616850834/3112880626991104\) at residue 2,486,436,299 |
| Independently replayed relative lower bound | \(8/10^6\) |
| SHA-256 | `450cacc803df18dd988acf1b25c20717fa7172a971ed06d794c06b97743d9424` |

Use \(\rho=1+8/10^6\) in the stopped-flow capacity estimate of the
[previous paper proof](../post_v7_research_2026-11-24_r4/PROOFS_EN.md#capped-starts-from-the-krasikov-rows)
and use the [clocked cut](CLOCKED_KL_EN.md) for the uniform
logarithmic time bound. For an unbounded positive orbit the
same fixed-unit construction and low-count deletions give
\[
R_4(X)\gg_b X^{\xi_{\rm loc}}, \qquad
\xi_{\rm loc}=\frac{2287}{1250}+\log_2(1+8/10^6)
 = 1.829611541514\ldots
\]
for every sufficiently large real cap, with one fixed first
meeting whose future follows the unbounded orbit.
The row scan is finite arithmetic. The asymptotic implication
uses the paper transfer and the earlier proofs.

At this comparison one can leave the initial wall at
\(X^{0.173}\) and impose the smaller premeeting-minimum wall
\(X^{0.1624}\) on at least one arm. The cost of both minima
being at or above that wall is \(O(X^{1.82948}\operatorname{polylog} X)\)
by \(\delta<19/20\). The remaining support has
\(O(LX^{0.15428})\) locations for \(m\ge X^{0.258}\), using
the moving-floor version of the
[premeeting-minimum bound](PREMEETING_MINIMA_EN.md).

## Reproduction

Run from the project root. The required warm certificate
is the previously replayed level-20 vector at \(0.914\).
Its original generation and verification commands are in the
[previous level-20 note](../post_v7_research_2026-11-24_r4/KL_LEVEL18_EN.md#reproduction-from-the-project-root).

~~~sh
current=notes/post_v7_research_2026-11-24_r4_followup/verification
previous=notes/post_v7_research_2026-11-24_r4/verification
old=work/post_v7_research_2026-11-24_r4
work=work/post_v7_research_2026-11-24_r4_followup
mkdir -p "$work"
c++ -std=c++17 -O3 -Wall -Wextra "$current/kl_followup_warm.cpp" -o "$work/kl_followup_warm"
"$work/kl_followup_warm" 20 1208357330 3301154913 6223692759 \
  105 "$work/kl_level20_09148.replayed.bin" "$old/kl_level20_0914.bin"
c++ -std=c++17 -O3 -Wall -Wextra "$previous/kl_rows.cpp" -o "$work/kl_rows"
"$work/kl_rows" verify 20 1208357330 3301154913 6223692759 "$work/kl_level20_09148.replayed.bin"
.venv/bin/python -OB "$current/check_kl_followup.py" --slack 8 "$work/kl_level20_09148.replayed.bin"
shasum -a 256 "$work/kl_level20_09148.replayed.bin"
~~~

The search at \(0.915\) was stopped without a complete candidate.
Its logged floating-point deficits concern those attempted
iterates. The certified conclusion here is at \(0.9148\).
