# A code-length obstruction for actual inverse-word mass

17 November 2026. Paper proof using exact cylinders, the session's shallow
occupation estimate, and ordinary finite counting/Kraft inequalities.
The proof below uses no running-time assumption or asymptotic density
input. Later standalone Lean files check the finite deep Gamma core, as
specified after Theorem2. The underlying coding principles are classical;
the moving-target mass interface is the deduction studied here.

## 1. Count word-source incidences

Let `n_0=b,...,n_J` be a finite actual positive odd unit path with distinct
states. Select finite sets of distinct nonempty actual positive-unit
words ending at its targets `n_j`, `j>=1`. Write `v` for a word's source,
`ell` for its length, `A` for its exponent total, and
`Gamma=Omega(w)/Omega_j`.

This note's all-band code constraints do **not** require alternative
first arrival, a different last parent, or inverse prefix-freeness.
The observed segment must still be injective. Its first-arrival product
gives `P_j<=P0=exp(27)`, whereas every actual alternative word has
`P_w>=1`. Thus

`Gamma=b*P_j/(v*P_w)<=b*P0/v`.

Fix a shallow denominator `d` for which the prior unrestricted
shallow-catalogue bound is available, and put `p=d+1`. This session has
the explicit `d=23` bound `C_sh=19844`, and the stronger paper `d=13`
bound with an unevaluated uniform constant from attributed recursive
packing and the exact radial upper certificate.

For source band `M=floor(log2(v))` and target band
`N=floor(log2(n_j))`, call a word deep when `d*ell>N`. The affine
equation implies `M<=A+N`, and `ell<=A`; consequently

`M<p*A`, hence `A+1>=floor(M/p)+2`.

The exact source cylinder of this fixed word is one class modulo
`2^(A+1)`. The number of its possible sources in the band is at most

`2^(M-floor(M/p)-2)+1`.

Its source reciprocal contribution is therefore at most

`E_M=2^(-floor(M/p)-2)+2^(-M)`.

The `+1` term is retained. A fixed pair `(word,source)` determines its
endpoint and therefore at most one observed index, since observed
states are distinct. Hence this counts **incidences**, even if one
source is used by several different words. No source-injectivity or
factor-two source-multiplicity argument is needed for this estimate.

## 2. General source-band word sets

For each `M`, fix a finite allowed word set `W_M`, of size at most
`N_M`. This one set applies across all targets and indices. Every
selected deep word from source band `M` must belong to it.

**Theorem 1.** If

`sum_(M>=0) N_M*E_M < infinity`,

then every finite selection satisfies

`sum Gamma <= [C_sh+sum_M N_M*E_M]*b*P0`.

**Proof.** The shallow subcatalogues are paid by the unrestricted
shallow theorem. In each source band sum the incidence bound of
Section1 over its at most `N_M` available words, then use
`Gamma<=b*P0/v`. All terms are nonnegative. QED.

In particular it suffices that

`log2(max(1,N_M)) <= alpha*M+o(M)` with `alpha<1/p`,

where the bound and its finite exceptional range are uniform before
choosing catalogues. Each of the finitely many earlier word sets is
also finite. This formulation counts the complete available word set
for the band, not separately reset codebooks at each target.

If instead the word restriction is absent altogether below a source
cutoff `M0`, the all-band theorem does not control those exceptions.
One may retain the original first-arrival/different-parent guards and
pay the finite small-source pool with multiplicity at most two, as in
the earlier theorem. The cutoff and any exceptional codebooks must be
fixed uniformly; they cannot be chosen anew to absorb each catalogue.

## 3. Critical slope for a fixed unconditional prefix code

Fix a prefix-free set of binary code strings describing full exponent
words, with one chosen code per describable word. Let `L(w)` be its
integer length. Binary prefix-freeness is unrelated to inverse-path
prefix-freeness; the latter is not assumed here.

**Theorem 2.** Fix an integer `c>=0`. If every selected **deep** word satisfies

