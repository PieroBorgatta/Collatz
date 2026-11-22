# Transient prefix masks under the tilted source count

22 November 2026. The soft finite anchor construction samples
initial parity words using a Bernoulli tilt, then returns to fair
mass by the likelihood ratio on a narrow odd-count window.
Transient automata can be excluded directly under that tilt.
This avoids charging an absolute fair-mask error against a much
smaller fair marked count.
[Finite anchored clocks and soft prefix alignment](../adversarial/FINITE_SYNCHRONIZED_ANCHORS_EN.md)
· [Earlier fair automaton comparison](../../post_v7_research_2026-11-22/literature/TRANSIENT_DFA_SURVIVAL_EN.md)

## Waiting for a run under biased bits

Use a complete binary deterministic automaton with \(m\)
live states and one absorbing rejection state. Suppose that
rejection is reachable from every live state. At each live
state, prescribe one bit that decreases the length of a
shortest path to rejection. Every such distance is at most
\(m\), since a shortest path visits no live state twice.

Suppose both symbols have conditional probability at least
\(p_0>0\) given every history, even when the probabilities
depend on that history. At step \(i\), let \(p_i\) be the
conditional probability of the prescribed bit. If that bit
occurs, retain the success with probability \(p_0/p_i\),
using a fresh independent uniform random variable. For every
full history the retained success has probability exactly
\(p_0\). Thus the retained successes are i.i.d.
Bernoulli \(p_0\). One can continue them after rejection by
prescribing an arbitrary symbol. A run of \(m\) successes
forces rejection, so survival is bounded by the probability
of no run of \(m\) successes. For a fixed Bernoulli input
with parameter \(p\), choose \(p_0=\min(p,1-p)\).
The automaton that waits for \(m\) consecutive copies of
the rarer symbol attains this bound. The case \(p_0=1/2\)
is the earlier exact fair comparison.

In particular, disjoint length-\(m\) blocks give the bound

\[
 \Pr(\mathrm{survive\ through\ }K)
 \le (1-p_0^m)^{\lfloor K/m\rfloor}.
\]

If the first bit is fixed, as in the odd source construction,
apply this instead to the \(K-1\) remaining bits and the
resulting automaton state.

## Simultaneous exclusion of growing families

At most \(m^2(m+1)^{2m}\) labelled automata are needed for
the union over all machines with at most \(m\) live states.
There are at most \(m\) choices of a size and \(m\)
choices of its start state. Each of the two transitions
per live state has at most \(m+1\) destinations. For a
smaller machine, one may use the same longest run threshold
\(m\). With

\[
 m=m(K)=\left\lfloor
         \frac{\ln K-4\ln\ln K}{\ln(1/p_0)}
         \right\rfloor ,
\]

this whole union has tilted probability \(o(1)\),
uniformly over all these input laws. Indeed
\(Kp_0^m\ge(\ln K)^4\) and the block bound is
\(\exp(-c(\ln K)^3)\) for fixed \(p_0\).
The logarithm of the number of labelled machines is only
\(O(\ln K\ln\ln K)\).

In the finite anchored estimate, the tilt parameters
lie in one fixed compact interval of \((0,1)\).
Their conditional bit probabilities admit a common
\(p_0\). Under each tilt the prescribed small-width
odd-count window and peak tests already have a fixed
positive probability. Removing all of the transient
survivors above preserves a positive probability.
On the retained odd-count window the same fair
likelihood-ratio lower bound as in the finite anchor
proof applies to each individual word. Thus one
keeps its \(\exp(-C\nu_a^2/L)\) weighted factor
without comparison to an absolute fair deletion.
Every retained actual source has already rejected
in every such automaton at the programmed length.
Rejecting states are absorbing, so the assertion
also holds for its full available prefix.

This addition concerns masks defined by prefix-closed
acceptance with a dead state reachable from every live
state. It applies to the stated growing state bound.
The waiting time for a run is classical. The deduction
uses the exact conditional thinning and the particular
tilted reconstruction, without a priority assertion.
