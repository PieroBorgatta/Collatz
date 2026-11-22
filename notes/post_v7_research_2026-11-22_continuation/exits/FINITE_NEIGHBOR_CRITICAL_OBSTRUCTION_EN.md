# All-clock obstruction for finite pools of nearby sources

22 November 2026. Paper proof. On a preloaded f3 exit, any
prescribed finite window of nearby odd sources on either side
can miss the late observed expansion and the first release at
every clock. The observed segment stays above its original
source. The original and all nearby alternatives reach one,
and the word may have any number of preceding `12` blocks.

## Statement

Fix \(K\ge0\), an integer \(D\ge2\), and \(r\ge11\). Put
\(P=(1,2)\). For sufficiently large \(n\), consider the exact
observed cylinder
\[
 P^K 1^n(9)1^r(2).
\]
Let \(z\) be the odd state just after exponent nine, \(z_i\)
the state after its next \(i\) ones, and \(y\) the last odd
endpoint. In every fixed dyadic refinement of the observed
cylinder and any fixed ternary unit source class there are
arbitrarily large actual sources \(b\) with the following
properties.

- The observed segment stays above its original \(b\) at every
  nonempty prefix.
- The original \(b\) and every positive odd \(b-d\) with
  even \(2\le |d|\le D\) reach one.
- None of those sources ever visits any of
  \(z_i,z_i-2\) for \(11\le i\le r\), or \(y,y-2\).

The last assertion holds at all ordinary times as well, since all
named targets are odd. Any additional fixed finite collection of
even shifts of these endpoints can be forbidden simultaneously.
For each fixed set of parameters and refinements, the earlier
level-14 first-exit cut gives \(\gg X^{109/125}\) such \(b\) in
\([X,CX]\), for a fixed \(C\) and every sufficiently large \(X\).

## Coalescing a whole finite pool before programming the tail

Fix a dyadic refinement with its first \(t\) shortcut bits fixed
for every \(b-d\) under consideration. On this refinement each
state at time \(t\) is affine in \(b\) with slope \(3^j/2^t\),
where \(j\) is its actual odd-departure count. For two states
with count difference \(s\ge0\) write the pair as \(x,3^s x+C\),
where \(x\) is the lower-count state or, at equal counts, the
smaller state. The offset is fixed and integral because the
slopes have the prescribed ratio. Changing the lift of \(b\)
by \(2^t\) shifts \(x\) by the odd integer \(3^j\), so either
next parity of \(x\) can be imposed by one more dyadic digit.
With a fixed ternary source class one can instead change the
lift by \(2^t\) times its odd modulus. The same parity argument
applies.

