# Post-v7: coded inverse catalogues and local bounds for inverse weights

Research continuation, 17 November 2026. This is an unpublished local working
note. The session ran from 13:22:53 UTC to 16:22:54 UTC (180 minutes, 1 seconds measured wall time), with the coordinator and three actual collaborating agents.
Published versions v1-v7 are unchanged. The proofs below are mathematical
paper arguments unless a precise Lean declaration is named. They do not
prove the Collatz conjecture or construct the missing lower mass.

## 1. The question inherited from v7

On positive odd integers let `S(x)=(3x+1)/2^a(x)`, with `a(x)=nu_2(3x+1)`.
A unit is a positive odd integer not divisible by 3. For an actual word `w`,
write `A(w)=sum(w)`, `ell(w)=len(w)` and `Omega(w)=3^ell(w)/2^A(w)`.
Its affine constant satisfies `C_empty=0`, `C_(wa)=3C_w+2^A(w)`, so

`2^A(w)*endpoint=3^ell(w)*source+C_w`.

The word is exact, including its final odd state; an affine equality over
the rationals alone is not an arrival certificate.

For a finite actual unit path `n_0=b,...,n_J` with distinct states, v7 gives

`n_j=b*Omega_j*P_j`, with `1<=P_j<=P0=exp(27)`.

The conditional off-path budget in v7 additionally assumes a lower
logarithmic predecessor-density input. A sufficient route to contradict it
would construct first arrivals through different last parents, with inverse-prefix-free
finite families at each target and total
relative gain `Gamma_w=Omega(w)/Omega_j` unbounded as the finite catalogue
grows. The new results delimit constructions that cannot achieve that
unbounded-total objective. Summability alone does not exclude every single
finite certificate exceeding some separate alpha-dependent threshold; those
constants have not been compared.

## 2. A genuine first-order obstruction at arbitrary inverse depth

Fix a finite dictionary `D` of nonempty positive-exponent words. A piece is
one arbitrary positive exponent or a power `q^t`, with `q in D,t>=1`.
Let `comp_D(w)` be the minimum number of such pieces describing `w`.

**Theorem A, fixed budget.** Fix `D` and `s>=0`. In every finite actual
injective observed unit path, take finite sets of distinct nonempty actual
words from unit sources to `n_j`, `1<=j<=J`. Require each word to be a first
arrival of positive length, with no earlier occurrence of its target
including at time zero, and its last parent to differ from `n_(j-1)`.
If `comp_D(w)<=s`, then

`sum_j sum_w Gamma_w <= C_(D,s)*b*exp(27)`,

with a finite constant independent of the path, all source sizes, word
lengths, exponent totals and selected catalogue sizes. Inverse prefix freedom
is unnecessary for this upper obstruction. For an infinite injective orbit,
first arrival is automatic and the same conclusion has a smaller constant.

**Theorem A, growing budget.** Fix `D`, and fix a source-band cutoff `M0`
before selecting the finite path and catalogues. Put `M(v)=floor(log2(v))`.
The same uniform finite-mass conclusion holds if, for `M(v)>=M0`,

`comp_D(w) <= (4/9)*sqrt(M(v))`.

The constant may depend on `D,M0`. This is the stronger paper variant using
an attributed elementary recursive packing estimate combined with the
complete rational valuation-row certificate. The earlier depth14 version
gives `sqrt(M(v))/3`. A version with `sqrt(M(v))/4` uses the explicit depth23 occupation estimate whose core was
checked in Lean during this session. No S-unit, density or mixing theorem
is needed for either elementary proof.

### Proof ingredients and the complete logical chain

1. **Finite source multiplicity.** From a fixed source, selected first
   arrivals at indices `j<k` must occur in reverse time order; otherwise the
   later one uses the observed last parent. Three selected indices then
   force a repeated state before the first arrival at the earliest-index
   target. Thus a physical source occurs at most twice. On an infinite
   injective observed orbit, it occurs at most once. The complete generic
   deterministic finite lemma is checked as
   `PostV7.FirstArrivalMultiplicity.card_off_first_arrivals_le_two`.

