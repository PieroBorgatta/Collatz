# Source-band width and the phase of an exact ordinary clock

22 November 2026. A sixfold band is enough to give every
central ordinary clock in the finite anchored construction.
For narrower bands there is an actual phase obstruction,
including for paths that are outside the specific construction.
A narrower band can still support common clocks when the
verified suffix phases have sufficient overlap.
[Finite anchored exact clocks](../adversarial/FINITE_SYNCHRONIZED_ANCHORS_EN.md)

## Actual first-entry paths exclude a positive clock proportion

Let a positive odd source \(v\in[X,WX)\) first enter
\([1,B]\) at the odd state \(a\le B\), counting odd-to-odd
states. Suppose the entrance has \(j\) odd steps and
ordinary time \(t_a\). If \(R_a^{\rm pre}\) is its
logarithmic affine correction in base two, the actual
ordinary clock satisfies

\[
 t_a=j\log_2 6+\log_2(v/a)+R_a^{\rm pre},\qquad
 R_a^{\rm pre}=\sum_{u\text{ odd before }a}
               \log_2(1+1/(3u)).
\]

All prior odd states exceed \(B\). They are distinct, since
a repetition before first odd entry would prevent that first
entry. The corresponding finite shortcut path is injective
up to entrance. The finite trajectory packing bound
\(O(Y^{19/20})\) on each dyadic interval \([Y,2Y)\)
therefore gives

\[
 0\le R_a^{\rm pre}\le C B^{-1/20}
\]

by summing the reciprocal contribution over heights above
\(B\). This estimate uses only finite simple paths and has
no dependence on source, target, time or any convergence
hypothesis.
[Attributed finite trajectory packing](../../post_v7_research_2026-11-17/DEPTH13_AND_GROWING_BUDGET_EN.md)

Fix an ordinary suffix of length \(h_a\) following the
entry. Put \(\mathsf L=\log_2 6\). The total integer
clock \(t=t_a+h_a\) must lie in the phase arc

\[
 t-\log_2(X/a)-h_a
 \pmod {\mathsf L}\quad\in\quad
 [0,\log_2 W+C B^{-1/20}]\pmod {\mathsf L}.
\]

The rotation by one on this circle is irrational, since
\(2^i=6^j\) with positive integers \(i,j\) is
impossible. It is uniformly equidistributed in the initial
phase on long intervals of integers. For any fixed
\(W<6\), take \(B\) large enough that the displayed
arc has length smaller than \(\mathsf L\).
Along any central ordinary window with length tending
to infinity, the fraction of clocks impossible for all
such first-entry paths is at least

\[
 1-\log_6 W-O(B^{-1/20})-o(1).
\]

Thus a uniformly narrower source band cannot support
every central clock at one given first-entry anchor.
This is a support restriction on actual Collatz paths.
For a varying finite list of anchors, the single-anchor
conclusion remains valid separately at each one.

Leen's histogram paper proves a direct phase-arc precedent
in the basin of one. Its ordinary-clock version of
Theorem E uses the full terminal residue support and
the interval width to detect empty clocks in a short
source window. Here the residue support is small because
**only** the prefix above a prescribed first-entry cutoff
contributes. The argument extends to arbitrary actual
first-entry anchors and finite verified suffixes.
[Leen, *Gaussian but not locally Gaussian*, v1, Theorem E and its ordinary-clock paragraph](https://doi.org/10.5281/zenodo.23252397)

## When a narrower band admits synchronized exact clocks

Consider finitely many verified pairs of an anchor \(a\le B\)
and its ordinary first-hit suffix of length \(h_a\) into
its assigned target \(y\). All anchors are positive odd
units and \(B\) contains the relevant targets and observed
parents. Suppose the selected clock at target \(y\) is to
be \(t+d_y\), with fixed integer offsets \(d_y\).
Define the anchor phase

\[
 \chi_a=h_a-d_y-\log_2 a\pmod{\mathsf L}.
\]

Suppose that all these phases lie on one arc of length
\(\zeta<\log_2 W\), where \(1<W<6\).
Then the finite exact-clock construction works on the
narrower band \([X,WX)\) at a positive fraction of all
central integers \(t\) once \(X\) meets its entrance
cutoffs. At each anchor its count remains
\(\gg X/(B\sqrt{\ln X})\), with the constant allowed
to depend on a fixed interior phase margin. The constructed
paths can impose the balanced prefixes and guard conditions
of that proof.

Indeed choose \(\varepsilon>0\) with
\(\zeta+4\varepsilon<\log_2 W\), and lift the arc
to \([c,c+\zeta]\). For the global phase
\(t-\log_2 X-c\in[\zeta+2\varepsilon,
\log_2 W-2\varepsilon]\pmod{\mathsf L}\),
the ideal radius

\[
 H_n=a\,2^{t+d_y-h_a}/6^{n+1}
\]

has a unique choice in
\([2^{2\varepsilon}X,2^{-2\varepsilon}WX]\)
for every anchor. A bridge
\(r=(2^E a-1)/3\asymp_\varepsilon B\) can be
chosen large enough in its unit exponent class that
the loss from this nominal radius is smaller than
\(1-2^{-\varepsilon}\). The exact loss before the
programmed-prefix intercept is
\(1-(1-1/(3r+1))(1-\beta/r)\), with
\(0\le\beta\le F\) from the bounded-real atom floor.
The prefix adds at most \(3^K/X\) fractional
loss, which tends to zero at the chosen small
\(K/\ln X\). The actual \(v\) lies between
\(H_n2^{-\varepsilon}\) and \(H_n\), hence in
the narrower band. All changes to the nominal-radius
logarithm are bounded, so the central total and extra
ternary-precision checks remain those of the finite
anchor construction. Uniform equidistribution gives
a positive fraction of candidate integers \(t\).

One consequence concerns equal **excess** clocks
along a supplied finite observed segment. Let the
observed ordinary clock from its start \(b\) to
\(y\) be \(d_y\), and let \(R_y^{\rm obs}\)
and \(R_a^{\rm suf}\) be the measured corrections
on the observed and anchor-suffix paths. The exact
clock identity gives

\[
 \chi_a\equiv-\log_2 b+R_a^{\rm suf}
                       -R_y^{\rm obs}\pmod{\mathsf L}.
\]

If these differences lie in an interval of length
less than one, the theorem works on one complete
dyadic octave \([X,2X)\). This condition can be
checked from the verified paths. It also follows
uniformly on accepting Weaver #196's stated
simple-positive correction bound \(4/3\).
Then every correction lies in
\([0,\log_2(4/3)]\) and the total difference-span
is at most \(2\log_2(4/3)<1\). That stronger
universal specialization retains the finite input
quoted by #196. The measured-phase version uses
only the stated atom floor and actual suffix data.
[Weaver #196 v1, Theorem 1](https://rstation.ai/problems/collatz/papers/196/v1)
