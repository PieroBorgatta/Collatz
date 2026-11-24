# The curvature of the log-width optimum is purely atomic

24 November 2026. The backward charge separates the
first smaller inverse candidate from all larger
candidates. This gives an exact formula for the
second derivative of the universal log-width optimum
as a signed atomic measure. The measure has finite
total variation on all positive widths.
[Pure backward charge](../BACKWARD_CHARGE_EN.md) ·
[Slope jumps and the octave witness](../adversarial/LOG_BAND_OPTIMUM_NONCONCAVITY_EN.md)

## Separation of the two height bounds

Let \(F(t)=K(e^t)\), with the uncapped comparable-band
normalization. Fix a Haar ternary unit root \(r\).
Every proper inverse word \(w\) has a homogeneous
inverse height multiplier \(a_w=2^D/3^j\) and raw
gain \(1/a_w\). Keep only legal words with unit
endpoints. A proper word never has \(a_w=1\) by
unique prime factorization.

For every finite \(B\ge1\), the number of words with
\(a_w\le B\) is finite for almost every \(r\).
Indeed the expected count in odd generation \(j\)
is at most
\[
 \mathbb E_{\rm fair}
 [G_j^{-1}\mathbf1_{\{G_j\ge1/B\}}]
 \le B^{3/2}\rho_{\rm g}^j,
\]
where \(G_j=3^j2^{-D}\) and
\(\rho_{\rm g}=\mathbb E_{\rm fair}\sqrt{G_1}<1\).
The congruence factor is \(3^{-j}=2^{-D}/G_j\).
The sum over generations is finite. Taking a
countable intersection gives this local finiteness
for all \(B\) at almost every root.

Define \(A(r)\) as the smallest \(-\ln a_w\) over
legal proper words with \(a_w<1\), or \(\infty\)
if no such word exists. Local finiteness gives
\(A(r)>0\). If it is finite then
\(A(r)\le\ln(3/2)\). To see the bound, take the
initial proper reverse prefix of any such word at
which the raw gain first exceeds one. That prefix
is itself legal and unit, and a single reverse
edge multiplies the gain by at most \(3/2\).

For \(u\ge0\), let \(C_r(u)\) be one minus the
optimum raw gain among proper inverse words with
\(1<a_w\le e^u\), clipped below at zero. It is
nonincreasing, lies in \([0,1]\), and has
\(C_r(0)=C_r(0+)=1\). Choosing an inclusive upper
boundary makes it right-continuous. All its jumps
occur at \(\ln a_w>0\).

At root height \(e^x\) in the band \([1,e^t)\),
an eligible smaller inverse word would contribute
gain strictly greater than one, making the backward
charge zero. Such a word exists precisely when
\(x\ge A(r)\), apart from integration boundaries.
If \(x<A(r)\), all eligible proper candidates have
larger height and their upper logarithmic allowance
is \(t-x\). The root charge is therefore
\(\mathbf1_{\{x<A(r)\}}C_r(t-x)\).
The exact backward-charge integral gives
\[
 \boxed{\displaystyle
 F(t)=\frac12\int_{\mathbb Z_3^\times}
      \left(\int_{(t-A(r))_+}^{t} C_r(u)\,du\right)
                  d\lambda_3(r).}                                      \tag{1}
\]
At \(A(r)=\infty\) the lower endpoint is zero.
The factor \(1/2\) selects odd sources. Full Haar
probability gives unit mass \(2/3\).
[Exact backward charge and its convergent tail](../BACKWARD_CHARGE_EN.md)

## The curvature measure

Let \(\mu_r=-dC_r\). It is a nonnegative atomic
measure of total mass at most one. Denote translation
of a measure by \(A\) by \(\tau_A\). If \(A=\infty\),
interpret both \(\delta_A\) and \(\tau_A\mu_r\) as
zero on the finite positive widths. Differentiating
the two antiderivatives under (1) in distributions
gives
\[
 \boxed{\displaystyle
 F''=\frac12\int_{\mathbb Z_3^\times}
               (\tau_{A(r)}\mu_r-\mu_r-\delta_{A(r)})
                    \,d\lambda_3(r).}                                 \tag{2}
\]
For example the almost-everywhere first derivative
inside the root integral is
\(C_r(t)-\mathbf1_{\{t>A\}}C_r(t-A)\).
The \(-\delta_A\) term comes from \(C_r(0+)=1\).
Each root contributes total variation at most
three, which justifies the averaged distributional
derivative and gives \(\|F''\|_{\rm TV}\le1\).