2. **Shallow words are summable without source injectivity.** The exact unit
   inverse rows, split by parent modulo 3, have components
   `(16,4),(32,8),(1,16),(8,2),(4,1),(2,32)`, all divided by21, for targets
   modulo 9 equal to 1,2,4,5,7,8. The weight `h=1` in class 1 modulo 3 and `h=2`
   in class 2 gives `Kh<=(11/7)h`. A finite prefix-tree argument gives
   `sum Omega<=2*(11/7)^L` for inverse-prefix-free words of depth at most L,
   and `<(11/2)*(11/7)^L` for arbitrary sets of distinct words at those
   depths. This counts complete legal inverse rows, including arbitrarily
   large exponents.

   V7's finite band estimate gives
   `sum_(shortcut states x) (51/50)^floor(log2(x))/x <3608`.
   This new discounted extension is checked in
   `CollatzShadowing.PostV7.finite_orbit_discounted_reciprocal_sum_lt`.
   Since `11/7<(51/50)^23`, all words of depth at most
   `floor(log2(n_j)/23)` have total relative mass `<19844*b*P0`.
   Valbuena's pinned public source/preprint packing argument strengthens
   the paper cutoff to `floor(log2(n_j)/14)`. Its proof and attribution are
   reproduced and audited in the depth14 note. Its uniform constant is not
   numerically evaluated here. Combining the same attributed packing proof
   with the exact radial row majorant `Q=59978/38325` strengthens the
   integer cutoff further to depth13. Exact witnesses are
   `theta=94/149`, `beta=19/20`, `rho=59/57`; the complete integer
   comparisons and a finite coefficient replay are in
   `DEPTH13_AND_GROWING_BUDGET_EN.md`.

3. **Periodic pieces have a source-height clock.** For a dictionary word
   with length `k`, total `a`, constant `C`, and `Delta=2^a-3^k`, an actual
   power from `x` to `y` satisfies
   `2^(at)*(Delta*y-C)=3^(kt)*(Delta*x-C)`.
   The residual at x is nonzero: otherwise an actual copy returns to x,
   contradicting first arrival later. Hence
   `at<=log2(x+1)+c_D`. A free exponent satisfies the same bound. Iterating
   shifted-height growth over pieces gives a position-specific parameter
   bound `(5/3)^i*(M+1+c_D)` at piece position i. The earlier checked clock is a valid weaker bound; the final refinement is proved in `FINAL_PRECISION_REFINEMENT_EN.md`.

4. **The word count is small compared with exact source precision.** At
   mosts pieces in source bandM have at most
   `s*[C_D*(M+1)]^s*2^floor(3*s^2/8)` descriptions. This overcounts physical
   words, which is harmless. Split words at `d*ell<=N`, with
   `N=floor(log2(n_j))`, taking `d=23`, `14` or `13`. For a deep word, its exact affine
   equation, retaining `3^ell>=2^ell`, implies `M<d*A`. The final odd bit therefore puts its
   source in one residue class modulo
   `2^(floor(M/d)+2)`.

   Including the essential `+1` in the count of a residue class in a finite
   interval, the deep sources have a summable harmonic bound whenever
   `s<=kappa*sqrt(M)` and `3*kappa^2/8<1/d`. For d13, kappa4/9 has strict margin1/351. This strengthens the earlier valid
   `1/4`, `1/3` and `3/8` constants. Finitely many exceptional source bands are
   harmless because a physical source is used at most twice.

5. **Pay the actual mass, once or twice per source.** Every selected word
   has `Gamma_w=b*P_j/(v_w*P_w)<=b*P0/v_w`, since `P_w>=1`. The sparse
   deep-source harmonic sum pays its mass, with multiplicity at most two.
   Add the shallow budget. Every estimate is uniform over finite selections;
   bounded nonnegative sums give the infinite-orbit conclusion.

For fixed `s>=1`, fully explicit safe constants are available. These deliberately retain the earlier coarser clock and precision estimates. Put
`B=(2^s-1)*(c_D+1)` and `K=s*[(|D|+1)*B]^s`. With the depth23 input, one
may use

`C_(D,s)=19844+2*K*s!*2^(s-1)*(24^(s+1)+4)`

for finite observed paths, and replace the factor2 before K by1 for an
infinite injective path. The constants do not give a predecessor hitting-time
cutoff or an algorithm deciding whether an infinite orbit converges.

### Concrete consequences and limits

A fixed finite-alphabet deterministic automaton whose productive strongly
connected components are all simple **labelled** cycles accepts words with
at most `2N-1` such pieces, for a fixed finite dictionary andN productive
states. Its catalogues therefore have summable relative mass. The automaton
decomposition is classical; its use in this mass interface is the new
candidate deduction. Recurrently branching automata, including the mixed
language `{12,212}*`, remain outside the obstruction.

