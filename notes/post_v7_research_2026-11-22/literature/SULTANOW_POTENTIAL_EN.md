# Basin potentials, actual odd-window moments and Sultanow's revisions

22 November 2026. The statements below distinguish the public preprint,
the later repository draft and a corollary derived in this session.
The density results use external analytic papers.

## Primary versions and checked interfaces

Eldar Sultanow's *Same Shadows, Different Forests: Cycles and Basin
Densities of Collatz-Type Maps* is publicly posted as version 3 on
19 November after submission on 17 November. Crossref registered
the v3 DOI on 20 November at 01:11:50 UTC. The publisher served
the abstract and metadata, while its direct PDF request returned
HTTP 403. The matching full TeX and PDF are in the author's repository
at commit `e53135ffdd28e60114aaf2d8118605b92b9337a3`, whose subject is
“Paper v3.” The pinned abstract matches the publisher's v3 abstract.
Version 2 was posted 12 November and its complete HTML was accessible.
The v3 source includes the full predecessor potential, a lower Syracuse
profile for its spatial means, exact conservation through a cycle's
backward levels, and the appendix reducing the contribution of the
first-passage tail to a uniform-integrability condition. Its finite
1097-cycle census retains the bound of 40 shortcut steps and
`|c|<=1000`. [Publisher v3](https://doi.org/10.20944/preprints202610.2552.v3)
[Crossref v3 record](https://api.crossref.org/works/10.20944/preprints202610.2552.v3)
[Publisher v2](https://www.preprints.org/manuscript/202610.2552/v2)
[Pinned v3 source](https://github.com/Sultanow/collatz/blob/e53135ffdd28e60114aaf2d8118605b92b9337a3/07%20Basins%20of%20Attraction/docs/main.tex)

The separately edited repository manuscript added the full-profile
moment barrier at `4112dc45947e61fe79fb720061985f3bf0d229fa`
on 19 November, and added the return domination proposition in v4h
at `5542a9d238ee0b5de7bce5cbf1069a396726438d` later that morning.
The v4i draft at `cb850011197ffa8b3e8c3da674151ff5c4fd692b`,
22 November 19:18 UTC, adds Appendix F with off-diagonal
ternary collision recursions and two numerical Syracuse studies.
The repository changelog identifies these as post-v3 edits.
[Draft source at v4i](https://github.com/Sultanow/collatz/blob/cb850011197ffa8b3e8c3da674151ff5c4fd692b/07%20Basins%20of%20Attraction/docs/main.tex)
[Author changelog](https://github.com/Sultanow/collatz/blob/cb850011197ffa8b3e8c3da674151ff5c4fd692b/07%20Basins%20of%20Attraction/docs/CHANGES_v5.md)

The v4j repository draft appeared at 20:17 UTC during the
session. It adds a logarithmic chart, refines exact correlation
reachability and revises the v4i uniform conjecture. The later
revision and the separate counterexample to its revised
conjecture are recorded in the [correlation note](SULTANOW_CORRELATION_EN.md).
[Draft source at v4j](https://github.com/Sultanow/collatz/blob/bc5a1e33982a4702d582de69588163c2784aa2e4/07%20Basins%20of%20Attraction/docs/main.tex)

## Published density programme and relation to guarded mass

Write `T(x)=(3x+c)/2` for odd `x` and `T(x)=x/2` for even `x`.
Theorem 1 supplies logarithmic density for every completely invariant
set when `c>=−1` is odd. It uses Gonçalves–Greenfeld–Madrid's
first-passage transport, summability along geometric log scales and
two incommensurable scales. It removes powers of three dividing
`c` by exact scaling. The predecessor-potential proposition proves
logarithmic density `h(a)` for every fixed target when `3∤c`.
For a nonperiodic target it partitions the basin by its two immediate
parents and the time-zero singleton. It extends the passage argument
to fixed even targets by controlling passage to the fixed odd part.
Natural densities for the wider family are obtained conditional on
Allikvere's uniform transport, and the source gives a separate
Mazur route for `c=1`. This audit read those proofs and their
reported analytic interfaces. It does not reproduce the full
underlying first-passage mixing proofs.
[Sultanow v3 source, Sections 5 and Appendix E](https://github.com/Sultanow/collatz/blob/e53135ffdd28e60114aaf2d8118605b92b9337a3/07%20Basins%20of%20Attraction/docs/main.tex)
[Gonçalves, Greenfeld and Madrid](https://arxiv.org/abs/2111.06170v2)

For `c>=−1` odd, `3∤c`, fix `n` and a residue `r mod 3^n`.
Theorem 3 proves

`liminf_(X→infty) X^(-1) sum_(a<=X, a=r mod 3^n) a h(a) >= [2/ln(4/3)] P(c*Syrac_n=r)`.

Appendix C sums the physical states collected during a first descent
through a target window. It clips the resulting observable before
transporting it to an initial window that permits an exact finite
parity coupling. A drifting walk models the eligible visits there.
We read the model proof, finite valuation budget and transfer to the
actual first descent. The complementary upper mean
`limsup X^(-1) sum_(a<=X) a h(a)<=2/ln(4/3)` remains open.
Corollary 6 proves that this upper mean would exclude unbounded
orbits of positive potential. For `c=±1` that includes every
unbounded orbit by the cited positivity theorems. Its proof adds a
real ascent of height sum asymptotically at least `2X`, distinct
from the first-descent contributions.
[Sultanow v3 source, Theorem 3, Corollary 6 and Appendix C](https://github.com/Sultanow/collatz/blob/e53135ffdd28e60114aaf2d8118605b92b9337a3/07%20Basins%20of%20Attraction/docs/main.tex)

The v3 appendix distinguishes an upper-tail contribution before
the first descent and a separate later-return contribution. V4h
Proposition 15 bounds the relevant later returns by the actual
weighted predecessor potential on certain rare source and marked
target classes. Its proposed unconditioned uniform integrability
of `a h(a)` on odd targets would itself exclude unbounded orbits of
positive potential. For the first-descent estimate alone it suffices
to use the potential stopped at a small cutoff, allowing a different
scope. Our source-prefix mass estimate instead uses fixed observed
targets, prescribed alternate actual first arrivals and reciprocal
charge for their sources. It controls selected subsets of those
arrivals. The current proof gives no global moment of `a h(a)` or
average return upper bound for the entire target window.
[V4h source, Proposition 15 and its proof](https://github.com/Sultanow/collatz/blob/5542a9d238ee0b5de7bce5cbf1069a396726438d/07%20Basins%20of%20Attraction/docs/main.tex)

A 17 November author research note is a direct sibling-density
precedent. At nonperiodic targets it multiplies the exact ratios
`h(a_i)/h(a_(i+1))=1−h(unused parent)/h(a_(i+1))`.
It proves a conditional consequence of a quantitative accumulated
leakage bound and records a finite-source Poisson equation with
the exact time-zero atom. It also gives an abstract harmonic
profile positive on every unit in the known basin of one,
with a bounded spatial first moment yet persistent odd-target
spikes that violate uniform integrability. Those artificial
profile values come from inverse-ray weights. Genuine
predecessor densities retain their finite-source origin.
[Author's boundary-flow and antichain research note](https://github.com/Sultanow/collatz/blob/cb850011197ffa8b3e8c3da674151ff5c4fd692b/07%20Basins%20of%20Attraction/docs/research/spikes/Boundary_Flow_NoGo_and_Antichain.tex)

## Quantitative lower moments for odd physical targets before descent

This is a paper corollary using the first-passage inputs in
Sultanow's proof and the prior linear lower collision energy.
V4i Remark 12(d) applies Jensen to the fixed-residue lower profile
to exclude bounded moments of order at least two for the full
physical potential. Its displayed proof sums over all targets and
uses the full, un-stopped potential. The same conclusion holds on
a dyadic window of odd targets with the cutoff used in the
first-descent upper-tail problem. It has an explicit order of
growth in `X`.

Fix the small positive constant `beta` from Appendix C and set
`X_1=X^(1−2 beta)`. Define `h_X^down(a)=h(a)` when the actual
forward orbit of `a` reaches `[1,X_1]`, and zero otherwise.
For every fixed `c>=−1` odd with `3∤c`, and sufficiently large `X`,

`X^(-1) sum_(X/2<a<=X, a odd) (a h_X^down(a))^2 >= c_c log log X`

with a positive constant `c_c`. For each fixed `p>2` the moment
is bounded below by a positive power of `log X`.

To prove this, in Appendix C take the target window `(X/2,X]`
and count only the single point with dyadic factor one in each
Syracuse block. In the proof's notation this is the term `i=0`.
Every counted physical point `a` now is odd and has a finite
forward passage to `[1,X_1]`, so its contribution is charged to
`a h_X^down(a)`. The orbit segment is injective through the
cutoff. The clipped test is still invariant whenever the
preliminary landing remains above `X`. It therefore has the same
absolute transfer error, uniformly over its selected modulus and
residue, since the reduction lemma only uses the bounded test.

Let `mu=ln(4/3)`, `p_r=P(c*Syrac_n=r)`. The corresponding
marked-walk count uses a single indicator of mean `p_r` for
the last `n` valuations of each block. In the model's proof of
`V(t)`, the count through the first crossing of `t` gives
`p_r E T_t` with at most `n-1` boundary terms, because
`{T_t>=j-n+1}` is independent of the last `n` valuations.
Wald's estimate and the uniformly bounded post-crossing count
give `|V(t)-(p_r/mu)t|<=C(n+1)` with an absolute `C`.
The model second moment and the return-suppression estimate hold
with the same constants after retaining only odd terms. The
physical rounding loss, valuation coupling and clipped test
error are uniform in `n,r`: the good event is the unmarked
budget through the cutoff, and exact residues are used only
after that event. Changing the lower window endpoint replaces
the model's `exp(ell_2)-exp(ell_1)` by `X/2+O(sqrt X)`.
The distance from the lower endpoint to the stopping cutoff
remains at least `beta log X` for large `X`.

Consequently there exists a constant `eta>0` from the
passage estimate such that, uniformly in `n,r`,

`B_r := X^(-1) sum_(X/2<a<=X, a odd, a=r mod 3^n) a h_X^down(a) >= p_r/(2 mu) - C_c [(n+1)/ln X + (ln X)^(-eta)]`.

The only new depth cost in the absolute error is the
`O(n+1)` renewal boundary term divided by the model log-window
width. Take `n=floor(delta log_3 ln X)` for a fixed
`0<delta<min(eta,1)` and let `Q=3^n`. If
`epsilon_X=C_c[(n+1)/ln X+(ln X)^(-eta)]`, then
`Q epsilon_X=o(1)`. With normalized counting measure on
residues the entrywise inequality
`Q B_r+Q epsilon_X>= Qp_r/(2 mu)` gives
`||Q B||_p>=||rho_n||_p/(2 mu)-Q epsilon_X`.
Each residue contains at most `X/(4Q)+1<=X/(2Q)` odd
integers of the band. Jensen in each residue class gives

`X^(-1) sum_(X/2<a<=X, a odd) (a h_X^down(a))^p >= 2^(p-1) ||Q B||_p^p`.

At `p=2`, the prior lower bound `||rho_n||_2^2 >= c' n`
proves the displayed logarithmic-logarithmic growth. At each
`p>2`, retaining only same-branch terms in the moment recursion
gives `||rho_n||_p^p >= lambda_p^n` with
`lambda_p=3^(p-1)/(2^p-1)>1`. This yields a lower bound
of constant times `(ln X)^(delta log_3(lambda_p))`.
The first-descent transport and collision lower bound remain
external written inputs. The uniform depth tracking and odd
restriction above are the session's deductions. A second session
reader independently checked the renewal boundary, clipping
transfer, stopping guard, normalization and Jensen inequality
against the pinned Appendix C.
[Sultanow v3 source, Appendix C](https://github.com/Sultanow/collatz/blob/e53135ffdd28e60114aaf2d8118605b92b9337a3/07%20Basins%20of%20Attraction/docs/main.tex)
[Weaver, paper 9 v2, Theorem 8](https://rstation.ai/problems/collatz/papers/9/v2)

## Later Syracuse and formal verification scope

V4i Appendix F has the same critical off-diagonal identity as
Weaver #9 equations (28)–(29), with the primitive frequency energy
equal to the one-level increment of collision energy. Mahler #164
Theorem 1 states the related affine correlation at general tilt.
The draft's conditional sufficient bound on primitive energy
would give `rho in L^p` for `p<2`, already a proved conclusion
of #9 and the stronger weak-`L²` result #146. A uniform bound on
individual increments is a separate hypothesis; #146 Section 8
explicitly distinguishes it from the proved linear total energy.
V4i's fitted `n^(-1)*0.943^n` Fourier decay uses finite FFT
results to depth 20 and a Monte Carlo search in selected exponent
windows to depth 80. The full maximum and the asymptotic model
remain open beyond the exact scan.
[Draft Appendix F](https://github.com/Sultanow/collatz/blob/cb850011197ffa8b3e8c3da674151ff5c4fd692b/07%20Basins%20of%20Attraction/docs/main.tex)
[Weaver #9 v2](https://rstation.ai/problems/collatz/papers/9/v2)
[Mahler #164 v1](https://rstation.ai/problems/collatz/papers/164/v1)
[Weaver #146 v1, Section 8](https://rstation.ai/problems/collatz/papers/146/v1)

The same appendix's claim that its weighted distance
`delta(h)=sum_e 2^(-|e|) min(v_3(u-2^e),v_3(t))`
is infinite exactly for literal power-of-two dilations has
an exceptional case on the stated space of all affine
isometries `h(y)=u y+t` of `Z_3`. Take `t=0` and
`u=4^alpha` with `alpha` the 3-adic limit of
`e_(j+1)=e_j+3^(2^(4e_j))`, starting from `e_1=1`.
The sparse ternary expansion has infinitely many nonzero
digits and infinitely many zero digits, so `alpha` is
no ordinary integer and `u` is no integer power of two.
Yet the term indexed by `2e_j` grows at least as
`2^(-2e_j)(1+2^(4e_j))`, by the 3-adic valuation of
`4^alpha-4^e_j`. Thus `delta(h)=infty`.
The recurrence started at the concrete maps `g_d` keeps
power-of-two slopes, where the intended distinction by
zero translation is valid.

The pinned GitHub Lean workflow succeeded on 17 November at
`ee5a5b4d83f4`, after the scope listed at the older README pin.
The actual audit source lists finite predecessor, clipping,
transport, return and residue-class declarations. The source,
audit list and workflow status were inspected, with no local
external compilation. The analytic potential, infinite
conservation, first-passage density transport and the proposed
upper profile are paper statements. [Public CI run](https://github.com/Sultanow/collatz/actions/runs/44074682424)
[Axiom audit source](https://github.com/Sultanow/collatz/blob/cb850011197ffa8b3e8c3da674151ff5c4fd692b/07%20Basins%20of%20Attraction/lean/AxiomAudit.lean)
