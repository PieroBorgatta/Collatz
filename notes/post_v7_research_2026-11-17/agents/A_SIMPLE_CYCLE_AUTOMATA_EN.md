# A sufficient automaton criterion for the bounded-piece obstruction

17 November 2026. Paper corollary of `B_STRUCTURED_CORRIDORS_EN.md` and its
finite first-arrival version. This is a direct finite-graph argument, not a
new classification theorem for regular languages and not a no-go theorem
for all finite-state algorithms.

## The exact model

Let `A` be a fixed deterministic finite automaton with finite alphabet
`Sigma` consisting of positive integer Syracuse exponents. Edges carry
individual letters; no edge denotes an arbitrary unbounded exponent, a
register update, or an arithmetic predicate. Empty accepted words are
ignored when selecting nonempty arrival certificates.

A state is productive if it is reachable from the initial state and can
reach an accepting state. Prune all other states and edges. Let `N` be the
number of remaining states. Assume every productive strongly connected
component containing a directed cycle is a simple directed **labelled**
cycle: at each of its states there is exactly one internal labelled edge.
Other edges may leave the component.

The word “labelled” matters. Two edges with different exponent letters
from one state to the same successor count as two internal edges and
violate the criterion. A single state with two differently labelled
self-loops is not allowed by this hypothesis, despite having only one
unlabelled neighbour.

## Proposition

There is a finite dictionary `D_A` of nonempty exponent words such that
every nonempty accepted word has a description using at most `2N-1`
pieces, each a single exponent or a power `q^t` with `q in D_A`, `t>=1`.
If `N=0`, there are no accepted words and the conclusion is trivial.

Consequently, along any infinite injective positive odd unit Syracuse
orbit, arbitrary finite catalogues of distinct actual accepted unit-source
words entering through a different last parent have a uniformly bounded
total first-order relative gain. The bound has the form

`sum Gamma_w <= C_A*b*exp(27)`,

with `C_A` depending only on the fixed automaton. No inverse prefix-free
selection is required for this obstruction.

There is also a finite observed-prefix version: if the displayed observed
path is actual and injective, require every selected accepted arrival to
be a first arrival, including exclusion of a time-zero hit. The same
conclusion holds with the source multiplicity factor of at most two from
`B_SOURCE_MULTIPLICITY_EN.md`.

## Proof of the decomposition

Every state on an accepting path is productive, so pruning loses no
accepted word. The condensation graph of the productive components is a
finite directed acyclic graph. An accepting path therefore visits each
component at most once, and spends a contiguous segment in it.

A component without a directed cycle is a singleton without an internal
edge; its internal segment has length zero. In a cyclic component, fix
the path's entry state `u`. Its internal edge sequence is forced by the
unique internal-edge condition until the path chooses an external exit,
or stops at an accepting state. Let `q_u` be the full cycle word starting
at `u`. If the internal segment has length `L`, divide `L` by the cycle
length `ell` to write it as `ell*t+h`, with `0<=h<ell`. The internal word
is `q_u^t` followed by the unique partial cycle word of length `h`. Omit
the power piece when `t=0`, and represent that partial word by individual
letters.

Take `D_A` to contain all cycle words starting at all states of all
productive cyclic components. This is a fixed finite set of nonempty
positive-exponent words. It includes the needed rotations, so no changing
phase or source-dependent dictionary is hidden in the notation.

If the accepted path visits `m` components, there are `m-1` external
transition letters. In each visited component `C`, its remaining internal
partial word has at most `|C|-1` letters. Since the visited components
are disjoint, the total number of connector letters is at most

`sum_(visited C)(|C|-1)+(m-1) <= N-1`.

There is at most one full-cycle power piece per visited cyclic component,
hence at most `m<=N` power pieces. The whole accepted word therefore has
at most `(N-1)+N=2N-1` allowed pieces.

Apply the fixed-dictionary, fixed-piece theorem with `D=D_A` and
`s=2N-1`. Its actual-word, unit-source and different-last-parent guards
are precisely the ones retained here. The finite first-arrival version
uses the same decomposition and the proved source multiplicity bound.
This proves the mass conclusions. QED.

## Why this does not exclude all automata

A productive component with genuine internal branching can accept
arbitrarily many alternations between distinct cycle words. For example,
the prefix-coded regular language `{12,212}*` has a finite automaton whose
block-boundary state has two internal labelled outgoing edges, starting
with exponents one and two. It is outside the stated sufficient criterion.
As discussed in `A_VARIABLE_TEMPLATE_BUDGET_EN.md`, that language has
exponentially many fixed-block words, including words whose minimum
periodic-piece complexity grows rapidly.

Thus a fixed automaton intended to produce nonsummable relative mass must
escape this simple-cycle criterion. Productive recurrent branching is
necessary for escaping this particular obstruction, but it does not
construct a lower mass allocation or establish useful coverage of the
future of a supplied integer. An automaton with arithmetic registers,
unbounded transition labels or a different goal is a different model.

## Attribution and scope

The decomposition of simple-cycle components and the condensation-DAG
argument are elementary established finite-automaton mechanisms. Their
specific application to the actual moving-target relative-gain theorem is
this session's deduction. No equivalence with the complete class of
polynomial-growth regular languages is needed or claimed here. The
literature audit may record that classical classification separately; it
would be an antecedent, not an additional Collatz theorem.

A directly read primary antecedent is Dalia Krieger, Narad Rampersad and
Jeffrey Shallit, *Finding the growth rate of a regular language in polynomial
time*, arXiv:0711.4990v1, submitted 30 November 2007,
<https://arxiv.org/abs/0711.4990v1>. The literature-audit agent read
Lemmas 3–4 and Theorem 5, Section 3.1. That source gives the classical
trim-DFA polynomial-growth characterization and bounded-word decomposition;
its structural result is antecedent, while the moving-target gain
application is the deduction above. The generated PDF also carries a
27 October 2018 date; the citation pins the arXiv version and submission
date rather than treating that header as a separate version. The expanded
published version has a different byline and is not silently substituted.

The adversarial-review and literature-audit agents read this note in full
and checked the graph decomposition, labelled-edge guard, piece count and
mass-interface application. This is collaborating AI review of a paper
proof; no new Lean theorem or independent human refereeing is claimed.