If any allocation has infinite total Gamma, then for every fixed D and every
fixed source cutoff V its mass must remain infinite on words simultaneously
aboveV, deeper than the shallow cutoff, and beyond the stated piece-complexity
cap, using the depth13 version for the displayed `4/9` budget. This is stronger than merely requiring infinitely many complex words.
It does not say those words are intrinsically nonperiodic: a newly chosen
long template absent fromD can also have large `comp_D`.

## 2b. A more general code-length obstruction

The source-cylinder argument has a broader form that does not require a
fixed dictionary or a periodic-piece clock. Fix one unconditional
prefix-free binary code for full exponent words, and write `L(w)` for
its code length. This binary prefix condition is separate from physical
inverse-path prefix-freeness. Fix an integer allowance `c>=0`.

**Coded catalogue theorem.** In a finite injective observed unit path,
select distinct actual nonempty inverse words at its targets. If each
selected deep word satisfies

`L(w)<=floor(log2(v_w))/13+c`,

its total deep relative mass is at most `(17/2)*2^c*b*exp(27)`. Add the
uniform depth13 shallow budget to pay the full catalogue. Using the
explicit depth23 input and the cap `L(w)<=floor(log2(v_w))/23`, the full
bound is `(39715/2)*b*exp(27)<19858*b*exp(27)`.

For this upper bound, alternative first arrival, different last parent
and physical inverse-prefix-freeness are unnecessary. Such guards remain
necessary when invoking the separate conditional v7 lower-allocation
interface. The coding theorem simply dominates a larger word family.

Here is the complete short reason. A fixed `(word,source)` determines its
endpoint, and so occurs at most once among distinct observed targets.
For a deep word in source band `M`, exactness forces one source class
modulo `2^(floor(M/p)+2)`, where `p=d`. Its source reciprocal contribution
is at most

`E_M=2^(-floor(M/p)-2)+2^(-M)`.

A code of length `L` can be selected only in bands starting at
`p*max(L-c,0)`. The full tail is at most

`((p+4)/2)*2^c*2^(-L)`.

Sum over the finite selected word set and use classical binary Kraft,
`sum 2^(-L)<=1`. This proves the deep bound; it counts incidences, so no
source-multiplicity factor is needed. All sums are nonnegative. The
proof, conditional-description version and exact guards are in
`agents/B_CODE_LENGTH_MASS_BARRIER_EN.md`.

The original, slightly weaker p=d+1 finite **deep** statement is checked as
`PostV7.CodedDeepGammaBudget.actual_deep_coded_gamma_budget`. It uses
actual recursive word matches and endpoints, actual observed first
arrival through the final displayed state, and injective nonempty binary
uniquely decodable full-word codes. It derives the exact source cylinders,
depth precision, progression rounding term, binary Kraft bound, observed
`exp(27)` inflation and `Gamma<=b*exp(27)/v` internally. No scalar mass
bound is supplied as a premise. The code-image condition covers the explicit
nonempty prefix encoder; its parsing/prefix-to-unique-decoding proof and
the addition of the separate shallow estimate remain paper bridges.

The improved p=d statement is checked as `PostV7.RefinedCodedDeepGamma.refined_actual_deep_coded_gamma_budget`; its source-bound acceptance is recorded in `agents/A_REFINED_CODED_DEEP_GAMMA_EN.md`; the complete paper derivation and the improved clock are in `FINAL_PRECISION_REFINEMENT_EN.md`.

The periodic-piece theorem is recovered by an explicit
unconditional code. It encodes the literal dictionary, source band,
piece count, piece types and bounded parameters. Its complete cost is
`floor(3*s^2/8)+s*log2(M+1)+O_D(s+log(M+1)+log(s+1))`, by the final shifted-height refinement.
The source band and dictionary are charged before applying Kraft; neither
is free advice. See `agents/A_PREFIX_FREE_TEMPLATE_ENCODING_EN.md`.
This also removes the source-multiplicity factor from controlled-band
fixed-piece estimates. The multiplicity theorem is still useful for
wholly unrestricted finite small-source exceptions.

For any fixed universal prefix machine, a legitimate nonsummable
off-spine allocation, retaining its original first-arrival and different-parent
guards when removing the finite-source pool, must retain infinite mass beyond every fixed cap
`K(w)<=M/13+c`, while also escaping the shallow and finite-source parts.
This is a statement about word descriptions relative to source height.
It is not randomness of the supplied orbit, a running-time bound, or
an obstruction to every computable construction. A changing dictionary
escapes only when its complete selected-word description exceeds the
cap; an uncharged target, index or lookup table invalidates the premise.
Generic Kraft/counting is classical. The candidate deduction is this
physical moving-target mass bound.

