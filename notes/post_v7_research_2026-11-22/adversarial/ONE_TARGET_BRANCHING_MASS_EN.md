# A branching antichain at one protected observed target

22 November 2026. Paper construction using Weaver's deterministic
linear absorption theorem for counted pairs. An exponentially
branching set of negative predecessors gives many actual positive
unit arrivals to one odd state of the same observed trajectory.
Each rival source is comparable in size to the original source.

## Result

There are arbitrarily large positive odd unit starts \(b\)
with an actual nonempty observed segment staying above \(b\)
and ending at an odd unit \(y\) with the following properties.
There is a finite catalogue of positive odd unit sources \(v<b\)
whose exact paths first hit \(y\), have the same odd depth as
the observed path, and use a common shorter shortcut clock.
Their last odd parents differ from the observed last parent.
The catalogue is inverse-prefix-free and its total relative
homogeneous gain satisfies
\[
 \sum_v\Gamma(v,y)\ \ge\ b^{1/6500}.
\]
The ratio \(v/b\) is between \(1/16\) and \(2/3\).
The family contains exponentially many distinct words in
one source bit-length scale, with a common actual target.
For any fixed finite periodic dictionary, all but a vanishing
fraction are outside any sublinear piece budget, including
the previous square-root piece class.

For a fixed constructed length parameter, the exact arrival
properties hold on a whole supplied cofactor cylinder.
The displayed power comparison uses a least positive CRT lift
from each such cylinder.

## 1. A counted bucket in the negative inverse tree

Use the shortcut map \(T\) and the signed cycle
\(-5\to-7\to-10\to-5\). The chronological shortcut cycle
word is \(110\), with homogeneous multiplier
\(\alpha=9/8\). Its two odd-to-odd exponents are \(1,2\).
For a positive magnitude \(u\) of a negative odd state,
the legal preceding magnitude at exponent \(e\) is
\[
 u_e=(2^e u+1)/3.
\]
It is a positive odd integer with the exact exponent \(e\)
when it is integral. If \(3\nmid u\), exactly three
exponents of one parity in \(\{3,4,5,6,7,8\}\) give
integral \(u_e\). For those exponents,
\(u_{e+2}=4u_e-1\) gives a cycle through all three
residues modulo three. Thus exactly two of the three
predecessors are units.

At \(u=5\) first take \(e=6\), giving the off-cycle
unit \(107\), and take both unit options for the next
\(k-1\) inverse steps. This gives \(2^{k-1}\) distinct
unit magnitudes at exact odd depth \(k\) into \(-5\).
The magnitudes increase strictly along each inverse path,
and distinct words at fixed depth give distinct sources
by deterministic forward exponents. Each total shortcut
length lies in \([3k,8k]\). Select a largest bucket
of magnitude roots \(c_i\) with equal length \(A\).
Its size is at least \(2^{k-1}/(5k+1)\).
All \(c_i\) are bounded by \(5\cdot2^{8k}\), because
\(u_e\le 2^e u\) for positive \(u\).

## 2. All the positive companions enter one counted pair

Take \(K=1024k\), \(N=3K+1\), and choose \(r\in\{1,2,3\}\)
so that \(A+r\) is divisible by three. Set
\[
 b=2^N m-5,\qquad v_i=2^{N-r}m-c_i,\qquad m\in3\mathbb Z_{>0}.
\]
These are positive odd units. In fact \(5\cdot2^{8k}<2^{N-r-1}\),
so \(v_i\ge 2^{N-r-1}m\), giving \(v_i/b\ge2^{-r-1}\ge1/16\).
The upper bound \(v_i/b\le2/3<1\) follows from
\(v_i\le2^{N-1}m-1\) and \(2^N m\ge14\).

Agreement modulo \(2^L\) implies the same \(L\) shortcut
departure bits on signed integers. After \(j\le L\) steps,
the initial difference is multiplied by \(3^p2^{-j}\),
where \(p\) is the exposed odd count. This follows by
the pair of affine branch formulas and induction.

Consequently \(b\) shadows \(-5\) through \(N\) steps.
The original observed exponent prefix is exactly \((1,2)^K\),
including its terminal odd bit from the departure at time \(3K\).
Each \(v_i\) shadows \(-c_i\) through \(N-r\) steps.
At clock \(A\) its state is the odd integer
\[
 3^k2^{N-r-A}m-5,
\]
the same for every \(i\), and every path has then used \(k\)
odd steps. The remainder of each exposed anchor path follows
the negative \(110\) cycle for \(N-r-A\) steps. At times
\(N\) and \(N-r\), the common negative phase is \(-7\).
The observed state and the common alternative at these clocks
are respectively
\[
 Y=3^{2K+1}m-7,\qquad X=3^{2K+1-s}m-7,\qquad
 s=\frac{2(A+r)}3-k .
\]
Here \(s\) is the observed odd-count lead. The bounds
\(3k\le A\le8k\) give \(1\le s\le7k\).
The counted pair has \(Y=3^sX+D\) with \(D=7(3^s-1)\).

