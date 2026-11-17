# A growing periodic-piece budget still has summable off-spine mass

17 November 2026. Paper extension and adversarial audit of
`B_STRUCTURED_CORRIDORS_EN.md`. No new Lean declaration is asserted here.
The `/23` shallow input has a checked discounted-occupation core; the
stronger `/14` variant is the attributed, paper-checked recursive-packing
application in `B_RECURSIVE_PACKING_DEPTH14_EN.md`.

## The source-dependent complexity

Fix a finite dictionary `D` of nonempty positive-exponent words. Let
`comp_D(w)` be the smallest number of pieces in a description of `w`,
where a piece is either one arbitrary positive exponent or `q^t` for
`q in D`, `t>=1`. This minimum exists: describing every letter separately
is always possible. Different descriptions of one physical exponent word
are counted only once as an arrival certificate.

Consider an infinite injective positive odd unit orbit `n_j=S^j(b)`.
At selected indices `j>=1`, take finite sets of distinct nonempty actual
words `w:v_w -> n_j` from unit sources, entering through a last parent
different from `n_(j-1)`. Put `Gamma_w=Omega(w)/Omega_j` as in v7.
For a source write `M(v)=floor(log2(v))`.

## A general shallow-cutoff formulation

Suppose, for some fixed integer `d>=1`, the existing shallow-catalogue
interface gives a uniform finite relative-mass bound for arbitrary distinct
actual word sets satisfying

`d*len(w) <= floor(log2(n_j))`.

This is a stated mathematical premise for the general formulation. It is
available in this session for `d=23`, and also for `d=14` with the stronger
paper-checked packing estimate cited above.

**Theorem.** Fix `kappa>=0` with

`kappa^2/2 < 1/(d+1)`.

Assume that every selected certificate with sufficiently large source
satisfies

`comp_D(w) <= kappa*sqrt(M(v_w))`.

Then the full nonnegative relative-mass sum is finite. More precisely,
there is a finite constant depending only on `D`, `d`, `kappa`, the
finite exceptional source range and the shallow-interface constant, for
which every finite selection has total mass at most that constant times
`b*exp(27)`.

Consequences include the unconditional paper conclusions:

- with the `/23` interface, the piece budget
  `comp_D(w)<=sqrt(floor(log2(v_w)))/4` is insufficient for a nonsummable
  off-spine allocation;
- with the stronger `/14` interface, the budget
  `comp_D(w)<=sqrt(floor(log2(v_w)))/3` is still insufficient;
- in either case, every eventually uniform `o(sqrt(log(v)))` piece budget
  is excluded by the same argument.

These statements concern exactly this word-description architecture and
relative mass objective. They do not exclude arbitrary finite-state
algorithms or supply the missing lower allocation.

## Proof

### 1. Local clocks, including contracting pieces

Every selected target is nonperiodic: any periodic target would cause the
infinite observed orbit to repeat. Every actual arrival at such a target
is its unique arrival from that source and has no repeated intermediate
state.

For a dictionary word `q`, write its length `ell`, total exponent `a`,
affine constant `C` and `Delta=2^a-3^ell`. The latter is a nonzero odd
integer. A true power `q^t:x -> y` satisfies

`2^(a*t)*(Delta*y-C)=3^(ell*t)*(Delta*x-C)`.

If `Delta*x-C=0`, the first actual copy of `q` returns to `x`; that
periodic state cannot later reach the nonperiodic target. Thus the
residual is a nonzero integer and

`a*t <= log2(x+1)+c_D`,

for a fixed integer `c_D>=2` depending only on the finite dictionary.
The same inequality holds for a free letter exponent `e`, since
`2^e<=3x+1<=4(x+1)`. This argument includes positive contracting
periodic pieces; it never assumes all dictionary gains exceed one.

The shifted growth inequality `S^r(x)+1<=(3/2)^r(x+1)` gives the
entrance-log-height recursion `L_(i+1)<=2*L_i+c_D`. If a word from source
band `M` has a description with at most `s>=1` pieces, summing the
piece exponent budgets yields

`A(w)<=(2^s-1)*(M+1+c_D)<=B_s*(M+1)`,

where `B_s=(2^s-1)*(c_D+1)`.

For the description count, keep the stronger position-by-position
bound. At position `i`, indexed from zero, the repetition parameter or
free exponent is at most `2^i*(M+1+c_D)`. There are at most `|D|+1` choices
of piece type. Therefore descriptions of exactly `r` pieces number at most