## 3. Local ternary regularity is already an obstruction

A further paper lemma needs no restricted formula for the weight. Let `D`
be inverse closed and have unbounded representatives of every finite unit
ternary class; any full supplied unit basin has these properties. If
`h>0`, `Kh<=q h`, and `h` is bounded above and away from zero on even one
ternary unit residue class, then `q>=3/2`. Thus for `q<3/2`, including
inverse-superharmonic `q=1`, every such class has infimum zero or supremum
infinity, or both. This special case requires no height-limit hypothesis. All bounds and
constants may depend arbitrarily on the same fixed supplied basin.

The exact arithmetic reason is a family of true return words `1^L e`
with both endpoints in any prescribed ternary unit ball and gains
`Omega_L=(3/2)^L*(3/2^e)`. Choose the exponent once so its negative anchor
`-1/2^(e-1)` lies in that ball, then choose actual targets first. A finite
ternary congruence reconstructs positive odd unit sources in the same
ball. The finite operator inequality gives
`q^(L+1) M>=m Omega_L`; let `L` grow. The last inverse-one source's unit
condition comes from the prescribed ball, including balls in class one
modulo three.

These chosen return targets test a uniform inverse inequality inside one
fixed basin. They do not give a nonsummable off-spine allocation at the
supplied moving targets. Indeed the words `1^L e` have fixed two-piece
descriptions, whose mass along such an observed spine is already bounded
by the structured/code obstruction. Constructed connector witnesses and
the missing useful lower allocation are different obligations.

More generally, if `h=W*phi`, with the explicit fixed-affine height limits
of real index `alpha`, one ball with `0<m<=phi<=M` forces
`q>=(3/2)^(1-alpha)` for `alpha<1`; for `alpha>=1`, no finite `q` is
possible. Dense rational fixed points supply arbitrarily many comparable
parents inside that same ball in the latter case. The profile need not
extend to a ternary field or be continuous anywhere. The full statement,
actual target-first proof and primary comparisons are in
`agents/C_RATIONAL_BALL_PROFILE_BARRIER_EN.md`.

This rules out height factors satisfying the stated fixed-affine scaling
limits times a positive function of finitely
many fixed ternary-anchor valuations. The explicit finite-anchor proof
also gives a gap above one depending only on that anchor set, uniformly
over its arbitrary positive profile; see
`FINITE_TERNARY_ANCHOR_BARRIER_EN.md`. General one-ball profiles have only
a profile-dependent uniform gap, with their local comparison bounds paid.

Positive-vector path pressure and negative-anchor expansion are classical;
Nashida's finite-centre escape and Weaver's canonical inverse oscillation
are close mechanisms. The candidate deduction is the quantified arbitrary-
profile, one-ball inverse-sum restriction, rather than a claim to new
oscillation theory. It does not exclude arbitrary positive arithmetic
weights with no local comparison bounds.

### A sharper quantitative theorem for one valuation

Let `Kh` be the extended nonnegative inverse sum with edge gains `3/2^e`, or
equivalently interpret `Kh<=qh` as a bound on every finite parent subsum.
This convention matters for unbounded proposed weights.

**Theorem B.** If `h(n)=F_(nu3(n+1))`, with every `F_k>0`, and `Kh<=qh`
pointwise on positive odd units, then `q>=131/84`. The same conclusion holds
on the nonperiodic unit domain, or within any one nonperiodic unit predecessor
basin. No a priori boundedness or uniform lower floor is required.

The bootstrap uses three true inverse edges. An exponent-two parent of
arbitrary phasek enters a phase-zero target, forcing
`F_k<=(4q/3)F_0`. Conversely, phasek targets have a phase-zero parent of gain
at least `3/32`, forcing `F_k>=3F_0/(32q)`. Thus the profile is automatically
bounded above and away from zero.

Let `m=inf F_k,H=sup F_k`. The exact row totals imply, unless q is already
larger than 34/21, that `F_0=m`. Near the ternary anchor minus one, remove the
exponent-one parent from the `34/21` row to get

`qF_k >= (3/2)F_(k-1)+(5/42)m` for `k>=2`.

The exponent-two return to a phase-zero target gives

