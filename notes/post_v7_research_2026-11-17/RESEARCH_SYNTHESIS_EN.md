# Post-v7: limits of structured inverse catalogues and one-phase majorants

Research continuation, 17 November 2026. This is an unpublished local working
note. The session began at13:22:53 UTC and is still in progress at this draft.
Published versions v1-v7 are unchanged. The proofs below are mathematical
paper arguments unless a precise Lean declaration is named. They do not
prove the Collatz conjecture or construct the missing lower mass.

## 1. The question inherited from v7

On positive odd integers let `S(x)=(3x+1)/2^a(x)`, with `a(x)=nu_2(3x+1)`.
A unit is a positive odd integer not divisible by3. For an actual word `w`,
write `A(w)=sum(w)`, `ell(w)=len(w)` and `Omega(w)=3^ell(w)/2^A(w)`.
Its affine constant satisfies `C_empty=0`, `C_(wa)=3C_w+2^A(w)`, so

`2^A(w)*endpoint=3^ell(w)*source+C_w`.

The word is exact, including its final odd state; an affine equality over
the rationals alone is not an arrival certificate.

For a finite actual unit path `n_0=b,...,n_J` with distinct states, v7 gives

`n_j=b*Omega_j*P_j`, with `1<=P_j<=P0=exp(27)`.

The conditional off-path budget in v7 additionally assumes a lower
logarithmic predecessor-density input. A sufficient route to contradict it
would construct first arrivals through different last parents, with total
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

`comp_D(w) <= (3/8)*sqrt(M(v))`.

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
   inverse rows, split by parent modulo3, have components
   `(16,4),(32,8),(1,16),(8,2),(4,1),(2,32)`, all divided by21, for targets
   modulo9 equal to1,2,4,5,7,8. The weight `h=1` in class1 modulo3 and `h=2`
   in class2 gives `Kh<=(11/7)h`. A finite prefix-tree argument gives
   `sum Omega<=2*(11/7)^L` for inverse-prefix-free words of depth at mostL,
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
   The residual atx is nonzero: otherwise an actual copy returns tox,
   contradicting first arrival later. Hence
   `at<=log2(x+1)+c_D`. A free exponent satisfies the same bound. Iterating
   shifted-height growth over pieces gives a position-specific parameter
   bound `2^i*(M+1+c_D)` at piece positioni.

4. **The word count is small compared with exact source precision.** At
   mosts pieces in source bandM have at most
   `s*[C_D*(M+1)]^s*2^(s(s-1)/2)` descriptions. This overcounts physical
   words, which is harmless. Split words at `d*ell<=N`, with
   `N=floor(log2(n_j))`, taking `d=23`, `14` or `13`. For a deep word, its exact affine
   equation implies `M<=A+N<(d+1)A`. The final odd bit therefore puts its
   source in one residue class modulo
   `2^(floor(M/(d+1))+2)`.

   Including the essential `+1` in the count of a residue class in a finite
   interval, the deep sources have a summable harmonic bound whenever
   `s<=kappa*sqrt(M)` and `kappa^2/2<1/(d+1)`. This gives the stated
   `1/4`, `1/3` and `3/8` constants. Finitely many exceptional source bands are
   harmless because a physical source is used at most twice.

5. **Pay the actual mass, once or twice per source.** Every selected word
   has `Gamma_w=b*P_j/(v_w*P_w)<=b*P0/v_w`, since `P_w>=1`. The sparse
   deep-source harmonic sum pays its mass, with multiplicity at most two.
   Add the shallow budget. Every estimate is uniform over finite selections;
   bounded nonnegative sums give the infinite-orbit conclusion.

For fixed `s>=1`, fully explicit safe constants are available. Put
`B=(2^s-1)*(c_D+1)` and `K=s*[(|D|+1)*B]^s`. With the depth23 input, one
may use

`C_(D,s)=19844+2*K*s!*2^(s-1)*(24^(s+1)+4)`

for finite observed paths, and replace the factor2 beforeK by1 for an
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