`[(|D|+1)*(M+1+c_D)]^r * 2^(r*(r-1)/2)`.

The number of descriptions with at most `s>=1` pieces is consequently at
most

`N_(M,s)=s*[C_D*(M+1)]^s*2^(s*(s-1)/2)`,

where `C_D=(|D|+1)*(c_D+1)`. This follows by multiplying the bounds at
successive positions, rather than using the final total-exponent bound at
every position. The expressions are nondecreasing in `r`, so the sum over
`1<=r<=s` is at most `s` times the largest one.

This is an overcount of physical words, which is harmless for an upper
bound. It does not count the same arrival multiple times in the selected
mass sum.

### 2. A positive fraction of source bits

Split into shallow words satisfying `d*len(w)<=N`, where
`N=floor(log2(n_j))`, and deep words with the opposite inequality.
For every actual word, its affine equation implies `M<=A+N`.
For a deep word, `N<d*len(w)<=d*A`, and hence

`M<(d+1)*A`.

Thus `A+1>=floor(M/(d+1))+2`. Each exact exponent word fixes one source
class modulo `2^(A+1)`, so every deep word restricts its source to one
class modulo

`2^r_M`, where `r_M=floor(M/(d+1))+2`.

This handles sources above their targets as well as expansive words.

### 3. Description entropy stays below source precision

Let `s_M=floor(kappa*sqrt(M))`. Ignore the finite initial bands where the
complexity condition is not imposed. If `kappa=0`, the eventual condition
allows no nonempty word and the conclusion is immediate. Otherwise use
the count in step1 wherever `s_M>=1`.

The sequential description count gives

`log2(N_(M,s)) <= s*(s-1)/2+s*log2(C_D)+s*log2(M+1)+log2(s)`.

For `s<=kappa*sqrt(M)`, the right side is

`(kappa^2/2+o(1))*M`.

Choose `epsilon>0` with `kappa^2/2+epsilon<delta=1/(d+1)`. For all
sufficiently large `M`, the number of available word classes is at most
`2^((kappa^2/2+epsilon)*M)`.

An interval `[2^M,2^(M+1))` contains at most `2^(M-r_M)+1` members of
one class modulo `2^r_M`. Including that indispensable `+1`, the
reciprocal sum of all possible deep sources in this band is at most

`2^((kappa^2/2+epsilon)*M) * [2^(-r_M)+2^(-M)]`.

Because `r_M>=delta*M+1`, this is bounded by

`(1/2)*2^(-(delta-kappa^2/2-epsilon)*M)`
` + 2^(-(1-kappa^2/2-epsilon)*M)`.

Both geometric series converge. The constants and finite initial bands
need not be numerically optimized to establish this bound.

### 4. No multiple use of one physical source

At one nonperiodic target, two different actual words from one source
would give two visits to that target. Across targets `n_j,n_k`, `j<k`,
a source entering first at `n_j` subsequently reaches `n_k` through the
observed parent. Its unique arrival at `n_k` therefore cannot be a
selected off-spine arrival. This also rules out an allegedly earlier
alternative arrival at `n_k`, since that would give a second visit there.
Hence selected sources are distinct globally. Inverse prefix-freeness is
not required for this particular upper bound.

The alternative path always has correction product at least one, while
the observed injective path has product at most `exp(27)`. Thus

`Gamma_w<=b*exp(27)/v_w`.

The sparse deep-source sum just proved controls all deep words. The
finitely many exceptional source bands cause no problem even if no
complexity restriction was imposed there: they contain only finitely many
positive integers, each selected at most once globally. Shallow words are
paid by the premise of the general formulation. Every finite selection
has the same finite upper bound; this proves convergence of the
nonnegative series. QED.

## Finite, directly checkable version

The same conclusion has a finite-prefix formulation. Replace the infinite
orbit by any finite actual unit path `n_0,...,n_J` with distinct states,
and require every selected nonempty word to be a first arrival at its
target. Fix the exceptional source-band cutoff `M0` before choosing the
finite observed path and its catalogues; the constant is allowed to depend
on that stated cutoff. Here first arrival excludes every earlier visit,
including time zero; a positive first return to the source is not permitted.

The source multiplicity lemma in `B_SOURCE_MULTIPLICITY_EN.md` proves
that each physical source can occur at most twice globally. Briefly, for
selected indices `j<k`, the first hitting times from a common source must
satisfy `tau_k<tau_j`, since the opposite order would enter `n_k` through
its observed parent. Three indices `j<k<l` would give
`tau_l<tau_k<tau_j`; the path reaches `n_l` a second time at
`tau_k+l-k<tau_j`, contradicting injectivity before the first arrival at
`n_j`.