`qm >= (3/4)F_k+(5/84)m` for `k>=1`.

The supremum consequences are
`(q-3/2)H >=(5/42)m` and
`(3/4)H <=(q-5/84)m`. EliminatingH yields
`q(q-131/84)>=0`, proving the bound. Three standalone Lean declarations
check the entire real-sequence bootstrap/infimum/supremum algebra from the
explicit edge and row premises. The actual operator and CRT-domain bridges
remain paper proofs.

A stronger paper argument retains six specified phase-one parent
contributions in those three rows. With `c=195/16384` and
`B=131/84-c/2=1069057/688128`, it proves

`q^2-B*q-585/32768>=0`, hence `q>=1.56498055274852...`.

The exact quadratic and the strict rational corollary `q>1.56498` have
three additional checked real-sequence roots, from the normalized bounded
profile and the three stronger row premises. The positivity bootstrap,
normalization and actual arithmetic rows remain separately identified.
The complete paper proof is in `VALUATION_WEIGHT_SHARPENING_EN.md`.

Neither lower bound is asserted optimal. A complete rational periodic-row
certificate gives a positive valuation profile with majorant below313/200;
the simpler two-class optimum11/7 is not optimal in this larger class.
A complete54-row capped3 certificate further gives a profile with
`q<1.564982`. Its general monotone-profile row-supremum formula and
independent complete finite table are in
`MONOTONE_VALUATION_ROW_SUPREMA_EN.md`. That auxiliary monotonicity
assumption is not imposed on the class-wide lower theorem.

A separate paper theorem excludes the broader separable ansatz
`h(n)=W(n)F_(nu3(n+1))`, wheneverW has the stated fixed-affine scaling limits
of real indexalpha. For alpha below1 a return edge and a long inverse-one
chain force `q>=(3/2)^(1-alpha)>1`. For alpha at least1, arbitrarily many
fixed phase-zero parents force any globalq to exceed every integer. In
particular no positive phase profile makes
`W(n)=(n+1)^alpha*[log(n+3)]^beta` inverse-superharmonic, for any realalpha,beta.
A same-phase parent family strengthens the conclusion uniformly across
all height indices: every possible finite majorant has
`q>=q_*=1.158093414...>8/7`, where `q_*` is defined by the unique root
`z>1` of `z^6-z^5-1=0` and `q_*=(3/2)^(log2(z))`. This optimizes two
specified necessary inequalities, not the full ansatz. The fixed-index
and uniform-margin proofs remain paper arguments.

The scope restriction is substantive. On one supplied nonperiodic basin,
`h_t(n)=t^(first hitting depth of b)` has `Kh_t<=(40t/21)h_t`, so arbitrary
positive functions can make the constant as small as desired. Their
vanishing floor exactly cancels that gain when translating weighted tree
bounds back to unweighted mass. This classical positive control is proved
in `HITTING_DEPTH_POSITIVE_CONTROLS_EN.md`.

These are not theorems about every forward rank or nonseparable two-path
potential. Their proof, limit order and scope are in the height-factor note.

## 4. What the first-exit work actually adds

The exact first-exit table for the v7 paired language is complete as local
algebra, including the previously parametric `11` classes. Two guarded
five-step merger gates were obtained:

`11181 <-> 34113`, and `11261 <-> 42113`,

from the pair `(x,x-2)`, with equal lengths and exponent totals and different
last parents. A minimum divergent unit seed must avoid the corresponding
mixed-prefix gates. Their mechanisms are classical. They are proper source
cylinders, do not force a supplied future, and locally contract, unlike v7's
long low-gap gate. Raw cylinder measures are not a fair hard-case improvement
comparison without the required earlier growth buffer.

The critical classes also contain explicit negative-anchor expansion families:

`b3=(2^(f+6)-43)/27`, with `f=34 or52 mod54`,

`b4=(2^(f+5)-35)/27`, with `f=16 or52 mod54`.

The original companions reach 1 in three odd steps, while all displayed
observed prefixes through `2*3^f-1` remain above their source and have
bounded exponents. The two subsequent tower-landing exponents are
`(2,v+2)`, with `v` unbounded.
Both observed paths reach `2*3^f-1`, and two more steps land exactly at

`Q_v(q)=(9^(2^v*q)-1)/2^(v+3)`,

`v=nu2(f+2)-1`, `q=(f+2)/2^(v+1)`.

