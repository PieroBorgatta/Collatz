# A smaller half-source through mixed Syracuse blocks

22 November 2026. Paper identities for supplied actual trajectory
prefixes. One family allows an arbitrarily long concatenation of two
mixed blocks before an exact merger. Both families keep a single
original smaller companion, chosen before the first observed step.

## Mixed-block merger with a recurrent choice of blocks

Use chronological exponent words \(P=(1,2)\), \(Q=(2,1,2)\), and
write
\[
 U=PQP^2QP,\qquad V=PQP^4QQ.
\]
Suppose a positive odd unit \(b\) realizes the observed prefix
\[
 P^K\,QPR\,F\,P^3Q^2P^3(2,1),
 \qquad K\ge1,\quad R\in\{P,Q\},\quad F\in\{U,V\}^*.
\]
Then the original unit \((b-9)/2\) reaches exactly the same final
odd state. The two last odd parents differ. The alternate path
has the same number of odd steps and one fewer shortcut step,
so its homogeneous gain is twice the observed gain. In
particular a least divergent odd unit cannot realize this prefix.

The assertion also works if \(F\) is a concatenation of single \(Q\)'s
and loops \(PQP^iQR'\), where \(i\ge0\) and \(R'\in\{P,Q\}\) may vary.
The restricted version with \(U,V\) has the following additional
property. For \(K\ge18\), every nonempty displayed observed prefix
has homogeneous gain greater than one. Thus these exact finite
cylinders give admissible examples with arbitrary recurrent choices of
the two loops and no observed descent before the merger.

## Aligned shortcut proof

Write \(T(n)=n/2\) on even integers and \(T(n)=(3n+1)/2\) on odd
integers. A chronological shortcut parity word of length \(a\)
and odd count \(k\) gives the affine expression
\((3^k n+C)/2^a\), with constant \(C\).
It occupies one source class modulo \(2^a\). Equivalently the
affine endpoint is integral. This follows from the Terras–Everett
bijection and oddness of \(3^k\). The endpoint need not itself be
odd for this departure-prefix criterion. An exact odd-to-odd
word additionally specifies its final odd bit.