All atoms of \(\mu_r\) have the form
\(D\ln2-j\ln3>0\) with \(j\ge1\).
Every finite atom location \(A(r)\) has the opposite
form \(j\ln3-D\ln2>0\). Translation adds two such
values. They all belong to the same countable
additive logarithmic spectrum. Equation (2) therefore
has no continuous part. In particular it recovers
the confinement of slope jumps to that spectrum.
Since neither \(\mu_r\) nor \(\delta_A\) can have an
atom at a positive multiple of \(\ln2\), all dyadic
log-width jumps are nonnegative. The explicit
octave witness shows one is strictly positive.

The total positive curvature mass is at most \(1/3\).
The total negative mass is at most \(2/3\).
One also has \(F'(0+)=1/3\), by (1) and
dominated convergence with \(A>0\) and \(C_r(0+)=1\).
Since \(F\) is nondecreasing and bounded by its
stationary saturation value, its derivative has limit
zero at infinity. This follows from finite total
variation and boundedness of the antiderivative.
Consequently the total signed curvature is \(-1/3\).
[Stationary saturation bound](../adversarial/ASYMPTOTIC_BAND_SATURATION_EN.md)

There is a finite approximation in total variation
on every compact width range \(0<t<T\). Truncate
at odd depth \(n\) in the definitions of \(A\) and
\(C_r\). Only roots with a deeper word of multiplier
at most \(e^T\) can change their curvature on this
range. Their Haar probability is at most
\(e^{3T/2}\rho_{\rm g}^{n+1}/(1-\rho_{\rm g})\)
by the expected count above. The variation of
the difference of any two root curvature measures
is at most six. Thus the curvature error up to \(T\)
is at most \(3e^{3T/2}\rho_{\rm g}^{n+1}/(1-\rho_{\rm g})\).
At finite depth the valuation total is bounded
by \(D\ln2\le j\ln3+T\). The support and its
weights are computable by exact finite ternary
arithmetic, with atom positions represented by
their two integer log coefficients.

The finite replay integrates these atoms and checks
the resulting log coefficients against the original
backward-charge integration on nine rational bands
at each of four shortcut horizons. The octave atoms
at horizons 4, 6, 8 and 10 are respectively
\(1/96,\ 1/288,\ 151/62208,\ 3689/1492992\).
These are finite truncation values.
[Exact finite curvature replay](verification/check_atomic_band_curvature.py)

## An explicit octave atom from root 71

The conditional good shape around the actual
reference root \(71\) gives the rigorous bound
\[
                     F''(\{\ln2\})\ge \frac{13}{8957952}.
\]
Use the multiplier ceiling \(B_*=128/81\).
A positive integer inverse source for that ceiling
is at most \(71 B_*\), by the nonnegative affine
offset. The complete finite test finds precisely
eight proper unit candidate sources. The four
smaller multipliers have gains \(9/4,27/16,3/2,81/64\)
at \(31,41,47,55\) respectively. The nearest left
threshold therefore has exponential \(81/64\).
On the right, the sources \(83,73,97\) form a chain
with largest gain \(243/256\), at \(73\).
The source \(109\) has gain \(81/128\) and is
incomparable with that chain. It occurs exactly at
the ceiling \(B_*\), and adding it makes the optimum
greater than one. Thus the right charge drops by
\(13/256\) at \(u=\ln(128/81)\), and the translated
atom lands at \(\ln((81/64)(128/81))=\ln2\).

For a Haar root, the probability that any
legal unit word has gain at least \(g>0\)
is at most \((2/3)g^{-2}\), counting the empty
word for \(g\le1\). For \(g>1\), retain first
gain-crossing words. Legality and the unit
test cost \((2/3)3^{-j}\) for a word of odd
depth \(j\). Summing over this prefix-free
event is \((2/3)\mathbb E[G_\tau^{-1};\tau<\infty]\)
under the geometric valuation law. The
positive mean-one gain martingale gives the
bound. A possible continuation to a unit
cannot pass through a nonunit odd state.
[First gain-crossing precedent, Weaver Paper 177 v1](https://rstation.ai/problems/collatz/papers/177/v1)

Now condition the root to be \(71\bmod3^8\).
All relevant words at depth less than eight
have the same legality and unit status as at the
reference root. At depth eight each integral word
maps the conditional Haar ball bijectively to a
fresh unrestricted Haar residual. A later word of
multiplier at most \(B_*\) would have continuation
gain at least \(1/(B_*G_w)\) after such a prefix of
gain \(G_w\). The conditional bad probability is
at most \((2/3)B_*^2\sum_w G_w^2\) over integral
depth-eight prefixes. The reference is
nonperiodic, and its prefixes give distinct actual
odd sources \(v\) with \(U^8(v)=71\). For those
beyond the finite search limit \(L=200000\), use
\(G_w\le 71/v\) and the reciprocal-square odd
tail bound \(1/(2(L-1))\).

The finite exact replay checks 100,000 odd
sources through this limit and finds 324
depth-eight approaches. The weighted partial
bound is \(5086120005/8589934592\), and the tail
bound is \(82591744/3936580317\). Their sum is
less than \(5/8\). Thus the stated shape holds
on a subset of Haar mass at least
\((3/8)3^{-8}\). Equation (2) gives the atom
above by multiplying this mass by
\((1/2)(13/256)\), since no negative atom can
occur at a dyadic log width. The finite
shape and bounded-source proofs are checked
with integer and rational arithmetic. The
embedding and curvature transfer are written
proofs.
[Exact root-71 replay](verification/check_octave_atom_71.py)

## A charge identity at saturation

The pointwise stationary saturation proof already
uses nonempty words with gain at most one.
Such a gain cannot equal one. Their leaf multipliers
are therefore all strictly greater than one,
which proves that the unlimited right-only
optimum is \(\varphi(r)/\alpha_*\ge1\) almost
everywhere. Hence \(C_r(\infty)=0\).
When \(A(r)\) is finite, the inner integral of
(1) tends to zero and is bounded by \(\ln(3/2)\).
On \(A(r)=\infty\) the integral increases to
\(\int_0^\infty C_r(u)\,du\). The overall
saturation identity simplifies to
\[
 \frac{d}{\alpha_*}
 =\int_{\{A=\infty\}}\int_0^\infty
                        C_r(u)\,du\,d\lambda_3(r).
\]
The conditional survival \(C_r(u)\) represents a
random threshold \(B_r\) supported on the larger
candidate displacements. Its distribution is
\(\mu_r\), now of mass one. For a fixed root,
the inner integral in (1) is equivalently the
conditional expectation of
\[
       t-(t-A)_+-(t-B_r)_++(t-A-B_r)_+ .
\]
This is the same interval-length expression
as for unweighted band sinks, with the
larger-side optimum determining \(B_r\).
This identity concerns the raw weight \(1/a_w\).
It uses its strict preference of every smaller
candidate to the root in the charge calculation.
An arbitrary trace payoff need not have that
preference.
[Pointwise stationary saturation, proof of (1)](SATURATED_SINK_LAW_EN.md) ·
[Raw band-sink interval-length identity](../adversarial/BAND_SINK_OVERSHOOT_EN.md)

## A fixed ordinary cap

Fix \(b>1\), put \(T=\ln b\), and consider
\(F_b(t)=K(e^t;b)\) for \(0<t<T\).
Write \(s=\ln z\) for a scaled band root.
At a fixed ternary unit root, consider the
finitely many legal proper words with
\(a_w\le e^T\). Let
\(L_w=\max(0,\max_{w'\preceq w}\ln a_{w'})\).
A backwards word satisfies the cap when
\(s<T-L_w\), while its lower height constraint
is \(s\ge-\ln a_w\).

Partition \([0,T]\) at all of these two types
of boundary in range. On the interior of
each cell \(I\), its lower-height and backwards
cap conditions determine a fixed competitor
set. A competitor with \(a_w<1\) again sets
the charge to zero for every \(t>s\).
On the other cells let \(C_{r,I}(u)\) be the
right-only charge with \(a_w\le e^u\) for the
fixed competitors. Extend it by zero at \(u<0\),
and set it identically zero on cells killed
by a left competitor. Its distributional
derivative is atomic with variation at most
two, including the possible jump at zero.

Let \(P_b(s)=\Pr(M\le T-s)\), where
\(M=\sup_{j\ge0}S_j\) for the fair log walk.
This maximum is attained at some finite clock
almost surely and has countable support.
Thus \(P_b\) is a pure-step monotone function.
The capped backward-charge formula is
\[
 F_b(t)=\frac12\int_{\mathbb Z_3^\times}
       \sum_I[(\mathbf1_I P_b)*C_{r,I}](t)\,d\lambda_3(r)
       \qquad(0<t<T).
\]
Each factor \(\mathbf1_I P_b\) has an atomic
derivative of variation at most two. The
second derivative of each convolution is
the convolution of these derivative measures.
It is again atomic with variation at most
four. The number of cells is bounded by
one plus twice the number of possible words,
whose Haar expectation is finite by the
same generation count. It follows that
the capped curvature has finite variation
and is purely atomic on \((0,T)\).
All its atoms lie in \(\mathcal S_0\cup(T+\mathcal
S_0)\), where
\(\mathcal S_0=\{m\ln3-n\ln2:m,n\in\mathbb Z\}\).
Indeed the cell endpoints and the cap-mask
jumps lie in those two additive translates.
The right-only competitor boundaries lie
in \(\mathcal S_0\).
[Capped backward charge](../CAPPED_CHARGE_EN.md)
