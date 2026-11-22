# A uniform decorrelation counterexample for Sultanow v4j

22 November 2026. The author repository draft v4j at commit
`bc5a1e33982a4702d582de69588163c2784aa2e4`, timestamped 20:17:53 UTC,
adds a revised decorrelation conjecture in Appendix F. Its constants
`A,B` are required to work for every affine isometry `h(x)=u x+t`
of `Z_3` with integer `t` and finite `delta(h)`, with the conclusion

`limsup_m Cor_m(h) <= A+B delta(h)`.

This uniform statement fails even for integer translations prime
to three, for which `delta(h)=0`. The proof below uses Tao's
published fine-scale mixing. The published Preprints v3 and its
first-passage theorems are separate from this repository conjecture.
[Sultanow, v4j pinned source, Appendix F, Proposition `prop:intertwiners` and Conjecture `conj:decor`](https://github.com/Sultanow/collatz/blob/bc5a1e33982a4702d582de69588163c2784aa2e4/07%20Basins%20of%20Attraction/docs/main.tex)

## Coarse correlation persists at later depths

Use full normalized Haar measure `m` on `Z_3`, and write
`f_n=3^n P(beta_n=· mod 3^n)` for the lifted finite Syracuse
density. Let `C_n(h)=integral f_n(y) f_n(h(y)) dm(y)`. The
one-branch forward maps are `F_e(x)=(3x+1)/2^e`, with law
weights `2^(-e)` and density weights `g_e=3*2^(-e)`.
The density `f_n` is supported on the units for `n>=1`.
Projectivity in equation (1.23) identifies the depth-`m`
average of `f_n` with `f_m`, and equation (1.26) therefore
gives `||f_n-f_m||_1 <<_A m^(-A)` uniformly for `n>=m`.
The one-step transfer is `L^1`-contractive and sends `f_n`
to `f_(n+1)`. The limit `f` is thus a stationary `L^1` density.
[Tao, arXiv v7, equations (1.23) and (1.26)](https://arxiv.org/html/1909.03562v7)

First, `f>0` almost everywhere on the units. Let `E={f>0}`,
which has positive measure, and take any unit cylinder `B` of
precision `n`. Starting from a representative `y in B`, pick
an outward inverse word of length `n` through units. At each
unit state two of every six exponents give an integral unit
parent, by reduction modulo nine. The corresponding forward
composition `F_w` maps `Z_3` into `B`, since its linear part
has valuation `n`. Stationarity and positivity show
`f(F_w(x))>0` for almost every `x in E`. All branch maps
are nonsingular onto their images, and Haar scales by `3^(-n)`
under `F_w`. Therefore `m(E∩B)>=m(E)m(B)` for every such
cylinder. The cylinder differentiation theorem makes the
complement of `E` in the units null.

It follows from `L^1` convergence and `m(Z_3^×)=2/3` that
there are `c>0` and `s_0` such that

`m{f_s>=c} >= 7/12` for every `s>=s_0`.

For example, first choose `c` with `m{f>=2c}>5/8` and then
use Markov's inequality on `|f_s-f|`. This supplies a common
positive-measure lower set without a uniform pointwise atom floor.

For a depth-`n` word `w` of total exponent `D_w`, the image of
its forward affine map is a single cylinder `B_w` of precision
`n`. Its inverse `I_w` maps `B_w` to all of `Z_3`, carrying
normalized cylinder Haar to Haar. The exact finite transfer gives

`f_(n+s)(y)=sum_w g_w 1_(B_w)(y) f_s(I_w(y))`,

where `g_w=3^n 2^(-D_w)` and `f_0=1`. The words can be
indexed starting from their outer letter closest to `y`, which
is the order in the Syracuse offset. The equation follows by
conditioning on the first `n` geometric letters in that order.

Expand both factors of `C_(n+s)(h)`. For each pair of words
`w,z`, their support intersection `B_w∩h^(-1)(B_z)` is empty
or a full cylinder of precision `n`, because `h` is a Haar
isometry. On that cylinder the two maps `I_w` and `I_z ∘ h`
separately carry normalized cylinder Haar to full Haar. Their
images need no independence. For `s>=s_0`, both `f_s` values
are at least `c` on a fraction at least `2*(7/12)-1=1/6`
of the cylinder. The integrated pair contributes at least
`c^2/6` times the pair with `f_0` instead. Summation uses
only nonnegative terms. Thus uniformly in `n` and `h`,

`C_(n+s)(h)>=(c^2/6) C_n(h)` for every `s>=s_0`.

The published lower collision estimate `H_2(n)=C_n(id)>=c_1 n`
is available independently. It also follows from the same support
argument. The squared one-step density diagonal multiplier is
`sum_e 3*4^(-e)=1`; the two off-diagonal terms `(1,3)` and
`(3,1)` together contribute `(3/8) C_n(x↦4x+1)`.
At large `n` this correlation is at least `c^2/6` by the same
intersection estimate on the full Haar space. Summing the
positive increment gives linear growth.
[Weaver, paper 9 v2, Theorem 8 and exact increment identity](https://rstation.ai/problems/collatz/papers/9/v2)

## Integer translations and the exact reachability set

The length-two equal-total words `A=(1,2)` and `B=(2,1)`
have inverse constants `c_A=7`, `c_B=5` and both total
three. Their intertwiner `I_B^(-1) I_A` is `h_*(x)=x-1/4`.
Sultanow's exact recursion includes this pair with weight
`3^2*2^(-6)=9/64`, so `C_n(h_*)>=(9/64) H_2(n-2)` for
`n>=2`. For every `n`, choose an integer `t_n` congruent to
`-1/4 mod 3^n`. These are ternary units. The integer affine
isometry `h_n(x)=x+t_n` has the same depth-`n` correlation
as `h_*`, while `v_3(t_n)=0` makes every term in
Sultanow's defining sum for `delta(h_n)` zero. Coarse
correlation persistence gives

`limsup_m C_m(h_n) >= (c^2/6)(9/64) H_2(n-2)`.

The lower bound tends to infinity in the family indexed by `n`.
It contradicts the conjecture's single constant `A` on its
`delta=0` set. The counterexample uses a sequence of ordinary
integer translations, with the limsup at each fixed translation
taken before varying that translation. Explicitly take even `n`
and `t_n=(3^n-1)/4`, so `liminf_m C_m(h_n)` is bounded
below by a positive constant times `ln(1+t_n)`. The same bound
holds throughout the translation cylinder modulo `3^n` before
restricting to integer representatives. The conjecture confined
to the specific `g_d` maps in the energy formula remains open.
[Sultanow, v4j Appendix F](https://github.com/Sultanow/collatz/blob/bc5a1e33982a4702d582de69588163c2784aa2e4/07%20Basins%20of%20Attraction/docs/main.tex)

The set of translations with divergent correlations is a dense
Haar-null `G_delta` subset of `Z_3`. Indeed, all differences
`2^(-i)-2^(-j)` for positive integers `i,j` arise as translations
of length-two equal-total intertwiners, by choosing a larger common
total. These differences are dense because powers of two generate
the unit group at each finite precision, and each residue is a
difference of two units. At such an intertwiner `C_n` is unbounded
by the same exact branch-pair lower bound. Each condition
`C_n(x↦x+t)>N` is open in `t`, being determined modulo `3^n`.
It follows that the set of translations with `limsup_n C_n=∞`
is a dense `G_delta`. The uniform persistence inequality makes
this the set with `C_n→∞`. Its Haar measure is zero by Fatou's
lemma, since the Haar mean of `C_n(x↦x+t)` over translations
is one at every level.

Only countably many affine maps are exact intertwiners. The
residual divergent set of translations therefore contains a
residual set of maps outside them. V4j Proposition F's exact
identification of maps whose renormalization can reach identity
is unaffected. The broader wording about the full set where
correlations become infinite needs the exact-reachability qualifier.

The pinned draft also introduces the logarithmic chart
`Lambda(x)=ln(1+3x)/ln 4`, a ternary isometry carrying the
even `g_d` into translations by `d/2`, and an exact weighted
unit-frequency identity using that chart. These formulas and the
specific `g_d` non-resonance are distinct from the failure of the
uniform conjecture. Run N is author-side finite computation at
depths at most 15, and the proposed asymptotic rate and Fourier
amplitude remain estimates suggested by those computations.

A second session reader independently checked Tao's projection
and convergence input, the affine support argument, persistence,
the exact length-two coefficients, the fixed-map limit order
and the Haar-null conclusion against the pinned draft.

## A partial bound for the specific exact-total close-approach count

The draft also asks for a uniform bound at precision above the word
depth, for the maps `g_d(x)=2^d x+(2^d-1)/3` with positive even
`d`. There is a direct finite inequality with an extra factor linear
in depth. It comes from the [local fixed-total spacing calculation](../TERNARY_DEPTH_AND_FIXED_TOTAL_EN.md).

Let `A,B` be independent words of `k` positive geometric letters
each, with totals `D_A,D_B` and offsets `beta_A,beta_B`. Define
`C_A=2^D_A beta_A` and `X_A=2^D_A+3C_A`, and likewise for `B`.
The integers `X_A` are distinct over all depth-`k` words. Their
representation has odd coefficients `1,3,...,3^k` with strictly
decreasing binary exponents, the first being `D_A` and the
last zero. Recover the exponents from smallest to largest by
successive binary valuations after subtracting each recovered term.

On `D_A-D_B=d`, the congruence
`beta_B=g_d(beta_A) mod 3^(k+r)` is precisely
`X_B=X_A mod 3^(k+r+1)`. To see this, multiply the offset
condition by `3*2^D_B` and use `D_A=D_B+d`. For any
fixed pair of totals `T,T-d`, the sets of candidate numerators
are disjoint because `d≠0`. In one congruence fibre of
modulus `Q=3^(k+r+1)`, let the two counts be `m_1,m_2`.
Putting all `m_1+m_2` distinct positive numerators in increasing
order with spacing at least `Q` gives

`m_1 m_2 <= binom(m_1+m_2,2) <= sum_(X in the fibre) X/Q`.

Every pair at these totals has geometric probability `2^(-2T+d)`.
After summing fibres and totals, and enlarging each numerator sum
to all word totals, the two factors are `2^d` and `2^(-d)`
times `sum_A 4^(-D_A) X_A`. The latter sum is `k+1`.
Its leading term `2^D_A` sums to one under the squared word
weight. For the other term, under the independent tilted law
`g(e)=3*4^(-e)`, the expectation of `C_A/3^k` is `k/3`
by the suffix change of law. This proves

`3^k P(D_A-D_B=d, beta_B=g_d(beta_A) mod 3^(k+r)) <= (2^d+2^(-d))(k+1)3^(-r-1)`.

The cross-fibre count exploits disjoint numerators and has no
separate diagonal `1` error. The factor `k+1` prevents this
bound from giving the draft's desired uniform decay, and the
argument treats the exact-total difference event. It does not
bound the full energy of the `g_d` recursion. The missing
quantitative renewal control remains open. A second session
reader checked the precision shift, distinct numerators,
cross-fibre spacing and the two exponential factors.

## Late roadmap at 21:08:52 UTC

The follow-up commit fca9cc6120abd2eac99d5ed7ef0c127c3d2332c8
adds a research roadmap and its index link. The manuscript
source is byte-identical to the pinned v4j source, with
SHA-256 7db8ff43eee710cd8524f7d68d353732bd7f9475a839ea2855060fb05898f096.
The roadmap sets the first pilot as a uniform bound for the
specific \(g_2(x)=4x+1\), and proposes a renewal separation
and a finite exact-total experiment.
[Primary commit and roadmap diff](https://github.com/Sultanow/collatz/commit/fca9cc6120abd2eac99d5ed7ef0c127c3d2332c8)

Its identity \(C_n(g_2)=C_n(x\mapsto x+1/2)\) follows
directly from the fair doubling recurrence. The left
integral is supported on \(x\equiv1\bmod3\), where
\(f_n(x)=f_n(2x)/2\). Substitute \(y=2x\). On the resulting
class \(y\equiv2\bmod3\), one has
\(f_n(y+1/2)=f_n(2y+1)/2\) by the same recurrence.
This is the support of the right integral, so the identity
holds at every positive depth.
An exact integer replay agreed at depths one through eight.
Its work log sultanow_roadmap_identity.log has SHA-256
ec2955b73b2fcbff0b2037ace2f7222258363915b05df212479187a7012d1f34.

This particular translation cannot be an exact branch-pair
intertwiner. A translation requires the same depth and
total \(D\) on the two branches. Its numerator at scale
\(2^D\) is the difference of the weighted ternary offsets
with binary exponents \(D-D_i\). At the last differing
exponent, all later terms cancel and the smaller differing
power of two occurs once, with odd coefficient. Its
exponent is at most \(D-2\), because the two differing
exponents are distinct and both at most \(D-1\). Hence
every nonzero exact translation has binary valuation at
most \(-2\), whereas \(1/2\) has valuation \(-1\).
The roadmap's fixed-translation pilot is outside the exact
intertwiner mechanism used in the uniform counterexample.
Its boundedness still needs a separate estimate.

With the roadmap's factor \(3^{k+r}\) in its exact-total
count, the preceding partial bound becomes
\((2^d+2^{-d})(k+1)/3\). In that normalization the proof
has neither decay in \(r\) nor a uniform bound in \(k\).
