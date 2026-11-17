# One bounded ternary ball obstructs a separable inverse majorant

17 November 2026. Paper theorem developed with the coordinator and the
adversarial agent. Both independently checked the direct one-ball
connector used below. No new Lean verification is claimed.

## 1. Integer-domain hypothesis

Let `D` be a set of positive odd integers not divisible by three such that:

1. D is closed under every true unit inverse edge
   `I_e(n)=(2^e*n-1)/3`;
2. every finite ternary unit residue class has arbitrarily large
   representatives in D.

These properties hold for all positive odd units, and for any one full
positive odd unit predecessor basin of a supplied target, including the
basin of one. Nonperiodicity is not required. For the second property,
choose `e>=1` with `2^e*b=1 mod3` for the odd unit target b.
The integers

`r_j=(2^e*b*4^j-1)/3`, `j>=1`,

are positive odd predecessors of b. The elementary identity
`nu3(4^h-1)=1+nu3(h)` gives
`nu3(r_(j+h)-r_j)=nu3(h)`. Hence the values run through every residue
modulo `3^K` as j runs through a complete class modulo `3^K`.
Increasing j by multiples of `3^K` preserves that residue and makes its
real height unbounded. Select unit residue classes to obtain points of D.

Let `phi:D -> (0,infinity)` be any finite positive function. Suppose
there is **one** ternary unit ball B, a congruence class modulo `3^K`
with `K>=1`, and constants

`0<m<=M<infinity`, such that `m<=phi(n)<=M` for every `n in D intersect B`.

The bounds are uniform over all integer domain points in this ball,
including arbitrarily large real heights. No extension of phi to a
ternary field, continuity, finite exceptional set, or control outside B
is assumed. Values may vary arbitrarily inside B within these bounds.

Let `W:D -> (0,infinity)` have fixed rational-affine scaling limits of
index alpha: for each fixed affine map `x=c*n+d` with `c>0`, along the
indicated actual positive integral classes with `n -> infinity`,

`W(x)/W(n) -> c^alpha`.

Only the actual inverse maps and their fixed finite compositions used
below are needed. The usual `(n+1)^alpha * log(n+3)^beta` factors satisfy
this for all real alpha,beta. Put `H(n)=W(n)*phi(n)`.

Write `KH<=qH` for the actual unit inverse operator with gains `3/2^e`,
requiring the inequality for every finite parent subsum. The value q is
one finite real constant for the whole domain.

## 2. Theorem

Under these hypotheses:

- if `alpha<1`, then `q >= (3/2)^(1-alpha)>1`;
- if `alpha>=1`, no finite uniform q is possible.

Consequently, any inverse-superharmonic weight of this separable form
must have no ball B with the displayed two-sided bounds. In every
nonempty ternary unit ball its profile must have infimum zero or
supremum infinity, or both.

For one fixed profile and its chosen ball/bounds, there is also a gap
`q_phi>1` uniform over all height indices and factors satisfying the
scaling hypothesis. This constant depends on that ball and its local
bounds; an exceptional-set-only constant is not asserted here.

## 3. An expanding return word to any unit ball

The rational units

`a_e=-1/2^(e-1)`, `e>=2`,

are dense in the ternary units: 2 generates the unit group modulo every
power of three, and multiplication by minus two and inversion permute
that group. Choose one fixed e with `a_e in B`, and a positive odd unit
integer representative c of B.

For each `L>=K`, put

`Omega_L=3^(L+1)/2^(L+e)=(3/2)^L*(3/2^e)`,
`Y0=Omega_L*(c+1)+a_e`.

All these rational numbers have denominator prime to three.
Since `nu3(Omega_L)=L+1`, the rational unit centre Y0 lies in B.
The affine identity for the forward word consisting of L ones and e is

`Y=Omega_L*(v+1)+a_e`.

This identity is initially just rational centre geometry; no claim is
made that the chosen integer c has those actual binary valuations.

Use the density hypothesis to choose arbitrarily large actual integer
**targets** `Y in D` with

`Y=Y0 mod3^(L+1+K)`.

Starting from Y, take one inverse exponent e and then L inverse
exponents one, ending at v. The rational centre path starts at Y0,
then visits