`L(w)<=M(v)/p+c`,

then its deep mass is at most

`[(p+4)/2]*2^c*b*P0`.

Thus the full mass is at most
`[C_sh+((p+4)/2)*2^c]*b*P0`.

**Proof.** For a fixed word of code length `L`, the qualifying bands
start no earlier than `p*max(L-c,0)`. Summing the per-word envelope
there gives

`sum_(M>=p*max(L-c,0)) E_M`

` <= (p/2)*2^(-max(L-c,0))+2*2^(-max(L-c,0))`

` <= [(p+4)/2]*2^c*2^(-L)`.

The first term is obtained by grouping the bands into blocks of `p`;
the second uses `2^(1-p*k)<=2*2^(-k)` for `k>=0`.
Sum this bound over the finite selected word set and apply the binary
Kraft inequality `sum_w 2^(-L(w))<=1`. The result is uniform over all
finite selections, and so gives the corresponding infinite-series
bound as well. QED.

For `d=13`, `p=14`, and `c=0`, the deep bound is `9*b*P0`.
For the explicit checked-occupation input `d=23`, `p=24`, it is
`14*b*P0`, and the complete bound is the explicit

`sum Gamma <= 19858*b*exp(27)`.

The complete shallow-plus-deep and global code construction statement
remains a paper proof. The later standalone
`verification/A_CodedDeepGammaBudget.lean` checks the finite **deep**
Gamma bound from actual word/source pairs, actual observed first arrival,
actual endpoint deepness, an injective binary code image and Mathlib
unique decodability. It derives the source precision, cylinder/AP
envelope, Kraft sum, observed inflation and Gamma reciprocal conversion
internally. The prefix-code parsing bridge, unrestricted shallow addition
and paper's possible singleton-empty binary code remain outside that
formal statement. See `A_CODED_DEEP_GAMMA_FORMAL_BOUNDARY_EN.md`.

## 4. Description-complexity consequences

Fix any unconditional prefix-free binary-output machine `U` producing
finite exponent words. Choose one shortest program for each output word.
These chosen programs remain prefix-free, so Theorem2 applies to the
usual prefix description length `K_U(w)`. Set `K_U(w)=+infinity` when
this machine does not describe `w`; an optimal universal reference
machine describes every finite word. Programs may take arbitrarily
long to halt; no running-time or decidability claim is made.

Consequently the words satisfying `K_U(w)<=M(v)/14+c`, for any fixed
constant `c`, have summable total relative mass. Choice of an optimal
universal prefix machine changes complexity only by a fixed additive
constant; Theorem2 already allows that constant. This invariance statement
is about universal reference machines, not arbitrary unrelated decoders.

If a legitimate off-spine allocation has infinite total mass, then for
every fixed prefix machine, every fixed constant `c` and source cutoff
`V`, its mass remains infinite on words simultaneously satisfying

`v>V`, `13*ell>floor(log2(n_j))`,

`K_U(w)>floor(log2(v))/14+c`.

The code-low part and shallow part are summable by the two theorems.
Removing small sources additionally uses the original off-spine source
allocation guard (multiplicity one for an infinite injective spine,
at most two in the finite first-arrival formulation). Without that guard,
the code barrier still holds, but a source reused through infinitely
many different high-complexity words must not be silently discarded.

### Conditional descriptions with source band as the only free input

Let `C_U(w|M)` be plain binary description length for a fixed decoder
whose sole side input is `M`. Programs of length at most a real bound
`B` give at most `2^(B+1)` different outputs (and none when `B<0`).
Theorem1 therefore gives summability whenever

`C_U(w|M)<= (1/p-epsilon)*M+c`, for fixed `epsilon>0,c`.

There is also a smaller sufficient deficit. Let `g(M)` satisfy
`sum_M 2^(-g(M))<infinity`. The words obeying

`C_U(w|M)<=M/p-g(M)+c`

have deep mass at most

`3*2^c*b*P0*sum_M 2^(-g(M))`.