## 3. One linear suffix and an odd actual arrival

Weaver's paper 81/v2 Theorem 1 gives an absorbing word of
length at most
\[
 \frac72s+7\operatorname{bitlength}(|D|+3^s)+3
\]
for a canonical counted pair. Section 3 gives one residue
of the initial base \(X\) modulo \(2^h\) for each selected
length-\(h\) label history. These are deterministic statements
about the established counted-pair transitions.
With \(D=7(3^s-1)\) the bit length is at most \(2s+3\),
so a first absorbing word has length \(1\le h\le150k\).
Indeed \((35/2)s+24\le126k+24\le150k\).
[Weaver, *Linear absorbing words and protected smaller-source certificates for Collatz*, v2, Sections 3–4](https://rstation.ai/problems/collatz/papers/81)

The coefficient \(3^{2K+1-s}\) of \(m\) in \(X\) is odd,
so the absorbing labels fix one class of \(m\bmod2^h\).
Changing \(m\) by \(2^h\) preserves those labels and their
first absorption clock. It changes the observed value
at \(N+h\) by a power of three and flips its parity.
Choose the refinement modulo \(2^{h+1}\) with odd endpoint.
The independent condition \(m\equiv0\pmod3\) is compatible.
Its least positive representative satisfies
\(m\le3\cdot2^{h+1}\). Therefore
\[
 \log_2 b<N+h+3\le3226k
\]
on the least lifts, and \(b\) tends to infinity with \(k\).

For every positive cofactor in this resulting cylinder,
the original actual target is \(y=T^{N+h}(b)\).
Every alternative reaches it at time \(N-r+h\), with
the same number of total odd departures as the observed path.
The endpoint bit is odd by the refinement, so the actual
Syracuse exponent words are exact through that target.

## 4. First-arrival and inverse-prefix guards

The homogeneous product of each nonempty prefix of
\(110110\cdots\) exceeds one. Every subsequent positive
shortcut step retains at least half the current value.
Since \(\alpha^6>2\), the observed state throughout the
final \(h\) steps is at least \(2^{-h}\alpha^K b>b\).
Thus every observed state after time zero exceeds \(b\).

For an alternative, the first \(A\) steps each retain at
least half its value. The next \(N-r-A\) steps in the
periodic middle include at least \(1021k-1\) complete
periods of \(110\). Every earlier prefix of this middle
has gain at least one. Through the final \(h\) steps
the lower bound \(\alpha^{1021k-1}2^{-A-h}v_i\)
exceeds \(v_i\). In particular every state on every
full path is at least
\[
 2^{-A}v_i \ \ge\ 2^{N-r-A-1}\ \ge\ 2^{3064k-3};
\]
the same common lower bound holds on the observed path.

Suppose any path has a repeated state. Its repeated
segment has shortcut length \(a>0\) and \(p>0\) odd
departures, since an all-even positive segment decreases.
At a positive repeated state the correction product \(P\)
on that segment satisfies \(2^a=3^pP\) and \(P>1\).
With \(x_{\min}\) the preceding common lower bound,
\[
 1\le2^a-3^p
   =2^a(1-P^{-1})
   \le2^a\ln P
   \le\frac{2^aa}{3x_{\min}}.
\]
Since \(a\le N+h<2^{12}k\), this implies
\(a>3064k-15-\log_2 k\ge3048k\).
The repeated segment uses at most \(A+h\le158k\)
positions outside the periodic part of its path.
Its intersection with the periodic part is contiguous.
Every full triple there has two odd departures,
regardless of its phase. It follows that the segment
has homogeneous gain at least
\[
 \alpha^{963k}2^{-158k-2}>1,
\]
because at least \(2890k\) positions are periodic
and there are at most two leftover positions after
grouping them into triples. This contradicts \(3^p2^{-a}<1\).
Thus each full observed or alternative path is injective,
including at its origin and terminal value.

No alternative can have the same last odd parent as
the observed path. Such a parent would take the same
number of shortcut steps to \(y\) on both paths.
Its two visits would have clock offset \(r\) and equal
odd counts. This would be a strictly earlier counted
meeting. An aligned counted meeting before the comparison
clocks persists, which contradicts \(s>0\) there.
One after the comparison clocks contradicts the first
absorbing word. This argument applies to every \(v_i\).

The alternatives have a common first-arrival clock
and distinct roots. If one root appeared on another
path before \(y\), the two first-arrival clocks would
differ by the time needed to reach that root. Hence
the catalogue is inverse-prefix-free. Its relative
gains are exactly \(2^r\), from equal odd counts and
the \(r\) fewer shortcut steps. Consequently
\[
 \sum_i\Gamma(v_i,y)\ \ge\ 2^k/(5k+1)
 \ \ge\ 2^{k/2}\ >\ b^{1/6500}
\]
for \(k\ge12\) on the least lifts.

## 5. Branches and piece complexity

In reverse from the common odd target, all arrivals share
the route to the common odd state at shortcut time \(A\)
of the alternatives. They then realize exactly the
chosen bucket of negative inverse words, now at positive
integer states. Those words have binary branching and
at least \(2^{k-1}/(5k+1)\) leaves. In any finite binary
tree with at most \(B\) branching points on each path
there are at most \(2^B\) leaves. Hence the actual
selected inverse tree has a path with at least
\(k-1-\log_2(5k+1)\) branching points.

All its full words have a common shortcut length
\(L=N-r+h=O(k)\), and are distinct, since a fixed
word is affine-injective at its given endpoint.
For a fixed finite dictionary of size \(D_0\), words
with at most \(s_k=o(k)\) dictionary or single-gap
pieces have at most
\[
 \sum_{1\le j\le \min(s_k,L)}\binom{L-1}{j-1}(D_0+1)^j
 \ \le\ 2^{o(k)}
\]
different departure sequences. A piece of given type
and bit length determines its entire sequence. This
count is negligible compared with the bucket size.
On the least lifts, \(\lfloor\log_2 v_i\rfloor=\Theta(k)\),
so the earlier fixed-dictionary square-root budget
misses all but a vanishing fraction of these arrivals.

## 6. A complete cofactor block without choosing one suffix

Use the same inverse bucket and comparison states but let
\(K\to\infty\) and \(k=o(\sqrt K)\). Put
\[
 h=\lfloor K/10\rfloor,\qquad
 q=\lceil2\log_2(h+1)\rceil,\qquad H=h+q.
\]
In every block of \(2^H\) consecutive positive multiples \(m\)
of three, the entire bucket supplies guarded arrivals to one
odd observed target with relative mass at least
\(2^k/(5k+1)\) except for a fraction
\[
 O\big((k+1)/\sqrt K+1/K\big).
\]
The target and common alternative clock can vary with \(m\).

For the counted state from Section 2, \(s\le7k\) and
\(|D/3^s|\le7\). Leen's uniform remaining-time estimate
with Laplace parameter \(1/h\) therefore bounds the failure
fraction among initial bases modulo \(2^h\) by
\(O((k+1)/\sqrt h)\). The exact-cylinder lemma and the odd
cofactor coefficient in \(X\) give the same bound in a
complete cofactor block. There is just one counted state
for the entire bucket, so this error is paid once.
[Leen, *Quantitative synchronization of Collatz trajectories*, Sections 2–3](https://zenodo.org/records/23268755)

The observed comparison value \(Y\) has odd coefficient
in \(m\), so its first \(H\) subsequent parity bits are
equidistributed over the block. Exclude a run of \(q\)
zeros starting at any post-comparison position \(0,\ldots,h\).
The excluded fraction is at most \((h+1)2^{-q}\le1/(h+1)\).
A first counted meeting through \(h\) then reaches an odd
state by at most \(q-1\) common halvings, without changing
the paired odd counts.

The first-arrival proof applies throughout this longer
window. In fact the final \(H\) unrestricted steps cost
at most a factor \(2^H\), so
\(\alpha^{K-3k-1}2^{-A-H}>1\) for all sufficiently large
\(K\). The minimum state on any path is at least
\(2^{N-r-A-1}\). A repeat would have length
\(a\ge3K-A-O(\log K)=3K-o(K)\) by the cycle gap.
Its unprotected steps number at most \(A+H\). The periodic
portion and the bound \(\log_2\alpha>1/6\) again force
homogeneous gain greater than one. This yields injectivity,
and the first counted absorption and equal alternative
clocks give the same last-parent and inverse-prefix guards.

For example \(k=\lfloor K^{1/3}\rfloor\) gives a failure
fraction \(O(K^{-1/6})\). This is a conditional proportion
within a fixed negative orbit cylinder. The deterministic
power assertion used much shorter specially selected
cofactor precision, and the proportion statement does
not assert that power bound.

## 7. Prescribed parity factors with the same growing mass

One can also require every selected source word to contain
all binary factors up to a length tending to infinity, and
a zero run longer than its logarithmic gap cap. Insert a
prescribed source prefix into each negative branch before
making the counted bucket. This uses the signed version of
the [programmed branching bridge](../PROGRAMMED_BRANCHING_EN.md).

Let \(u\) be the bit \(1\) followed by the concatenation of
all binary words of length
\(f=\lfloor\tfrac12\log_2\log_2 k\rfloor\), for large \(k\).
Write \(D_0=1+f2^f=o(\log k)\) for its length. Its runs from
each \(1\) give a positive exponent word \(W\) of odd-step depth
\(j\le D_0\) and exponent sum \(D_0\). On negative magnitudes
the forward affine map of \(W\) is
\((3^j x-C_W)/2^{D_0}\), where \(C_W\) is a unit modulo three.
Given any magnitude \(y\) from depth \(k\) in Section 1, choose
\(x_*\) modulo \(3^{j+1}\) by
\[
 2^{D_0}x_*+C_W\equiv3^j\pmod{3^{j+1}}.
\]
The congruence
\(2^E y\equiv3x_*-1\pmod{3^{j+2}}\) specifies a single
class of \(E\) modulo \(2\cdot3^{j+1}\), because two
generates the unit group modulo this power of three.
Choose its smallest lift \(E\ge9+2\lceil\log_2(k+1)\rceil\).
Then \(x=(2^E y+1)/3\) is a positive odd magnitude and
\(v=(2^{D_0}x+C_W)/3^j\) is an odd unit with \(v\equiv1\bmod3\).
The intermediate inverses are all integral by successively
peeling the last power-of-two contribution to \(C_W\),
as in the positive bridge. Each legal signed magnitude
inverse is automatically positive and odd. Thus the
negative state \(-v\) follows the exact word \(W,(E)\)
to \(-y\), then the original route to \(-5\).

Each new source has the same odd depth \(k+j+1\), and
the source determines its associated \(y\) at clock \(j+1\)
in odd steps. Hence all \(2^{k-1}\) new sources are distinct.
The bridge has \(D_0+E=o(k)\) shortcut steps, so for large
\(k\) every total is at most \(9k\). Bucket by this total
again, keeping at least \(2^{k-1}/(6k+1)\) roots with
common total \(A\). Each new magnitude is at most
\(5\cdot2^{9k}\). Repeat Sections 2–4 with
\(s=2(A+r)/3-(k+j+1)\), which remains in \([1,7k]\)
for large \(k\). All height and time bounds continue to hold:
\(h\le150k\), the nonperiodic budget is \(A+h\le159k\),
the common height floor is at least \(2^{3063k-3}\),
and a repeating segment would have length at least
\(3047k\). Hence its periodic portion would have length
at least \(2888k\). Its homogeneous gain would be at least
\(\alpha^{962k}2^{-159k-2}>1\) for \(k\ge2\), which is
impossible for a positive cycle. The new bucket still
gives mass greater than \(b^{1/6500}\) for all sufficiently
large \(k\) on the least CRT lifts.

In these actual positive alternatives, the source agrees
with its signed anchor for \(N-r\) departure bits. The
programmed prefix and bridge occupy \(D_0+E=o(k)\) bits
and are contained both in the actual arrival's departure word
and in the first \(M=\lfloor\log_2v_i\rfloor\) orbit bits.
The claim need not identify all \(M\) bits with departures
of the arrival when its shortcut clock is less than \(M\).
Consequently all factors of length \(f\) occur,
and the bridge has a zero run of length \(E-1>\log_2 M\)
for large \(k\), because \(M\le3226k\). Each fixed transient
binary prefix automaton has a killing word of bounded length
as shown in the programmed branching note, so these
actual full prefixes eventually fail every such automaton.
The depth split and the new linear dictionary bound are
separate conditions. For example the common middle is one
periodic piece of type \((1,2)\), and the other parts can
be represented by at most \(151k+o(k)\) single gaps.

## Precedent and scope

Negative inverse trees, exact parity lifting, and counted
pair transitions are known. Weaver's linear result already
constructs one smaller source with a larger reduction
than the individually bounded reductions here. The local
deduction makes a counted bucket of many distinct sources
at one protected observed target, with an explicit mass
lower bound and all arrival guards. The scale-normalized mass
\(\sum_v\Gamma(v,y)/b\) decays as \(O(2^{-3071k})\)
in the deterministic construction, since there are at
most \(2^{k-1}\) arrivals of gain at most eight and
\(b\ge2^{3072k}\). It gives no lower allocation
for an arbitrary supplied trajectory. The original cofactor
cylinder is part of the hypothesis of this construction.

The exact replay compiled an absorbing residue and followed
the positive trajectories for depths \(k=1,2,4,6,8,12\).
It checked six observed paths and sixteen full companion
paths, with a largest bucket of 142 and a largest original
source of 36,946 bits. It used the unprogrammed variant.
[Replay](../../../work/post_v7_research_2026-11-22/adversarial/replay_one_target_branching_mass.py)