`c_i=-1+(3/2)^(L-i)*(c+1)`, `0<=i<=L`,

ending at `c_L=c`. Every centre before the last has
`nu3(c_i+1)>=L-i>=1` and is therefore a unit congruent to minus one
modulo three. The final centre is a unit because c lies in B. Each
centre inverse is ternarily integral. Notice that the final source may
have `nu3(v+1)=0`; its unit property comes from B, so a ball in class one
modulo three is allowed without an extra exponent-three tail.

At each inverse the difference from its centre loses one ternary digit.
Starting at precision `L+1+K`, induction keeps every actual predecessor
integral and a unit, and gives `v=c mod3^K`. Oddness of each actual
integer target makes every integral predecessor odd with the displayed
exponent exact. Positive sufficiently large targets give positive
predecessors. Inverse closure puts the entire path in D, including when
D is a single supplied basin. There is no independent binary CRT
condition imposed on a basin source.

Both actual endpoints Y and v are in B, with the same profile bounds
for every L. Positivity of a parent contribution forces q>0. Compose the
`L+1` single-edge inequalities **before** taking any limit:

`q^(L+1)*H(Y) >= Omega_L*H(v)`.

Apply `phi(Y)<=M` and `phi(v)>=m`. The full inverse composition has
positive affine slope `1/Omega_L`. Let Y tend to infinity with L fixed.
For `t=1-alpha`, the height scaling limit yields

`q^(L+1)*M >= m*Omega_L^t`.

Only now let L grow. Taking `(L+1)`-st roots removes all fixed positive
factors and gives `q >= (3/2)^t`. This is strictly greater than one for
alpha<1. No simultaneous real/ternary continuity limit is used, and no
common real cutoff over all L is required.

### Height-free corollary

When W=1, the construction already gives
`q^(L+1)*M>=m*Omega_L` at the actual finite integer endpoints. No
Archimedean scaling hypothesis or height limit is needed. Consequently,
any positive finite h on D with `Kh<=q h` and `q<3/2` has zero infimum
or infinite supremum in every ternary unit ball. The critical numerical
threshold is only a necessary bound here; no attainment or optimality
is asserted. In particular a globally positive floor at q=1 forces h
to be unbounded in each such ball.

## 4. A fixed-point row inside the same ball

The rational affine fixed points

`b_e=1/(2^e-3)`, `e>=2`,

are also dense in the ternary units. Indeed powers of 2 exhaust each
finite unit group, and `u -> 1/(u-3)` permutes that group. Choose e0 with
`b=b_e0 in B`. Take an even positive P with
`2^P=1 mod3^(K+1)`; for example `P=2*3^K` works.

Choose arbitrarily large targets `n in D` with `n=b mod3^(K+1)`.
For j>=0 set `e_j=e0+P*j`. The true parent `x_j=I_(e_j)(n)` satisfies

`x_j-b=[2^e_j*(n-b)+(2^e_j-2^e0)*b]/3`.

Both numerator terms are divisible by `3^(K+1)`, so the parent remains
in B. It is a positive odd unit actual parent and stays in D. Different
j give distinct parents.

Fix J and use only the first J parents in the finite sum. Apply the
upper profile bound at the target and lower bound at each parent, then
take target height to infinity with J fixed:

`q >= (m/M)*sum_(j=0..J-1) (3/2^(e0+P*j))^(1-alpha)`.

For alpha>=1 each summand is at least one. Thus `q>=(m/M)*J` for
arbitrary J, contradicting finite q. No infinite parent sum was
interchanged with a limit. For this index range, one bounded ball
prevents any finite majorant, not merely q<=1.

## 5. Uniform gap and concrete corollaries

For `t=1-alpha>0`, the same finite rows followed by the ordinary
nonnegative geometric limit give

`q >= eta*(3/2^e0)^t/(1-2^(-P*t))`, `eta=m/M>0`.

This right side strictly decreases from infinity to zero as t increases,
while `(3/2)^t` strictly increases from one to infinity. Their unique
crossing has value `q_phi>1`. The choices e0,P,eta were fixed by B and
its profile bounds before the height index was chosen. This proves a
profile-dependent gap without claiming an optimum.

