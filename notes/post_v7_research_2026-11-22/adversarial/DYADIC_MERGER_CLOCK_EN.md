# Exact clock of a matched-depth dyadic companion

22 November 2026. Paper deduction for actual trajectories. A large
negative-integer parity cylinder forces the clock difference of a
same-odd-depth merger with a prescribed dyadic companion, even when
the companion is allowed to use any physical arrival clock.

## Clock rigidity

Let \(T(n)=n/2\) for even \(n\) and \(T(n)=(3n+1)/2\) for odd \(n\),
also on negative integers. Write \(J_j(n)\) for the number of odd
departures in its first \(j\) shortcut steps. Fix integers \(g,r\ge1\)
and \(d\ge0\) such that \(c=(g+d)/2^r\) is an integer. For \(N>r\)
take a positive integer \(b\equiv-g\bmod2^N\) and its companion
\(b'=(b-d)/2^r>0\). Suppose the two actual paths reach the same
target at times \(A=N+h\) and \(t\), with
\(J_A(b)=J_t(b')\). For any fixed \(\epsilon>0\), if
\(0\le h\le(1-\epsilon)N\) and \(N\) is sufficiently large in terms of
the fixed parameters, then
\[
 t=A-r,\qquad
 \left|J_N(-g)-J_{N-r}(-c)\right|\le h.
\]
More precisely, if \(J_{N-r}(-c)>J_N(-g)\), the observed tail after
time \(N\) must contain at least their difference in odd departures.
Both conclusions are uniform over the positive lifts in the cylinder.

For a refined finite criterion, put \(t_*=A-r\). The clock is
already forced whenever
\[
 -\ln(1-d/b)+
 \frac{(N+h)g2^h}{3b}+
 \frac{t_*c2^h}{3b'}<\ln(3/2).
\]

## Proof

Normalize the height of a positive path by its odd count,
\[
 F_v(u)=\frac{T^u(v)}{3^{J_u(v)}}=v\,2^{-u}P_v(u),\qquad
 P_v(u)=\prod_{\substack{j<u\\T^j(v)\ \mathrm{odd}}}
 \left(1+\frac{1}{3T^j(v)}\right).
\]
Every positive shortcut step multiplies this normalized quantity
by a factor between \(1/2\) and \(2/3\). The even factor is \(1/2\).
The odd factor from state \(x\) is
\((1+1/(3x))/2\), which is at most \(2/3\).
Equality of the endpoints and odd counts gives \(F_b(A)=F_{b'}(t)\).
At the expected clock the exact ratio is
\[
 \frac{F_{b'}(t_*)}{F_b(A)}
 =(1-d/b)P_{b'}(t_*)/P_b(A).
\]
It is enough to put this ratio strictly between \(2/3\) and
\(3/2\). At every earlier clock the numerator increases by a
factor at least \(3/2\), and at every later clock it decreases
by a factor at most \(2/3\). Thus every other companion clock
is excluded.

For a negative anchor \(-e\), a positive input \(v\equiv-e\bmod2^L\)
has the same \(L\) departure bits. For \(j\le L\) its exact lift is
\[
 T^j(v)=T^j(-e)+3^{J_j(-e)}2^{-j}(v+e).
\]
This follows one step at a time, since agreement modulo
\(2^{L-j}\) exposes the next bit when \(j<L\). All anchor states
stay negative and
\[
 1\le |T^j(-e)|\le e\,3^{J_j(-e)}2^{-j}.
\]
Indeed the absolute value on the anchor's odd branch is
\((3|n|-1)/2\), and its even branch just halves. Consequently
the positive lift has \(T^j(v)\ge v/e\) through time \(L\).
The inequality needs no further information on the negative orbit.

Apply this bound with \((v,e,L)=(b,g,N)\) and
\((b',c,N-r)\). After the respective prefixes, any positive step
retains at least half its input. The minimum state through time
\(A\) is therefore at least \(b/(g2^h)\), and the minimum through
time \(t_*\) is at least \(b'/(c2^h)\). The bound
\(\ln(1+x)\le x\) gives the two correction terms in the finite
criterion. By the triangle inequality its left side bounds the
absolute log ratio, which proves the strict ratio condition.
For fixed \(g,d,r\), the finite criterion holds eventually as
\(b\ge2^N-g\), eventually \(b'\ge b/2^{r+1}\), and
\((N+h)2^h/b=O(N2^{-\epsilon N})\).

The remaining clocks after the two exposed prefixes both have
length \(h\). The final odd counts are equal and the initial
odd counts are \(J_N(-g)\) and \(J_{N-r}(-c)\). Each remainder
contributes between zero and \(h\) odds. This proves the stated
deficit and clock restrictions.

## Opposite signs after a repeated \(12\) preload

Let the initial positive odd unit \(b\) realize \(P^K\) for
\(P=(1,2)\) and \(K\ge1\), with actual exponent at each odd step.
The resulting \(3K\) shortcut bits are \(110\) repeated \(K\) times.
The last odd bit makes \(b\equiv-5\bmod2^{3K+1}\), since
\(-5\to-7\to-10\to-5\) realizes the same bits and endpoint parity.
For any fixed positive odd \(d\equiv1\bmod4\), take the positive
odd companion \(b'=(b-d)/2\). Restrict \(b\bmod3\) if the companion
is also required to be a unit. Suppose a common first arrival
at clocks \(A=3K+H\) and \(t\) has equal odd counts. Fix
\(\epsilon>0\) and take \(K\) sufficiently large and
\(0\le H\le(3-\epsilon)K\). Using the theorem with \(N=3K\)
gives \(t=A-1\). The stronger cylinder then shows that the
alternate odd count through \(3K\) is \(J_{3K}(-(5+d)/2)\).
Put
\[
 s_K=2K-J_{3K}(-(5+d)/2).
\]
When \(H\ge1\), the observed remaining \(H\) steps and the
alternate remaining \(H-1\) steps imply
\(-H\le s_K\le H-1\). When \(H=0\), the alternate is one
step short of its exposed prefix, so \(s_K\in\{-1,0\}\).

* For \(d=1\), the anchor is
  \(-3\to-4\to-2\to-1\to-1\). Thus \(s_K=2-K\).
  For \(K\ge4\), any merger in the stated clock range needs
  at least \(K-2\) further observed odd steps.

* For \(d=29\), the anchor is on the cycle
  \(-17,-25,-37,-55,-82,-41,-61,-91,-136,-68,-34\).
  It has seven odd departures per eleven shortcut steps,
  so \(s_K=K/11+O(1)\). Whenever \(s_K>0\), a matched-depth
  merger in the stated range requires \(H\ge s_K+1\).

* The anchors for \(d=5\) and \(d=9\) are the phases \(-5\)
  and \(-7\) of the same cycle and yield \(s_K=0\). They are
  compatible with the supplied-path gates using those half seeds.

For both \(d=1\) and \(d=29\), an explicit sufficient clock range
is \(K\ge12\) and \(H\le2K\). Use \(b\ge2^{3K}\), \(b'\ge b/4\),
\(c\le17\), and \(-\ln(1-d/b)\le2d/b\) in the finite
criterion with \(N=3K\). The upper bound
\((365/3)K2^{-K}+58\,2^{-3K}\) is decreasing on this range
and is below \(3/8<\ln(3/2)\) at \(K=12\).

The restriction is for each fixed companion at equal odd depth.
Mergers at unequal depth, other companions, and longer observed
clocks remain outside this deduction. It applies to first arrivals
as well as to other visits, including periodic targets.

## Precedent and verification scope

The parity lifting is classical. Weaver's rational restart,
paper 1/v3 Lemma 12 and Theorem 13, constructs equal-clock-offset
mergers with a specified companion and carries odd counts through
negative rational shadows. Weaver's 25 October comment at post 43
gives two simultaneous half-source count differences and explicitly
allows ordinary mergers at other alignments. The deduction here
uses normalized-height monotonicity and the signed anchor lower
bound to force clock alignment for any matched-depth merger in
the stated range. It treats negative integer anchors without a
general negative orbit classification.
[Weaver, Inverse minima and escape to smaller Collatz sources](https://rstation.ai/problems/collatz/papers/1)
[Weaver, 25 October 2026 post-43 comment](https://rstation.ai/r/collatz/posts/43)

An exact integer replay checked 11,544 normalized clock
comparisons for the four displayed half seeds and five
preload lengths through \(K=129\). It also checked the signed
anchor lift and lower bound over each exposed companion prefix.
[Replay](../../../work/post_v7_research_2026-11-22/adversarial/replay_dyadic_clocks_and_arrivals.py)

The standalone [DyadicMergerClock.lean](DyadicMergerClock.lean)
checks the per-step contraction of the normalized height and
the exact clock implication under the strict normalized-height
interval. It passed `lake env lean -j 1 -M 4096`, and its two
printed declarations use only `propext`, `Classical.choice`,
and `Quot.sound`. The signed lifting and finite height bounds
remain paper deductions.
