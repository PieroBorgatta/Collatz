# Bounded periodic-piece complexity cannot supply off-spine mass

17 November 2026. General paper proof, using the shallow-catalogue theorem
of this session and the existing repeated-block clock argument. No new
Lean declaration or external analytic assumption is used. This concerns
moving targets and first-order relative mass, rather than the fixed-target
paired-recoding count in the previous U05 note.

## Statement

Fix a finite dictionary `D` of nonempty positive-exponent words and an
integer `s>=0`. A structured word is a concatenation of at most `s`
pieces, each of which is either:

- a single arbitrary exponent `e>=1`; or
- a pure power `q^t`, where `q in D` and `t>=1`.

Let `n_j=S^j(b)` be an infinite injective orbit of positive odd units.
At each selected `j>=1`, take a finite set of distinct nonempty actual
structured words from unit sources to `n_j`, whose last parent differs
from `n_(j-1)`. Let `Gamma_w=Omega(w)/Omega_j`.

**Theorem.** There is a finite constant `C_(D,s)`, independent of the
observed orbit, its length and all selected word parameters, such that
every finite selection satisfies

`sum_j sum_w Gamma_w <= C_(D,s)*b*exp(27)`.

In particular all such infinite nonnegative mass sums converge. Inverse
prefix-freeness is unnecessary for this obstruction; distinct words and
the different-last-parent guard are retained.

The number of pieces and the dictionary are fixed in advance. Their
parameters `e,t`, locations, total exponent and total depth are unbounded
a priori. This rules out the nonsummable-Gamma strategy confined to that
class. It does not rule out a growing number of pieces, growing dictionaries,
unstructured retained prefixes, arbitrary finite-state algorithms, or a
different strategy for proving descent.

## 1. A logarithmic parameter bound from a source band

Write `A(q)=a`, `len(q)=k`, `C(q)=C`, and `d=2^a-3^k` for a dictionary
word. Here `a,k>=1`, `C>0`, and `d` is a nonzero odd integer. An actual
repeated block `q^t` from `x` to `y` satisfies

`2^(at)*(d*y-C)=3^(kt)*(d*x-C)`.

The residual `d*x-C` cannot vanish on any selected word. If it did, the
first actual copy of `q` would return to `x`, producing a periodic state
that could not later reach the nonperiodic target `n_j`. Thus

`2^(at) <= |d*x-C| <= (|d|+C)*(x+1)`.

For a single free exponent, exactness similarly gives
`2^e<=3x+1<=4(x+1)`.

Choose an integer `c_D>=2` so that
`2^c_D >= max_(q in D)(|d_q|+C_q)`, using the value4 when the dictionary
is empty. If `a_i` is the total exponent of any one piece and `x` its
entrance state, the two estimates give

`a_i <= log2(x+1)+c_D`.

The universal shifted-height bound is
`S^ell(x)+1 <= (3/2)^ell*(x+1)`.
As a piece has length at most its total exponent, its entrance and exit
logarithmic heights satisfy

`log2(y+1) <= 2*log2(x+1)+c_D`.

Suppose its full source `v` is in the band `[2^M,2^(M+1))`. Initially
`log2(v+1)<=M+1`. Iterating over at most `s` pieces therefore proves

`A(w) <= (2^s-1)*(M+1+c_D) <= B*(M+1)`,

where `B=(2^s-1)*(c_D+1)` is fixed. Each free exponent `e` and repetition
parameter `t` is at most this total. For `s>=1`, the number of possible
word descriptions in this source band is consequently at most

`K*(M+1)^s`, with `K=s*((|D|+1)*B)^s`.

Multiple descriptions of the same word only overcount. If `s=0`, there
are no selected nonempty words and the theorem is immediate.

The repeated-block divisibility and logarithmic entrance-state clock are
already present in
`notes/research_sprint_2026-11-15_three_hours/agents/U05_PERIODIC_DICTIONARY_IT.md`,
Section3. They also have a close primary precedent in Lyapunov Weaver,
*Height and periodic-dictionary complexity for rational Collatz trajectories*,
paper15, v2, 27 October 2026,
<https://rstation.ai/problems/collatz/papers/15/v2>.
Those local mechanisms are not claimed as new here.

## 2. Deep words force a positive fraction of source precision

Put `ell=len(w)`, `A=A(w)`, `M=floor(log2(v))`, and
`N=floor(log2(n_j))`. Split each catalogue into shallow words with
`23*ell<=N` and deep words with `23*ell>N`.

The exact affine equation `2^A*n_j=3^ell*v+C_w` implies
`M<=A+N`. For a deep word, `N<23*ell<=23*A`, and hence

`M<24*A`.

Thus `A>=floor(M/24)+1`. The exact-cylinder criterion fixes a single
source class modulo `2^(A+1)` for each exponent word. Therefore every
deep word in source band `M` restricts its source to one class modulo

`2^r_M`, with `r_M=floor(M/24)+2`.

This step handles sources much larger than their targets. It never
assumes `v<n_j` or that the complete structured word is expansive.

## 3. A summable set of deep sources

An interval of length `2^M` contains at most `2^(M-r_M)+1` integers in
one residue class modulo `2^r_M`. Section1 bounds the number of available
word classes by `K*(M+1)^s`. Hence the set of all possible deep sources
in band `M` has reciprocal sum at most

