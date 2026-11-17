# Consolidated adversarial review and a necessary mass-complexity condition

17 November 2026. Review by the adversarial agent after the initial
construction and literature cross-reviews. The general statements below
are paper deductions; only the separately identified deterministic
finite-source lemma has been checked in Lean. Collaborating AI agreement
is not independent human review.

## Review result and preserved hypotheses

No gap was found in the fixed-piece theorem, its growing-piece extension,
or the synchronized inherited-companion repayment counterfamily, with the
following exact hypotheses and scope.

1. The periodic dictionary is finite and fixed before choosing the
   catalogues. Its entries are nonempty words of positive exponents.
   Free-letter pieces permit arbitrary positive exponents; their values
   are bounded by the actual entrance height, rather than by an assumed
   finite alphabet.
2. The growing budget is measured using the alternative source band
   `M=floor(log2(v))`. The sequential description count has leading
   logarithmic term `s*(s-1)/2`, not `s^2`. The sufficient condition is
   `kappa^2/2<1/(d+1)`. In particular the attributed `/14` interface
   allows `kappa=1/3`.
3. In the finite-prefix theorem, every selected arrival is a first
   arrival including exclusion of a time-zero hit. The observed finite
   segment is injective through its final state. Its future cycle status
   is unrestricted. The exact deterministic multiplicity is at most two
   per source, including word uniqueness at one index. For an infinite
   injective observed orbit the multiplicity is one.
4. The different-last-parent guard is used in source allocation. No
   prefix-free assumption is needed by these upper bounds, but pruning
   any originally prefix-free family preserves that additional guard.
5. The exact source cylinder has modulus `2^(A+1)`. The final odd bit
   is retained. The deep-word estimate `M<(d+1)*A` permits sources above
   their targets and does not assume the complete word is expansive.
6. The arithmetic-progression count includes its `+1`; consequently it
   remains valid when the modulus exceeds the length of the source band.
   The source-band cutoff for an eventual complexity hypothesis is fixed
   uniformly before considering finite selections; the bound may depend
   on that stated cutoff.

The local repeated-block residual and shifted-height recurrence give
uniform parameter bounds before word counting. The counting is therefore
over a finite set of word descriptions depending on the source band,
not an unjustified average over unknown targets. Multiple descriptions
of one physical word only overcount. The piece-count dependence is kept
inside the sequential estimate before taking its asymptotic entropy.

## Attempts to break or extend the scope

Removing the first-arrival guard breaks the local clock argument. For
example, `q=(2)`, source1 and its repeated returns satisfy
`d*x-C=1*1-1=0`; the word `(2)^t` is actual for every `t`, although its
total exponent `2t` is unbounded at that fixed entrance height. The
observed segment `3,5,1` is finite and injective, and these returns have
last parent1 different from the observed parent5. Their geometric gain
sum still converges, so this is a counterexample to omitting the clock
guard, not a claimed counterexample to every conceivable extended mass
theorem. The present proof does not cover them.

Removing the off-parent guard breaks the global source-injectivity step:
the observed full word from `b` to `n_j` always has relative gain1 and
reuses the same source. Thus distinct words alone do not establish the
needed source allocation. No infinite Collatz example is asserted by
this observation.

Replacing the exact odd quotient by mere integral quotient also fails.
For the word `(1)` at source1, `(3*1+1)/2=2` is integral but even; the
actual exponent is2. Similarly, dropping the progression-count `+1`
fails already for word `(4)`, source5 in `[4,8)`: its single source
class modulo32 contains one source in that interval, while `4/32<1`.

A source-dependent dictionary is outside the theorem: putting each
whole selected word into its own dictionary would make its description
one piece, while allowing the dictionary constants and word types to
grow. A fixed automaton with recurrent internal branching is also not
excluded; it can accept arbitrarily many alternating cycle words.
The separate simple-cycle automaton corollary states a sufficient
restricted criterion and keeps its finite individual-letter alphabet.

