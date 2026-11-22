# Returning to the original companion after critical exits

22 November 2026. Paper proof for actual supplied valuation words.
The displayed critical blocks return the inherited companion to
gap two, with no odd-count or shortcut-clock discrepancy. They
compose with both older macro blocks, with one another, and with
terminal gates at a later supplied boundary.

## A local return after cancellation

Suppose the paired positive odd states are \(z,w=8z+1\), with
equal accumulated odd counts and the observed shortcut time three
ahead. If the actual observed word from \(z\) begins
\(W=1^8(4)\) and reaches \(y\), then the alternate word from
\(w\) is exactly \(U=(21)^3(2,3,1)\) and reaches \(y-2\).
Each superscript on a word means repetition.

The words both have length nine. Their total exponents are 12
and 15, and their affine numerator constants are 19,171 and
68,149. Thus their formal evaluations obey
\[
F_U(8z+1)=\frac{3^9(8z+1)+68149}{2^{15}}
         =\frac{3^9 z+19171}{2^{12}}-2=F_W(z)-2.
\]
The observed multiplier \(3^9/2^{12}>4\) and positive
constant give \(y>4\), so \(y-2\) is positive and odd.
The exact odd endpoint makes the whole word \(U\) actual.
Its three extra shortcut ticks pay the inherited lead and its
odd count matches that of \(W\).

During this local return the alternate shortcut peak is less than
\(4/9\) of the observed shortcut peak. In fact the largest alternate
odd parent is the state \(p\) after \((21)^3\), where
\(p+7=(9/8)^3(w+7)=(729/64)(z+1)\). Each preceding pair starts
with a contraction and raises its boundary, and the two next
exponents contract. The final image \((27p+53)/64\) also lies
below \(p\). The alternate shortcut peak is therefore at most
\((3p+1)/2=(2187/128)(z+1)-10\). The first nine observed shortcut
departures are odd and reach \((3/2)^9(z+1)-1\). This gives the
ratio for the stated two suffixes.

The signed release comparison also obtains this word. In the
[one-run test](INHERITED_RELEASE_CLOCK_TEST_EN.md), take
\(A=3,r=8,L=12\). The signed integer anchor \(-7\) returns
to \(-7\) with eight odd departures and gives residual rational
\(-20/3\), which reaches \(-2\) after bits \(001\). The desired
signed endpoint is \(-2\) because the alternate endpoint is \(y-2\).

## Full critical blocks

Start at an actual paired boundary \((x,x-2)\) with \(x>2\).
Suppose the observed word begins a row in the table. Then the
alternate word is actual, the final pair is again \((y,y-2)\),
and the paths have the same odd count and shortcut time.
The parameter \(s\ge0\) is arbitrary.

| Observed block | Alternate block |
| --- | --- |
| \(1^{s+3}(9)1^8(4)\) | \((3)1^s(4,1,1)U\) |
| \((1,1,2,7)1^8(4)\) | \((4,2,1,1)U\) |
| \(1^{s+3}(3,7)1^8(4)\) | \((3)1^s(3,1,2,1)U\) |
| \((1,1,2,1,7)1^8(4)\) | \((4,1,1,2,1)U\) |

The first two rows use the plus cancellation with \(t=5\), and
the last two use the minus cancellation with \(t=6\). The exact
critical transitions give equal odd counts and the pair \((z,8z+1)\)
with observed clock lead three at the start of \(1^8(4)\).
The preceding calculation supplies the rest. The identities
hold at any supplied boundary after a finite sequence of these
blocks and the older blocks \(P=(1,2)\) and \(Q=(2,1,2)\).
Their alternate words are \((2,1)\) and \((1,1,3)\).
[Signed critical transitions](SYNCHRONIZED_CANCELLATION_GATES_EN.md)

The first row gives arbitrarily long expansive blocks with no
observed drop relative to its starting boundary when \(s\ge10\).
Its initial ones all expand. Through the exponent nine the
homogeneous gain is \(3^{s+4}/2^{s+12}\), whose value at \(s=10\)
is \(3^{14}/2^{22}>1\). Increasing \(s\) raises this gain.
The next eight ones expand further, and the last nine steps
together have gain \(3^9/2^{12}>1\). Thus every nonempty
observed prefix has homogeneous gain greater than one. The third
row has the same property for \(s\ge9\): the gain through three
is \(3^{s+4}/2^{s+6}>1\), and through seven it is
\(3^{s+5}/2^{s+13}\ge3^{14}/2^{22}\).

The older block \(P\) has both prefix gains greater than one.
Consequently any finite concatenation of \(P\) and these two
expansive families has no strict observed descent on its actual
positive cylinder. The exact cylinder contains arbitrarily large
positive odd units by intersecting its dyadic class with a unit
class modulo three. The new blocks can occur arbitrarily many
times and can contain arbitrarily long exponent-one runs.

## Consequences for supplied words and original-source cost

Let \(\mathcal B\) consist of \(P,Q\) and the four rows of
observed blocks. On every actual finite prefix in \(\mathcal B^*\),
the alternate words compose from the same original source \(b-2\)
and keep gap two at all paired boundaries. This follows by
applying the table at the current boundary with the supplied next
block. The accumulated gains agree at every such boundary.

