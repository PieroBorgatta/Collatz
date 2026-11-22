# Sharp finite-state survival before a guarded arrival

22 November 2026. The finite-state comparison is an elementary paper proof.
Its application uses the exact source-band parity budget and the shallow
mass estimate proved in the session's other notes.

## 1. A worst-case absorbing automaton

Consider a complete deterministic binary automaton with an absorbing reject
state, and suppose that each reachable live state can reach rejection. Let
`d(s)` be the shortest length of a rejecting path from state `s`, and use
`d=0` at the reject state. If the largest reachable distance is `m`, then
`m` is at most the number of reachable live states. At each live state,
choose one bit whose transition reduces the distance by one. Call it the
good bit at that state. Choose either labeling at the reject state.

Relabel each input bit online as good or bad using the state just before
that bit. At a fixed start this is a bijection of the length-`M` binary
cube. To invert it, use the state and the next relabeled bit to reconstruct
the next original bit, then update the state. Any input still alive at
time `M` has a relabeled word with no run of `m` consecutive good bits.
Such a run would force rejection from any live state. Thus, with fair
independent input, the rejection time is stochastically at most the
waiting time for `m` consecutive successes, at every finite horizon.
The automaton that counts trailing good bits, resets to zero on a bad
bit and rejects at `m` realizes equality.

This argument applies to any state for which all subsequently reachable
live states have finite rejecting distance. A reachable live closed
component instead admits a positive fraction of inputs surviving forever.
For a time-dependent rule the same proof works when every live state-time
pair has a deterministic future rejecting path of length at most `m`;
define the decreasing distance in the graph that also records time.

## 2. Exact comparison at a growing state budget

Let `Q_m` be the fair run transition matrix on states `0,...,m−1`.
Every bad bit returns to zero, a good bit advances by one and a good
bit at state `m−1` is rejected. For `m>=1` there is a unique
`lambda_m in [1/2,1)` satisfying

`sum_(j=1)^m (2 lambda_m)^(-j) = 1`.

The right eigenvector `h_i=sum_(j=1)^(m−i) (2 lambda_m)^(-j)`
has `h_0=1` and `h_(m−1)>=1/2`, by direct substitution into
`2 lambda_m h_i=1+h_(i+1)` with `h_m=0`. Therefore the
probability `s_m(M)=(Q_m^M 1)_0` of avoiding the run satisfies

`lambda_m^M <= s_m(M) <= 2 lambda_m^M`.

For `m>=2`, `lambda_m>=1−2^(-m)`. At that candidate the
geometric sum is at least one because `(1−2^(-m))^m>=1/2`,
which follows from Bernoulli's inequality and `m 2^(-m)<=1/2`.
The exact equation can be written

`1−lambda_m=2^(-m−1) lambda_m^(-m)`.

It follows that

`−ln lambda_m=2^(-m−1)+O(m 4^(-m))`

uniformly as `m` grows. For any schedule `m=m(M)>=1`,
the extremal survival sum is finite exactly when

`sum_(M>=1) exp[−M/2^(m(M)+1)] < infinity`.

Indeed, where `M 2^(-m)>=3 ln M`, both series are
bounded by a constant times `M^(-3/2)`. Elsewhere,
`m>=log_2(M/(3 ln M))`, so
`M m 4^(-m)=O((ln M)^3/M)` by decreasing monotonicity of
`t 4^(-t)` for `t>=1`. The ratios of their terms
then stay between two positive constants. One strict sufficient
condition is `liminf M/(2^m ln M)>2`. If instead
`limsup M/(2^m ln M)<2`, the maximal run-avoidance survival series
diverges. This last claim concerns an extremal language count,
with no assumption that its words reach a selected Collatz target.

## 3. Actual source-band use

Use `M=floor(log_2 v)` for the positive odd actual source
`v` of a guarded first arrival. For deep arrivals the whole first
`M` shortcut departure bits belong to the arrival word. Every
binary `M`-word is realized once on `[2^M,2^(M+1))` before
selecting odd sources, so the number of eligible sources in a
transient automaton is at most `2^M s_m(M)`.
The deterministic multiplicity bound and reciprocal source charge
then bound this band's deep mass by at most
`2 b exp(27) s_m(M)`. An infinite injective observed orbit
allows factor one in place of two. The choice of automaton can
vary with the band, with the stated uniform distance budget.
If a band has a prescribed finite family of automata, use the
sum of their survival bounds. [Full source parity budget and
shallow estimate](../TERNARY_DEPTH_AND_FIXED_TOTAL_EN.md)

If all completed odd gaps in the actual arrival are at most `m`,
its first `M` shortcut bits avoid `m` consecutive zeros. The
counting bound therefore uses the same sharp run estimate without a
separate truncation into disjoint blocks. A fixed proper subshift
has a finite forbidden factor and so is also contained in such a
finite-state survival class, by using the usual pattern matcher for
that factor. A count of all sources in the automaton can exceed
the sources with constrained first arrivals. The sharp survival
threshold therefore supplies a sufficient summable-mass condition
and does not supply a lower-mass construction at or above it.

