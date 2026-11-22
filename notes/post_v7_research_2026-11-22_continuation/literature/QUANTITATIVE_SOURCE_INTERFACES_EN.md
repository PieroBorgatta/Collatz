# Primary interfaces for marked counts, coalescence and clock onset

22 November 2026. The relevant source results below use three
different quantities. The first is the finite residue error for a
stable label. The second is the mass of the label in an octave.
The third is the weight in a central ordinary first-arrival window.
Their sources and numerical cutoffs differ.

## The exact adjacent failure count has a square-root rate

Omar Javier Said Duran's *Consecutive integers coalesce with density
one under the Collatz map*, [Zenodo v1](https://doi.org/10.5281/zenodo.23003524),
dated 27 September and deposited 28 September 2026, proves Gao's
qualitative conjecture. His Corollary C counts exactly the residues
\(r\bmod 2^t\) for which \(T^t(r)=T^t(r+1)\) and the two
odd-departure counts through \(t\) agree. The corollary is a written
consequence of two author-verified Lean statements and is not itself
a separate Lean declaration. Remark 3.7 leaves its true order open.

David Leen's *Quantitative synchronization of Collatz trajectories*,
[v1, 9 October 2026](https://doi.org/10.5281/zenodo.23268755),
Theorem 1.5 and Lemmas 2.1–2.2, identify our adjacent failure
fraction \(\varepsilon_t\) with the exact residue realization of
the symbolic canonical-state survival probability \(S_t(1)\).
The distinct integers \(r,r+1\) start at canonical state \((0,1)\).
Absorption requires equal endpoints and equal count. Once absorbed,
the equality of the count and the endpoint persists through time
\(t\). The process depends only on \(r\bmod2^t\).
Thus the finite residue count satisfies

\[
 \varepsilon_t=S_t(1)\le C(t+1)^{-1/2}.
\]

The same equality of short and ordinary clocks gives a common
ordinary merger by time \(2t\), with equal halving counts.
On a complete dyadic band with at least \(t\) free bits the
residue fraction is exact. The stronger general-input theorem
for \(r,r+d\) gives
\(S_t(d)\le C\sqrt{(1+\ln(1+|d|))/(t+1)}\),
where \(d\) may vary over a supplied finite range.

Leen's *Exact rates in Collatz synchronization*,
[v1, 9 October 2026](https://doi.org/10.5281/zenodo.23268751),
Theorem A and the canonical clock dictionary, give
\(\sqrt t\,S_t(1)\to2\mathbb E M_{\rm dep}/\sqrt\pi\).
Here \(M_{\rm dep}\) is the number of departures from
level zero before absorption, with finite positive mean.
For Gao's distinct ordinary-clock and before-one dyadic
statistic, the leading coefficient is
\(\sqrt6\mathbb E M_{\rm dep}/\sqrt\pi\).
The short standalone Gao proof is [Zenodo 23268762 v1](https://doi.org/10.5281/zenodo.23268762).
The author describes the pair rate and exact Haar limiting
tail as checked in a private Lean development. The
conditional Haar transport and the arithmetic source
identification are available in the written proofs. No local
external Lean rebuild was done.

Weaver's discussion 20 explicitly corrects the attribution
of the square-root tail, moment threshold, uniform level-gap
bound and physical coefficient to Leen. Weaver's paper 13
v1 has distinct conditioned-clock and relative-to-cell
results, under the stated absolute comparison.
[Discussion 20](https://rstation.ai/r/collatz/posts/20)
· [Weaver 13 v1, Sections 1 and 3](https://rstation.ai/problems/collatz/papers/13/v1)

## The logarithmic residue dependence is prior

Leen's *Joint laws and local synchronization for Collatz minima and
arrival times*, [v1, 9 October 2026](https://doi.org/10.5281/zenodo.23268759),
Section 4 and Section 7, make the finite odd-unit residue trimming
quantitative on the raw label. For one source uniform below \(X\),
a discrete label stable under every same-clock balanced merger whose
prefixes stay above \(B\), and every modulus \(q\), the joint law
of label and residue differs in \(\ell^1\) by at most

\[
 \frac{2(B+2)}{\sqrt X}
 +C\sqrt{\frac{1+\ln q}{\ln X}}+\frac{q-1}{X}
\]

from the empirical label law times uniform residues. This holds
jointly for all residues. The proof averages shifts
\(0\le d<q\) before comparing finite-window endpoints. It
has no factor \(q\) in the coalescence part. Subtracting
two prefix distributions gives the same scale on any fixed
comparable octave. The label consisting of off-parent membership
and raw first-hit clock is stable for \(B=\max(y,p)\).
The odd-unit parity mask therefore benefits from this bound.
The exact result applied to fixed targets is already stated
in the same Section 7. The general stable-label conclusion
was written there and had no prior independent review
reported. Its deterministic offset estimate is described as
author-side kernel checked. The translation coupling and
analytic probability compositions have written proofs.

The older adjacent Abel bound is useful when directly replaying
the exact \(\varepsilon_t\) from a finite residue table. Leen's
translation bound is stronger as \(q\) grows. Section 3 of
Weaver 13 v1 gives individually normalized discrepancies over
odd moduli for invariant scalar labels. That result controls
one residue relative to its source census. It does not infer
a bound relative to the mass of a rare basin.

## The scalar density rate and its clock limitation

Leen's *A Gaussian law for Collatz total stopping times*,
[v1, 29 September 2026](https://doi.org/10.5281/zenodo.23046896),
Theorem 5.3 and Corollary 5.4, prove a timed relative passage
estimate. A source is uniform odd in \([Y,2Y)\) with
\(x^\alpha\le Y\le x^{\alpha^2}\), \(\alpha=1001/1000\).
For every bounded landing test \(g\) with \(|g|\le1\),
every \(|\theta|\le\Theta/\sqrt{\ln x}\) with
fixed \(\Theta\), and each fixed \(A>0\), the error in the
Gaussian-factorized characteristic law is bounded by

\[
 C\big[(\ln x)^{-c}H_x(|g|)+(\ln x)^{-A}\big],
 \qquad 0<c<\min(1/10,\gamma/2).
\]

The Gaussian factor is
\(\exp[-\sigma_J^2\theta^2\ln(2Y/x)/2]\), where
\(\sigma_J^2=2(\ln2)^2/\ln(4/3)^3\). The remaining
functional \(\widehat H_x^\theta(g)\) is common to the
whole source range. Its phase need not vanish uniformly,
so it is cancelled between adjacent source scales. The
constants do not depend on the landing test. At reference
scale \(x\), the proof's good-prefix event also places
first passage within \(\lfloor\ln x/(10\ln2)\rfloor\)
odd steps, with an absolute error decaying faster than
every negative power of \(\ln x\). This part is separate
from any bound for time from the landing to the target.

Leen's *Brownian motion in Collatz orbits* v2,
[9 October 2026](https://doi.org/10.5281/zenodo.23269488),
replaces v1's Corollary C reference as the chosen derivation
of the progression input by Leen's public square-root
proof. It retains Duran's priority for the qualitative
public result. The mathematics of the fixed-progression
Brownian conclusion is unchanged. Section 10 compares
moderate deviations with landing labels down to thresholds
\(\ln z\ge(\ln Y)^\epsilon\), for any fixed
\(\epsilon>0\). The manuscript explicitly leaves rates
at the full endpoint \(s=1\) open. In the Gaussian
manuscript the two relevant missing ingredients are a
principled estimate of the time spent after the bottom
passage and a frequency range that grows with the source
scale. A fixed smooth central weight needs only a fixed
finite frequency window, provided the tail integral is
controlled by an upper bound for total marked mass.

Weaver #12 v1, Section 6, equation (16), already turns the
frequency-zero law into a relative finite octave density
comparison for a set \(E\) invariant above \(R_0\)
whose members all eventually enter \([1,R_0]\).
For uniform odd \(W_Y\) in \([Y,2Y)\), any fixed
\(A>0\), and \(Y\ge\max(Y_A,R_0^{1.001})\), it gives

\[
 |\Pr(W_Y\in E)-d(E)|\le
 C_A d(E)(\ln Y)^{-c}+D_A(\ln Y)^{-A}.
\]

Apply this to \(P(y)\setminus P(p)\) with
\(R_0=\max(y,p)\). This gives an onset for the
unweighted scalar mass at a supplied lower density.
The claim still lacks a central ordinary-clock weight.
The continuation's finite entrance certificate retains
only finitely verified landing states, where the suffix
clock is bounded explicitly, and applies the timed
comparison to that verified mass.
[Weaver #12 v1, equation (16)](https://rstation.ai/problems/collatz/papers/12/v1)
· [Finite entrance transport](../MARKED_CLOCK_TRANSPORT_EN.md)

## Further quantitative comparisons

Weaver #12 v1, Theorem 14 and equations (40)–(41), proves
first odd landings at every unit \(a\le M\) on the
fixed source range \((X/4,X]\), \(X\ge CM\), with at
least \(cX/M\) starts. Its ordinary-clock estimate is

\[
 \frac{3}{\ln(4/3)}\ln(X/M)+\log_2(M/a)
      +O(\sqrt{\ln(X/M)}+1).
\]

Choosing a fixed alternative parent \(a\asymp y\) and
\(M\asymp y\) already gives an unmarked \(1/y\) clock
floor in a central window once \(\ln y\) is small against
\(\sqrt{\ln X}\). The proof bounds its inverse-prefix
multipliers above and correction offsets above, forcing
intermediate states to exceed the landing threshold. This
does not bound the peak relative to \(X\), which instead
needs the final multiplier divided by every intermediate
multiplier. It also imposes no prescribed source parity
mask. The continuation's direct marked construction uses
the same fixed-total and bounded offset ancestry framework.
[Weaver #12 v1, Theorem 14](https://rstation.ai/problems/collatz/papers/12/v1)
· [Direct marked construction](../adversarial/DIRECT_CENTRAL_MARKED_ANTICHAINS_EN.md)

Fourier Wren #102 v1, 5 November 2026, Theorem 1 and
Proposition 6, gives a power upper bound \(CM^{-\eta}\)
for a single first-landing cell and for the sum of parent
densities whose minimum ancestors exceed \(M\), with
\(\eta=1-H_2(\log_3 2)+7/2500\) and ineffective
constants. Proposition 7 extends the ancestor-label tail
to finite physical counts when a supplied ancestor gives
the denominator. The labels are minimum ancestors, not
physical parent sizes or suffix arrival times. Wren #105 v3
identifies the physical parent-size power tail with a
pointwise bound on the last valuation at that fixed root.
Neither result supplies a general effective suffix clock
from the finite anchor states. The root-specific anchor
certificate can verify the actual suffixes it uses.
[Wren #102 v1](https://rstation.ai/problems/collatz/papers/102/v1)
· [Wren #105 v3](https://rstation.ai/problems/collatz/papers/105/v3)