First arrival also excludes a periodic-piece zero residual. Thus all
local clock, sequential description and cylinder estimates above remain
valid. Pay the deep sparse-source sum, and the finite exceptional source
range, with a factor of two. The shallow occupation theorem already has
a uniform finite-prefix form. The resulting finite mass bound depends
only on the stated dictionary, piece budget and shallow interface, with
no hypothesis about the future cycle status of any displayed target.

All these guards concern finite words and states. The coefficient two is
necessary for a general deterministic map, as the abstract cycle-entry
example in the cited source-multiplicity note shows; no nontrivial
Syracuse cycle is claimed to exist.

## What a finite automaton can still do

A finite dictionary with a bounded or slowly growing number of periodic
pieces is a restricted language class. A finite automaton can accept
arbitrarily many alternations between different blocks. For example,
`{12,212}*` is a regular prefix-coded language with `2^r` distinct words
formed from exactly `r` blocks. Its total word length and exponent total
are at most `3r` and `5r`, respectively.

For any other fixed finite dictionary, words in this family with at most
`s` periodic/free-letter pieces have at most
`sum_(i=1,...,s) [(|D|+1)*5r]^i` descriptions: every repetition count and
free exponent is at most `5r`. When `s=o(r/log(r))` this count is
`exp(o(r))`, smaller than `2^r` for large `r`. Thus this regular language
itself contains words of much larger periodic-piece complexity. This is
only a combinatorial distinction; it makes no assertion about nonsummable
mass on a supplied integer orbit.

The theorem therefore cannot be advertised as a no-go result for all
finite-state methods. A successful allocation might require many genuine
alternations, a dictionary that changes with source height, or a different
kind of word description. Proving such an allocation remains open.

## Originality boundary

The fixed-piece theorem is proved and compared with U05 in
`B_STRUCTURED_CORRIDORS_EN.md`. The present extension tracks the dependence
of its constants on the piece count and compares the resulting description
count with exact source precision. Both are standard counting mechanisms.
The potentially new quantitative conclusion is the stated growing-budget
moving-target mass obstruction; no worldwide priority claim is made.

The coordinator, adversarial-review agent and literature-audit agent checked
the sequential count (the leading coefficient is one half), source-band
precision, `+1` residue-class term, and the finite/infinite source guards.
This is collaborating AI review of paper proofs, not independent human
refereeing. The exact finite source-multiplicity statement has its own
separate verification boundary in the corresponding note.

## An explicit constant when the piece count is fixed

For the fixed-budget theorem, its previously unevaluated deep-source
constant can be bounded by an explicit integer. Let `s>=1`,
`B=(2^s-1)*(c_D+1)`, and keep the safe original count

`K=s*[ (|D|+1)*B ]^s`.

With shallow denominator `d`, write `p=d+1`. The deep-source reciprocal
bound is

`H_(D,s) <= K*sum_(M>=0) (M+1)^s*[2^(-floor(M/p)-2)+2^(-M)]`.

The elementary inequality

`(r+1)^s <= product_(i=1,...,s)(r+i) = s!*binom(r+s,s)`

and the nonnegative binomial generating series at `1/2` give

`sum_(r>=0)(r+1)^s*2^(-r) <= s!*2^(s+1)`.

Equivalently, the generating-series identity follows by multiplying
`s+1` copies of the geometric sum: the coefficient at total exponent
`r` counts the `binom(r+s,s)` compositions into `s+1` nonnegative parts.
There is no signed-limit interchange. Grouping `M=p*r+t`, `0<=t<p`,
gives `(M+1)^s<=p^s*(r+1)^s`, so

`H_(D,s) <= K*s!*2^(s-1)*(p^(s+1)+4)`.

For `d=23`, one therefore obtains the fully explicit constants

`C_infinite = 19844+K*s!*2^(s-1)*(24^(s+1)+4)`,

`C_finite = 19844+2*K*s!*2^(s-1)*(24^(s+1)+4)`.

They multiply `b*exp(27)` in the two mass bounds. These are safe upper
constants, not optimized values, and do not bound any predecessor hitting
time or provide an inverse-search stopping rule.

The square-root piece threshold is also not asserted to be optimal. A
stronger height-complexity statement is claimed in Weaver paper15 v2; its
full proof has not been audited in this session and it is not used here.
The present growing-budget conclusion follows only from the elementary
clocks, sequential parameter count and exact cylinders stated above.