Indeed `N_M<=2^(M/p-g(M)+c+1)`, and multiplication by `E_M` bounds
its two terms by `2^c*2^(-g(M))` and
`2^(c+1)*2^(-g(M))`, respectively. For example
`g(M)=2*log2(M+1)` has sum at most2, giving deep mass at most
`6*2^c*b*P0`. The reference-machine additive overhead is absorbed in `c`.
For this last invariance statement the reference machines are optimal
universal plain machines; unrelated arbitrary decoders need not have
mutually bounded complexity differences.

A varying target `n_j`, the index `j`, the source `v`, or an
unbounded source-dependent dictionary is **not** an additional free
input. If such data are used, their description must be charged in the
code. Otherwise the per-band output count need not be finite or small,
and the theorem's hypothesis would fail. Merely naming a large object
by an uncharged lookup index is not a short code in this statement.

## 5. Relation to the periodic-piece argument

The earlier structured-word proof constructs a small codebook rather
than assuming one: the actual periodic-piece clock bounds the parameter
at position `i` by `2^i*(M+1+c_D)`. Its sequential description count has
logarithm at most

`s*(s-1)/2+s*log2(C_D*(M+1))+log2(s)`.

This gives the earlier square-root piece range as an application of
Theorem1. An explicit unconditional code can also encode `M`, the
piece count and the parameters; the cost of `M` and all dictionary data
must be included before applying the critical Kraft version.

Counting incidences also sharpens the fixed-piece proof: once its
per-band word count is established, the controlled deep part needs no
source-multiplicity factor and no different-parent guard. First arrival
is still needed for its periodic-piece clocks. The source-multiplicity
lemma remains independently useful for wholly unrestricted finite
small-source exceptions and for union-of-source-set arguments.
These stronger upper estimates do not relax the guards required to use
v7's conditional off-path budget; they simply dominate a larger family.

The code theorem removes a growing-dictionary loophole only when the
**total** description of that dictionary and its selected word is
charged. It does not produce an incompressible word, a new predecessor,
a lower mass allocation, a new universal descent rule, or a proof of
Collatz. Classical Kraft and description-counting mechanisms should be
attributed separately from this specific orbit-mass application.

## Later formal verification of the deep relative-mass statement

`verification/A_CodedDeepGammaBudget.lean` now checks the complete finite
deep Gamma version, internally deriving the actual observed exp27 bound,
actual word/source affine bound, source precision, progression rounding
and binary Kraft. Its root is
`PostV7.CodedDeepGammaBudget.actual_deep_coded_gamma_budget`. The code image
is injective and nonempty uniquely decodable; the explicit prefix encoder
has nonempty headers. The paper theorem also permits the elementary
singleton empty-code case, which is outside that formal UD hypothesis.
The complete shallow addition, encoder parsing/prefix-to-UD bridge and
complexity interpretation remain paper arguments. Alternative words need
no first-arrival or different-parent premise in the checked deep theorem;
the observed finite segment is a genuine first arrival through its final
state. This later verification does not construct any lower mass.

## Why the observed first-arrival guard matters

This guard cannot be dropped from the Gamma theorem. Take the actual
repeated observed path at the fixed point b=1 through indexJ=128. Select
one pair: word(2) from source1 to target1, assign it binary code0, and put
d=1,c=1. The positive/unit/actual/deep/code conditions hold, but the
observed path is not injective. Its relative gain is (4/3)^127, exceeding
the would-be bound6*exp(27): the exact integer comparison is
4^127>6*3^154, and exp(27)<3^27. Only the observed first-arrival condition
has failed. This is an actual positive Collatz example, not an abstract
graph or a conjectured nontrivial cycle.

The theorem legitimately allows returning alternative words under their
code cap; it does not allow a repeating observed segment. The abstract
UD-code theorem itself imposes a global injective code image, not a
computability requirement on its decoder. The later universal-machine
interpretation additionally fixes the decoder and charges all side
information; those are separate levels of the statement.
