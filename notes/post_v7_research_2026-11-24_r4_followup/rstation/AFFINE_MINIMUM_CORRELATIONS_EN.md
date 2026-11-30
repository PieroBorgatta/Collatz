# Affine compatibility and logarithmic height profiles

30 November 2026. We study the two actual premeeting minima in
[Post 114](https://rstation.ai/r/collatz/posts/114) when \(m\ge\eta X\).
Both minima are positive odd units at most \(X^{0.173}\). The
two arms stay above their respective minima and take at most
\(L=\lceil\log_2 X\rceil^2\) steps to \(m\). Let their dyadic
minimum scales be \(A,B\) and suppose \(\min(A,B)\ge X^\varepsilon\)
for fixed \(\varepsilon>0\). Write
\[
 h=\log_2 X,\qquad \sigma=\log_2 3,\qquad p=1/\sigma,\qquad
 \delta=H_2(p),\qquad \xi=2287/1250 .
\]
We use the [dyadic seed and fixed-target counts](../PREMEETING_MINIMA_EN.md#an-estimate-for-one-pair-of-dyadic-bands).
At most \(O(X^2(L+1)^4/(AB))\) ordered pairs of upper-band
seeds correspond to any one pair of minima. Given a vertex
on an arm, there are \(O((L+1)^2)\) choices of its original
minimum in a specified dyadic bin. Given that minimum,
there are at most \(L+1\) meeting vertices, and at each there
are \(O((L+1)^2)\) choices of the other minimum in its bin.

## Oscillation inside the original binary horizon

Take the first \(n=\log_2 A\) steps from \(a\in[A,2A)\).
All precede the meeting for large \(X\), since shifted
growth bounds their heights by \(O(X^{0.173\sigma})=o(X)\).
Let \(V_t=\log_2(T^t(a)/a)\). For fixed \(\beta>0\) and fixed
integer \(k\), suppose that there are at most \(k\) consecutive
subintervals with integer endpoints among these \(n\) steps
whose total absolute increment in \(V\) is at least \(\beta n\).
Then there are
\[
 O_{k,\beta}(A^{\delta-(9/8)\beta^2}\operatorname{polylog}X)
 \tag{1}
\]
possible \(a\) in this bin. The count concerns oscillations
and permits a smaller peak than a single upward movement of
\(\beta n\).

Indeed let \(Z_t=\sigma J_t-t\) where \(J_t\) is the odd
count. Floor preservation gives \(0\le V_t-Z_t=O(n/A)\).
Tilt the \(n\) independent fair parity bits to independent
Bernoulli-\(p\) bits under a law \(Q\). For fixed subintervals
and signs, the signed sum of the increments of \(Z\) is a
sum of independent centered variables, each of range length
at most \(\sigma\). Hoeffding bounds the probability that this
sum reaches \(\beta n-O(kn/A)\) by
\(O_\beta(\exp(-2\beta^2 n/\sigma^2))\).
Some choice of signs realizes any prescribed absolute sum.
There are only \(O_k((n+1)^{k+1}2^k)\) choices of clocks and
signs. At the final height, the floor implies \(Z_n\ge-O(1)\).
Changing back to the uniform parity count multiplies by at
most \(O(A^\delta)\). This follows because the \(Q\)-mass
of a word with \(J_n\) odd bits is
\[
 2^{-n\delta} \bigl(p/(1-p)\bigr)^{J_n-pn}.
\]
Use \(\sigma^2\ln2<16/9\), as in the
[skew-height bound](SKEW_ALIGNED_MINIMA_EN.md#a-second-saving-for-very-high-alignments),
to obtain (1).

Multiplying (1) by the compatible partner count and the seed
weights gives
\[
 O_{\eta,k,\beta}\!\left(
 X^2\operatorname{polylog}X\,
 A^{\delta-1-(9/8)\beta^2}/B\right)
 \tag{2}
\]
per bin with \(a\) satisfying the condition. The assertion
also holds with the arms interchanged. In particular, for
\(\beta=1/5\) and both bins at least \(X^{0.1557}\) the power
is at most \(2-0.1557(2-0.95+0.045)=1.8295085<\xi\),
using \(\delta<19/20\). The same bound after summing the
bins applies at all clock differences through \(L\). For
example two early excursions rising by \(0.055n\) and
returning to their earlier height suffice, even if the
large ascent comes later.

A related bound uses an early peak and the final floor.
Suppose \(\max_{t\le n}V_t\ge\gamma n\), where
\(0<\gamma\le 8/75\). Partition by final \(Z_n=u n\), using
its at most \(n+1\) possible values and \(u\ge-O(1/n)\).
If \(u\le\gamma\) and the peak occurs at time \(t\), then
\(2Z_t-Z_n\ge (2\gamma-u)n-O(1)\). This is the sum of
centered increments with plus signs before \(t\) and minus
signs after \(t\). The change back to the fair law costs
\(A^\delta A^{-2\lambda u}\), where
\(\lambda=\log_2\sqrt{p/(1-p)}/\sigma>6/25\).
Hence the saving from the entropy exponent is at least
\[
 (9/8)(2\gamma-u)^2+(12/25)u
 \quad(0\le u\le\gamma).
\]
For \(u\ge\gamma\), a peak-only Hoeffding bound gives a
saving at least \((9/8)\gamma^2+(12/25)u\), which agrees
at \(u=\gamma\). The first quadratic is minimized at zero
on this range of \(\gamma\). Allowing the \(O(1/n)\) endpoint
error changes the counts by at most a constant. Thus the
one-arm peak count is
\[
 O_\gamma(A^{\delta-(9/2)\gamma^2}\operatorname{polylog}X).
 \tag{3}
\]
For instance \(\gamma=3/50\) gives a deletion at \(X^\xi\)
if both bins are at least \(X^{0.1599}\). These estimates
charge the full first \(n\) bits from an actual minimum.
A rise beyond this horizon can escape both tests.

## A lower example for moving logarithmic intervals

The companion [narrow-corridor count](NARROW_CORRIDOR_ENTROPY_EN.md)
shows that windows of length \(\lfloor\log_2 U\rfloor\), moving
within a factor less than 3 and starting at scale \(U\), give
only \(O(\operatorname{polylog}X)\) possible starting vertices
among all dyadic scales. The fixed-target count at each
vertex and the seed estimate then give
\[
 O_\eta(X^2\operatorname{polylog}X/(AB)) . \tag{5}
\]
In particular \(AB\ge X^{0.1705}\) suffices for deletion
at \(X^\xi\), for any permissible delay.

For a physical lower example with a wider moving interval,
fix \(3<C<4\) and let \(v=2\sigma/3-1\). Take
\(\epsilon>0\) with \(3(1+\epsilon)<C\) and choose
\(\ell\equiv1\pmod3\) with
\(\ell=\lfloor\log_2 U\rfloor-O_C(1)\) and
\(2^\ell\le\epsilon U/2\). Use an initial odd bit followed
by arbitrary blocks \(110\) or \(101\), up to length \(\ell\).
For their cumulative odd counts,
\[
 0\le 3J_t-2t\le3,\qquad
 \sigma J_t-t=vt+\frac{\sigma}{3}(3J_t-2t).
\]
The lower bound ensures that each realizing trajectory
stays above its own start through \(\ell\). Every word
has a representative \(z\in[U,(1+\epsilon)U]\) in its
binary residue, and different words give different
representatives. The physical correction to its
homogeneous logarithmic gain is \(O(\ell/U)\). Thus
for large \(U\), all these trajectories satisfy
\[
 U2^{vt}\le T^t(z)\le C U2^{vt}\qquad(0\le t\le\ell).
\]
This gives at least \(c_C U^{1/3}\) physical starts
within the moving interval for all large \(U\).
It concerns a finite prefix with no meeting imposed.

## Separation of ratios and isolated reverse gain crossings

The conclusions in this section use the published two-logarithm
estimate already applied in the
[unequal-clock analysis](../../post_v7_research_2026-11-22_continuation/exits/UNEQUAL_CLOCK_DEPTH_FLOOR_EN.md#slope-separation).
For \(|i|,|j|\le 2L\), a nonzero form \(i\ln 3-j\ln 2\)
has magnitude at least \(c L^{-5}\). The exact exponent there
is stronger. We use the integer exponent 5 for convenience.
[Bondareva, Luchin, and Salikhov, Theorem 1](https://www.mathnet.ru/eng/cheb619)

For two actual positive premeeting arms at scales \(A,B\),
write \(F=\min(A,B)\). Let \(d\) be the difference of the
full clocks and \(e\) the difference in their full odd
counts. At partial clocks \(r,t\) on the two arms,
\[
 \ln\frac{T^r(a)}{T^t(b)}
 =\bigl(J_a(r)-J_b(t)-e\bigr)\ln 3
     -\bigl(r-t-d\bigr)\ln 2+O(L/F). \tag{6}
\]
In fact the error is the difference between the two
subsequent log corrections to \(m\). Since \(F\ge X^\varepsilon\),
this error is \(o(L^{-5})\). If the two states have log ratio
of magnitude less than \((c/2)L^{-5}\), their clocks are
already aligned and their past odd-count difference is \(e\).
In particular it is impossible for two nearly equal original
minima to have distinct clocks in this range. At aligned
dates the ratio is always within \(O(L/F)\) in logarithm
of an integral power of 3.

For one of the arms, from \(a\) to \(m\) in \(\ell\) steps,
the same estimate applied to each nonempty prefix shows that
its homogeneous gain \(G_j=3^{J_a(j)}/2^j\) exceeds
\(\exp(c L^{-5})\) at every \(1\le j\le\ell\).
Indeed a negative log gain at least this far from zero in
magnitude contradicts physical floor survival, since the
log correction is \(o(L^{-5})\). A zero log gain at a
positive clock is excluded by unique factorization.

Reverse the word at \(m\), giving a doubling gain \(1/2\)
and an odd-inverse gain \(3/2\). The full reverse gain is
\(G_\ell\), and the reverse gain at distance \(\ell-j\)
is \(G_\ell/G_j\). Thus the minimum \(a\) is the location
of the first strict crossing of every gain threshold
\(D\) with \(G_\ell\exp(-cL^{-5})\le D<G_\ell\).
Since \(G_\ell\asymp_\eta X/A\), a prescribed geometric
mesh of \(O_\eta(L^5)\) thresholds suffices for this bin.
Both original minima can therefore be specified through
full first gain crossings from the same root.

This gives a clean Haar analogue of the long-clock event.
For each legal reverse word of length \(t\) with \(j\) odd
inverses, ternary legality is one residue modulo \(3^j\).
If the reverse letters are independent with odd probability
\(3/4\), its probability is \(3^j4^{-t}=3^{-j}G^2\),
where \(G\) is its gain. The words of first crossing of
\(D\) are prefix-free. A union bound for their legality
classes therefore gives
\[
 \pi\{\text{a legal first gain crossing of }D
                       \text{ at clock at least }u\}
 \ \le\
 D^{-2}\Pr_{3/4}(\tau_D\ge u).
 \tag{7}
\]
Here \(\pi\) is ternary Haar measure and \(\tau_D\) is the
first crossing time under the independent letters.
Their base-2 log drift \(3\sigma/4-1\) is positive.
For \(u\) larger than a fixed multiple of \(\log_2 D+1\),
the probability in (7) decays exponentially in \(u\)
by Hoeffding applied at time \(u-1\). The word weights
and scalar tail in (7) are part of the reverse-gain
argument of [Weaver, Paper 249](https://rstation.ai/problems/collatz/papers/249/v1).
The identification of the actual floor minima as first
gain crossings uses (6).

For physical roots \(m\le X\), a legality class can be
counted by its Haar mass up to an absolute factor if
\(3^j\le X\). The full late words of interest can have
\(3^j\) far above \(X\), with physical class count zero
or one even when their Haar mass is much smaller than
\(1/X\). Thus (7) on its own gives no physical deletion
in the very long delay range.

## Dense disagreements after arbitrary delays

Let \(a\) be the longer-clock minimum, \(b\) the shorter,
and \(u=T^d(a)\) the aligned state for clock difference \(d\).
Write \(n=\log_2 B\) and \(F=\min(A,B)\).
Let \(M_n\) count disagreements in the first \(n\) steps
from \(u,b\) at the aligned dates. These steps precede
the meeting on the shorter arm by its shifted growth
bound. The remaining clocks agree, so both aligned arms
have these \(n\) steps before the meeting.

Suppose \(u\ge b\) and \(R=u/A\le B^{\sigma\kappa}\) for a
fixed \(\kappa\ge0\). At equal remaining clocks, the affine
equation gives
\[
 u=3^k b+q,\qquad k\ge0,\qquad
 |q|\ll (L+1)3^k B/F .
\]
The correction factors are within \(\exp(O(L/F))\) of one,
so the condition \(u\ge b\) forces \(k\ge0\) for large
\(X\). The bound on \(R\) entails
\(3^k\ll B^{\sigma\kappa} A/B\).
Thus there are
\(O((L+1)B^{\sigma\kappa} A/F)\) choices of \(k,q\) by
summing the geometric series. This uses \(R\) relative
to the longer arm's own minimum and allows a much larger
ratio \(u/b\) when the two original bins are unequal.

Fix \(k,q\) and choose \(b\) uniformly in its dyadic bin.
Reveal its low binary bits to generate the paired parities.
A new input bit flips both next departure parities because
both affine coefficients are odd. Their agreement status
is determined by the earlier input bits. Now tilt only the
\(b\)-arm to independent Bernoulli-\(p\) bits. Since \(b\)
stays above its start, changing back from this law costs
at most \(O(B^\delta)\) in the count of eligible \(b\)'s.
Under the tilted law the \(u\)-arm has conditional odd
probability \(p\) on agreements and \(1-p\) on
disagreements.

For any \(x>1\), the predictable normalization of
\(x^{J_u(n)}\) divides by \(f_+=1-p+px\) on agreements
and by \(f_-=p+(1-p)x\) on disagreements. The normalized
process has mean one. On \(M_n\ge\theta n\) the product
of normalizers is at most \(f_+^{(1-\theta)n}f_-^{\theta n}\).
The floor on the \(u\)-arm and its starting height at most
\(A B^{\sigma\kappa}\) entail \(J_u(n)\ge(p-\kappa)n-O(1)\).
The tilted probability of both conditions is therefore
\(O(B^{-g})\), where
\[
 g=(p-\kappa)\log_2 x-(1-\theta)\log_2 f_+
                                -\theta\log_2 f_-.
\]
Recover the original \(a\) from \(u\) by the fixed-target
estimate, and multiply by the total number of offsets,
the meeting count and the seed weights. The contribution
per pair of bins is bounded by
\[
 O_{\eta,\varepsilon}\!\left(
 X^2\operatorname{polylog}X\, B^{\delta-1+\sigma\kappa-g}/F
 \right). \tag{9}
\]

For example take \(x=2\), \(\theta=3/4\),
and \(\kappa=1/50\). The exact comparisons
\(3^{12}>2^{19}\) and \(3^{200}<2^{317}\) give
\(200/317<p<12/19\).
We have \(f_+<31/19\), \(f_-<434/317\), and
\(\log_2(31/19)<71/100\), \(\log_2(434/317)<91/200\).
The latter two inequalities can be checked by raising
to the respective denominator powers.
They give \(g-\sigma\kappa>0.0604\).
Consequently all such pairs with both bins at least
\(X^{0.1535}\) have count
\(O_\eta(X^{1.8295536}\operatorname{polylog} X)=o(X^\xi)\),
using \(\delta<19/20\). The estimate imposes no upper
length on the discarded segment other than \(L\).

For very dense disagreements a stronger joint count uses
fair bits directly. Let \(H\) count the odds on agreement
dates, so that \(J_b(n)+J_u(n)=2H+M_n\). The two floors
imply
\[
 H\ge (p-\kappa/2)n-M_n/2-O(1).
\]
For \(x>1\), \(x^{H_j}/f^{j-M_j}\) is a mean-one
martingale for \(f=(1+x)/2\), because agreement status
is determined before the next fair bit. On the required
event its terminal value is at least
\(x^{(p-\kappa/2)n-O(1)}f^{-n}(f/\sqrt{x})^{M_n}\).
Since \(f/\sqrt{x}\ge1\), taking \(M_n\ge\theta n\)
gives an upper probability \(O(B^{-g_2})\) for
\[
 g_2=(p-\kappa/2-\theta/2)\log_2 x
                         -(1-\theta)\log_2 f .
\]
Counting all \(B\) possible shorter-arm minima and
including offsets, reconstruction and weights as in
(9) gives
\[
 O_{\eta,\varepsilon}\!\left(
 X^2\operatorname{polylog}X\, B^{-g_2+\sigma\kappa}/F
 \right). \tag{9a}
\]
At \(\theta=3/4,\ \kappa=1/50,\ x=64\), the inequality
\(65^{40}<2^{241}\) gives \(\log_2(65/2)<201/40\).
Using \(p>200/317\) and \(\sigma<317/200\) shows
\(g_2-\sigma\kappa>3/16\).
Thus both bins at least \(X^{0.1436}\) suffice for the
stronger exponent
\(2-0.1436(1+3/16)=1.829475<\xi\).
This joint estimate has no fixed skew bound in terms
of \(u/b\) when the original bins themselves differ.

The joint count also applies at any later aligned date.
Write \(z\) for the state on the shorter arm at that date,
\(v'\) for the other state, and \(Z\) for the dyadic
scale of \(z\). Assume \(v'\ge z\) and
\[
 (z/B)(v'/A)\le B^{\sigma\kappa}.
\]
Require an \(n_Z=\log_2 Z\)-step window from that date
before the meeting, with at least \(\theta n_Z\)
disagreements. Equal remaining clocks give
\(v'=3^k z+q\), \(k\ge0\), and
\(\lvert q\rvert\ll (L+1)3^k Z/F\). The product bound
implies \(3^k\ll A B^{1+\sigma\kappa}/Z^2\).
Summing \(k,q\) gives
\(O((L+1)A B^{1+\sigma\kappa}/(ZF))\) choices.
The two floors require their summed odd count to be
at least \(2p n_Z-\kappa\log_2 B-O(1)\), which is at
least \((2p-\kappa)n_Z-O(1)\) since \(Z\ge B\).
The preceding joint argument bounds the count for each
offset by \(O(Z^{1-g_2})\). Recover both minima from
these two states. After weighting the result is
\[
 O_{\eta,\varepsilon}\!\left(
    X^2\operatorname{polylog}X\, B^{\sigma\kappa}Z^{-g_2}/F
 \right).
\]
For \(g_2\ge0\) this is at most (9a), uniformly over all
later aligned dates and height bins after allowing
polynomial factors in \(\log X\).
In the examples below the window is automatic because
\(z\le B^{1+\sigma\kappa}\) and
\(0.173(1+\sigma\kappa)\sigma<1\), so even the maximum
shifted growth in \(n_Z\) steps remains \(o(X)\).

At \(x=64\) the same rational estimates as above
certify the following sufficient common lower powers
\(A,B\ge X^\alpha\).

| Disagreement fraction \(\theta\) | Height allowance \(\kappa\) | Sufficient \(\alpha\) |
| ---: | ---: | ---: |
| 0.75 | 0.02 | 0.1436 |
| 0.76 | 0.03 | 0.1467 |
| 0.77 | 0.04 | 0.1500 |
| 0.78 | 0.05 | 0.1535 |
| 0.79 | 0.06 | 0.1571 |
| 0.80 | 0.07 | 0.1610 |

## Sustained bounded skew at aligned dates

Assume \(A\asymp B\) and use the equal-time window from
\(T^d(a),b\). Let \(k_j\) be the signed difference of the
two remaining odd counts, taken in the order that writes
the first state as \(3^{k_j}\) times the second plus an
offset. Suppose \(|k_j|\le1\) through the first
\(n=\log_2 B-O(1)\) aligned steps, and at least
\(\theta n\) starting dates have \(|k_j|=1\), where
\(0<\theta\le1\) is fixed. This class contributes
\[
 O_{\eta,\theta}\bigl(
    X^2 B^{\delta-2-\theta/10}\operatorname{polylog}X
 \bigr).
 \tag{9b}
\]

For the proof orient the initial map as \(x=3^{|k_0|}y+q\).
Both states have scale comparable to \(B\), and there are
\(O(L+1)\) choices for the initial offset and a bounded
number of choices of their dyadic bins. In the full bin
for \(y\), use the first \(n\) bits, taking \(n\) at most
the binary length of that bin. The two states have odd
affine coefficients in the residue lifts, so either
arm's next parity determines the new source bit. Tilt
the parities of the original shorter minimum \(b\)
to independent Bernoulli-\(p\) bits. Its floor condition
at time \(n\) permits a total cost \(O(B^\delta)\) for
changing back to counting.

At a date with \(|k_j|=1\), orient the current relation
as \(x'=3y'+q_j\). This integer offset is fixed by the
revealed bits. Indeed both states vary affinely with
the remaining lift, and their lift coefficients have
ratio exactly \(3\) in this orientation. If \(q_j\) is
odd, choosing \(y'\) even makes \(x'\) odd, increasing
the oriented exponent to 2 in one step. If \(q_j\) is
even, the next two parities agree and the offset becomes
\(q_j/2\) when they are even or \((3q_j-2)/2\) when they
are odd. Exactly one choice makes the result odd.
There is therefore a conditional probability at least
\((1-p)^2\) of exceeding absolute exponent one within
two steps from any marked date.

Start a two-step test at the first available marked date
and repeat after each completed test. At least
\(\theta n/2-O(1)\) tests are required on the indicated
event. Conditional iteration gives probability at most
\([1-(1-p)^2]^{\theta n/2-O(1)}\). Since \(p<12/19\) and
\(2(312/361)^5<1\), this is \(O(B^{-\theta/10})\).
Multiply by the tilt cost, reconstruct the two minima
at the window states, and use the seed weights to get
(9b). For instance \(\theta=0.16\) and both bins at least
\(X^{0.16}\) give power at most \(1.82944<\xi\).
The guard concerns bounded skew throughout the window.
The size of the subsequent offsets can vary.

## An exact offset record for the last discarded segment

For a further class assume \(A\asymp B\), and let \(e\)
be the full odd-count difference of the longer and shorter
arms. Suppose \(1\le e\le J_a(d)\). Let \(t_0\) be the date
just after the \(e\)-th odd departure on the longer arm,
\(r=d-t_0\), and \(k=J_a(d)-e\). Starting at
\(z=T^{t_0}(a)\), the longer and shorter arms to \(m\)
have equal remaining odd counts and clock difference \(r\).
The affine identity now gives
\[
 z=2^r b+q',\qquad |q'|\ll 2^r(L+1).
\]
Fix the actual \(r\)-bit word from \(z\) to \(u\).
It has \(k\) odd bits and prescribes \(z\bmod 2^r\),
hence \(q'\bmod2^r\). Only \(O(L+1)\) offset choices
remain for this word. Its affine map gives
\(u=3^k b+q''\) with a fixed integer \(q''\).
Thus the number of descriptions is
\(O((L+1)\binom{r}{k})\) in place of the unrestricted
\(O((L+1)3^k)\) offset count.

Suppose that at some aligned date at most \(t\le n=\log_2 B\),
the ratio of the states from \(u\) and \(b\) is at most a
fixed constant \(C_0\). Let \(\Delta_j=J_b(j)-J_u(j)\).
The initial ratio is \(3^k\) up to the full affine
correction \(1+O(L/F)\), hence the ratio condition
forces \(\Delta_j\ge k-O_{C_0}(1)\) at that date.
For fixed \(u=3^k b+q''\), use the joint parity law of
[the skew-height estimate](SKEW_ALIGNED_MINIMA_EN.md#a-parity-count-that-starts-before-alignment)
with no delay in the paired inputs.
Write \(v_0=\sqrt{p/(1-p)}\) and
\(\rho=2v_0/(1+v_0^2)\).
Under the joint tilted law, \(\Delta\) has zero increment
on agreement and fair increments \(+1,-1\) on mismatch.
Since \(u\asymp 3^k B\) and its original floor is \(A\asymp B\),
the final odd count satisfies \(J_u(n)\ge pn-k-O(1)\).
The final \(b\)-count satisfies \(J_b(n)\ge pn-O(1)\).
Changing back thus gives an upper count
\(O(B^\delta v_0^k\mathbb E[\rho^{M_n}\mathbf1_E])\)
for the eligible set \(E\) in a fixed description.

For \(x>1\), the conditional expected multiplier for
\(\rho^{M_j}x^{\Delta_j}\) is at most
\(C_x=\max(1,\rho(x+x^{-1})/2)\) at each step.
The ratio condition by time \(t\) and the monotonicity
of \(M_j\) therefore give
\(\mathbb E[\rho^{M_n}\mathbf1_E]\ll n\,x^{-k}C_x^t\),
by summing over the possible qualifying dates.
After recovering \(a\), inserting the seed weights and
summing the descriptions, the bound for this bin and
\(r,k,t\) is
\[
 O_{\eta,C_0}\!\left(
 X^2\operatorname{polylog}X\,\frac{B^\delta}{AB}\,
    \binom{r}{k}(v_0/x)^k C_x^t
 \right). \tag{10}
\]
The remaining full clock difference \(d\) may be as large
as \(L\).

For a concrete comparison take \(x=9/4\), \(t=n\),
\(k\ge 2n/3\), and \(r-k\le n/500\).
Since the ratio event requires \(\Delta_j\ge k-O(1)\),
we have \(k\le n+O(1)\). Using
\(\binom{r}{j}\le(\mathrm e r/j)^j\) for \(j=r-k>0\),
the binomial factor is at most \(2^{11n/500}\) for large
\(n\). The case \(j=0\) has factor one.
The estimates \(\log_2 x>7/6\),
\(\log_2 v_0<39/100\) and \(\log_2 C_x<39/100\) follow
from \(9^6>2^7 4^6\), \(12^{50}<2^{39}7^{50}\), and
\[
 \left((97/72)^2\frac{93600}{100489}\right)^{50}<2^{39}
\]
using \(v_0^2<12/7\) and \(\rho^2<93600/100489\).
They bound the saving in (10) by at least
\[
 (2/3)(7/6-39/100)-39/100-11/500=119/1125 .
\]
For comparable bins both at least \(X^{0.1475}\), this
gives a total bound with power \(3293141/1800000=
1.829522777\ldots<\xi\). The conditions permit a very high
initial aligned state and a long earlier corridor. They
require a last discarded segment with few even steps
and a relatively early reduction of the skew.

## Persistent aligned skew with few final erased evens

Use the comparable-bin notation \(r,k,n\) of (10).
Fix positive constants \(c_0,C_0,C_1\) and suppose
\[
 c_0n\le k\le C_0n,\qquad
 r-k\le C_1 n/(\ln n)^2 .
\]
For a sufficiently small \(c_1>0\), the class with
\(\Delta_n\le c_1 n/\ln n\) contributes at most
\[
 O_{\eta,\varepsilon}\!\left(
 X^2 B^{\delta-2}\operatorname{polylog}X\,
              \exp[-c_2 n/\ln n]\right) \tag{11}
\]
for some \(c_2>0\), with constants also depending on
the fixed parameters. This gives a saving at the entropy
boundary for skew that persists through the first \(n\)
aligned steps. It also permits arbitrary earlier delay.

Fix an offset description and tilt only the \(b\)-arm
to independent Bernoulli-\(p\) bits. As in (9), changing
back to counting costs \(O(B^\delta)\). Let
\(\mu=2p-1>0\). At each disagreement the conditional
increment in \(\Delta_j\) is \(+1\) with probability
\(p\) and \(-1\) otherwise. The agreement step
increment is zero.

An agreement run starting at a date \(j\) with
\(e'=k-\Delta_j\ne0\) must be short except with a
geometric tail. Fix the low \(j\) input bits of \(b\)
and vary the remaining lift \(z\). The difference
between the two states at \(j\) is affine in \(z\)
with coefficient \(3^{k+J_u(j)}-3^{J_b(j)}\).
Its binary valuation is
\(\nu_2(3^{|e'|}-1)\le 2+\log_2(k+n)\).
Indeed it equals one for odd \(|e'|\), and equals
\(2+\nu_2(|e'|)\) for even \(|e'|\) by successive
factorization of differences of squares. If \(\ell\)
more parities agree, the initial difference must be
divisible by \(2^\ell\). Above the valuation of its
coefficient this fixes the earliest new bits, exactly
\(\ell-\nu_2(3^{|e'|}-1)\) of them, in one residue class.
By the parity-residue bijection after the fixed prefix,
this specifies exactly that many next \(b\)-parity bits.
The selected parity pattern has conditional probability
at most \(p^{\ell-\nu_2(3^{|e'|}-1)}\) under the tilted
\(b\)-law. The conditional tail
probability beyond \(R_n=\lceil 2+\log_2(k+n)\rceil\)
agreement steps is therefore at most \(p^s\) for an
excess of \(s\ge0\) steps.

Take \(m_0=\lfloor n/(8(R_n+1))\rfloor\). In the
first \(m_0+1\) agreement runs the exponent \(e'\) is
nonzero, since \(k\ge c_0n\) and only one unit of
\(\Delta\) changes at each disagreement.
Write \(E_i\) for the excess of the \(i\)-th run above
\(R_n\) steps, taking zero for absent runs and truncating
at time \(n\). For a fixed sufficiently small \(s>0\),
the conditional expectation of \(\exp(s E_i)\) given
the preceding runs is bounded by a constant independent
of \(n\). This follows by summing the geometric tail.
If \(M_n<m_0\), the first \(m_0+1\) runs must account
for at least \(n/2\) such excess steps. Iterated
conditional expectation and Markov's inequality
bound the probability by \(\exp(-c n)\).

For \(M_n\ge m_0\), choose a small fixed \(s_0>0\) with
\(p e^{-s_0}+(1-p)e^{s_0}\le e^{-\mu s_0/2}\).
The process
\(\exp(-s_0\Delta_j+\mu s_0 M_j/2)\)
is then a nonnegative supermartingale of initial value
one. Thus \(M_n\ge m_0\) and
\(\Delta_n\le (\mu/4)m_0\) have probability at most
\(\exp(-\mu s_0 m_0/4)\).
Taking \(c_1\) sufficiently small gives probability
\(O(\exp[-c_2' n/\ln n])\) for the required class.

The number of descriptions is at most
\(O((L+1)\binom{r}{k})\). Since \(r=O(n)\) and
\(r-k=O(n/(\ln n)^2)\), its binomial factor is
\(\exp(O(n\ln\ln n/(\ln n)^2))=\exp(o(n/\ln n))\).
Absorb this in the probability saving. Recover the
original minimum and multiply by the seed weights as
in (10) to obtain (11).

## Long agreement runs at the two original clocks

Suppose \(A\asymp B\) and \(d>0\). Compare the first
\(n=\min(\log_2 A,\log_2 B)\) departure parities from
the original minima at their own dates. These dates differ
by \(d\) when read backwards from the meeting. Suppose the
two parity words agree on a run of \(r\) steps starting
at date \(j\). Write
\[
 G_a=3^{J_a(j)}2^{-j},\quad G_b=3^{J_b(j)}2^{-j},\quad
 H=G_a-G_b\Lambda,\qquad \Lambda=3^e/2^d .
\]
Floor preservation and the affine relation
\(b=\Lambda a+O(L+1)\) give
\[
 T^j(a)-T^j(b)=Ha+O((G_a+G_b)(L+1)).
\]
The separation of the two logarithms used above gives
\(\lvert H\rvert\gg (G_a+G_b)(L+1)^{-5}\), since
\(G_a/G_b\) is a pure power of 3, \(d>0\), and
\(\Lambda\asymp1\). The common \(r\)-bit word implies
\(2^r\mid T^j(a)-T^j(b)\). Indeed subtracting two
iterations of the same word multiplies the difference
by an odd numerator and divides by \(2^r\).
It follows that \(a\) lies in a union of intervals with
centers spaced \(2^r/\lvert H\rvert\). The width of
each interval is \(O((L+1)^6)\). The eligible centers
lie in the source bin enlarged by this width. Since
\(A\ge X^\varepsilon\), at most
\(O(1+A\lvert H\rvert/2^r)\) intervals meet the bin.
Here \(r\ge1\) and the constants depend
on the comparison \(A\asymp B\).

The dates \(j,r\) and counts \(d,e,J_a(j),J_b(j)\)
have only \(\operatorname{polylog}X\) descriptions.
Given \(a\), there are at most \(\operatorname{polylog}X\)
possible compatible \(b\)'s from the fixed-target estimate.
It follows that if both early paths have maximal relative
height at most \(A^\gamma\), the count of compatible
pairs exhibiting an agreement run of length at least
\(\tau n-O(1)\) is
\[
 O_{\eta,\gamma,\tau}\!\left(
  \bigl(1+A^{1+\gamma-\tau}\bigr)
  \operatorname{polylog}X\right).
 \tag{12}
\]
This count uses the original affine relation at arbitrary \(d\).

If either early path has a larger relative height, a
separate count follows from the fair gain martingale
\(3^{J_t}2^{-t}\). Its conditional mean multiplier is
\((3/2+1/2)/2=1\). Over the binary horizon each parity
word occurs once in its dyadic bin. The probability
that the gain exceeds a constant times \(A^\gamma\)
is \(O(A^{-\gamma})\) by the first-crossing inequality
for a nonnegative martingale. The physical correction
is \(O(L/\min(A,B))\) on the paths under consideration,
and only \(\operatorname{polylog}X\) partners are possible
for each original minimum. This gives
\(O(A^{1-\gamma}\operatorname{polylog}X)\) compatible
pairs. Alternatively (3) gives
\(O(A^{\delta-(9/2)\gamma^2}\operatorname{polylog}X)\)
when \(0<\gamma\le8/75\). The horizons of the two comparable
bins differ by \(O(1)\) steps.

In particular, suppose the two parities disagree at at
most \(K\) dates, for a fixed integer \(K\ge1\).
Write \(s=\sigma-1\) and take \(\gamma=1/(2K+s)\).
If both early paths have peaks at most \(A^\gamma\),
the run at date \(j\) satisfies the stronger bound
\[
 \lvert H\rvert\ll\min(A^\gamma,2^{sj}),
\]
using the maximum possible homogeneous gain by date \(j\).
There is an agreement run with
\[
 r-\min(\gamma n,sj)\ge \gamma n-O_K(1).
\]
To see this, first fix the actual number \(k\le K\) of
differing dates and use \(\gamma_k=1/(2k+s)\) if \(k\ge1\).
There are \(k+1\) agreement runs, allowing empty runs.
An agreement run of length \(r_i\) starting at \(j_i\)
is followed by at most one differing date before the
next run in this partition. If all runs had
\(r_i-\min(\gamma_k n,sj_i)<\gamma_k n-2\), their
normalized end times, including the successive
differing dates, would be strictly bounded by the iterates
of
\[
 x\longmapsto x+\gamma_k+\min(\gamma_k,sx)
\]
started at zero. The first two iterates are \(\gamma_k\)
and \((2+s)\gamma_k\), and each subsequent increase is
\(2\gamma_k\) since \(s(2+s)>1\). The \((k+1)\)-st iterate
is 1. This contradicts the final clock \(n\).
For \(k=0\) the whole horizon is one agreement run at zero.
One can apply the argument with the respective \(\gamma_k\)
peak threshold for each \(k\), and then sum over the
finitely many \(k\le K\).

Substituting the improved \(\lvert H\rvert\) into the
interval count, and using the fair gain count on larger
peaks, gives
\[
 O_{\eta,K}\!\left(
   A^{\,1-1/(2K+s)}\operatorname{polylog}X
 \right)
 \tag{13}
\]
for \(K\ge1\). For \(k=0\) the interval count gives only
\(\operatorname{polylog}X\) pairs. In equal bins, \(k=0\)
is impossible for distinct minima, by the parity-residue
bijection on the whole bin. Certified common lower
powers \(A,B\ge X^\alpha\) for deletion at \(X^\xi\) are
\(\alpha=0.123,0.140,0.148,0.1579\) for \(K=1,2,3,6\),
respectively. Use \(s<117/200\) for these comparisons.

The same argument treats a bounded number of runs in the
indicator of disagreement, even if the number of differing
dates is large. If that indicator changes value at most
\(K-1\) times, one run has length \(r\ge n/K\).
For an agreement run use (12). For a disagreement run
the product of the two homogeneous gains falls by
\((3/4)^r\), since exactly one departure is odd at each date.
The end heights are at least the two original minima.
The physical correction costs \(O(L/\min(A,B))\) in the
logarithm of their product. Thus at the start of this
run one of the relative heights is at least
\(2^{(2-\sigma)r/2-o(1)}\). Taking
\(\gamma=(2-\sigma)/(2K)\) and allowing a constant
factor in the peak threshold, the fair gain count or
(3) applies on this event. The exponent in (12)
is no greater than \(1-\gamma\). Consequently there
are \(O_{\eta,K}(A^{1-\gamma}\operatorname{polylog}X)\)
compatible pairs, with the optional improved exponent
\(\max(1+\gamma-1/K,\delta-(9/2)\gamma^2)\) for
\(0<\gamma\le8/75\). For example \(K=2\) gives by the
fair gain estimate a strict saving at \(X^\xi\) when
both bins are at least \(X^{0.1545}\).
Both run criteria are conditions on the two original
prefixes rather than on their aligned suffixes.

A dense disagreement mask of low description count gives
a different result, also for disparate bins and \(d=0\).
Set \(F=\min(A,B)\) and now use \(n=\log_2 F\) own-clock
steps. If the disagreement mask has at most \(\omega n\)
changes of value, \(0\le\omega<1/2\), there are at most
\(2^{(H_2(\omega)+o(1))n}\) masks. Fix one with \(M\ge\theta n\)
disagreements. Every admissible pair has
\(J_a(n)+J_b(n)\ge2pn-O(1)\) by the two floors. On
\(n-M\) agreement dates this requires at least
\(pn-M/2-O(1)\) common odd bits. On the smaller minimum bin
the first \(n\) bits are fair and independent for uniform
residues, so the same Chernoff argument as in (9a), with
\(\kappa=0\) and this fixed mask, gives
\[
 O\!\left(
 \frac{X^2\operatorname{polylog}X}{\max(A,B)}
 F^{-g_2+H_2(\omega)+o(1)}
 \right).
 \tag{14}
\]
Use the fixed-target bound to recover the compatible
other minimum for each surviving smaller one.
For \(\theta=0.73,\ \omega=0.001,\ x=64\), the above
rational logarithm bounds give \(g_2>0.23873\) and
\(H_2(\omega)<0.013\). Thus both minima at least
\(X^{0.1391}\) suffice for a strict saving.
Independently, the two floors imply
\(M\le2(1-p)n+O(1)\), since the number of common odd
dates is at most \(n-M\).
The run condition in (14) can use linearly many
changes and does not invoke any original slope estimates.

## A precise remaining affine correlation estimate

With \(a\) the longer-clock minimum, the full affine
relation from the
[skew-height bound](SKEW_ALIGNED_MINIMA_EN.md#compatibility-in-the-original-bins)
prescribes \(b=f(a)=\lfloor\Lambda a\rfloor+q\) where
\(\Lambda=3^e/2^d\asymp B/A\) and \(|q|\ll (L+1)B/F\).
For \(d\) larger than \(\log_2 A\), the shared-bit
martingale following that relation has exhausted the
source bits before producing a coupled step.

A possible quantitative replacement is a bound on affinity
of two finite tilted laws. Let \(\mu_C\) on a complete
dyadic bin \([C,2C)\) be the push-forward of independent
Bernoulli-\(p\) parity words of length \(n_C=\log_2 C\)
through its parity-residue bijection. If \(x\) survives
above itself through those \(n_C\) steps, then
\(\mu_C(x)\gg C^{-\delta}\). Hence each fixed map \(f\)
has at most
\[
 O\!\left((AB)^{\delta/2}
    \sum_{\substack{a\in[A,2A)\\ f(a)\in[B,2B)}}
       \sqrt{\mu_A(a)\,\mu_B(f(a))}\right)
 \tag{8}
\]
eligible pairs whose two prefixes survive. If \(A\asymp B\),
a uniform power bound \(O(A^{-\omega})\) on the displayed
affinity for the long-delay parameters would give a total
seed bound \(O(X^2 A^{\delta-2-\omega}\operatorname{polylog} X)\).
This suffices below \(X^\xi\) at comparable scales
\(A\ge X^\alpha\) whenever
\[
 \alpha>\frac{2-\xi}{2-\delta+\omega}.
\]
Cauchy--Schwarz gives a bounded affinity at these comparable
scales, but no power. The dyadic source discrepancy in
[Weaver and Wren, Paper 91](https://rstation.ai/problems/collatz/papers/91)
concerns a one-arm excursion law and selected Fourier
numerators. It does not supply a tilted affinity estimate
for these affine maps. Already the leading parity of \(f(a)\)
is the square wave
\[
 (-1)^{q+\lfloor 3^e a/2^d\rfloor},
\]
on the modulus \(2^{d+1}\) for \(e\ge0\). Its nonzero
Fourier frequencies before multiplication by \(3^e\) are
the odd frequencies. For example, when
\(2/3\le\Lambda\le3/2\), the fundamental numerator after
multiplication is \(3^e\), of size comparable to \(2^d\)
even when centered modulo \(2^{d+1}\). This is the
full-numerator regime. It is outside the moving numerator
regime separated from the conductor in [Weaver and Wren, Paper 87, Theorem 1](https://rstation.ai/problems/collatz/papers/87).
The description of the square wave does not estimate
higher-bit constraints or the weighted sum (8).

Approximating \(\Lambda\) by a rational of very small
height does not generally restore the shared bits. For
comparable bins, let \(P/Q\) be positive in lowest terms and
\(H=\max(P,Q)\). Matveev's lower bound for the nonzero
form \(e\ln 3-d\ln 2-\ln(P/Q)\) is
\[
 |\ln(\Lambda/(P/Q))|\ge
   \exp[-C(1+\ln H)\ln(2L)].
\]
In particular if \(\ln H=o(\ln A/\ln L)\) the form is
too large to allow \(O(L/A)\) error in the slope unless
\(\Lambda=P/Q\). For a long delay the exact reduced
denominator is at least \(2^d\), outside this small-height
regime. [Matveev, Corollary 2.3](https://www.mathnet.ru/eng/im314)

The oscillation, narrow-profile, and aligned-parity counts
above apply to certain physical high pairs at arbitrary
delays. The full affine correlation and the broad elevated
corridors remain open. Equations (6)--(7) use an external
logarithm input and distinguish Haar measure from physical
counts.

## Which original-clock parity correlations remain

For comparable bins one can isolate a precise subset of
the parity correlations in the long affine parameter
range \(d\ge n_A=\log_2 A\). The following reduction uses
a joint moment in place of (8). It recovers the independent
prefix exponent if the uncontrolled correlation part
has a bounded signed contribution.

For \(x\) a positive integer let \(\epsilon_i(x)\in\{-1,1\}\)
be \(1\) for an odd departure at date \(i\), and \(-1\)
otherwise. Put \(t=p/(1-p)\), \(\rho_0=2p-1\), and
let \(\chi_S(x)=\prod_{i\in S}\epsilon_i(x)\).
On the complete source bin define the real correlations
\[
 C_{S,T}(\Lambda,q)=\frac1A\sum_{a=A}^{2A-1}
          \chi_S(a)\chi_T(f(a)),
 \quad
 S\subseteq\{0,\ldots,n_A-1\},\quad
 T\subseteq\{0,\ldots,n_B-1\}.
 \tag{15}
\]
For these comparable long-delay parameters \(f(a)>0\)
throughout the source bin for all large \(X\). Including
terms with \(f(a)\) outside \([B,2B)\) is permissible for
the joint upper moment, which is positive.
Writing \(J_a=J_a(n_A)\) and \(J_b=J_{f(a)}(n_B)\), expansion
gives the exact identity
\[
 \frac1A\sum_{a=A}^{2A-1}
      \left(\frac{2}{1+t}\right)^{n_A+n_B}t^{J_a+J_b}
    =\sum_{S,T}\rho_0^{|S|+|T|}C_{S,T}(\Lambda,q).
 \tag{16}
\]
The term \(S=T=\varnothing\) is 1. The factors in the
expansion are \(2t^{\mathbf1_{\epsilon_i=1}}/(1+t)
=1+\rho_0\epsilon_i\).

There is a uniform estimate for the part with both sets
of dates contained in a short initial interval. Put
\[
 H=\left\lfloor\exp\bigl(c_0\ln A/\ln(2L)\bigr)\right\rfloor,
 \qquad m=\left\lfloor\frac{\log_2 H}{8}\right\rfloor,
 \qquad P=2^m,
\]
where \(c_0>0\) is a sufficiently small absolute constant
for the fixed comparison of the bins. Matveev's bound
gives \(\|j\Lambda\|\gg A^{-1/4}\) uniformly for
\(1\le j\le H\), where \(\|\cdot\|\) is distance to an
integer. For a positive nearest integer \(k\), apply
the bound to \(e\ln3-d\ln2-\ln(k/j)\), omitting the last
term when \(k=j\). The rational height is \(O(H)\), and
equality is impossible since the
reduced denominator of \(\Lambda\) is at least \(2^d>H\).
The logarithm bound implies the stated distance by
\(\Lambda\asymp1\) and \(j\ge1\).
If the nearest integer is zero, the distance is bounded
below by a positive constant depending on the comparison.

Fix a residue of \(a\bmod P\). Along that progression,
the fractional parts of \((\Lambda a+q)/P\) rotate by
\(\Lambda\) and each of the \(P\) image residues
\(f(a)\bmod P\) corresponds to an arc of length \(1/P\).
The progression has \(N=A/P\) terms. The average
frequency-\(j\) character is
\(O(\min(1,(N\|j\Lambda\|)^{-1}))\) by the geometric
sum. A direct Fourier estimate for arcs gives discrepancy
\[
 O\!\left(H^{-1/2}
           +(\ln H)A^{1/4}/N\right)=O(H^{-1/2}).
 \tag{17}
\]
For this estimate, enlarge an arc by \(H^{-1/2}\) at each
endpoint and convolve with the nonnegative Fejér kernel
of order \(H\). Its mass outside a centered interval
of radius \(H^{-1/2}\) is \(O(H^{-1/2})\), using
\(\lvert\sin(\pi x)\rvert\gg|x|\) for \(|x|\le1/2\).
After division by \(1-O(H^{-1/2})\), the convolution
majorizes the original indicator. Its Fourier coefficients
away from frequency zero are \(O(1/j)\). Use the same
argument for the complementary arc to get (17).

For any nonempty \(T\subseteq\{0,\ldots,m-1\}\),
\(\chi_T\) is periodic modulo \(P\) and has mean zero
there by the parity-residue bijection. Hence along each
progression its image average is \(O(PH^{-1/2})\).
If \(S\subseteq\{0,\ldots,m-1\}\), \(\chi_S\) is constant
on that progression. For \(T=\varnothing,S\ne\varnothing\)
its average over the source bin is exactly zero.
As a result, the signed contribution of all nonconstant
terms with both date sets confined to the first \(m\)
steps has absolute value
\[
 O\!\left((1+\rho_0)^{2m}PH^{-1/2}\right)=O(H^{-1/8}).
\]
The same discrepancy estimates the joint distribution
of the two \(m\)-bit parity prefixes in total variation
by \(O(PH^{-1/2})\) from independent fair prefixes.

One can also remove terms whose total degree is large.
Let \(n=\min(n_A,n_B)\). Since \(\rho_0<5/19\) and
\(n_A+n_B=2n+O(1)\), the absolute contribution from
\(|S|+|T|\ge21n/20\) is at most
\[
 4^{-21n/20}(1+4\rho_0)^{n_A+n_B}
 \ll 2^{-c n}
\]
for a fixed \(c>0\), using \(39^{40}<19^{40}2^{42}\).
Thus the remaining signed sum in (16) is precisely over
pairs of date sets of total degree less than \(21n/20\)
for which at least one date is \(m\) or greater.

To see the quantitative threshold, on both floor events
\(J_a+J_b\ge p(n_A+n_B)-O(1)\). If the remaining signed
sum is bounded above by \(O(A^\upsilon)\) for some
\(\upsilon\ge0\), the number of compatible pairs for this
map is at most
\[
 O\!\left(A(AB)^{\delta-1} A^\upsilon\right).
\]
This uses \(t^{-p}(1+t)/2=2^{\delta-1}\) and the uniform
bounds for the removed terms. There are only
\(\operatorname{polylog}X\) values of \(d,e,q\) at
comparable scales. The weighted deletion at \(X^\xi\)
would therefore follow for \(A,B\ge X^\alpha\) if
\[
  (3-2\delta-\upsilon)\alpha>2-\xi.
 \tag{18}
\]
For example the sufficient pairs \((\alpha,\upsilon)\)
include \((0.155,0.0006)\), \((0.157,0.014)\), and
\((0.160,0.034)\), by \(\delta<19/20\).
The power saving still requires the indicated control
on the signed high-depth terms. The unconditional
short-bit discrepancy concerns only the low-depth part
of this exact sum.

## Numerical scope and finite checks

In the independent fair-prefix model, joint survival
of the two sources gives order
\(A^{2\delta-1}\operatorname{polylog}A\) on the affine graph.
Even this model gives the desired comparison only at
comparable powers \(\alpha>(2-\xi)/(3-2\delta)\approx0.1549\).
For smaller powers one needs an additional condition
beyond the first binary horizons.

The exploratory scan below evaluates (16) from the
source parity counts. Compile the
[C++17 reproducer](../verification/check_affine_moment.cpp)
with a compiler that supports unsigned 128-bit integers
and pass each bit depth in the table as its argument.
For the longer-delay controls, pipe the output of
[the parameter selector](../verification/select_affine_moment_controls.py)
with the same bit-depth argument into the C++ executable
and pass the additional argument “extended”.
The selector validates every affine floor used in the
longer-delay scan by an exact integer floor-sum comparison.

The scan computes (16) directly for
\(n_A=n_B=n\), all \(n\le d\le85\), and all \(e\) with
\(2/3\le3^e/2^d\le3/2\). It uses
\(q\in\{-n,-2,0,2,n\}\).
Both the parity counts and affine floors are exact.
Only the moment evaluation is floating point.

| Bits | Maps tested | Median of (16) | Maximum of (16) |
| ---: | ---: | ---: | ---: |
| 12 | 270 | 0.999972 | 1.212027 |
| 14 | 265 | 0.998779 | 1.037802 |
| 16 | 260 | 0.999193 | 1.028669 |
| 18 | 250 | 0.998629 | 1.013419 |
| 20 | 240 | 0.999775 | 1.009638 |
| 22 | 235 | 1.000340 | 1.004839 |

For comparison, replacing the slope at \(n=22,q=0\)
by exactly \(1,4/3,2/3,3/4\) gives moments
\(4.301987,2.554433,2.540995,1.770201\), respectively.
These rational controls lie outside the long-delay
parameter family. A separate selection probed the
three closest logarithmic slopes to each of six
small rationals, for \(86\le d\le\lfloor n/0.15\rfloor^2\)
and \(n=12,18,22\). It includes
\((d,e)=(1054,665)\), of slope \(1.000043655\ldots\).
At \(n=12,q=0\), its affine floor equals \(a\) throughout
the bin, so the raw moment is the identity value
\((1+\rho_0^2)^{12}\approx2.216347\).
At \(n=18,q=-18\) its moment is \(1.356303\).
At \(n=22\) all five offsets give moments
at most \(1.000912\). The maximum among all 90
selected maps at \(n=22\) is \(1.003176\).
For a targeted offset check, pass “adjusted” to both
programs in the longer-delay pipeline. This selects
offsets within one integer of the offset matching
the control's floors at five positions in the bin.
In that check the same slope has maximum \(1.365181\)
at \(n=18,q=-16\), and \(1.031176\) at \(n=22,q=-321\).
These are also the maxima over the 250 and 270
targeted maps, respectively. For a slope \(1+\eta'\)
with \(\eta'>0\), the condition
\(-q\le\eta'a<1-q\) gives an exact identity subinterval,
which a fixed small offset can miss.
These tests concern the finite moments along affine
strips. No physical meeting or gate is imposed.
They do not give a uniform correlation estimate.

The upper clock bound is necessary in the correlation
question. With no upper bound on \(d\), irrational
rotation by \(\sigma\) gives, for every \(A=2^n\),
arbitrarily large \(d,e\) with
\(1<3^e/2^d<1+1/(2A)\). Each gives \(f(a)=a\) when
\(q=0\), so (16) equals \((1+\rho_0^2)^n\).
The logarithm separation used in (6) shows that such an
alias requires \(d\gg A^{1/5}\) at comparable slopes.
Thus it cannot persist with \(d\le L\) and
\(A\ge X^\varepsilon\). This observation concerns
the moment criterion for the complete affine strip.
It imposes no restriction on actual minima outside
the stated range.

In the publicly discussed wider-wall concentration
case, the dominant minima \(1873524827,2667577343\)
reach \(m=33679722225359\) in 35 and 26 steps,
respectively. The delay is only 9 and falls below
the first minimum's 30-bit dyadic horizon.
The shorter remaining clock is below its own 31-bit
horizon in that wider-wall sample. That diagnostic
therefore does not exercise the large-delay hypotheses.
[Local finite concentration replay](../verification/check_minima_receipts.py)
