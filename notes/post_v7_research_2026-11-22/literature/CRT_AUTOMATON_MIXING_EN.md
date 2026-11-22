# Exact residue automata and bounds on the mixing window

Sawon Pratiher's [v8](https://arxiv.org/abs/1608.03600v8) was deposited on 19 November 2026 at 07:54:26 UTC. Its [v7](https://arxiv.org/html/1608.03600v7), dated 28 March 2026, already gives six residue forms and a finite deterministic recurrence with an exact integer parameter. It also reports the terminal-branch bias for a finite initial range. V8 extends the recurrence to arbitrary ternary precision, proves an exact finite ensemble Markov law, identifies the stationary distribution, computes the complete and unit-restricted spectra, proves mixing bounds and expands the terminal classification. Its octave law and upper cutoff remain conjectures. We compared the two versions and read V8 Sections 3–5, Theorem 6.2 and the Section 7 conjecture.

## Finite ensemble and spectrum

Use the shortcut Collatz map with two residue branches on `Z/3^kZ`,

`a_0(r)=r/2`, `a_1(r)=(3r+1)/2`.

The exact lifting theorem (4.1) takes an initial integer uniform on a complete residue system modulo `2^t 3^k`. The `t` departure bits and the initial residue modulo `3^k` are mutually independent uniform choices. Indeed the bits determine one class modulo `2^t` by the Terras–Everett parity bijection, and the Chinese remainder theorem pairs every such class with every ternary residue. Conditional on any of the starting ternary residues, the entire observed ternary path has exactly the law obtained by applying `a_0,a_1` with independent fair choices. The law also holds for any full translated block of that width. For an arbitrary single integer, conditioning on its earlier binary and endpoint information can change future bit laws. [Theorem 4.1](https://arxiv.org/html/1608.03600v8#S4)

For a character `chi_x` on `Z/3^kZ`, the first branch sends its index to `2^(-1)x` and the second lowers its additive conductor by a power of three. Ordered by conductor the operator is block triangular. At conductor `3^i`, multiplication by `2^(-1)` is a single cycle of length `2*3^(i-1)` on primitive frequencies. The block there is half of a permutation cycle. This gives

`det(XI-P_k)=(X-1) product_(i=0..k-1)(X^(2*3^i) - 4^(-3^i))`.

The nonunit starting states are transient and their block consists of half-weight multiplication-by-two cycles and one half-weight loop at zero. Dividing out those factors gives the paper's separate unit restriction formula. I checked the triangular proof, the change of conductor, and the transient factor cancellation. This gives eigenvalue modulus `1/2` apart from stationarity. Coupon-like contraction in the shared-bit coupling requires `k` ones, so its uniform mixing time bound is `2k+O_epsilon(sqrt(k))`. The fixed spectral gap can coexist with a linear mixing time for these nonnormal finite operators. [Theorem 5.1 and Proposition 4.2(a)](https://arxiv.org/html/1608.03600v8#S5)

## The lower cutoff follows from an already available input

Write `pi_k` for the stationary law and `d_k(t)` for the worst-case total-variation distance at shortcut time `t`. The forward chain's stationary law is the projection of the ternary Syracuse series used by Tao. Pratiher's Theorem 5.3 bounds a time-`t` row support `A` by `2^t`. By Cauchy–Schwarz,

`d_k(t) >= 1 - sqrt((2^t/3^k) c_k)`,
`c_k = 3^k sum_z pi_k(z)^2`.

The preprint presents `c_k=2^o(k)` as a sufficient condition for the lower side of its cutoff conjecture. This condition already follows from the published finite-level estimate `c_k<=12k^2` of Weaver, Theorem 8, Eq. (23), also attributed there to El Jaouhari after converting unit Haar to full Haar. The bound gives

`t_mix^(k)(epsilon) >= k log2(3) - 2 log2(k) - O_epsilon(1)`.

For this deduction Weaver's elementary quadratic energy proof can be used alone. The current session independently reconstructed its numerator and mixed-moment steps. Weaver's 14 November [paper #146](https://rstation.ai/problems/collatz/papers/146/v1) additionally states linear finite-level energy via a weak-`L^2` estimate, with a different analytic proof. [Pratiher, Theorem 5.3](https://arxiv.org/html/1608.03600v8#S5.SS2) · [Weaver, Theorem 8](https://rstation.ai/problems/collatz/papers/9/v2) · [El Jaouhari, Sections 5.4–5.5](https://doi.org/10.5281/zenodo.23377671)

Absolute continuity of the projected stationary law gives a sharper lower bound. Let `f` be its full Haar density on `Z_3`, supplied by Tao's fine-scale mixing. For a support `A` of a time-`t` row, its lifted cylinder union `B` has Haar mass at most `2^t/3^k`. Set

`omega(delta) = sup { integral_B f dm : m(B) <= delta }`.

Then `d_k(t) >= 1-omega(2^t/3^k)`, uniformly in the starting residue, since the time-`t` distribution has all its mass on `A`. Since `f` is integrable, `omega(delta)` tends to zero as `delta` tends to zero. For every fixed `0<epsilon<1`, this proves `t_mix^(k)(epsilon) >= k log2(3)-O_epsilon(1)`. More generally `d_k(t_k) -> 1` when `t_k <= k log2(3)-g(k)` and `g(k) -> infinity`. Thus the lower half of Conjecture 5.4 follows from known inputs, including the whole sublinear-window statement just given. Its upper half requires a distinct equidistribution argument. The finite calculations in v8 sample a subset of initial states for `k>=9`, so those high-depth worst-case entries are lower bounds. [Tao, Proposition 1.14](https://arxiv.org/abs/1909.03562v7) · [Pratiher, Conjecture 5.4](https://arxiv.org/html/1608.03600v8#S5.SS2)

The weak-`L²` input of #146 additionally gives the explicit
modulus `omega(delta)<=C sqrt(delta)` by equation (17).
[Weaver #146, equation (17)](https://rstation.ai/problems/collatz/papers/146/v1)

## A strictly sub-two upper clock from joint ternary mixing

This is a paper deduction from the joint residue-and-total
estimate in Weaver and Wren's Theorem 6.
Fix `B>1`. There is a constant `eta_B>0` such that

`d_k(ceil((2−eta_B)k))=O_B(k^(1−B))`.

In particular the worst-case mixing coefficient is at most
`2−eta_2<2` for every fixed threshold between zero and one.
The conclusion improves the clock from the shared-bit coupling
in v8. It uses a separate analytic input and leaves the
`log_2 3` upper cutoff open.

For `t` fair departure bits let `n` be the number of ones.
When `n>=1`, let `j` be the number of initial zeros.
The remaining `D=t−j` bits uniquely parse as `n` odd
departures with positive gap lengths `e_1,...,e_n` of
total `D`, finishing the last gap at time `t`.
On the residue chain the endpoint parity need not be
specified, and both branches in the affine formula are
defined on the whole quotient. For an initial residue
`r`, the final residue after this word is

`3^n 2^(-t) r + beta_n(e_n,...,e_1) mod 3^k`.

The first term includes the initial zeros. The second comes
from reversing the gaps in the forward affine expansion.
Conditional on `(j,n)`, each ordered composition of `D`
into `n` parts occurs with equal probability. Equivalently
its reverse has the law of independent fair geometric gaps
conditioned on their exact total. Write

`h_(n,d)(z)=P(beta_n=z mod 3^k, E_n=d)`.

Each component of the endpoint law, before translation by
`3^n 2^(-t)r`, is exactly the subprobability
`2^(-j) h_(n,t−j)`. Indeed each word in that component
has probability `2^(-j)2^(-(t−j))=2^(-t)`. Using
subprobabilities avoids division by a rare total event.

Let `delta_B>0` be the fractional-deficit constant from
#48 Theorem 6, decreased to at most one half. Take
`m=floor(k/2)`. When `k/(1+delta_B)<=n<k`, that theorem
applies to quotient depth `q=k=n+(k−n)` and gives

`sum_d ||h_(n,d)−A_m h_(n,d)||_1 <= C_B m^(-B)`,

where `A_m` averages on fibers modulo `3^m`. Since
`m<=n`, the difference of the endpoint shifts for any
two initial residues is divisible by `3^m`. It acts
trivially on the averaged vector. The half-`L¹` distance
between the shifted components is therefore at most
`2^(-j)||h_(n,t−j)−A_m h_(n,t−j)||_1`.
For each `n`, the different `j` give different totals.
Dropping the factors `2^(-j)<=1` and summing the joint
bound over `n` costs `O_B(k^(1−B))`.
For `n>=k` the shifts already coincide. The remaining
contribution is at most the binomial probability
`P(n<k/(1+delta_B))`, including the all-zero word.

Choose `eta_B=delta_B/(1+delta_B)`. At
`t=ceil((2−eta_B)k)`, the binomial mean exceeds
`k/(1+delta_B)` by at least `eta_B k/2`, so the bad
probability is exponentially small. The same estimate
therefore bounds the maximum pairwise distance of time-`t`
rows. Averaging the second row using the stationary initial
law proves the claimed bound on `d_k(t)`.
Alternatively restrict the binomial census to a central
window of width `O(sqrt(k log k))` before summing the
joint norm. This yields decay for any `B>1/2`, with
a possibly different coefficient and a logarithmic
factor in the error. A second session reader independently
checked the affine gap reversal, subprobability normalization,
translation invariance, summation, and passage to the stationary
row. [Weaver and Wren, paper 48 v2, Theorem 6 and equations (65)–(66)](https://rstation.ai/problems/collatz/papers/48/v2)

Tao's original full-depth offset mixing keeps the residue
coarse average. Exact geometric odd-epoch operators
couple after `k` odd steps. The new bound needs
the fractional extra depth and the total retained together,
because here the `n` odd departures in a typical fixed
shortcut clock are fewer than `k`. The scoped search
located no earlier use of that joint bound for Pratiher's
fixed shortcut-time chain. [Tao, Proposition 1.14](https://arxiv.org/html/1909.03562v7)
[Pratiher v8, Proposition 4.2 and Conjecture 5.4](https://arxiv.org/html/1608.03600v8#S5.SS2)

## Relation to actual inverse arrivals

Pratiher's residue operator is the forward ensemble at fixed ternary precision. Exact inverse traces instead spend one ternary digit per inverse odd step and impose positivity, legal unit predecessors and actual target selection. The finite energy `c_k` is common to both because it is a norm of the same projected law. It can upper-bound a sum over arbitrary physical targets in one binade by progression counting and Cauchy–Schwarz, followed by an orbit-packing bound. That upper use does not require convergence of a deterministic orbit or any new stationary hypothesis. Neither the finite spectrum nor the octave heuristic yields a lower relative allocation for the supplied orbit. The terminal statements classify integer predecessors of the last odd terms `q_j=(4^j-1)/3` before the first power of two, a different target selection.

The linked code repository returned HTTP 404 when checked.
An independent finite script used exact integer and rational
arithmetic to check 61,320 CRT path signatures for depths one
through four and clocks zero through eight, computed the
integer adjacency characteristic polynomials at those depths,
and checked the stationary distributions through depth four,
including the mass `22/63` at residue eight modulo nine.
Its path is
`work/post_v7_research_2026-11-22/literature/check_pratiher_crt_spectrum.py`
and its SHA-256 is
`6c29302feaa8d772863d74c24a6782d70b64c554c85a86ebf3f39e7df6d1b7e1`.
The cutoff deductions use the external analytic inputs stated
above. No external author script was executed.