`K*(M+1)^s * [2^(-floor(M/24)-2)+2^(-M)]`.

Summing these bounds over `M>=0` gives a finite constant `H_(D,s)`.
For example, grouping the first term into blocks of24 reduces it to
polynomial factors times an ordinary geometric sequence with ratio1/2.
The second term is a polynomial times `2^(-M)`. No source search or
asymptotic density theorem is required.

Distinct selected words have distinct sources globally. At one target,
two distinct actual words from the same source would give two visits to
that nonperiodic target. At targets `n_j,n_k` with `j<k`, a source that
reaches both must reach `n_j` first: visiting `n_k` earlier and then
`n_j` would make the observed orbit periodic. It subsequently reaches
`n_k` through the observed parent
`n_(k-1)`, contradicting the different-last-parent guard for its selected
arrival at `n_k`. This is where the off-spine guard is essential.

The observed first-arrival product yields, for every selected source,

`Gamma_w = b*P_j/(v_w*P_w) <= b*exp(27)/v_w`,

where only `P_w>=1` is needed for the alternative word. The source
injectivity just proved and the sparse-source bound therefore give

`sum_(deep words) Gamma_w <= b*exp(27)*H_(D,s)`.

## 4. Shallow words and conclusion

The shallow subcatalogues are arbitrary sets of distinct actual words
with depth at most `floor(N_j/23)`. The unrestricted version of the
session's shallow-catalogue theorem bounds their total relative mass by

`19844*b*exp(27)`.

Thus `C_(D,s)=19844+H_(D,s)` is one admissible constant. Every estimate
is uniform over finite selections; bounded nonnegative partial sums give
the infinite-series conclusion. The arithmetic lower bound needed to
contradict v7's conditional budget is not produced.

For a deliberately loose explicit constant when `s>=1`, the series in
Section3 satisfies

`H_(D,s) <= K*s!*2^(s-1)*(24^(s+1)+4)`.

Indeed group its first sum into blocks `M=24r+t`, use
`M+1<=24(r+1)`, and apply
`sum_(r>=0)(r+1)^s*2^(-r)<=s!*2^(s+1)`.
The latter follows from `(r+1)^s<=s!*binom(r+s,s)` and the binomial
generating function at1/2. The same moment bound controls the second
sum. Thus the theorem's constant can be specified by elementary integer
operations once `D,s,c_D` are supplied. It is not a bound on inverse
visiting time.

### Finite prefixes with cycle status undecided

There is also a version for a finite observed segment with distinct
states, without deciding whether it later enters or already lies partly
on a cycle. Require every selected arrival to be a first arrival,
excluding earlier hits including time zero. Its word is then injective
through its endpoint; this suffices for the nonzero periodic residual
and the same parameter/cylinder counting.

The deterministic proof in `B_SOURCE_MULTIPLICITY_EN.md` shows that a
fixed source appears in at most two selected catalogues in this finite
setting. The discounted occupation and shallow estimates are already
finite-segment estimates. Therefore

`sum_j sum_w Gamma_w <= [19844+2*H_(D,s)]*b*exp(27)`.

Every guard in this finite statement can be checked on displayed finite
paths. The factor2 is essential in general deterministic maps, as the
abstract cycle-entry example in the multiplicity note shows. No
nontrivial Syracuse cycle is asserted. For an infinite injective
observed orbit, the sharper source multiplicity1 remains valid.

## 5. A simple explicit example: arbitrary all-one corridors

For the special family `(1)^L`, there is a shorter direct argument and
an elementary constant. Split at `L<=floor(N_j/23)`. The sum of gains
of all such shallow powers is less than
`3*(3/2)^floor(N_j/23) <= 3*(51/50)^N_j`.
The discounted occupation bound gives shallow total less than
`10824*b*exp(27)`.

For a deep all-one corridor from `v` to `n`,

`n+1=(3/2)^L*(v+1)`.

Thus `v<n` and `nu2(v+1)>=L+1>floor(log2(v))/23`. In each source band
`M`, these seeds occupy one class modulo `2^(floor(M/23)+1)`, so their
total reciprocal sum is at most

`sum_(M>=0) [2^(-floor(M/23)-1)+2^(-M)] = 23+2 = 25`.

The total mass of all actual off-spine all-one corridors, at arbitrary
depths, is therefore less than `10849*b*exp(27)`. Prefix-free selection
can only reduce it. This is a restriction on that full corridor
architecture, not merely on bounded-depth versions.

## Originality and relation to earlier obstructions

The previous U05 theorem fixes two different targets and studies paired
recodings with common profiles and bounded periodic-piece complexity;
its counting conclusion uses an S-unit input. Here the targets move
along one injective integer orbit, the quantity is total first-order
relative off-spine gain, profiles and clocks are unrestricted, and the
proof uses a shallow/deep split with exact source cylinders. No S-unit
input is used. These are different statements; neither should be cited
as if it were the other.

Parity cylinders, repeated-block precision, polynomial description
counts and geometric summability are existing tools. The potentially
new deduction is their composition into the stated moving-target
catalogue obstruction. Its nearest-prior comparison remains part of
the literature audit, not a claim of worldwide priority. Collaborating
AI agreement is not independent human review.