Here `9|q`; the distinguished parameter `q=1` is not included. The old finite
parameter-residue universality survives the ternary guards. The checked
`TowerParameter` range is `v>=1`; `v=0` uses a separate paper LTE
argument. The old `TowerSuffix` theorem concerns a burst-end input,
not direct `Q_v(q)`. These uses must not be conflated. This locates
an existing research boundary and rules out repeating a uniform finite
forbidden-suffix filter there. It does not control a fixed parameter's
infinite future.

An arbitrary-source renewal calculation also jumps the complete
synchronized one-run in the critical `z=9u+8` class, retaining the inherited
companion. The `9u+4` class has a different short renewal. The next odd-part
and scaled positive/negative-anchor outputs remain uncontrolled; no
forced future or global cost payment follows. The exhaustive guarded tables
are in `agents/A_CRITICAL_F3_F4_RENEWAL_EN.md`.

A second counterfamily keeps the net endpoint growth bounded after full
forced contraction repayment while the original companion's affine denominator
grows without bound. Many bounded-size exits can also refill and spend the
height buffer. These refute uniform source-independent net-height debits.
Their sources vary. No family refutes an arbitrary source-dependent allowance:
the single-large-cost parameters are `O(log b)`. For the many-exit
construction, whether `r=O(log b_min(r))` holds for its least compatible
representatives is unresolved.
A further exact calculation proves that a linear initial allowance `5b`
pays every bounded-endpoint realization of the many-exit family; selected
CRT representatives have cost of order `log b`. These
families do not refute arbitrary `b`-dependent budgets, `O_b(log j)` claims,
or all global potentials.

## 5. Status, originality and the next obligation

The best new candidate is the moving-target first-order mass obstruction,
now in its unconditional prefix-code form, with the growing periodic-piece
and finite first-arrival versions as explicit applications. Exact
cylinders, periodic precision, elementary word counts and orbit packing are
precedents. The consulted primary portions did not contain an equivalent
combined mass statement. That is a focused search result, not a worldwide
priority guarantee. The one-phase quantitative obstruction forms another narrow candidate; generic positive-kernel pressure is not new. Short merger gates,
negative-anchor runs and the return to the old tower are attributed mechanisms
and project-specific applications.

No new lower allocation, global coverage of the given orbit, composition
of arbitrary companion-change costs, divergence exclusion or cycle exclusion
has been proved. The nonsummable-mass route must escape every fixed-template
low-complexity class above. Any nonsummable mass allocation by the specified
fixed finite-alphabet DFA model must escape the simple-cycle criterion.
That necessary condition supplies no physical mass lower bound. The remaining
arithmetic obligation is to construct such actual new first arrivals while
paying their true relative cost and preserving all guards.

The external lower logarithmic input remains separately conditional.
Common positive Cesàro averages of the normalized level atoms suffice;
a common inverse-linear ordinary predecessor lower count also gives it
directly, without canonical identification. These weaker interfaces are
already visible or claimed in the primary sources, not new analytic
estimates from this session. `agents/C_D_CESARO_DEPENDENCIES_EN.md`
records the exact alternate dependencies and unchecked primitive proofs. A
scoped primary-text audit of the atom-floor interface found no specific error
in the portions read; a fresh pinned external formal closure is still incomplete and has been stopped cleanly at 57 accepted modules out of
323, because measured timings made completion infeasible within the session.
The target and its selected transitive-axiom roots were not reached. This
partial replay is not target acceptance or full analytic review.

The eleven completed new project Lean files use 4.29.1 with cached Mathlib.
The separate external target uses 4.30.0-rc2. Three selected
occupation roots, six real-sequence roots, three deterministic multiplicity
roots, nine actual periodic-piece clock roots, three finite binary-Kraft
roots, six exact-cylinder/depth roots, four coded harmonic roots and five
deep relative-mass roots and three actual one-ball connector roots plus three refined deep precision/mass roots have
recorded standard-axiom audits (45 selected roots in total). The complete
deep coded mass theorem is checked; its shallow addition and explicit
encoder parsing remain paper bridges. The new local-regularity/operator
and finite-anchor theorems remain paper arguments. The checked connector
certifies word legality, not the full operator theorem. Exact Python replays
verify the named finite row/depth certificates, not these local-regularity
or height-limit theorems. Collaborating AI review is not independent human
refereeing. Nothing has been pushed or published.

Detailed proofs, individual primary-source comparisons and hash receipts are
indexed in README_EN.md and the agents/ and verification/ subdirectories.