If any allocation has infinite totalGamma, then for every fixedD and every
fixed source cutoffV its mass must remain infinite on words simultaneously
aboveV, deeper than the shallow cutoff, and beyond the stated piece-complexity
cap, using the depth13 version for the displayed `3/8` budget. This is stronger than merely requiring infinitely many complex words.
It does not say those words are intrinsically nonperiodic: a newly chosen
long template absent fromD can also have large `comp_D`.

## 3. A one-valuation inverse majorant cannot be made arbitrarily cheap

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

Let `m=inf F_k,H=sup F_k`. The exact row totals imply, unlessq is already
larger than34/21, that `F_0=m`. Near the ternary anchor minus one, remove the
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

A separate paper theorem excludes the broader separable ansatz
`h(n)=W(n)F_(nu3(n+1))`, wheneverW has the stated fixed-affine scaling limits
of real indexalpha. Foralpha below1 a return edge and a long inverse-one
chain force `q>=(3/2)^(1-alpha)>1`. Foralpha at least1, arbitrarily many
fixed phase-zero parents force any globalq to exceed every integer. In
particular no positive phase profile makes
`W(n)=(n+1)^alpha*[log(n+3)]^beta` inverse-superharmonic, for any realalpha,beta.
This is not a theorem about every forward rank or nonseparable two-path
potential. Its proof, limit order and scope are in the height-factor note.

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

The original companions reach1 in three odd steps, while all displayed
observed prefixes remain above their source and have bounded exponents.
Both observed paths reach `2*3^f-1`, and two more steps land exactly at

`Q_v(q)=(9^(2^v*q)-1)/2^(v+3)`,

`v=nu2(f+2)-1`, `q=(f+2)/2^(v+1)`.

Here `9|q`; the distinguished parameterq1 is not included. The old finite
parameter-residue universality survives the ternary guards. This locates
an existing research boundary and rules out repeating a uniform finite
forbidden-suffix filter there. It does not control a fixed parameter's
infinite future.

A second counterfamily keeps the net endpoint growth bounded after full
forced contraction repayment while the original companion's affine denominator
grows without bound. Many bounded-size exits can also refill and spend the
height buffer. These refute uniform source-independent net-height debits.
Their sources vary. No family refutes an arbitrary source-dependent allowance:
the single-large-cost parameters are `O(log b)`, and the many-exit construction
lacks a logarithmic upper allowance for all least representatives.
A further exact calculation proves that a linear initial allowance `5b`
pays every bounded-endpoint realization of the many-exit family; selected
CRT representatives have cost of order `log b`. These
families do not refute arbitrary `b`-dependent budgets, `O_b(log j)` claims,
or all global potentials.

## 5. Status, originality and the next obligation

The best new candidate is the moving-target first-order mass obstruction,
including its growing piece budget and finite first-arrival version. Exact
cylinders, periodic precision, elementary word counts and orbit packing are
precedents. The consulted primary sources did not contain an equivalent
combined mass statement. That is a focused search result, not a worldwide
priority guarantee. The one-phase131/84 obstruction and its stronger quadratic refinement form another narrow
candidate; generic positive-kernel pressure is not new. Short merger gates,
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

The external lower logarithmic input remains separately conditional. A
scoped primary-text audit of the atom-floor interface found no specific error
in the portions read; a fresh pinned external formal closure is still incomplete and has been stopped cleanly at 57 accepted modules out of
323, because measured timings made completion infeasible within the session.
The target and its selected transitive-axiom roots were not reached. This
partial replay is not target acceptance or full analytic review.

The five completed new project Lean files use 4.29.1 with cached Mathlib.
The separate external target uses 4.30.0-rc2. Three selected
occupation roots, six real-sequence roots, three selected deterministic
multiplicity roots and nine actual periodic-piece clock roots have recorded
standard-axiom audits. Main word, operator
and mass bridges remain paper arguments. Exact Python replays certify their
finite arithmetic only. Collaborating AI review is not independent human
refereeing. Nothing has been pushed or published.

Detailed proofs, individual primary-source comparisons and hash receipts are
indexed in README_EN.md and the agents/ and verification/ subdirectories.
