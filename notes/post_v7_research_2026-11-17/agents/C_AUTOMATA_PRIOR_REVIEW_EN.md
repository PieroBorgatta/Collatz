# Simple-cycle automata: source and semantic review

17 November 2026. I read all of `A_SIMPLE_CYCLE_AUTOMATA_EN.md`.
Its direct sufficient decomposition and mass consequence pass this review.
The dictionary includes the cycle rotation at every possible entry state;
the total connector length is at most `N-1`, and there is at most one
power piece per visited component, yielding `2N-1` pieces. Empty words
and the `N=0` case are handled. Internal **labelled** edges are counted
with multiplicity. The finite exponent alphabet, actual word, unit-source,
off-parent and finite-prefix first-arrival restrictions remain explicit.

## Classical source actually read

Dalia Krieger, Narad Rampersad, and Jeffrey Shallit, *Finding the growth
rate of a regular language in polynomial time*, arXiv:0711.4990v1,
30 November 2007,
<https://arxiv.org/abs/0711.4990v1>, original PDF
<https://arxiv.org/pdf/0711.4990>. I read Lemmas 3–4 and the combinatorial
proof of Theorem 5, Section 3.1. They trim inaccessible/non-coaccessible
states. No minimality hypothesis is required for the DFA. Polynomial
growth forces disjoint simple cycles; contraction gives a DAG and a
finite union of expressions with fixed connectors and starred cycle
words. The elementary decomposition in A is therefore classical. An
arbitrary NFA need not satisfy the converse graph condition: distinct
accepting paths may carry the same word. This is why determinism matters
for interpreting recurrent branching as language growth.

The PDF header also contains 27 October 2018, whereas the arXiv version
stamp is v1 dated 30 November 2007. The later expanded journal paper has
four authors, adding Pawel Gawrychowski, and is titled *Finding the growth
rate of a regular or context-free language in polynomial time*,
International Journal of Foundations of Computer Science 21(4) (2010),
597–618. It should not be conflated with the three-author source read here.

Shallit's author bibliography independently confirms the original
characterization source: Andrew Szilard, Sheng Yu, Kaizhong Zhang, and
Jeffrey Shallit, *Characterizing regular languages with polynomial
densities*, MFCS 1992, LNCS 629, pp. 494–503,
<https://doi.org/10.1007/3-540-55808-X_48>.
The publisher full text was unavailable; its proof was not freshly read.
The 2007 primary paper explicitly attributes and recovers that
characterization. The Collatz contribution is only the application of
this known decomposition to the moving-target relative-mass theorem.