Compare the observed shortcut clock with the companion's clock
one step earlier, starting at times \(1,0\), respectively. At an
observed block boundary let \(y\) denote the observed state, \(z\)
the companion's current state, and \(s\) the observed odd-step
count minus the companion odd-step count. Track the signed
integer \(D\) in
\[
 3^{(-s)_+}y=3^{s_+}z+D,\qquad s_+=\max(s,0).
\]
The first observed \(P\) requires \(b\equiv11\bmod16\),
so \(b\ge11\) and the companion \(b'=(b-9)/2\) is positive odd
and below \(b\). It is a unit since \(2b'\equiv b\bmod3\).
Also \(b'\equiv1\bmod8\), so its first two shortcut bits are
\(10\). After the first \(P\) the observed odd time count is
two and the companion has one odd step, with
\[
 y=(9b+5)/8,\qquad z=(3b-25)/8,\qquad y=3z+10.
\]
The state is thus \((s,D)=(1,10)\). The self-loop at \(P\)
below proves this state persists through \(P^K\).

The observed departure bits for \(P,Q\) are \(110,10110\),
with respective exact observed source classes \(11\bmod16\)
and \(57\bmod64\). The alternate input modulo \(2^a\) in each
row is determined by the relation
\[
 z\equiv (3^{(-s)_+}y-D)(3^{s_+})^{-1}\pmod{2^a}.
\]
Its next \(a\) shortcut departure bits are therefore exact, even
when some block boundary of the companion is even. If the observed
and alternate words have odd counts \(k,j\) and constants \(C,E\),
respectively, the next state is
\[
 \begin{aligned}
 s'&=s+k-j,\\
 D'&=
 \frac{3^{(-s')_++k-(-s)_+}D+3^{(-s')_+}C-3^{s'_+}E}{2^a}.
 \end{aligned}
\]
This follows by substituting the two affine equations at the aligned
endpoints, using \((-s')_++k-(-s)_+=s'_++j-s_+\).
All rows used in the proof are displayed here.

| Current \((s,D)\) | Observed block | Companion residue mod \(2^a\) | Companion bits | Next \((s,D)\) |
|---|---|---:|---|---|
| \((1,10)\) | \(P\) | 3 | \(110\) | \((1,10)\) |
| \((1,10)\) | \(Q\) | 5 | \(10001\) | \((2,4)\) |
| \((2,4)\) | \(P\) | 7 | \(111\) | \((1,-2)\) |
| \((1,-2)\) | \(P\) | 7 | \(111\) | \((0,-4)\) |
| \((1,-2)\) | \(Q\) | 9 | \(10111\) | \((0,-4)\) |
| \((0,-4)\) | \(Q\) | 29 | \(10011\) | \((0,-4)\) |
| \((0,-4)\) | \(P\) | 7 | \(111\) | \((-1,-14)\) |
| \((-1,-14)\) | \(Q\) | 25 | \(10110\) | \((-1,-10)\) |
| \((-1,-10)\) | \(P\) | 3 | \(110\) | \((-1,-10)\) |
| \((-1,-10)\) | \(Q\) | 21 | \(10000\) | \((1,-2)\) |
| \((-1,-14)\) | \(P\) | 7 | \(111\) | \((-2,-44)\) |
| \((-2,-44)\) | \(P\) | 7 | \(111\) | \((-3,-134)\) |
| \((-3,-134)\) | \(Q\) | 9 | \(10111\) | \((-4,-269)\) |
| \((-4,-269)\) | \(Q\) | 22 | \(01101\) | \((-4,-155)\) |
| \((-4,-155)\) | \(P\) | 6 | \(011\) | \((-4,-125)\) |
| \((-4,-125)\) | \(P\) | 0 | \(000\) | \((-2,-10)\) |
| \((-2,-10)\) | \(P\) | 5 | \(100\) | \((-1,-2)\) |

From \((1,10)\), the three blocks \(QPR\) lead to \((0,-4)\)
for either \(R\). At that state the single \(Q\) is a loop,
and \(PQP^iQR'\) is a loop by the four rows going through
\((-1,-14)\), \((-1,-10)\), and \((1,-2)\). This proves the
claim for any concatenation of the stated loops. The fixed
tail \(P^3Q^2P^3\) then leads to \((-1,-2)\).

The transition table also bounds the companion's peak uniformly
over the supplied loops. At every aligned block boundary,
\(s\ge-4\) and \(|D|\le269\), giving \(z\le81y+269\).
Every internal block spans at most five shortcut steps, and
one step multiplies the shifted height \(z+1\) by at most
\(3/2\). If \(H\) is the observed shortcut peak through this
merger, the companion's peak is at most
\((3/2)^5(81H+270)\). The initial two steps from the
half-source and the terminal exponent-three step obey the
same bound.

At that boundary the companion state is \(z=3y+2\).
If \(y\) realizes the final \((2,1)\), its odd endpoint is
\((9y+7)/8\). The equality \(3z+1=9y+7\) shows that \(z\)
takes one exact exponent-three step to the same odd endpoint.
The observed last odd parent is \((3y+1)/4\), so the alternate
parent is four times that value plus one. The two last parents
are distinct. The terminal odd counts are equal, because the
observed tail takes two odd steps, the companion takes one,
and \(s=-1\) just before the tail. The one-step shortcut
difference has been retained throughout. Both trajectories
start and end at odd integers, so their total Syracuse exponents
equal their shortcut times. This proves the gain ratio.

For the positive-gain claim write \(\alpha=9/8\) and
\(\beta=27/32\) for the gains of \(P,Q\). The least
internal prefix factor in \(Q\) or the terminal \((2,1)\)
is \(3/4\), and each nonempty prefix factor in \(P\) exceeds
one. Each completed loop \(U,V\) has gain greater than one,
because
\[
 \alpha^4\beta^2=(2187/2048)^2>1,\qquad
 \alpha^5\beta^3=3^{19}/2^{30}>1.
\]
There are at most two \(Q\)'s in the prelude \(QPR\), at
most three in each loop, and two in the fixed tail.
Ignoring all gains greater than one, and counting the
minimum possible internal factors at the three phases,
gives the uniform lower bound
\[
 \alpha^K(3/4)^3\beta^7\ge 3^{60}/2^{95}>1\qquad(K\ge18)
\]
after the initial \(P^K\). Earlier nonempty prefixes also
have gain greater than one. The positive affine correction
therefore keeps every displayed actual state above \(b\).
For each finite selected word, its exact dyadic cylinder
meets either prescribed unit class modulo three by CRT,
so there are arbitrarily large positive unit realizations.

## Direct critical gates after one \(Q\)

The same original companion also works for two immediate
critical exits from the state \((2,4)\). Suppose the observed
prefix is \(P^K Q\) with \(K\ge1\), followed by one of
\[
 (1,1,1,12,h),\qquad(1,1,2,10,h),\qquad h\ge1 .
\]
At the boundary after \(Q\), the aligned companion is
\(z=(y-4)/9\). Since either displayed continuation begins with
exponent one, \(y\equiv3\bmod4\). Therefore \(z\) is odd, and
one exact shortcut step gives
\[
 T(z)=(y-1)/6.
\]
This new companion is positive odd. In detail, \(y>4\)
from the positive integer relation \(y=9z+4\), and
\(y\equiv1\bmod6\) because it is also odd.
Combining \(y\equiv1\bmod6\) and \(y\equiv3\bmod4\)
gives \(y\equiv7\bmod12\), so \((y-1)/6\) is odd.

The companion is now at the same shortcut time as \(y\),
with one fewer odd step, because \(s=2\) before that extra
odd step. From \((y-1)/6\) choose, respectively, the words
\[
 (3,2,4,2,1,h+2),\qquad(2,2,4,2,1,h+2).
\]
Their total exponents are one less than the corresponding
observed local total, and their affine constants are \(16603\)
and \(8423\). The observed constants are \(32963\) and \(16603\).
In both pairs \(2C_{\rm alt}=C_{\rm obs}+3^5\), and the
substitution of \((y-1)/6\) gives the same affine endpoint.
That endpoint is positive odd by the observed exact word,
so the alternate word is exact by the odd endpoint criterion.
The final exponents differ by two, giving distinct last parents.
The full odd counts agree and the alternate shortcut clock
is one shorter, hence the same gain ratio of two.

## Interpretation and precedent

The counted relation and exact dyadic lifts follow the
classical parity-vector method and the counted-pair
constructions due to Said Duran and David Leen, as used in
Lyapunov Weaver's paper 81/v2. That paper constructs a compatible
suffix selecting a source cylinder. Here all hypotheses are
actual observation of the displayed word from the supplied \(b\).
The new arithmetic is the specific half-source transition table,
its two loops through \((0,-4)\), and the terminal mergers.
The earlier checkpoint's \(b-2\) pair applies to the same
basic observed block alphabet, and the new table makes no
priority claim about counted-pair or half-source techniques.
[Weaver, paper 81/v2](https://rstation.ai/problems/collatz/papers/81)
[Earlier paired path proof](../../../paper/v7_sections/paired_paths.tex)

The gain ratio and last-parent fact describe exact mergers.
For first arrival, a nonperiodic target gives uniqueness of the
visit, including the time-zero exclusion. On a general periodic
target the same identities alone do not certify first arrival.
A choice of these words for a catalogue still needs its
own inverse-prefix and first-arrival checks. The named finite
cylinders do not cover all supplied observed futures.

An exact integer replay computed CRT source lifts and followed
both trajectories for 496 mixed cases, covering both unit
residue classes, both connectors, up to four loop choices, and
four preload lengths. It checked 128 further direct critical
cases. Each replay checked the endpoint, the odd counts and
different last parents, and the mixed cases with preload at
least eighteen also checked every displayed observed value.
The largest checked source used 270 bits. The proof above
applies to arbitrary finite loop counts.

The standalone [CountedHalfTransitions.lean](CountedHalfTransitions.lean)
checks all seventeen transition rows on the actual shortcut map.
For each row it checks the forced companion residue, the actual
odd-count change and the next state relation, including linear
lifts beyond the residue representative. The declaration passed
`lake env lean -j 1 -M 4096` with only the standard axioms
`propext`, `Classical.choice`, and `Quot.sound`.
The supplied-word guards, loop composition and complete
mergers remain paper proofs.