As a result, each inherited terminal gate using a synchronized
\((x,x-2)\) boundary transports through an arbitrary supplied
\(\mathcal B\) preload. This includes the signed cancellation
and affine-release gates for the inherited pair when their
specific later guards occur.
At a nonperiodic merger target the alternate arrival is first,
including time zero. A terminal gate with a different final
exponent keeps its different parent. The return blocks alone
have different endpoints, so they give no arrival to the observed
boundary for a mass sum.

If a least divergent positive odd unit \(b\) exists, its
infinite actual valuation word cannot lie in \(\mathcal B^\mathbb N\).
All observed block boundaries would tend to infinity. Their
alternate values differ by two, so the same original alternate
orbit would be unbounded and hence divergent. If \(b-2\) is a
unit, this contradicts leastness. Otherwise omit the first
actual alternate step. The first observed block cannot be \(Q\),
because its first exponent two already produces a smaller
divergent unit. Every other block in \(\mathcal B\) starts its
alternate with exponent at least two. The repaired unit is at
most \((3b-5)/4<b\), remains positive and follows the same orbit.
This proves the claim with the original seed comparison. For a
later fixed merger with a nonempty remaining alternate word,
deleting that initial step preserves its different last parent
and subtracts the omitted clock. For equal
unrepaired gains, omitting exponent \(e_0\ge2\) gives repaired
relative gain \(2^{e_0}/3\).

## Other exact returns from the signed test

The specialized signed test also classifies other gap-two returns
after a run of ones. At any paired boundary \((z,2^A z+1)\) with
the observed shortcut clock \(A\) ahead and equal odd counts, let
the observed word be \(1^r(e)\) with \(e\ge2\), ending at \(y\).
Use \(a,j,q\) from the linked one-run comparison. The signed
rational residual is \(x=a+3^{-q}\) when \(q\ge0\). At equal
accumulated shortcut and odd clocks the actual alternate endpoint
is \(T^{e-1}(x)+y\). Thus it is \(y-2\) exactly when \(x\) first
enters the integers at a negative power of two \(-2^d\) with
\(d\ge1\), after \(H\) shortcut steps, and \(e=H+d\).
For \(q=0\), the starting integer may supply this power immediately.
For \(q>0\), clearing the initial denominator takes exactly \(q\)
odd departures. Any subsequent odd departure would exceed the
required count. To finish at \(-2\) by divisions by two alone
requires exactly \(d-1\) further ticks. This proves the test,
including uniqueness of the possible release exponent for each
fixed \(A,r\) in this comparison. A negative \(q\) fails the
odd-count condition before the residual test starts.
[Specialized signed comparison](INHERITED_RELEASE_CLOCK_TEST_EN.md)

For \(A=3,r=4\) the residual is \(-4\) with \(q=0\), so \(e=2\)
gives a shorter return. The observed \(1^4(2)\) and alternate
\((21)^2(3)\) have odd length five, total exponents six and nine,
and affine constants 211 and 421. Directly,
\(F_{(21)^2(3)}(8z+1)=(243z+83)/64=F_{1^4(2)}(z)-2\).
The observed gain \(3^5/2^6>3\) makes the alternate endpoint
positive. This suffix can replace \(W,U\) in all four rows and
in the paired language argument. The expansive f3 thresholds
remain sufficient, since the shorter tail also has every
nonempty prefix gain greater than one. This variant is a paper
deduction beyond the four kernel-checked rows above. Repeating
the same finite replay with the shorter two words checked all
3,768 sequences and their guarded terminal mergers.
[Shorter-return finite result](../../../work/post_v7_research_2026-11-22/exits/check_short_critical_renewals.json)

## Scope and precedents

The paired-word affine method is classical. The older project
argument uses the same boundary gap and least-seed logic for
\(\{P,Q\}^\mathbb N\). The deduction here adds four exact return
families containing the critical f3/f4 exits, including two with
arbitrarily long subsequent expansions and expansive prefix gains.
[Published v7 paired paths](https://doi.org/10.5281/zenodo.24284425)

Weaver's November return loops have gap four and match both clocks
at entry and exit. They have 13 odd departures and 20 shortcut
ticks on each side. The local words here consume a three-clock
discrepancy from the critical cancellation and restore gap two.
[Weaver, 20 November discussion attachment, revision 7, Section 2](https://rstation.ai/api/v1/comments/TEYlAv-mCieTGW0k/attachment?revision=7)

The exact return, prefix gain conditions and smaller-unit repair
passed a collaborating-agent review. Exact execution on 3,768
actual unit-seed sequences checked 10,968 paired returns, 516
fully expansive prefixes, and 1,727 smaller-unit repairs. All
3,768 later terminal mergers gave different-parent first arrivals
including time zero. Normal and optimized runs agreed.
[Executable check](../../../work/post_v7_research_2026-11-22/exits/check_critical_renewals.py)

The standalone pinned Lean check covers the full actual alternate
words, equal odd counts and shortcut times, and the endpoint gap
two in all four rows. Its roots are `f3_plus_renewal`,
`f3_minus_renewal`, `f4_plus_renewal` and `f4_minus_renewal` in
`PostV7.RenewingCriticalBlocks`. All four use only `propext`,
`Classical.choice` and `Quot.sound`. The successful compilation
took 73.57 seconds. The infinite-language argument, gain and peak
bounds, and unit repair are paper deductions.
[Lean source](verification/RenewingCriticalBlocks.lean)
[Verification receipt](verification/CRITICAL_RENEWAL_RECEIPT.json)

The result restricts the supplied language of a least divergent
seed, with unrestricted exits outside the given blocks and later
terminal guards.
