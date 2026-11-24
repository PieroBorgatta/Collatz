# Uniform gain in a comparable band of actual inverse exits

24 November 2026. This proof uses the joint offset–total estimate and
selected-block bounds reported in Weaver and Wren's Paper 48 version 2.
The bounded suffix excursion and the physical first-exit construction
are deductions from these analytic inputs. The statements here are paper
proofs.

The exact-total count and central-depth summation use the construction
of Wren's Paper 10 v3. The closest physical comparison is Weaver's
Paper 12 v1, Lemma 13 and Theorem 14. They give uniform first
**forward** landings at a supplied odd unit below a lower cutoff. The
bound there on the largest inverse-path multiplier gives a lower
bound on its earlier heights. Here the bound on suffix excursions
gives an upper bound on earlier heights, for a first **inverse** exit
above an upper cutoff. This note also retains a prescribed ternary
class of the endpoint. [Wren, uniform linear predecessor counts](https://rstation.ai/problems/collatz/papers/10/v3)
· [Weaver, first-landing bounds](https://rstation.ai/problems/collatz/papers/12/v1).

Use the notation of [the routing packet note](ROUTING_PACKETS_EN.md).
An inverse first exit from height \(X\) means that the endpoint exceeds
\(X\) and every earlier **odd** state on its inverse path is at most \(X\).
The first-arrival gain \(\Omega_x(y)\) is the product of \(3/2^e\) along
that path, independent of the opposite direction in which it is read.

**Proposition.** There are absolute constants \(A,c,C>0\) such that the
following holds. Let \(x\) be a positive odd unit, optionally exclude
one immediate inverse child of \(x\), and let \(\ln(X/x)\ge2A\).
There is an antichain \(P\) of distinct nonperiodic positive odd unit
first arrivals at \(x\), all in the chosen off-parent mark when applicable,
with \(X<y<6X\) and \(\Omega_x(y)y\asymp x\) for every \(y\in P\).
The same antichain works for all unit classes \(a\bmod3^k\) with
\(k\ge1\) and \(\ln(X/x)\ge A(k+1)\). For
\(P_a=\{y\in P:y\equiv a\pmod{3^k}\}\) it satisfies
\[
 \begin{gathered}
   c(X/x)3^{-k}\le |P_a|\le C(X/x)3^{-k},\\
   c3^{-k}\le\sum_{y\in P_a}\Omega_x(y)\le C3^{-k}.
 \end{gathered}
 \tag{1}
\]
Every earlier odd inverse height is at most \(X/2\). Every route has
odd length and total valuation bounded by \(C(1+\ln(X/x))\). In
particular, fixing only a unit class modulo three yields a uniformly
positive gain independent of the supplied root and height. More generally,
the weighted sum of a nonnegative test depending only on the first
\(k\) ternary digits is comparable to its normalized Haar average
over the units. Inverse closure of a domain containing \(x\) keeps
every path in that domain. The constants inherit the uncomputed
onsets of the analytic inputs. The length estimate is an existence
bound on the constructed paths.

## External estimates and a reserved free tail

Use (70)–(75) of [Paper 48 v2](https://rstation.ai/problems/collatz/papers/48/v2).
Their selected blocks have lengths \(b_0,b_1,\ldots\) with
\(b_{i+1}=b_i+\lfloor b_i/100\rfloor\). Write
\[
 d_i=\sum_{h<i}b_h,\qquad k_i=\lfloor b_i/4\rfloor,\qquad Q_i=d_i+k_i.
\]
Let \(\Gamma_i\) denote the event that each of the first \(i\) blocks
has total within \(\lceil b_h^{3/5}\rceil\) of twice its length.
For a prefix \(w\) of length \(d_i\), let \(E_w\) be its total and
\(\omega_w=3^{d_i}2^{-E_w}\). Write \(\mathcal T_{w,h}\) for the
offset transport in (71). For a free word of length \(t\), write
\[
 R_h^{(t,s)}(u)=\frac23\,3^h
      \Pr(\beta_t\equiv u\pmod{3^h},E_t=s).
\]
For selected prefixes the inputs are bounded real offsets, the
transport estimate (72), and the summable coarse-density differences
and fixed-base limit (75) for
\[
 G_i^{(n,s)}=\sum_{w\in\Gamma_i}
       \mathcal T_{w,k_i}R_{k_i}^{(n-d_i,s-E_w)}.
 \tag{2}
\]
These hold at central totals \(|s-2n|\le2\sqrt n\) for all \(i\) with
\(Q_i\le n\). Each fixed-base limit \(g_i\) has unit-group mean of at
least the same positive constant \(p_*\). Theorem 6, equation (66),
is the remaining external input. At length \(N\), observation depth
\(N+K\) and \(K\le\delta_2N\), the sum over totals of the counting
\(\ell^1\) difference from the lifted coarse distributions at depth
\(m\) is at most \(C_2m^{-2}\). Its proof and the inputs to (70)–(75)
are external. [Pinned full text and equation numbering](https://rstation.ai/api/v1/papers/collatz_48/versions/2/download).

Let \(j\) be the last index with \(Q_j\le n\). Use \(i=j-2\), which
exists for all sufficiently large \(n\), and let \(t=n-d_i\). From
\(Q_{i+2}\le n<Q_{i+3}\) and \(b_{h+1}\le1.01b_h\) we get
\[
 \frac94 b_i-1\le t<
 b_i+b_{i+1}+b_{i+2}+k_{i+3}<3.3b_i.
 \tag{3}
\]
For large \(h\), \(b_{h+1}\ge(1+1/200)b_h\). Thus
\(b_i,d_i,t,k_i\) are each comparable to \(n\) as \(n\to\infty\),
with absolute constants. The same geometric growth gives
\(\sum_{h<i}\lceil b_h^{3/5}\rceil=O(b_i^{3/5})\).
Also \(b_i-b_0\le d_i/100\) by the recursion. Consequently, on
\(\Gamma_i\),
\[
 \omega_w\le C e^{-d_i/10}\le C' e^{-10b_i}.
 \tag{4}
\]
Indeed, \(E_w=2d_i+O(b_i^{3/5})\), and
\(\ln(4/3)>1/10\). Adjusting the constants covers the finitely many
small \(i\).

With (4), the elementary transport estimate (72) holds up to
observation depth \(h\le4b_i\), with another fixed constant. Its
fixed-total proof has coefficient at most \(B_*+3^h\omega_w\),
where \(B_*\) is the uniform real offset bound on selected prefixes.
To see that coefficient, for a fixed output and prefix total the
admissible inverse arguments are distinct integers in an interval
of length \(B_*/\omega_w\), by the fixed-total offset decoder.
At most \(B_*/(\omega_w3^h)+1\) occupy any one class modulo \(3^h\).
Multiplication by \(\omega_w\) gives the bound. Equation (4)
makes it uniform since \(4\ln 3<10\).

Choose one fixed base \(i_*\) so the tail of the summable errors in
(75) is smaller than \(p_*/4\). Take a unit class where
\(g_{i_*}\ge p_*\), and denote its cylinder by \(\mathcal C\).
The fixed-base convergence and the sum of successive errors imply,
at every central total,
\[
 G_i^{(n,s)}\ge c_0\pi_n(s)\ \text{above }\mathcal C,\qquad
 \|G_i^{(n,s)}\|_\infty\le C_0\pi_n(s),
 \tag{5}
\]
when \(i\ge i_*\) and \(n\) is sufficiently large. For the upper
bound, \(g_{i_*}\) is bounded on its finite quotient. The same
conclusion applies when \(n\) is replaced by a smaller \(n'\) as
long as \(Q_i\le n'\), \(n'\) is sufficiently large and its total
is central.

At extra precision \(K\le\delta' n\) for a sufficiently small fixed
\(\delta'>0\), put \(q=n+K\), so the final free observation depth is
\(t+K\le4b_i\). Compare the lift of (2) with
\[
 H_{n,s,K}=\sum_{w\in\Gamma_i}
      \mathcal T_{w,t+K}R_{t+K}^{(t,s-E_w)}
   =\frac23\,3^q\Pr(\Gamma_i,\beta_n=\cdot\bmod3^q,E_n=s).
 \tag{6}
\]
The extended transport estimate bounds the difference by an absolute
multiple of the sum of the normalized mean differences over the
distinct tail totals. Theorem 6 makes this \(O(k_i^{-2})=O(n^{-2})\),
since \(K\le\delta_2 t\). Thus (6) satisfies the bounds in (5) with
changed constants. Its retained real offsets are uniformly bounded.
Indeed \(\beta_{\rm free}\le(3/2)^t-1\), so (3) and (4) bound
\(\beta_{\rm pref}+\omega_{\rm pref}\beta_{\rm free}\) by an absolute
constant \(F_0\).

## Retaining the floor after excluding suffix excursions

Put \(\lambda=\log_2 3\). We now restrict to central
\(|s-2n|\le(3/2)\sqrt n\), leaving room for conditioning on a short
suffix. There is a fixed \(L_0>0\) such that the restricted version of
(6) still has the lower bound in (5) after decreasing its constant,
with every suffix of length \(a\) satisfying
\[
   E_{\rm suffix}-\lambda a\ge-L_0.
   \tag{7}
\]

A suffix starting in the selected prefix has nonnegative drift for
large \(n\). The first partial block can cost at most
\((\lambda-1)b_i\), since all letters are at least one. The complete
selected blocks contribute their nonnegative mean drift up to error
\(O(b_i^{3/5})\), by summing the bounds on their totals. The full
free tail has total \(2t+O(b_i^{3/5}+\sqrt n)\). Its drift
\((2-\lambda)t+O(b_i^{3/5}+\sqrt n)\) exceeds the possible partial
loss by (3), since \((2-\lambda)2.2>\lambda-1\).

It remains to reject suffixes wholly inside the free tail. For a
geometric letter \(e\) the increment \(e-\lambda\) has positive
mean, so some fixed \(\theta>0\) gives
\(\rho=\mathbb E e^{-\theta(e-\lambda)}<1\). The probability that a
free suffix of length \(a\) violates (7) is at most
\[
 e^{-\theta L_0}\rho^a.
 \tag{8}
\]
An unconditional estimate suffices for \(a>D\ln n\), with \(D\)
fixed sufficiently large. For a specific such \(a\le t\), apply
the extended transport estimate to the free mass vectors already
restricted by the bad event on their last \(a\) letters. Their
normalized means summed over distinct free totals are at most a
fixed multiple of (8). Summing over \(a>D\ln n\) costs
\(O(n^{-2})\) in \(H_{n,s,K}\).

For \(1\le a\le D\ln n\), first fix the bad suffix word \(v\) of
length \(a\) and total \(E_v<\lambda a-L_0\). The remainder of
the word has length \(n-a\), retains its same selected prefix,
and must have total \(s'=s-E_v\). The full offset constraint
is exactly one class for the earlier offset at the unchanged depth
\(q=n+K\), using
\[
 \beta_n=\beta_{n-a}+3^{n-a}2^{-s'}\beta_v.
 \tag{9}
\]
Since \(a\le E_v<\lambda a\) and \(a\le D\ln n\),
\[
 |s'-2(n-a)|\le|s-2n|+2a-E_v
      \le(3/2)\sqrt n+D\ln n\le2\sqrt{n-a}.
 \tag{10}
\]
Now compare the density of this modified constraint with
\(G_i^{(n-a,s')}\). The coarse depth remains \(k_i\). The free
observation depth remains \(t+K\), while its free length is \(t-a\).
Choose \(\delta'\) still smaller if needed, so \(K+a\le\delta_2(t-a)\)
uniformly for these short suffixes once \(n\) is large. The
transport and Theorem 6 comparison used in (6) gives the same
\(O(n^{-2})\) error. Also \(Q_i\le n-a\), by (3). The upper
bound in (5) and the elementary local bound
\(\pi_{n-a}(s')\ll n^{-1/2}\) therefore bound the normalized
modified density by \(C n^{-1/2}\), uniformly over \(v\) and the
shifted offset class in (9).

The fixed suffix word is independent of the earlier word. Summing
these bounds with the probabilities of the individual bad suffix
words, then over the short lengths, costs at most
\(C n^{-1/2}e^{-\theta L_0}\sum_{a\ge1}\rho^a\).
Since \(\pi_n(s)\gg n^{-1/2}\) at all the central totals used here,
one sufficiently large fixed \(L_0\) preserves a positive lower
bound in (5). The long-suffix error is absorbed into the onset.
This proves (7) with its stated floor. The argument uses no
independence of two different suffix events.

## From offset words to a physical cut

Use the initial guarded exponent of the routing packet note and
call its endpoint \(x'\). Choose the absolute lower threshold for
that exponent so \(x'\ge2(1+3F_0)+2\). The word from \(x'\) uses the
bounded initial exponent \(v\) to spread the floor from
\(\mathcal C\) to all unit target classes. In fact the choice
of \(v\) only depends on \(x'\). For the full offset at precision
\(b+k+1\), equation (2) of the routing packet note prescribes
\(r=x'-3^b2^{-s}a'\). For large enough \(b\) it follows that
\(r\equiv x'\pmod{3^{h_0+1}}\), where \(h_0\) is the precision
of \(\mathcal C\). Use one \(v\) for all \(b,s,k,a'\). With total
\(|s-2b|\le\sqrt b\), the tail of length \(n=b-1\) has total \(s-v\)
within \((3/2)\sqrt n\) of \(2n\), above an absolute onset. The
strengthened floor therefore gives the count in (1) of the routing
packet note including (7). Prepending \(v\) changes the suffix
bound by at most an absolute additive constant. Call the resulting
constant \(L_1\). The endpoint \(u\) before the final boost and any
of its inverse prefixes \(u_j\) satisfy
\[
 \frac{u_j}{u}
 =2^{E_j-s}3^{b-j}\frac{x'-\beta_{w_j}}{x'-\beta_w}
 \le 2^{L_1+1}.
 \tag{11}
\]
Here all prefix offsets are between zero and the same absolute
upper bound as the full offset, and \(x'\) exceeds twice that
bound. The initial \(x\) is also no greater than \(x'\).

Choose a fixed positive exponent \(f\) with
\(M=2^f/3>24\cdot 2^{L_1+1}\). To land after this inverse
step in \(a\bmod3^k\), prescribe in (11) the unit target
\[
  u\equiv(3a+1)2^{-f}\pmod{3^{k+1}}.
  \tag{12}
\]
The final step is legal and has endpoint \(y=Mu-1/3\).
Use the constant-width construction (5) in the routing packet note
with \(H=\ln(4X/(Mx'))\). Define \(P\) before choosing any tested
class by using all words with the chosen first letter \(v\), the
selected prefix in (6), the suffix inequalities (7), and the
central totals from this window, retaining the words that give
legal paths including the final boost.
The precision \(k+1\) of (12) is available for every central length when
\(\ln(X/x)\ge A(k+1)\), by taking \(A\) large, since \(x'/x,M\)
are bounded absolute factors. The retained endpoints before the
boost satisfy
\[
 \tfrac12\,2^{-1/2} x'e^H\le u\le2^{1/2}x'e^H.
\]
Thus \(y\ge\sqrt2\,X-1/3>X\) and \(y<6X\). Equation (11) and
the choice of \(M\) put every earlier odd inverse height below
\(X/2\). Endpoints of first inverse exits at the same threshold
form an antichain in the first-arrival tree. If one were an
ancestor of another, the longer path would already have left at
the shorter one. Any later comparability after reaching \(x\) is
excluded by the nonperiodic guard.

The boost is injective, multiplies the gain by the fixed factor
\(M^{-1}\), and adds the fixed valuation \(f\). At each selected
length, the constrained density has the lower bound from (7)
and the upper bound from (5) and (6), at the prescribed offset
residue. To count words, multiply the probability by the
reciprocal \(2^{s-v}\) of the mass of each equal-total tail word.
Hence the number of arrivals in a single target class at one
length is comparable to
\(2^s3^{-b}3^{-(k+1)}/\sqrt b\). Their gains are all equal
to \(3^{b+2}2^{-(s+e+f)}\), where \(e\) is the initial guarded
exponent from \(x\). Exact first-arrival depth distinguishes
the \(\asymp\sqrt B\) choices of length, so their sums give (1),
using \(e^H\asymp X/x\).
The gain times the endpoint remains comparable to \(x\), using
\(y=Mu-1/3\) and \(\Omega_x(u)u\asymp x\). All these bounds
keep the sources in the off-parent mark by the original
guard. The exit condition in this proposition concerns heights
on the accelerated odd inverse path.

## A prescribed proportional shell

Fix constants \(0<\varepsilon<\gamma_-<\gamma_+\). With constants
now allowed to depend on those three numbers, the same result
holds with endpoints \(\gamma_-X<y<\gamma_+X\) and earlier odd
heights at most \(\varepsilon X\). To see this, choose
\(c_\gamma\in(\gamma_-,\gamma_+)\), increase the fixed initial
exponent threshold to make \(F_0/x'\) as small as needed, and
take \(H=\ln(c_\gamma X/(Mx'))\). Increase \(f\) to put the
ratio in (11) times the largest possible \(u\) below
\(\varepsilon X\).

In the central depth window used in (5) of the routing packet
note, keep only those \(b\) with
\(\|H/\ln2+b\log_2 3\|_{\mathbb R/\mathbb Z}<\tau\) for a small
fixed positive \(\tau\). They still have bounded gaps uniformly
over \(H\). Indeed, \(\log_2 3\) is irrational, so a fixed finite
initial segment of its rotation orbit is a \(\tau/2\)-net of the
circle, and any translate of that segment is a net as well.
Therefore at least a fixed positive proportion of the
\(\asymp\sqrt B\) central lengths is retained, uniformly in \(H\).
Replace the rounding factors \(2^{\pm1/2}\) by \(2^{\pm\tau}\).
Together with the small offset ratio and \(y=Mu-1/3\), these
place all \(y\) in the desired shell. The count and gain remain
of the orders in (1). This retains an antichain at the earlier
odd cut \(\varepsilon X\).

## Consequence for the filtered \(R_4\) pairs

Assume a positive shortcut orbit is unbounded. Fix an odd unit \(x\)
on it. Such a state exists because any accelerated successor of an
odd integer is prime to three. The future of \(x\) is unbounded, so
\(x\) is nonperiodic. Choose two distinct legal large initial guard
exponents \(e_1,e_2\) at \(x\). Their children \(p_i=I_{e_i}(x)\) are
distinct and can both satisfy the offset bound for the proportional
shell. Use the shell \((0.56X,0.62X)\) and \(\varepsilon=1/4\) in
each branch, keeping one fixed unit class modulo three. At all large
\(X\), each resulting set has at least \(c_x X\) starts. Each has its
specified \(p_i\) as last odd departure before first hitting \(x\).

The shortcut map \(T\) takes exactly \(e\) steps to realize an odd
step of valuation \(e\). All shortcut heights on such a block are
bounded by the first image \((3u+1)/2\) of its odd departure \(u\),
together with \(u\) itself. The first odd departure belongs to the
chosen shell. Every later odd departure before \(x\) is at most
\(X/4\). This bounds all shortcut heights before \(x\) by \(X\) for
large \(X\), and every odd departure except the first is low relative
to \(X\), in the sense \(3u+1\le X\).

The last odd departures \(p_1,p_2\) feed into \(x\) through the two
halving chains beginning at \(2^{e_i-1}x\). The first common vertex is
\[
 m=2^{\min(e_1,e_2)-1}x .
\]
Indeed, an intersection before either last odd departure would give
the same subsequent odd itinerary up to \(x\), hence the same last
odd departure. An intersection on one of the terminal halving chains
already has \(x\) as next odd state, so it cannot precede the other
last odd departure. Thus the first common vertex is precisely the
first shared point of the two chains. This argument uses the actual
vertices, independently of the times when each seed reaches them.

Each path to \(m\) has at least \(b+1\) low odd departures from its
own seed, excluding departure from \(m\). In the fixed proportional
shell, \(b=\ln X/\ln(4/3)+O_x(\sqrt{\ln X}+1)\), so \(b+1>2\log_2 X\)
at all sufficiently large \(X\). Its shortcut length is bounded by
the full valuation total \(e_i+s_b+f=O_x(\ln X)\), below
\(\lceil\log_2 X\rceil^2\). The two populations are disjoint by their
different last odd departures. They share the first exit of the
future of \(x\) from \([1,X]\). That exit's future exceeds \(4X\)
because the original orbit is unbounded. Intermediate reentries
have no effect on this admissibility.

Taking both orders gives \(R_4(X)\ge2|P_1||P_2|\gg_x X^2\).
This is another lower-bound proof at a single fixed meeting, using
the external selected-block and joint-mixing estimates above. The
earlier result with distinct external passage and density inputs
gives an asymptotic for \(R_4(X)/X^2\), beyond the lower bound here.
[Existing quadratic limit](../post_v7_research_2026-11-24_r4/EXTERNAL_LIMIT_EN.md).

## Finite arithmetic replay

From the repository root, run

    python3 -B notes/post_v7_basin_log_floor_2026-11-24/verification/check_routing_packet_arithmetic.py

The check covers 937 exact offset and suffix computations through four
inverse levels and 24 exact asynchronous shortcut meetings, at roots
\(1,5,7,23\). It tests the arithmetic reconstruction and meeting rule
at those finite inputs. The analytic floor and its asymptotic
deductions are established by the cited and local paper proofs.