The usual counted-state transitions give a short qualitative
way to force equality of the states and counts. When \(s>0\),
choose even \(x\) to halve a nonzero even \(C\). When \(C=0\),
choose odd \(x\) to replace it by \((1-3^s)/2\neq0\). Once
\(C\) is odd, choose odd \(x\) and its partner is even. This
decreases \(s\) by one and replaces \(C\) by
\((C-3^{s-1})/2\), with an absolute value if the counts
now agree. At \(s=0\), halve an even gap by choosing even \(x\).
An odd gap \(C>1\) can instead be reduced by choosing odd \(x\).
This gives count difference one with offset \((1-3C)/2\).
Halve that offset until it is odd, and take one more odd-base
step. The equal-count gap is then at most \((3C+1)/4<C\).
The remaining gap one is absorbed by the successive base
parities `001`. Thus every pair has a common actual state and
odd count at some finite common shortcut time on a refinement.
These are the standard counted transitions. The known linear
clock bound is stronger than this qualitative argument.
[Weaver, linear absorbing words, Section 3 and Theorem 1](https://rstation.ai/problems/collatz/papers/81/v2)

Apply the argument repeatedly with the original \(b\) as
reference. Companions already merged with it keep the same
values and counts. After finitely many refinements all share
a common actual state. Extend the fixed reference prefix to
cover that merger time and the entire observed clock, then
program its next odd step into one or a peak-bounded ancestor
of one, as in the all-clock classification. The other companions
share that terminal block and tail. Before the shared terminal
block there are finitely many fixed affine states from each
companion. For any shifted observed endpoint, equality with
one of these affine expressions can be an identity only at the
same observed shortcut time and with the same odd count, by
unique factorization of its slope. All other equalities cost
at most one original source apiece. The terminal division block
has no internal odd states and the programmed tail stays below
the named targets. This simultaneously excludes every target
that lacks an identity for its particular companion. The
polynomial count follows by the same fixed-exponent graft
on this fixed final refinement.
[Single-companion classification and fixed-exponent graft](ALL_CLOCK_COMPANION_OBSTRUCTION_EN.md)

## A uniform signed bound through any repeated `12` preload

Put
\[
 p_K=-5+4(8/9)^K.
\]
This is the formal input to \(P^K\) whose affine endpoint is \(-1\),
since \(F_{P^K}(b)+5=(9/8)^K(b+5)\). On the signed shortcut map
over rationals of odd denominator, the following bound holds for
all \(K\ge0\) and all even \(d\ge2\).

**Signed bound.** A first visit of \(p_K-d\) to \(-1\) requires
at least \(K+2\) even departures.

For the proof, let \(u_0=5+d\), let \(u_t\) be its positive
reflected orbit under \(H(u)=u/2\) on even and \((3u-1)/2\)
on odd states. Compare the signed reference \(-u_0\) to
\(p_K-d=-u_0+2^{3K+2}/3^{2K}\). They share their first
\(T=3K+2\) parity bits. If those ticks contain \(J\) odd
departures, the latter state at time \(T\) is
\[
 -u_T+3^h,\qquad h=J-2K.
\]
If the observed even count \(T-J\) already exceeds \(K+1\),
an earlier arrival with that budget is impossible because
\(-1\) is an all-odd fixed point. Otherwise \(h\ge1\), and
at most \(h-1\) even departures remain in the budget.

A negative rational that reaches \(-1\) with at most \(e\)
even departures has magnitude at most \(2^e\). Along its
reverse route from one in positive reflected coordinates,
an even inverse step doubles the magnitude and an odd inverse
step sends \(u\) to \((2u+1)/3\), which preserves \(u\ge1\)
and never increases it. Thus it is enough to show that the
displayed state is positive, or more negative than
\(-2^{h-1}\), or explicitly cannot hit \(-1\) within that
remaining budget.

If \(u_T=1\), the displayed state is positive. If \(u_T\)
is in the reflected cycle \(\{5,7,10\}\), then \(h\ge3\)
also makes it positive. For \(h=1\) the state is one of
\(-2,-4,-7\), which cannot hit \(-1\) without an even tick.
For \(h=2\), only \(u_T=10\) could obstruct the claim.
But for an orbit ending on this cycle all odd magnitudes
before entry are at least nine, and its subsequent odd
states alternate five and seven. In the product of the
odd-step affine corrections \(1-1/(3u)\), each such pair
costs exactly \(8/9\), and an unpaired one costs at least
\(14/15\). An odd state at least nine costs at least
\(26/27>\sqrt{8/9}\). Therefore the product is at least
\((14/15)(8/9)^{J/2}\). At \(h=2\) and \(T=3K+2\),
this gives \(u_T\ge(28/15)u_0>10\), a contradiction.

In the remaining case the reflected path has used neither
one nor five nor seven, since each would trap it on one of
the preceding cycles. It can use three at most once before
reaching one. Its odd correction product is at least
\((8/9)(26/27)^J\). Using \(J\le3K+2\) gives
\[
 \frac{u_T}{3^h}\ge
 \frac{1352u_0}{6561}\left(\frac{2197}{2187}\right)^K
 >\frac43,
\]
since \(u_0\ge7\). Consequently \(-u_T+3^h<-2^{h-1}\).
All cases rule out the prescribed even budget, including
an arrival before \(T\). This proves the signed bound.

For a larger companion, write \(d\le-2\). If \(d\le-4\),
then \(p_K-d>-1\). Positivity is preserved on the
nonnegative side. On the negative side the reverse
magnitude argument already shows that a return to \(-1\)
requires starting magnitude at least one. Thus this
reference cannot reach \(-1\). For \(d=-2,K=0\), the
reference is one. For \(d=-2,K\ge1\) the reference is
\[
 -3+\frac{2^{3K+2}}{3^{2K}}.
\]
It shares \(T=3K+2\) parity bits with the integer \(-3\).
That integer visits \(-4,-2,-1\) and then stays at
\(-1\), using just two even departures through time
\(T\). The rational reference at time \(T\) is therefore
\(-1+3^{T-2-2K}=-1+3^K>0\). It could not have hit
the fixed point earlier and cannot hit it afterward.

## The late cancellation guard

The observed boundary after \(P^K\) is \(x\), with
\(b-p_K=(8/9)^K(x+1)\). Exact \(1^n(9)\) gives
\(v_2(x+1)=n+1\) and
\[
 \frac{3^{n+1}(x+1)}{2^{n+1}}=2^8z+1.
\]
The companion from \(b-d\) thus shares its first \(3K+n+1\)
ticks with the signed rational \(p_K-d\). At the end of this
prefix the observed path has used \(K\) even departures.
Choose \(n\) large enough that each of the finitely many signed
references either has reached \(-1\) or has already used
\(K+10\) even departures. Such an \(n\) exists because the
rational denominator is a power of three and loses a factor
three at every odd departure until it is one. Any nonzero
state permits only finitely many consecutive halvings, so
either enough even ticks occur or the denominator clears.
An integer orbit cannot have infinitely many successive
odd steps unless it starts that run at \(-1\): its shifted
height would have to be divisible by arbitrarily large
powers of two. Zero stays even.

An explicit time bound for the preceding finite test is also
available. Put \(g=\log_2 3\) and \(Q=3^{2K}\). On this
signed rational orbit the quantity \(Q\max(1,|a+1|)\)
does not increase under an even departure. An all-one run
of length \(j\) from \(a\ne-1\) has
\(j\le\log_2(Q\max(1,|a+1|))\), and raises that quantity
to at most its \(g\)-th power. Before \(K+10\) even ticks
there are at most \(K+10\) such runs. It suffices to take
\(3K+n+1\) at least
\[
  K+10+\left\lceil\log_2\bigl(Q(D+4)\bigr)
              \sum_{j=0}^{K+9}g^j\right\rceil.
\]
If a reference already has \(K+10\) even departures, it
cannot match the observed odd count at any of the listed
aligned target clocks. Those observed clocks use \(K+8\)
even departures through \(z_i\) and \(K+9\) through \(y\).

Otherwise the reference is at \(-1\) with \(K+m\) even ticks
for \(2\le m\le9\) by the signed bound. Its actual companion
at that time is
\[
 -1+\frac{2^8z+1}{3^m}.
\]
Since the observed next run is \(1^r(2)\), the companion
shares the next \(r+9\) parity bits with the odd-denominator
rational reference \(a_m=-1-255/3^m\). The following exact
prefixes have at least \(10-m\) even ticks.

| \(m\) | Shortcut departure prefix from \(a_m\) |
|---:|---|
| 2 | `0001110110110110110` |
| 3 | `0101110110110110110` |
| 4 | `0000110110` |
| 5 | `0100110110` |
| 6 | `00010` |
| 7 | `01010` |
| 8 | `00` |
| 9 | `0` |

These all fit within 19 ticks. Since \(i\ge11\), at least
\(8+i\ge19\) ticks have elapsed from the comparison point
to \(z_i\), and more to \(y\). Thus the total companion
even count by every aligned mark exceeds that of the observed
path. Exact affine identities to any fixed shifts of those
marks are impossible for every \(b\) in the exact cylinder.
The simultaneous refinement construction now gives the
all-clock failure for the claimed finite nearby window.

Finally \(P\) is strictly expansive at each nonempty prefix,
and after \(1^n(9)\) the gain is \(3^{n+1}/2^{n+9}>1\)
for \(n\ge13\). The remaining ones expand and the ending
release has local gain \((3/2)^r(3/4)>1\). It suffices in
addition to take \(n\ge13\). The original
sources and all their specified nearby odd alternatives are
positive on sufficiently large lifts.

## An explicit growing nearby window

For fixed \(K,r\) and original source class one modulo three,
the size of the excluded window can be related to the actual
selected source. There is an unbounded sequence of the above
examples for which the window contains at least
\(c\ln\ln\ln b\) smaller odd integers. This estimate uses the
linear absorbing-word bound. The qualitative finite-window
construction above has its own elementary proof.

For a given \(D\), write \(\ell=\lceil\log_2(D+4)\rceil\).
Choose \(n=O_{K,r}(\ell)\) by the explicit signed cutoff, and
start from the exact observed cylinder at precision
\(t_0=O_{K,r}(\ell)\), increasing it if needed so
\(t_0\ge\max(5,\ell)\). At any later fixed bit precision \(t\),
each companion is of the form
\[
 T^t(b-d)=\frac{3^j(b-d)+C_d}{2^t},\qquad 0\le C_d\le3^t.
\]
The constant bound follows by taking every shortcut bit odd,
which maximizes the nonnegative affine contribution. When
aligning two companions with count difference \(s\le t\),
their canonical offset therefore satisfies
\[
 |C|+3^s\le(D+3)(9/2)^t\le(D+3)5^t.
\]
Indeed their two numerator constants contribute at most
\(3^t+9^t\), and the source difference contributes at most
\(D3^t\). The largest count factor multiplies the smaller-count
constant by at most \(3^t\).

Theorem 1 of the pinned Weaver version gives a compatible
absorbing suffix of length at most
\((7/2)s+7\,\mathrm{bitlength}(|C|+3^s)+3\). Since
\(\mathrm{bitlength}(|C|+3^s)\le1+\ell+3t\), the refined
precision increases from \(t\) to at most \(36t\).
After at most \(2\lfloor D/2\rfloor\) comparisons, the common
refinement length satisfies
\[
 L\le 36^{2\lfloor D/2\rfloor}O_{K,r}(\ell).
\]
The bound chooses an additional cylinder at each step. It
is independent of the unselected numerical continuation.
[Weaver, pinned v2 primary text, Sections 3–4](https://rstation.ai/api/v1/papers/collatz_81/versions/2/download)

For marks \(z_i,z_i-2,y,y-2\), every isolated affine
coincidence before the programmed drop has
\(|b|\le(D+4)3^L\). To see this, put both affine formulas
over denominator \(2^L\). The coefficient of \(b\) in the
difference is a nonzero integer if the two slopes differ,
and the remaining constants have absolute sum at most
\((D+4)3^L\). Equal slopes with different intercepts give
no exception. The full slope identity was already excluded
for these marks.

Now program the final endpoint directly to one. The observed
path has source \((2^{L+E}-C')/3^{k+1}\), with \(k\le L\) odd
letters in the fixed prefix and \(0\le C'\le4\cdot3^L\).
Taking \(E\ge4L+\ell+8\) makes the original source exceed
\((D+4)3^L\). Its required exponent class repeats with
period \(2\cdot3^{k+1}\le2\cdot3^{L+1}\) when fixing the
source class modulo three. Choose the first exponent in
that period above the stated lower threshold. It follows
that \(\log_2 b\le16\cdot3^L\), and hence
\[
 \ln\ln\ln b\le \ln L+O(1)\le O_{K,r}(D).
\]
Thus the number \(\lfloor D/2\rfloor\) of excluded nearby
odd sources is at least a fixed multiple of \(\ln\ln\ln b\)
along this selected unbounded sequence.

## Scope

The theorem excludes the given nearby translations at the
named marks. It leaves unrestricted smaller sources farther
away, smaller affine companions of other slopes, and future
observed targets. The fixed shift window can be as large as
desired before choosing the supplied finite word and the
refinement. The comparable-range constants may depend on
this whole fixed window. The selected growing-window
sequence satisfies the explicit bound above.

Exact replay checked 8,448 signed pairs, all eight residual
prefixes and 24 pooled source cylinders. The latter gave 224
complete companion paths and 3,024 no-visit checks. The largest
source had 1,613 bits. Normal and optimized modes agreed.
[Exact executable replay](../../../work/post_v7_research_2026-11-22_continuation/exits/check_finite_neighbor_obstruction.py)

The local Lean check covers the reflected even-departure
budget, its parity lift from a signed anchor, slope
uniqueness and all eight residual even-departure totals.
The cycle comparison, simultaneous full-orbit programming
and growing-window estimate are paper deductions.
[Lean receipt](verification/SIGNED_COMPANION_BUDGETS_RECEIPT.json)

The elementary counted transitions and congruential word
completion have direct precedents. The new deductions are
their simultaneous use for a supplied finite neighbor pool,
the uniform signed even-tick bound through every \(P^K\),
and the critical cancellation obstruction above.
[Monks, *The sufficiency of arithmetic progressions for the 3x+1 conjecture*](https://doi.org/10.1090/S0002-9939-06-08567-4)
