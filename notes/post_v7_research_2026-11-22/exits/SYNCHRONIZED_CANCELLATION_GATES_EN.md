# Inherited cancellation gates with a synchronized expansion

22 November 2026. Paper proof for actual critical exits. The companion
remains the original \(b-2\) through any legal mixed \(12,212\) preload.
The continuation permits an arbitrarily long actual exponent-one run
after the cancellation.

## Both cancellation signs

Suppose the observed endpoint of a supplied cancellation is \(z\), and
the inherited companion at this stage is \(v\). Both are positive
odd units. Write its identity as \(9v+1=2^t z\) or \(9v-1=2^t z\),
with \(t\) the actual valuation.

For the plus sign and \(t\ge3\), the companion has the exact word \(11\)
to \(w=2^{t-2}z+1\). Its affine numerator is \(9v+5=4w\), and \(w\) is odd.
For the minus sign and \(t\ge4\), the exact word is \(21\) to
\(w=2^{t-3}z+1\), since \(9v+7=8w\). The odd endpoint gives exact
valuations from \(v\) in each case.

When \(w=4z+1\), any actual next observed exponent \(h\ge1\) gives a
merger. The numerators satisfy \(3w+1=4(3z+1)\), so the alternate
exponent is \(h+2\) and the last parents differ. This uses \(t=4\)
for the plus sign and \(t=5\) for the minus sign.

When \(w=2z+1\), the companion next uses exponent one and reaches
\(3z+2\). If the subsequent observed word from \(z\) begins with
\(1^j\) for \(j\ge0\), the alternative follows the same \(j\) ones
and remains \(3z_j+2\) at \(z_j=S^j(z)\). The shifted heights
differ by a factor three, so the exact exponent-one condition and
the relation persist together. If the next observed exponent is
two, its endpoint \(y=(3z_j+1)/4\) has alternate parent
\(3z_j+2=4y+1\). The next observed exponent \(h\) therefore
merges by the same \(h+2\) alternate step. This uses \(t=3\)
for the plus sign and \(t=4\) for the minus sign.

## Composition with the critical prefixes

Let \(P=(1,2)\), \(Q=(2,1,2)\), and suppose the observed preload
\(p\in\{P,Q\}^*\) is actual from \(b\). The substitution
\(\sigma(p)\) uses \(21\) for \(P\) and \(113\) for \(Q\).
At paired boundaries the states are \((x,x-2)\), and the
paths have equal odd counts and exponent totals. See the
[critical renewal table](../../post_v7_research_2026-11-17/agents/A_CRITICAL_F3_F4_RENEWAL_EN.md).

The triple \(111\) with companion exponent three gives \((9u+8,u)\).
Any actual run of \(r\) ones preserves this relation. From it, the
companion exponent four exposes the plus cancellation with observed
exponent \(4+t\). The triple \(112\) with companion exponent four
gives \((9u+4,u)\). From it, companion exponent two exposes the
plus cancellation with observed exponent \(2+t\).

An actual exponent two at a synchronized \(9u+8\) boundary
leads to \(9v+4\) with companion exponent two. An actual
exponent three there leads to \(9v+2\) with companion exponent
three. An actual exponent one at \(9u+4\) also leads to
\(9v+2\), with companion exponent one. At \(9v+2\), an actual
observed exponent at least two forces a companion exponent one
and exposes the minus cancellation with observed exponent \(1+t\).
These are direct substitutions of \(3u+1=2^g v\) in the paired
affine relations.

The critical entries leave the observed odd count ahead by two
and the exponent totals equal until the cancellation. The
cancellation exponents differ by \(t\). The compensating \(11\)
or \(21\) pays the odd-count difference. In the direct gates,
this word and the two extra terminal divisions pay the exponent
difference. In the synchronized gates, one additional alternate
exponent-one step balances the later observed exponent-two
step in odd count. Its cost and the extra terminal divisions,
after crediting the observed exponent two, pay the exact
remaining exponent difference.

The table gives four examples, with arbitrary \(r,j\ge0\) and
actual \(h\ge1\). All words read from left to right.

| Observed from \(b\) | Alternate from \(b-2\) |
| --- | --- |
| \(p\,(1,1,1)1^r(7)1^j(2,h)\) | \(\sigma(p)\,(3)1^r(4)1^{j+3}(h+2)\) |
| \(p\,(1,1,2,5)1^j(2,h)\) | \(\sigma(p)\,(4,2)1^{j+3}(h+2)\) |
| \(p\,(1,1,1)1^r(3,5)1^j(2,h)\) | \(\sigma(p)\,(3)1^r(3,1,2,1,1)1^j(h+2)\) |
| \(p\,(1,1,2,1,5)1^j(2,h)\) | \(\sigma(p)\,(4,1,1,2,1,1)1^j(h+2)\) |

The last two use minus \(t=4\). The older \(111,8\) and \(112,6\)
guards use plus \(t=4\). Minus \(t=5\) also gives direct
one-further-step gates, for example after \(1111^r36\) or
\(11216\).

The complete paths have the same homogeneous gain and different
last parents. A positive odd unit \(b\) has a unit companion
when \(b\equiv1\pmod3\). When \(b\equiv2\pmod3\), omit its
companion's first actual step. If the preload is empty or
starts with \(P\), the omitted exponent is at least two, so
the repaired unit is below \(b\). This changes the companion's
clock and gain and preserves the different last parent. A
preload starting with \(Q\) already descends on its first
observed step from \(b>1\). Thus the gates apply to the
corresponding least-divergent cases.

During the additional expansion the companion's odd states
are exactly \(3z_j+2\), with final competing parent \(4y+1\).
For a supplied nonperiodic merger target the alternate
arrival is automatically first, including time zero.
An inverse-prefix-free catalogue needs its own check.

## Verification and scope

The local plus and minus calculations use the classical
parity cylinder and the inherited-pair boundary already in
the project. The new deduction is the continuation through
the entire actual post-cancellation run at the stated
valuations. The plus-sign construction passed an independent
collaborating-agent review, including original-source and
unit repairs. Exact executable tests checked 576 witnesses,
including both signs, variable run lengths and terminal
exponents, and 288 unit repairs. [Executable arithmetic check](../../../work/post_v7_research_2026-11-22/exits/check_exit_arithmetic.py)

Fixed-companion delay results address other
observed classes. [Sylve recursions, *Eight-step Collatz descent
with arbitrarily delayed coalescence of a designated affine
pair*, v1](https://rstation.ai/problems/collatz/papers/204/v1).

This is a paper result for the displayed guards. The other
cancellation values and arbitrary changes of residual
sign remain open.
