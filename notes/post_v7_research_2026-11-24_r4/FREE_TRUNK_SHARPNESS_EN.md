# The logarithmic factor for zero low departures

For every sufficiently large cap \(X\), some vertex \(y\) in an
admissible exit tree satisfies \(X/3<y<X\) and has
\(\Omega(\log X)\) distinct capped predecessors whose paths to
\(y\) have zero low odd departures. Thus at comparable heights the
factor \(1+\log X\) in the predecessor bound has the right order
already at \(k=0\).

Use reverse steps \(E(p)=2p\) and \(O(p)=(2p-1)/3\).
The odd step is low exactly when its reverse starting vertex
satisfies \(2p\le X\). On the open normalized interval \((1/3,1)\),
discard the cut \(1/2\) and consider the homogeneous rule
\(F(t)=2t\) to the left of the cut and \(F(t)=2t/3\) to its right.
Its two images are \((2/3,1)\) and \((1/3,2/3)\). The rule is
injective. For an itinerary of \(n\) ticks it gives at most \(n+1\)
open cells covering \((1/3,1)\) except at finitely many cut
preimages. In fact the image intervals of the present cells are
disjoint, so at most one splits at each next cut.

Take a widest cell, of width at least \(2/(3(n+1))\), and its
central half. Write \(c_j\) for the homogeneous slope after \(j\)
steps on the cell. Every \(c_j\) is between \(1/3\) and \(3\) since
both \(t\) and \(c_jt\) are in \((1/3,1)\). Hence the central half
at each image is at distance at least \(1/(18(n+1))\) from that
image's endpoints. For \(j<n\) this gives the same safety margin
from the cut, and for \(j\le n\) from the outer endpoints.

Start at an integer \(y\) in that central half scaled by \(X\) and
follow the prescribed affine word. Each odd inverse subtracts
\(1/3\) from its homogeneous step. The subsequent product of
slopes is \(c_j/c_i\) for an odd inverse at tick \(i\) followed
through tick \(j\). This ratio is at most 3 because for any point in
the cell its two images are in \((1/3,1)\). The total absolute
affine error at tick \(j\) is therefore at most \(j\). For
\(n=\lfloor(\log_2 X)/2\rfloor\) the physical margin
\(X/(18(n+1))\) exceeds \(n\) for all sufficiently large \(X\).
Every affine step follows the prescribed cap guard, with all odd
inverses on the high side. All states stay in \((X/3,X)\).

If the word uses \(r\) odd inverses, its final value is
\((2^n y-C)/3^r\) for an integer \(C\). Its integrality selects one
residue of \(y\) modulo \(3^r\). Final integrality implies
integrality at every earlier tick. The affine formulas have only
odd denominators, and reversing either step expresses twice the
preceding value as an integer when the next value is integral.
At an odd inverse, the integral child is odd since
\(3O(p)+1=2p\) is even. Thus these integer affine paths are actual
inverse paths. The final slope satisfies \(c_n=2^n/3^r\ge1/3\),
so \(3^r\le3\cdot2^n\).

Impose additionally \(y\equiv-1\pmod{2^8}\). By the Chinese
remainder theorem the admissible starts form a progression of
spacing \(256\cdot3^r\le768\sqrt X\), smaller than the central
scaled interval of length at least \(X/(3(n+1))\) for all
sufficiently large \(X\). Its selected integer has eight successive
odd forward departures and
\(T^8(y)=(3/2)^8(y+1)-1>4X\). Thus the first exit from \(y\) is
admissible. Every vertex on the inverse word reaches \(y\) under the
cap and belongs to that same exit tree. Repetition within the
inverse word would create a cycle inside the cap, incompatible with
this witnessed exit. The \(n\) strict predecessors are therefore
distinct. This is a paper proof.

## Exact examples

The optional standard-library script uses rational itinerary
intervals, picks a residue by integer CRT, and checks every physical
inverse edge and all eight forward odd steps. Run from the repository
root.

```sh
python3 -OB work/post_v7_research_2026-11-24_r4/check_zero_low_trunk.py \
  4294967295 4294967296 4294967297 \
  1099511627775 1099511627776 1099511627777 \
  18446744073709551615 18446744073709551616 18446744073709551617
```

| Cap | Selected root \(y\) | Strict zero-low predecessors exhibited | \(T^8(y)\) |
| ---: | ---: | ---: | ---: |
| \(2^{32}-1\) | 3,748,907,519 | 15 | 96,080,399,369 |
| \(2^{32}\) or \(2^{32}+1\) | 2,816,242,175 | 16 | 72,177,206,705 |
| \(2^{40}-1\) | 943,574,681,087 | 19 | 24,182,787,041,477 |
| \(2^{40}\) or \(2^{40}+1\) | 943,574,681,087 | 20 | 24,182,787,041,477 |
| \(2^{64}-1\) | 16,843,111,440,045,785,855 | 31 | 431,670,524,055,235,941,410 |
| \(2^{64}\) or \(2^{64}+1\) | 16,843,111,440,045,785,855 | 32 | 431,670,524,055,235,941,410 |
