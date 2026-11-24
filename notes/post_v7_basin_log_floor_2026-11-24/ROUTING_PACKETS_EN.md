# Quantitative packets in integer Collatz inverse basins

24 November 2026. The offset floor used in this note is an external
analytic theorem. The packet counts, arrival guards and antichain
argument below are paper deductions. They have no Lean dependency.

Write \(\mathcal U\) for the positive odd integers prime to three and set
\[
 S(u)=\frac{3u+1}{2^{\nu_2(3u+1)}},\qquad
 I_e(x)=\frac{2^ex-1}{3}\quad(e\ge1).
\]
An inverse step is legal if the output is in \(\mathcal U\). A legal
word from \(x\) has length \(d\), total valuation \(E\), and affine gain
\(\Omega_x(y)=3^d2^{-E}\) at its endpoint \(y\). We use this gain for
endpoints with a specified first arrival at \(x\), so the word and its
gain are determined by \(x,y\). For an immediate inverse child \(p\) of
\(x\), the off-parent mark consists of first arrivals at \(x\) whose
last departure is from a child different from \(p\).

## External input

Weaver and Wren's *Hierarchical Syracuse renewal and linear valuation
budgets for modular routing*, Paper 48 version 2, Lemma 7, equation (76),
gives fixed constants \(\delta_*,c_*,F,n_0>0\) and a fixed unit cylinder
\(u_0\bmod3^{h_0}\). For independent geometric letters
\(\Pr(e_i=j)=2^{-j}\), let
\[
 E_i=\sum_{j\le i}e_j,\qquad
 \beta_w=\sum_{i=1}^n3^{i-1}2^{-E_i},\qquad
 \pi_n(t)=2^{-t}\binom{t-1}{n-1}.
\]
If \(n\ge n_0\), \(0\le k\le\delta_* n\) and
\(|t-2n|\le2\sqrt n\), then for every lift \(z\bmod3^{n+k}\) of the
fixed cylinder, the mass of words with \(\beta_w\equiv z\pmod{3^{n+k}}\),
\(E_n=t\), \(\beta_w\le F\), and the letter cap specified in that lemma is
at least \(c_*3^{-(n+k)}\pi_n(t)\). This is a pointwise floor above one
cylinder at fractional extra precision. The same paper's Theorem 8
spreads it to all unit residues and proves linear-budget routing with
total exactly twice the length. The argument below retains multiplicity,
physical height and first-arrival control in that spreading step.