The repayment families preserve one specified original companion.
Their affine slopes approach zero and have unbounded denominators;
the conclusion is failure of a finite fixed affine menu, not numerical
unboundedness of every coefficient or impossibility of a reset
controller. Their sources vary between finite constructions. Neither
family constructs one integer realizing the entire infinite symbolic
sequence. The many-small-exits example explicitly makes local companion
resets and does not claim persistence of the original companion.

The excluded net-height debits have constants uniform in the initial
source. These families do not disprove bounds with arbitrary constants
depending on the one fixed original source `b`, or bounds containing an
additional `log(b)` allowance. In the synchronized large-cost family,
`n=2*3^r*u+1` and a bounded endpoint ratio imply `r=O(log(b))`.
The separate critical-f3/f4 families also have their hidden exponent
`f=O(log(b))`, since their sources grow proportionally to `2^f`.
The many-small-cost construction supplies arbitrarily large compatible
sources without the upper source-height control that would be needed to
refute a source-dependent allowance; one can choose its CRT source larger
than `2^L`, where `L` is the displayed word length. Thus a global potential
tracking initial height, cumulative expansion work or richer companion
state remains open. The exact finite counterfamily statements are
unaffected by this qualification.

## Nonsummable mass must remain on deep, complex words

The following consequence is stronger than saying that infinitely many
complicated witnesses are needed.

**Proposition.** Fix any finite dictionary `D` as above. Suppose that an
infinite injective unit Syracuse orbit admits finite catalogues at each
index of distinct nonempty actual unit-source arrivals through a last
parent different from the observed parent. Suppose their total relative
gain is infinite. Then, for every fixed source cutoff `V`, the subfamily
simultaneously satisfying

`v_w>V`,

`14*len(w)>floor(log2(n_j))`,

`comp_D(w)>sqrt(floor(log2(v_w)))/3`

also has infinite total relative gain.

**Proof.** The words failing the depth condition have summable total
mass by the `/14` shallow-catalogue theorem. The words failing the
complexity condition have summable mass by the growing-budget theorem
with `kappa=1/3`: its strict condition is `1/18<1/15`. The words with
source at most `V` are finite in number globally, by source injectivity,
and have finite total mass because `Gamma_w<=b*exp(27)/v_w`.
The complement of the displayed subfamily is the union of those three
summable sets. A nonnegative series of infinite total mass remains
infinite after deleting a summable subseries. QED.

This applies for every fixed dictionary. For any finite list of
dictionaries, it applies to their finite union, and the retained words
then exceed the complexity threshold for every dictionary in that list.
It does not justify an infinite or source-dependent union of dictionaries.

There is a finite-certificate residual version. Fix the dictionary,
complexity budget and its exceptional source cutoff uniformly. Let
`C_sh*b*exp(27)` and `C_low*b*exp(27)` be the finite shallow and
low-complexity bounds, including their finite source-multiplicity factors.
Then every finite catalogue's mass on words satisfying all three
displayed conditions is at least its total mass minus

`b*exp(27)*[C_sh+C_low+2*sum_(1<=v<=V)1/v]`.

The factor2 handles a finite observed prefix with cycle status undecided;
it can be replaced by1 for an infinite injective observed orbit. The
subfamilies may overlap, so subtracting their separate upper bounds is
deliberately safe. If a sequence of such finite certificates had unbounded
total mass, its deep, complex, large-source residual mass would be
unbounded as well. The statement produces no such certificates.

## Recommended proof obligations after pruning

The mass approach now needs actual deep off-spine arrivals whose complete
exponent words carry nonsummable mass outside every fixed low-complexity
periodic template budget. Infinitely many successful gates, unbounded
depth alone, or a formal change of companion coordinates is insufficient.
For a retained-pair approach, the repayment examples separately require a
potential that controls expansion work or another unbounded state variable,
or a verified change to a new useful companion. None of these necessary
conditions is a lower construction or a descent proof.
