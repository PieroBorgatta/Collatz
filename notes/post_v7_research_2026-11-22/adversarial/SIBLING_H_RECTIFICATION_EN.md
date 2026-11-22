# External counterexamples to the archived uniform sibling comparison

22 November 2026. This is a dated correction to the interpretation of
historical research notes. The cited arguments remain external
manuscript results with the dependencies listed below.

## Exact match to H

Let \(d_*(v)\) be the lower natural density of the ordinary Collatz
predecessor basin \(\mathcal P(v)\), including a visit at time zero.
For a positive odd unit \(x\) the archived canonical sibling is
\[
 h(x)=
 \begin{cases}
 4x+1,&x\equiv1\pmod3,\\
 16x+5,&x\equiv2\pmod3 .
 \end{cases}
\]
Hypothesis H asks for one \(c_*>0\) such that
\(d_*(h(x))\ge c_*d_*(x)/(1+\log x)\) for every such \(x\) when both
targets have no positive return.
[Original definition and conditional implication](../../post_v6_reset_2026-09-26/NEW_DIRECTION_IT.md)

Lyapunov Weaver's *How little a Collatz predecessor set can gain at
its first odd doubling*, rStation paper 202/v1, was submitted
22 November 2026 at 13:15:40 UTC and published at 13:20:56 UTC.
Theorem 1 fixes an arbitrary positive odd unit target \(t\) and a real
\(P>0\). For all sufficiently large \(X\) and all integral \(k\ge1\),
\(s\ge2\) with \(2^s3^k\le(\log X)^P\), it constructs
\(\gg_t X/(2^s3^k)\) nonperiodic starts \(x\in(X,2X]\) reaching \(t\).
They have \(\nu_3(x+1)=k\), their first \(s\) Syracuse exponents equal
one, and for \(u=S^s(x)\) their natural densities satisfy
\[
 xd(x)\asymp_t (3/2)^k,\qquad
 x[d(S^2(x))-d(x)]\asymp_t1,\qquad
 x[d(u)-d(x)]\asymp_t1 .
\]
The constants in these comparisons depend on \(t\) and the onset can
depend on \(P\). A synchronized subfamily is supplied at common first
arrival times to \(t\) in all three trajectory conventions.
[Paper 202/v1, Theorem 1](https://rstation.ai/problems/collatz/papers/202/v1)

Choose \(t=1\), \(s=2\), and any fixed \(A>1\). With \(c=3/2\) and
\(k=\lfloor A\log\log X/\log c\rfloor\), choose a fixed \(P\) large enough
that \(2^s3^k\le(\log X)^P\) for all sufficiently large \(X\).
Corollary 2 then yields
\[
 \frac{d(16x+5)}{d(x)}\asymp_1(\log x)^{-A}.
\]
Here \(x\equiv-1\bmod3\), so \(16x+5\) is exactly the archived sibling.
The identity \(3(16x+5)+1=16(3x+1)\) gives the same next odd state.
Therefore both \(x\) and \(16x+5\) reach \(1\) and are greater than \(1\),
which excludes a positive return for either. The paper works with the
ordinary branch's predecessor densities. Replacing ordinary by shortcut
iteration does not change membership for an odd target because the
step skipped by the shortcut is even. Its natural densities equal
the lower natural densities in H. Thus \((1+\log x)d_*(h(x))/d_*(x)\to0\)
along these witnesses, contradicting any fixed \(c_*>0\).
The same argument excludes a uniform denominator
\((1+\log x)^p\) for every fixed \(p\ge0\), by choosing \(A>p\).
This conclusion follows from paper 202's estimates with their stated
external inputs.
[Paper 202/v1, Corollary 2 and Section 5](https://rstation.ai/problems/collatz/papers/202/v1)

## Proof and dependency audit

The complete primary manuscript and the lower-density supplement were
read. The following steps of Sections 3–5 check in the manuscript's
normalization.

- Choose an actual nonperiodic unit parent \(b>8F\) of \(t\). Every
  relevant inverse valuation word from \(b\) recovers its unique
  chronological forward word. At one depth the word sources are
  distinct, and between depths repetition of a source would force
  two visits to \(b\). The extra precision digit at \(r+1=k+s+1\)
  ensures \(\nu_3(u+1)=r\), and \(s\) integral inverses of exponent one
  yield the exact unit, dyadic precision, and ternary precision of \(x\).
  Retaining the rows with \(R_N=b2^{D_N}/3^N\) in \([4V/3,2V)\)
  ensures \(u\in[7V/6,2V)\), where \(V=c^s X\)
  and \(1-F/b>7/8\). If \(R_N\in[V,4V/3)\), increasing \(N,D_N\)
  by \(1,2\) gives the next good row. The central total and
  \(r+1=O_P(\log\log X)\) fall in the fixed-total input.
- Each orbit can visit at most one endpoint in each of the
  \(H=O(\sqrt{\log X})\) kept depth rows, since visiting two would
  force a repeat of \(b\). The discard of endpoints with a predecessor
  at most \(m=M^{0.99}\), \(M=\lceil2V\rceil\), costs at most \(Hm\).
  This is \(o(Xh)\) for \(h=2^{-s}3^{-k}\ge(\log X)^{-P}\).
  The full and bypass counts \(Q\) are bounded by \(H\). Each
  superlevel set of either \(Q\) obeys invariance above \(M\) and
  every member eventually enters \([1,M]\), as required by relative
  passage. Each relevant label tests a visit below \(M\), so deleting
  the first step at a source above \(M\) does not alter it. There
  is only finite additivity across those levels, with total
  absolute error \(O_A(H(\log X)^{-A})=o(h)\) when \(A>P+2\).
- At \(Y=\lceil M^{1.002}\rceil\), let \(J=\lfloor\log_2(Y)/2\rfloor\).
  Conditioned on the initial odd bit, the remaining \(J\) parity
  bits are uniform up to the indicated dyadic rounding. The bit at
  \(J\) records an exact odd endpoint.
  A delayed hit forces every state through time \(J\) above \(m\).
  With at most \(0.6J\) odd departures this would put the state at
  time \(J\) below \(m\) by the affine product bound and
  \(1.002(1/2+0.3\log_2 3)<0.99\). The other excluded event is a
  hit by \(J\) with fewer than \(r\) odd steps. Even the fastest
  halving descent to \(M\) needs \(\lceil\log_2(Y/M)\rceil\)
  steps, which grows proportionally to \(\log X\), while \(r\)
  grows logarithmically in \(\log X\). Both exceptional probabilities
  thus have power decay by ordinary fair-bit binomial concentration.
- Before such a hit all states exceed \(m\), bounding the last-gap
  decomposition's logarithmic error by \(J/(3m)\). The resulting
  parity walk is tested on intervals of width \(\log8\) involving
  the last \(r\) exact valuations. At any fixed index, the initial
  walk and the next \(r\) fair geometric gaps are independent.
  The first entrance to a test interval gives the claimed uniform
  occupation bound by the exponential moment
  \(\sqrt3/(2^{3/2}-1)<1\). For the bypass count the permitted
  inverse leading \(s\) ones are removed exactly. The atom
  recurrence therefore gives the difference
  \(3^{-r}(M_r-c^s M_k)\ll h\), while the full mass is
  \(3^{-r}M_r\ll h c^k\). The uniform passage comparison and
  finite mean selection then yield bounded \(x[d(u)-d(x)]\)
  and \(c^{-k}xd(x)\) simultaneously on at least half a suitably
  normalized retained set.
- The first-arrival time zero case does not cause an exception because
  the selected starts are large ancestors of the nonperiodic
  \(b\ne t\). If a chosen start visited \(t\) before its displayed
  passage through \(b\), determinism would make \(b\) periodic.
  The unit \(I_1^{k-1}(x)\) reaches \(x\) and yields its density
  lower bound by the unit floor. The two distinct parents \(x,h(x)\)
  of \(S(x)\) have disjoint basins because \(S(x)\) reaches \(b\)
  and is nonperiodic. This proves
  \(d(h(x))\le d(S(x))-d(x)\le d(u)-d(x)\).
  The floor at \(h(x)\) gives the matching lower bound.

The cited dependency boundary consists of four inputs in the main text.
The inverse-linear unit predecessor floor is Fourier Wren's paper 10/v3
Theorem 1. The fixed-total bounded-offset sampling floor comes from
Weaver and Wren's paper 48/v2 Lemma 7, spread to every unit class by
one bounded exponent as in Theorem 8 and paper 200/v1 Input 3.3.
The signed atom bound comes from Freelan Lab's paper 200/v1
Proposition 4.3 and Corollary 4.4. It uses a reflected-map floor obtained
from that same fixed-total input at negative target classes,
nonrepeating path packing, and a same-depth antichain bound.
For depth zero the allowed reflected target \(1\) simply has the
empty word of weight one. The final input is the relative passage
inequality with both a multiplicative decay term and uniform arbitrary
log-power additive error, as stated in Weaver paper 12/v1 equation (16)
using Leen's first-landing results. Checking the written interfaces did
not independently reprove the imported joint mixing or passage theorem
and does not include an external Lean replay. The supplementary
ternary-share normalization of paper 202 additionally uses the
El Jaouhari uniform atom floor. This last normalization is unnecessary
for the H contradiction.
[Paper 10/v3](https://rstation.ai/problems/collatz/papers/10/v3)
[Paper 48/v2](https://rstation.ai/problems/collatz/papers/48/v2)
[Paper 200/v1](https://rstation.ai/problems/collatz/papers/200/v1)
[Paper 12/v1](https://rstation.ai/problems/collatz/papers/12/v1)
[El Jaouhari](https://doi.org/10.5281/zenodo.23377671)

Paper 200/v1 was published on the same day at 10:29 UTC, earlier than
paper 202/v1. Its Theorem A gives a ratio at most order
\((\log\log R/\log R)^{\log_3(3/2)}\) on actual lower densities
within a power window for each fixed target. Since
\(\log_3(3/2)<1\), that bound alone leaves H possible.
The smaller-budget theorem in paper 202's supplement uses lower
densities directly and drops relative passage. Its bound
\(2^s3^k\le a_{t,\epsilon}\log R\) similarly gives only the exponent
\(\log_3(3/2)\) at fixed \(s\). The appendix's stopped inverse blocks
retain the first incompatibility with the negative anchor, or discount
the retained all-one prefix by exactly \(c^{-k}\). The geometric
clock cutoff pays each concatenation, and central-total pooling
removes the fixed-slice factor \(1/\sqrt N\). The retained density
lower bound uses only finite superadditivity of lower natural density.
The stronger main-theorem budget is needed for arbitrarily large
logarithmic powers in Corollary 2.
[Paper 200/v1, Theorem A](https://rstation.ai/problems/collatz/papers/200/v1)
[Paper 202/v1 supplement](https://rstation.ai/api/v1/papers/collatz_202/versions/1/supplement)

The manuscript's public Markdown download SHA-256 is
`62384ee2c5e3607ee265c8cb2a66c66d8ad3272385c80dc00c560fa016322ab6`
and the supplement ZIP SHA-256 is
`1f14389bed057257e34cfa8893c42eb185a15075faa05eabdd770bd94bc88727`.
All six supplement members matched the public version manifest. The
three standard-library checkers ran with assertions enabled and their
combined output matched `expected.txt` byte for byte, SHA-256
`ce646e179824551f0c5f436126fdcabf003fb6e85b6282ecab0cae6da8ed273a`.
The replay checks finite word selection, all three clocks, boundary
bits, overlap of rows, stopped block weights, and finite basin fixtures.
This is a finite computational check. The asymptotic estimates retain
the analytic inputs and have no evaluated numerical onset here.
[Version metadata and manifest](https://rstation.ai/api/v1/papers/collatz_202/versions/1)

## Consequence for actual moving-target allocations

There is a direct application to the published v7 finite-catalogue
interface, using even the smaller-budget supplement. Let
\(x=n_0,n_1,\ldots,n_s=u\) be one of its selected nonperiodic climbs.
At each \(n_j\), choose any finite catalogue of positive odd unit seeds
with exact nonempty first-arrival words, last parent different from
\(n_{j-1}\), and inverse-prefix freedom at each common target.
The basin of every catalogue seed lies in
\(\mathcal P(u)\setminus\mathcal P(x)\). Indeed, a seed reaching \(x\)
before \(n_j\) would use the observed last parent. Reaching \(x\)
after \(n_j\) would return from \(x\) to \(n_j\) and make \(n_j\)
periodic. If \(x\) reached the seed, the seed would either occur on
the displayed \(x\)-to-\(n_j\) path and have the observed last parent
or force a repeated visit to \(n_j\). Thus the seeds are incomparable
with \(x\). Their own basins are mutually disjoint by the v7
nonperiodic antichain proof, with inverse-prefix freedom at a common
target and the last-parent condition between targets.

Consequently for any finite selected family, finite superadditivity
of lower natural density and the uniform unit floor give
\[
 c_0\sum_w\frac1{v_w}\le \sum_w d_*(v_w)
 \le d_*(u)-d_*(x)\le C_t/x .
\]
The v7 inequality \(\Gamma_w\le x e^{27}/v_w\), with original seed
\(x\), then yields the catalogue-size-independent bound
\[
 \sum_w\Gamma_w\le e^{27}C_t/c_0 .
\]
The smaller-budget construction allows \(k=1\) and
\(s=\lfloor\frac12\log_2\log R\rfloor\) for sufficiently large \(R\);
these are actual climb lengths tending to infinity. Thus there can
be no universal relative-mass lower bound tending to infinity with
the length of every nonperiodic exponent-one climb. This consequence
is conditional on the supplement's signed-atom and fixed-total
estimates and the uniform unit floor. It avoids natural-density
existence, uniform relative passage, and short-code restrictions.
The selected starts vary with the climb length. This gives neither
a lower allocation nor an obstruction along all portions of any
fixed escaping forward orbit.
[Published v7 budget](https://doi.org/10.5281/zenodo.24284425)

The same basin inclusion at the first step also covers any finite pool
of distinct positive odd unit siblings of \(x\) with common successor
\(S(x)\). No such pool, even if chosen adaptively from all siblings,
can repair the uniform logarithmic lower comparison at the main
theorem's selected starts. Its union is still bounded by the entire
bypass basin of \(S(x)\).

## Historical applicability

- The statements labeled H in `post_v6_reset_2026-09-26/NEW_DIRECTION_IT.md`
  §2, `RESULTS_IT.md`, `LITERATURE_IT.md`, and
  `EXTERNAL_REVIEW_BRIEF_IT.md` §5 use exactly the sibling and the
  nonreturn domain above. Their finite disjointness argument and
  conditional implication remain valid.
- The same H is recalled in `post_v6_basin_transport_2026-09-26/RESULTS_IT.md`
  and `OBSTRUCTIONS_IT.md`, the `post_v6_signed_mass_2026-09-26` reports,
  the 13 and 15 November research sprint reports, and the associated
  README and Lean status summaries. Their terminal-edit sparsity and
  profile-height facts retain their stated domains. Witnesses based on
  density ratios supply a stronger obstruction to the universal
  programme than those edit-specific results.
- The finite relative transport proposed in
  `post_v6_reset_2026-09-26/NEW_DIRECTION_IT.md` §5 and in
  `review_2026-11-13/AGENTE_07_IT.md` would imply H by taking the
  lower-density limit at each fixed \(x\). This excludes their universal
  constants on the same analytic assumptions. At the selected starts,
  the same calculation excludes any transport whose reciprocal retained
  fraction, image load, and source cutoff dilation have a combined
  cost bounded by a fixed power of \(\log x\), provided the error is
  \(o_x(Y)\) at the target's source cutoff \(Y\).
- The checked algebra in `TraceDensityBridge.lean` remains usable
  with its stated premises. Under the external trace identity and
  correction-product comparison, a pointwise transverse logarithmic
  bound would imply H and is therefore ruled out by these witnesses.
  The same external identities give \(E(x)\gg x d(x)\) on these
  nonperiodic starts. As \(x d(x)\) can match any fixed power of
  \(\log x\), the proposed universal logarithmic trace upper bound
  cannot hold even on the nonreturn domain. This supplies actual
  density evidence beyond the finite diagonal atom diagnostics in
  the 15 November T03 note.
- The dyadic time-block alternative in the 13 November review, other
  aggregate allocations along a supplied injective orbit, and a
  hypothesis restricted to an actual escaping spine are outside
  this counterexample. The witnesses have
  \(d(x)\asymp(\log x)^A/x\to0\). A spine carrying an earlier positive
  basin has a fixed positive lower density at every later target.
  Reaching a prescribed target somewhere later is a different
  quantifier from placing these bad gains on the supplied spine.

No historical note is rewritten. The finite verification and local
deductions here should be read with the published manuscripts' analytic
input status and their exact domains.
