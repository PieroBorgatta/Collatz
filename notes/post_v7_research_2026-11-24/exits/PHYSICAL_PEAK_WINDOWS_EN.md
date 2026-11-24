# Physical peak bounds for a synchronized nearby window

24 November 2026. Paper proof. A complete nearby odd
interval forces a large excursion on at least one path.
The selected all-clock exclusion family can nevertheless
have ordinary peaks at most \(O(Db)\) over its radius
\(D\), with any chosen fixed fraction of its members
bounded by a constant times \(b\). The observed source
can keep its whole peak inside the supplied prefix,
even when that prefix contains the later ordered return
and different-parent merger.

## An unavoidable ordinary peak

For \(D_0=2\lfloor D/2\rfloor\), let
\[
 h=\lfloor\log_2 D_0\rfloor+1,\qquad
 \gamma=\log_2(3/2).
\]
The \(D_0+1\) consecutive odd integers between \(b-D_0\)
and \(b+D_0\) include a source \(a\equiv-1\bmod2^h\).
Indeed the odd progression runs through each odd residue
modulo \(2^h\) in \(2^{h-1}\le D_0\) entries.
From this source the first \(h\) shortcut departures
are odd, and the final value is
\[
 T^h(a)=(3/2)^h(a+1)-1.
\]
This follows by applying \(T(x)+1=3(x+1)/2\) at each
odd step, with the required parity inherited from the
remaining divisibility of \(a+1\). The ordinary map
also visits \(2T^h(a)\) just before this endpoint.
If \(b>2D_0+2\), these are all before any visit to
one and some ordinary peak is \(\gg bD^\gamma\).
The lower bound applies to every such complete
nearby window, regardless of any later convergence
or synchronization.

## A conditioned upper peak bound

Fix an arbitrary compatible initial dyadic class of
precision \(h\) as in the quadratic synchronization
argument. For each translated start \(b-d\), let
\(F_{d,j}\) denote its homogeneous shortcut multiplier
through \(j\) departures. The values \(F_{d,h}\) are
fixed on this class. Over one odd period modulo \(2^h\),
their mean is \(3/2\): the first bit is odd, the remaining
\(h-1\) bits are fair, and each fair multiplier has mean
\((1/2)(1/2+3/2)=1\). Padding the window's consecutive
odd indices to complete periods gives
\[
  \sum_d F_{d,h}\le3(D_0+1),
\]
where the sum includes \(d=0\). For each fixed \(d\), the
future homogeneous gain is a nonnegative martingale
after time \(h\) under the remaining free dyadic digits,
with initial value \(F_{d,h}\). The first \(u\) future
departure bits of that source are exactly uniform after
conditioning on the first \(h\) bits. No pairwise
independence is used. Thus for any finite later horizon
\(L\),
\[
 \Pr\{\exists\,d,\ h\le j\le L:\ F_{d,j}\ge M\}
 \le \frac{3(D_0+1)}{M}.
\]
Take \(M=24(D_0+1)\). No gain through time \(h\)
exceeds \(M\), because its maximum is at most
\((3/2)^h\le 2D_0\). The new exclusion costs at most
one eighth of the conditional residues, leaving a
positive part of the synchronization success set.
It can therefore be imposed on the same exact
refinement, without enlarging the \(O(D^2)\) horizon.
[Exact parallel absorption](PARALLEL_NEIGHBOR_EXCLUSION_EN.md)

After terminal programming, the original source satisfies
\(b>(D+4)3^L\). The actual affine correction through \(L\)
is at most \((3/2)^L-1<b\) for every start. Hence its
shortcut values through \(L\) are at most
\(M(b+D)+b\), and the inserted ordinary vertices are at
most twice that bound. The possible single odd departure
beginning the terminal division block adds a first raw
image at most \(3(M(b+D)+b)+1\), and later values in that
block decrease. The terminal tail stays below \(b-2\).
A fixed constant times \(Db\) therefore caps the
entire ordinary path to one for every start in the pool.
For example \(200Db\) suffices with the displayed \(M\)
and \(b>2D\).

## A fixed cap for most of each side

For an arbitrary \(M_0>2\), the number of window starts
whose homogeneous prefix exceeds \(M_0\) before clock
\(h\) is at most \(3(D_0+1)/M_0\). This is again exact
period counting, now for the event of a maximal crossing,
whose fair odd-conditional probability is at most
\((3/2)/M_0\) by the same martingale. After time \(h\),
the expected number of starts whose multiplier exceeds
\(M_0\) is at most \(3(D_0+1)/M_0\), by summing the
per-source probabilities. Markov's inequality allows
these tests to be imposed with at most an arbitrarily
small fixed fraction of the pool violating the height
threshold, at the cost of less than one eighth of the
conditional residues, by taking \(M_0\) large enough.
The exact same affine and terminal estimates then give
an ordinary peak bound \(O_{\eta}(b)\) on at least a
\(1-\eta\) fraction of each side. Here \(\eta>0\)
is fixed and the whole pool can still obey the
\(O(Db)\) cap.

## Keeping the exact observed peak in the supplied prefix

Suppose the supplied observed prefix has precision
\(p\le h-8\). Its finite actual ordinary peak through
the full \(p\) shortcut steps is \(P\). Let
\(F_*=\max_{0\le j\le p}F_{0,j}\), so \(P\ge bF_*\)
by the nonnegative correction. Force all \(h-p\)
new observed departures to be even. This is a
compatible refinement, and it adds no new peak before
time \(h\). It gives \(F_{0,h}\le 2^{-8}F_*\).
The conditional probability that the later homogeneous
observed prefix through \(L\) reaches \(F_*/8\) is
at most \(8\cdot2^{-8}\). The failure can be removed
along with the two previous ones while retaining positive
synchronization probability.

For the selected positive lift,
\((3/2)^L<b/8\le P/8\). Thus observed shortcut states
from \(h\) through \(L\) stay below \(P/4\).
Their inserted ordinary vertices lie below \(P/2\).
The first raw image of a possible terminal odd departure
is below \(3P/4+1<P\) for the large selected sources.
The terminal tail is below \(b-2\). Hence the whole
ordinary peak to one is exactly \(P\), the measured
peak of the supplied prefix. The precision margin
\(p\le h-8\) holds for the later-return construction
after choosing its growing run coefficient small
enough. All preceding all-clock misses are preserved.
[Later ordered return and off-parent merger](LATE_ORDERED_RETURN_AFTER_EXCLUSION_EN.md),
[fast low-peak terminal program](FAST_TERMINAL_PROGRESSIONS_EN.md)

These bounds concern actual positive physical paths.
They locate the cost of requiring a peak cap for every
member of a full adjacent interval; for a selected
majority a fixed proportional cap remains possible.
The upper and lower growth exponents for the maximum
over the entire interval do not coincide. The
minimum possible peak for a smaller-source encounter
is a related graph criterion with different quantified
sources.
[Weaver, least meeting cap, Paper 213 v1](https://rstation.ai/problems/collatz/papers/213/v1),
[capped excursions, Paper 215 v1](https://rstation.ai/problems/collatz/papers/215/v1)

The exact finite replay counted 32 translated odd
windows and 1,024 conditional continuation classes.
It checked both the forced all-odd peak and the
finite all-source gain bound. Both Python modes
agreed.
[Exact finite replay](../../../work/post_v7_research_2026-11-24/exits/check_even_guard_and_language.py)