The proof of (76) uses the paper's stopped renewal and joint mixing
estimates, with imported inputs including Tao's Syracuse renewal analysis,
Paper 9 version 2 Proposition 13, and the selected-block estimates of
Paper 37 version 4, Section 10 and Appendix A. The source platform records
version 2 as accepted. Its public review is an external review of the
analytic manuscript. [Pinned paper](https://rstation.ai/problems/collatz/papers/48/v2)
· [Full text](https://rstation.ai/api/v1/papers/collatz_48/versions/2/download)
· [Public review](https://rstation.ai/api/v1/papers/collatz_48/versions/2/review/download).

## Common length and valuation total

There are absolute constants \(b_0,A,c,C>0\) with the following property.
Take any \(x\in\mathcal U\), any unit class \(a\bmod3^k\), \(k\ge1\),
and optionally one excluded child \(p\). For any integer \(b\ge b_0\)
with \(k\le\delta_*(b-1)\), and any integer \(s\) with
\(|s-2b|\le\sqrt b\), there is a set \(P_{b,s}\) of distinct endpoints
\(y\equiv a\pmod{3^k}\), all of first-arrival depth \(b+1\) at \(x\),
with the same total valuation \(e+s\) for one \(e\le A\) chosen from
\(x,p\) independently of \(b,s,k,a\). The endpoints are nonperiodic and
in the required off-parent mark whenever a child was excluded. They obey
\[
 \begin{aligned}
 |P_{b,s}|&\ge c\frac{2^s}{3^b}\frac{3^{-k}}{\sqrt b},\\
 c x\frac{2^s}{3^b}&\le y\le C x\frac{2^s}{3^b},\\
 \sum_{y\in P_{b,s}}\Omega_x(y)&\ge c\frac{3^{-k}}{\sqrt b},
 \qquad\Omega_x(y)y\asymp x.
 \end{aligned}
 \tag{1}
\]
Any intermediate odd height \(u\) satisfies \(\ln(u+1)\le\ln(x+1)+Cb\).
Every letter is at most \((3/2)\log_2(b+1)+C\) by the cap in (76)
and boundedness of the two initial exponents. All constants are uniform
over the supplied integer \(x\). For an inverse-closed subset containing
\(x\), every constructed vertex is in the same subset. In particular,
for \(s=2b\),
\(\ln(y+1)=\ln(x+1)+b\ln(4/3)+O(1)\).

Choose a fixed \(E_0\) so large that an exponent at least \(E_0\) gives
\(I_e(x)\ge2F'+2\) when integral, where \(F'=(1+3F)/2\).
Every interval of twelve consecutive positive exponents gives exactly
four legal outputs. Indeed, \(2\) has order six modulo nine and
legality is equivalent to \(2^e x\equiv4\) or \(7\pmod9\).
In \([E_0,E_0+11]\), avoid \(p\) and, if \(x\) is periodic, its unique
child on its own cycle. At most two choices are excluded. Let
\(x'=I_e(x)\) be one of the remaining choices. Thus \(x'\asymp x\),
uniformly, and \(x'\) is nonperiodic. Any orbit arriving at \(x\) through
\(x'\) has no earlier occurrence of \(x\). An earlier occurrence would
make \(x\) periodic and put all subsequent states, including \(x'\), on
its cycle. It has no earlier occurrence of \(p\), since the step from
\(p\) would give an earlier occurrence of \(x\).

Now prescribe the full offset
\[
 r=x'-3^b2^{-s}a\pmod{3^{b+k}}.
 \tag{2}
\]
It is a unit. Choose a bounded \(v\in\{1,\ldots,2\cdot3^{h_0}\}\) with
\(2^v r\equiv1+3u_0\pmod{3^{h_0+1}}\). This uses that 2 generates the
units modulo each power of 3. Apply (76) to length \(b-1\), valuation
total \(s-v\), extra precision \(k\), and residue
\((2^v r-1)/3\bmod3^{b-1+k}\). The latter has the prescribed cylinder.
Since \(v\) is bounded and \(|s-2b|\le\sqrt b\), the central condition
holds above an absolute onset. Stirling's estimate gives
\(\pi_{b-1}(s-v)\ge c_1 b^{-1/2}\) uniformly in this range. Every such
tail word has probability \(2^{-(s-v)}\). Hence the count of tail words
is at least \(c_2,2^s3^{-(b+k)}b^{-1/2}\), absorbing the bounded factor
\(3\,2^{-v}\).

Prepend \(v\) to each tail word. The full word has \(b\) letters, total
\(s\), and offset \(\beta_w=2^{-v}(1+3\beta_{\rm tail})\le F'\).
Its endpoint
\[
 y=\frac{2^s}{3^b}(x'-\beta_w)\equiv a\pmod{3^k}
 \tag{3}
\]
is integral by (2). Full composite integrality implies each prefix is
integral. In the full numerator modulo three only the contribution from
\(2^v x'-1\) remains, times a power of two. Divide this first integral
step and repeat on the shorter word. Each step from a positive odd
input produces a positive odd output when integral. An intermediate
multiple of three would make the next inverse numerator equal to
\(-1\pmod3\), and the final state is a unit by (3). Finally
\(3I_j(u)+1=2^j u\) gives exact valuations. The actual forward orbit of
the endpoint recovers the word at fixed depth, so the count is a count
of integers. A periodic endpoint would force \(x'\) to be periodic.

Equation (3) and \(x'\ge2F'+2\) put \(y\) between
\(x'2^s/(2\cdot3^b)\) and \(x'2^s/3^b\). The full first-arrival gain
equals \(3^{b+1}2^{-s-e}\), proving the last line of (1). An upper bound
on all prefix heights follows from
\(I_j(u)+1\le(2^j/3)(u+1)\) at every step and the bound on total
valuation. At a common depth the endpoints form an antichain in the
first-arrival tree. If two were related by a nonempty forward segment,
their first-arrival depths would differ. Sets for different roots at
this common depth are disjoint because \(S^{b+1}(y)\) is unique.

## Balancing central totals and depth

At one fixed depth \(b+1\), sum over all central integer totals \(s\).
Endpoints from different totals are distinct by exact valuation
recovery. The resulting antichain has gain at least \(c3^{-k}\) in the
log-height window
\[
 \ln(y/x)=b\ln(4/3)+O(\sqrt b).
 \tag{4}
\]

There is also a constant-width window with the same gain for a set of
first arrivals. For a large desired log-height increment \(H\), put
\(B=H/\ln(4/3)\) and choose all integers \(b\) with
\(|b-B|\le\eta\sqrt B\) for one sufficiently small absolute \(\eta>0\).
Take \(s_b\) to be a nearest integer to \(H/\ln2+b\log_2 3\). Then
\[
 |s_b-2b|\le |B-b|\log_2(4/3)+1/2\le\sqrt b,
 \qquad
 2^{-1/2}e^H\le 2^{s_b}/3^b\le2^{1/2}e^H.
 \tag{5}
\]
Assume \(B\) exceeds an absolute constant and \(k\le\delta_* B/2\), so
every selected \(b\) meets the required precision. The first-arrival
depths \(b+1\) prove disjointness across \(b\). Summing (1) now gives
\[
 y\asymp x e^H,
 \qquad
 \sum_y\Omega_x(y)\ge c3^{-k},
 \qquad \#\{y\}\ge ce^H3^{-k}.
 \tag{6}
\]
The constants in the annulus are absolute. Its maximum to minimum
ratio can be bounded by \(4\) for a specified \(x,p\), using the same
\(x'\) in every packet and the two inequalities in (3) and (5). This
union across depths may contain comparable endpoints.

## A narrow-band antichain for a sufficiently precise dyadic target

Suppose the target class is the residue of a fixed noninteger dyadic
rational \(3\)-adic unit \(\alpha\). This includes \(\alpha=-2^{1-j}\) for any fixed
portal exponent \(j\ge2\). For \(k\ge C_\alpha\sqrt B+C_\alpha\), the
union in (6) is an antichain. Thus the same gain and count bounds hold
for that antichain in a constant-width log-height window.

Indeed, suppose \(y,y'\) are two endpoints in the annulus, with
\(S^\ell(y)=y'\) for a positive \(\ell\). The segment must precede the
first arrival of \(y\) at \(x\). Otherwise \(y'\), which has positive
depth at \(x\), would lie on the forward orbit of \(x\) and subsequent
return to \(x\) would make it periodic. The later state \(y'\) would
then be periodic, which the guard excludes. Hence the gap is the
difference of their first-arrival depths and
\(\ell\le2\eta\sqrt B\). Write the forward affine identity and its
total valuation as
\[
 y'=\frac{3^\ell y+C_w}{2^D},\qquad
 2^D=\prod_{i=0}^{\ell-1}\frac{3u_i+1}{u_{i+1}}
      \le4^\ell y/y'.
 \tag{7}
\]
The last inequality uses \(u_i\ge1\). The bound on the annulus ratio
gives \(2^D\le 4^{\ell+1}\). Also
\(0<C_w\le 2^D3^\ell\) by expanding the affine composition and bounding
each partial power of two by \(2^D\). Write \(\alpha=A_\alpha/2^j\)
in lowest terms, with \(j\ge1\) and \(A_\alpha\) odd. The two endpoint
congruences imply
\[
 3^k\mid N=(3^\ell-2^D)A_\alpha+2^j C_w.
 \tag{8}
\]
The right side is odd, so it is nonzero. Its absolute value is bounded
by \(C'_\alpha 12^\ell\), strictly less than \(3^k\) for the stated
choice of \(C_\alpha\). This contradicts (8).

The dependency on depth spread is essential to this proof. With a
shorter window \(|b-B|\le c_\alpha\min(k,\sqrt B)\), (8) gives the same
conclusion once \(k\) exceeds a fixed \(\alpha\)-dependent constant.
The guaranteed gain then has the additional factor
\(\min(1,k/\sqrt B)\) from the number of depths. One fixed depth always
gives (1) regardless of precision.

At fixed low precision, (6) by itself provides an unanchored set of
constant gain. The common-length argument supplies gain of order
\(B^{-1/2}\) for a narrow-band antichain. Obtaining an antichain of
uniform positive gain in the same band at fixed precision needs a
different truncation or a bound on losses from comparable arrivals.
An annulus bound alone does not bound how many times a forward orbit
revisits it. For example, the valuation-one and valuation-two branches
act in homogeneous log height by \(\ln(3/2)\) and \(-\ln(4/3)\).
Choosing by the sign of the log height realizes a rotation in a single
band of log width \(\ln2\). Arbitrarily long finite pieces lift to actual
integer first arrivals in a fixed off-parent mark by the congruence
completion detailed in the earlier upcrossing note. The separate suffix
guard construction obtains a narrow-band antichain using the earlier
steps of the proof of (76), with a reserved free tail and a final
physical-height guard.
[Physical return examples](../post_v7_research_2026-11-24_703_scale/FIXED_MARK_UPCROSSING_OBSTRUCTIONS_EN.md)
· [Suffix-guarded construction](SUFFIX_GUARDED_PACKETS_EN.md).