Every positive finite function of finitely many rational ternary-anchor
valuations has a ball on which all its coordinates, and therefore its
value, are constant: choose a rational unit centre outside the finitely
many anchors and shrink the ball. This recovers the qualitative
finite-anchor theorem. Its anchor-only gap uses stronger exact local
constancy and is not replaced by a uniformity claim here.

The one-ball hypothesis also follows from local two-sided bounds at all
but finitely many rational unit centres, or from a positive profile
continuous at even one ternary unit point. A positive function continuous
away from finitely many exceptional points is a special case. Only
bounds on integer points of D are consumed; no p-adic extension is
required by the theorem itself.

An inverse-superharmonic profile with the fixed-index height factor must
instead have zero infimum or unbounded supremum on every unit ball.
For alpha>=1 the same necessary irregularity holds for any finite q.
This does not exclude unrestricted positive weights. The explicit
hitting-depth examples have infimum zero in every ternary unit class,
as proved in `B_NONPERIODIC_DOMAIN_WITNESSES_EN.md`: first choose actual
ancestors of arbitrarily large first depth, then use the elementary
one-step modular lift to place the next ancestor in any prescribed
class. For the known basin of one, the nonperiodic ancestor
`13 -> 5 -> 1` gives the same construction with a fixed depth offset.
Those positive controls therefore escape the one-ball lower-floor
hypothesis for a proved reason, rather than merely lacking an asserted
comparison bound.

## 6. Literature and verification boundary

`C_FINITE_ANCHOR_PRIOR_REVIEW_EN.md` gives the exact primary comparisons.
Nashida revision-r3 Theorem5.5 first step already uses finite-centre
forward-image closure/escape; Theorem5.2/Corollary9.1 exclude finite linear
valuation forward ranks with bounded corrections and stages. Those
mechanisms and positive-kernel pressure are precedents. The present
integer-ball bounds, arbitrary positive profile, true inverse sum,
fixed-index height limits and target-first basin construction have
different hypotheses and conclusions. No equivalent complete statement
was located in the primary portions read; no exhaustive priority or
all-arithmetic-weights no-go is asserted.

Classical positive subinvariant-vector path domination is also explicit
in David Vere-Jones, *Ergodic properties of nonnegative matrices I*,
Pacific Journal of Mathematics 22(2), 361--386 (1967),
[Lemma4.1 and its proof](https://msp.org/pjm/1967/22-2/pjm-v22-n2-p19-p.pdf),
with the convergence-parameter consequences summarized in Theorem4.1.
Those passages were read. The paper assumes irreducibility; no such
convergence-parameter theorem is imported for the present integer graph.
Weighted-path pressure is the established method, while the exact
expanding returns to each actual ternary ball and the resulting local
regularity restriction are the specific arithmetic interface here.

For the particular canonical trace, prior inverse-path oscillation and
near-minus-one tail spikes in Weaver12 Sections10--11 must also be
distinguished from the arbitrary-profile statement. The exact conditional
corollary and actual external normalization are checked separately in
`C_CANONICAL_TRACE_LOCAL_REGULARITY_EN.md`.

More precisely, Weaver12 Theorem9 uses the canonical trace, its uniform
floor and a Cesaro selection identity to establish almost-sure inverse
word recurrence and unbounded profile peaks. Its proof already turns
long inverse-one runs into peaks by harmonicity and the global floor.
Corollary10 uses that trace comparison to produce near-minus-one parent
spikes with growing bridge exponents at a fixed supplied root. Neither
read statement covers arbitrary finite q, one local comparison ball
without a global floor, or the fixed-index height family. The iterative
peak mechanism is nevertheless an explicit antecedent. The supported
contribution here is a narrow local-regularity/quantifier formulation,
not a new general oscillation or pressure theory. Canonical-trace
irregularity consequences are attributed calibration, not a priority claim.

This is a paper proof. The standalone radial sequence and coded-cylinder
checks do not formalize it. It invokes no external atom floor,
reciprocal lower-density premise, random-orbit model, or claim that all
positive integers converge.