## 4. One short parity prefix that rejects every small automaton

The survival estimate also gives a common reset word to the
absorbing reject state for all binary automata with at most
`m` live states, all of which can reach rejection. The state
labels may be fixed as `0,...,r` with `r` live states and one
reject state. Count at most
`sum_(1<=r<=m) r (r+1)^(2r) <= m²(m+1)^(2m)` choices of
transition tables and live initial states. By the union bound,
the probability that some such automaton-start pair survives
a common fair word of length `D` is at most

`2 m² (m+1)^(2m) exp[−D/2^(m+1)]`.

This is less than one for
`D=ceil(16 m ln(m+1) 2^m)`. The lexicographically first
word that kills all the machines is a determinate choice.
It contains every binary factor of length at most `m`,
because the pattern matcher for a pattern of length `r<=m`
has `r` live states and survives exactly until the first
occurrence of that pattern. Counting all length-`m` factors
gives the general lower bound `2^m+m−1` for a common word.

This word can replace the prescribed factor concatenation in
the program's [guarded branching construction](../PROGRAMMED_BRANCHING_EN.md).
Prepend one so it parses as an exact nonempty odd departure word.
The common reset acts from every reachable starting state, so
the extra bit preserves its property. At inverse branching depth
`d`, put `L=log_2 log_2 d` and take
`m=floor(L−2 log_2(L+1))` for large `d`. Then
`D=O(m ln(m+1) 2^m)=o(log d)`. The existing exact bridge
therefore costs `o(d)` shortcut bits and still fits entirely in
the full source prefix. The resulting actual branches avoid
survival under **every** transient machine with at most this
growing `m`, simultaneously for all chosen sources at that
depth. Their relative gains still have the exponentially
decaying bound in the branching construction.

## 5. Prior comparisons and verification scope

Exact fixed-word waiting and avoidance counts are classical.
Guibas and Odlyzko give the generating function with finitely many
forbidden patterns, via their correlations. Huss, Sava and Woess
give the close graph-theoretic precedent. Lemma 2.1 constructs, from
every start, a forbidden path of uniformly bounded length and
probability bounded below. The proof of Theorem 2.4 applies the
resulting loss on disjoint intervals in a Markov chain with
forbidden transitions. That argument gives a bound of the form
`(1-alpha^m)^floor(M/m)` in the finite-state specialization.
The bit relabeling above instead counts overlapping successful runs and
gives the exact extremal tail for arbitrary transient binary
automata. No earlier statement of this exact comparison was
located in the scoped search. Gusev's Section 2 uses a specific
absorbing pattern automaton to get exponential expected
synchronization time from a random input, a closer precedent
for the extremal example. [Guibas and Odlyzko, 1981](https://doi.org/10.1016/0097-3165(81)90005-4)
[Huss, Sava and Woess, Lemma 2.1 and Theorem 2.4](https://arxiv.org/abs/0911.0142v2)
[Gusev, Section 2](https://arxiv.org/abs/1404.6731)

The existence of universal synchronizing words is classical.
Salomaa's Section 6 obtains them by concatenating an individual
reset word for each of the finitely many synchronizing automata.
For one automaton with one sink and `m` live states, the older
shortest reset upper bound is `m(m+1)/2`. Rystsov's theorem is
summarized with proof in Volkov's Proposition 3.3. The short
common word above uses the stronger special assumption of
an absorbing sink and the random survival estimate. Its
Collatz use retains the exact bridge and bound on its physical
clock. [Salomaa, Section 6](https://www.jucs.org/jucs_8_2/generation_of_constants_and/Salomaa_A.pdf)
[Volkov, Proposition 3.3 and Section 1.3](https://www.mathnet.ru/eng/rm10005)

Weaver's Collatz critical-memory paper quantifies entropy loss in legal
ternary inverse policies and Mahler obtains a concrete forbidden
gap word for anchored ballot admissibility. Both use actual
Collatz restrictions in defining what survives. The present
finite-state comparison assumes only binary word survival and
applies it to bound a supplied set of genuine arrivals on a
moving observed trajectory. [Weaver, paper 150 v2](https://rstation.ai/problems/collatz/papers/150/v2)
[Mahler, paper 164, Theorem 2](https://rstation.ai/problems/collatz/papers/164/v1)

The exact finite script
`work/post_v7_research_2026-11-22/literature/check_transient_dfa_survival.py`
(SHA-256 `a3ab66f7a76cdfbc34bbe7e9f47d40daeedaef68a97073c5f9de4c0735787008`)
enumerated every labeled transition table with up to four live
states and one absorbing reject state. For those with finite
rejecting distance at each live state it compared each start's
exact surviving-word counts through time 20 with the trailing-run
extremal automaton for that table's largest distance. All
20,285,980 comparisons passed. The general comparison above is
a paper proof.
