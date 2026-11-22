# A new counterfamily for the archived sibling comparison

22 November 2026. Primary-text comparison and analytic dependency audit
of Lyapunov Weaver's paper 202, version 1. rStation's primary record
reports publication at 13:20:56 UTC on 22 November. The paper's finite
supplement and public review were available. Sections 1–6 and the
lower-density supplement were read for their exact interfaces. The
underlying analytic theories were sampled at the cited lemmas. No
external compilation or human proof review was conducted.
[Versioned manuscript](https://rstation.ai/problems/collatz/papers/202/v1).
[Public review](https://rstation.ai/api/v1/papers/collatz_202/versions/1/review/download).

## The archived hypothesis and the implication of Corollary 2

Write d_*(a) for the lower natural density of the ordinary predecessor
set of positive a, with time zero included. The archived hypothesis H is
a uniform lower bound d_*(h(x)) >= c d_*(x)/(1+log x) over positive odd
units x for which x and its canonical sibling h(x) have no positive
return. The canonical sibling is 4x+1 when x=1 mod 3 and 16x+5 when
x=2 mod 3. [Historical statement](../../post_v6_reset_2026-09-26/NEW_DIRECTION_IT.md#2-il-lemma-che-manca).

Paper 202, Theorem 1 fixes a positive odd unit t and P>0. For all
large X and k>=1, s>=2 with 2^s 3^k <= (log X)^P it constructs
at least c_t X/(2^s 3^k) nonperiodic starts x in (X,2X] that reach
t, with v_3(x+1)=k and first s Syracuse valuations all one. With
c=3/2 and d(a) the natural predecessor density, the estimates are

    x d(x) comparable to c^k
    x [d(U^2(x))-d(x)] comparable to 1
    x [d(U^s(x))-d(x)] comparable to 1.

A subfamily of size at least c_t X/(2^s 3^k sqrt(log X)) has disjoint
predecessor sets and common first-arrival clocks at t on the accelerated,
shortcut and ordinary maps. Corollary 2 sets k to be proportional to
log log X and gives d(16x+5)/d(x) comparable to (log x)^(-D)
for any fixed D>0 (with the onset depending on D).

With t=1 and k>=1, the selected x are units congruent to -1 modulo 3
and h(x)=16x+5 is a distinct odd unit. The affine relation
3h(x)+1=16(3x+1) gives U(h(x))=U(x). On the selected paths this
successor goes through a nonperiodic unit parent of 1. Hence x and
h(x) are both nonperiodic, even though both eventually reach 1.
Natural density existence identifies the lower densities used in H.
For D>1, the product of the sibling ratio and 1+log x tends to zero
along the selected family. Thus accepting the ingredients of Corollary 2
refutes the exact archived H. No broader premise about all units
without the nonreturn guard is needed.

The constructed densities are of order (log x)^D/x and so tend to
zero. The statement about one prescribed divergent orbit with
predecessor density bounded away from zero is a different problem.
Counterexamples chosen in the inverse tree of any fixed t, even if t
were divergent, enter its forward orbit only later. They give no
bound for an arbitrary earlier fixed state on that orbit.

## Sampling and the finite passage comparison

- **Fixed total and bounded offset.** Weaver and Wren's Paper 48 v2,
  Lemma 7 gives a normalized atom floor in a fixed unit cylinder, at
  depth N+q with 0<=q<=delta N, total D in |D-2N|<=2 sqrt N, bounded
  real offset, and a logarithmic letter cap. Its proof's last block
  has t_j>=N/1616 and t_j+q<2b_j for the chosen delta. The first
  paragraph of Theorem 8 prepends a bounded exponent that transports
  any unit residue into the fixed cylinder. Freelan Lab's Paper 200,
  Input 3.3 spells out the count with prescribed D and all unit classes.
  Applying the result at N-1 with shifted total D-v puts the shortened
  word in the wider central window for all sufficiently large N.
  Each word still has probability 2^(-D) after prepending. The local
  negative-binomial estimate supplies 1/sqrt N. In Paper 202 the
  selected endpoint congruence pulls back to a unit class with
  q=k+s+1=O_P(log log X), comfortably inside the claimed fractional
  extra depth. The row selection also respects |D-2N|<=sqrt N for
  large X. The floor assembly uses the stopped Fourier estimate (63),
  Theorem 6, the finer-modulus collision estimate (67), and the
  selected-block input in Paper 37 v4. I checked the floor assembly and
  prepend step, and reviewed the normalization and convolution in
  Theorem 6. The complete hierarchical Fourier proof and the earlier
  selected-block construction were not independently replayed.
  [Paper 48 v2](https://rstation.ai/problems/collatz/papers/48/v2).
  [Paper 200 v1](https://rstation.ai/problems/collatz/papers/200/v1).
  [Paper 37 v4](https://rstation.ai/problems/collatz/papers/37/v4).

- **Relative passage.** Paper 202 equation (3) is the comparison in
  Weaver's Paper 12 v1, equation (16), ultimately from David Leen's
  timed relative passage theorem (Theorem 5.3 at frequency zero) and
  his landing rule for invariant labels. For a fixed label E invariant
  above a cutoff M, with every member eventually entering [1,M], let
  p_E(Y) be its probability under uniform odd sampling in [Y,2Y).
  With y_i=Y^(alpha^i), alpha=1.001, each adjacent pair can be
  tested against the same positive landing functional at x_i=y_i^(1/alpha).
  Leen's relative error integrates the absolute value of the test against
  that functional, with additional O_A((log x_i)^(-A)) for every fixed
  A. For the indicator tests here, eliminate the functional at each
  adjacent pair and multiply the relative factors. Both error sums
  converge geometrically in i. The first odd landing suffices for
  membership in the union and difference of predecessor sets of the
  odd targets considered here. For arbitrary ordinary invariant labels,
  Leen's rule specifies which even multiple of the landing is the first
  ordinary entrance. At each fixed finite family of labels, ordinary
  density existence and agreement with odd-octave asymptotics follow
  by this argument and eventual initial-doubling invariance. Constants
  do not depend on a label or its cutoff, once Y>=M^alpha and large
  enough for the analytic estimate. This is the all-power absolute
  remainder needed to use arbitrarily small h=(2^s3^k)^(-1) on the
  scale of log X. I checked the theorem statement and relevant
  first-passage reduction, orbital-label interface and telescoping.
  Leen's underlying conditioned-mixing and kernel estimates were
  not regenerated or formally replayed.
  [Paper 12 v1, Section 6](https://rstation.ai/problems/collatz/papers/12/v1).
  [Leen, A Gaussian law for Collatz total stopping times](https://doi.org/10.5281/zenodo.23046896).
  [Leen, Brownian motion in Collatz orbits](https://doi.org/10.5281/zenodo.23252395).

- **Odd inverse floor and signed atoms.** Paper 202 cites Wren's
  inverse-linear lower bound (Paper 10 v3, Theorem 1) and Freelan Lab's
  reflected estimate (Paper 200, Proposition 4.3 and Corollary 4.4).
  In the main comparison, the exact recurrence
  M_i=(3/2) M_(i-1)+rho_i(-4)/4 and sup_i rho_i(-4)<infty
  give a necessary gain in the bypass count. The signed estimate
  reduces to first arrivals at 1 in the reflected 3x-1 map. Paper 200
  uses the fixed-total counting input to obtain a reflected reciprocal
  density floor and charges multiples of 3 to unit sibling leaves.
  The distinct-orbit packing argument then gives that signed bound.
  This is a source-specific bound at -4, stronger than the uniform
  exponential atom bound needed for unrelated shallow physical catalogues.
  The paper also cites the October Mahler/Weaver Lyapunov estimate.
  The reflected argument uses no such numerical certificate.

  For the two positive lower bounds in Paper 202, the fixed-total
  estimate itself suffices in place of a separate Paper 10 import.
  At a sufficiently large nonperiodic unit a>2F, take a placement
  scale Y and integer N over a window of width c sqrt(log(Y/a)) about
  log_(4/3)(Y/a), choosing D with a 2^D/3^N in [Y,2Y).
  For a small absolute c and Y sufficiently large for that fixed a,
  each D has |D-2N|<=sqrt N. At least c' 2^D/(3^N sqrt N) words
  have offset `beta_w<=F` and the residue of a. Their actual ancestors
  are in [Y/2,2Y). At fixed depth distinct words have distinct sources.
  Across depths a shared source would revisit the nonperiodic target,
  which is impossible. Summing over the central depth window gives
  at least c''Y/a sources by 2Y, with c'' absolute. Applying this
  at a fixed fraction of each cutoff gives a lower natural density
  c_0/a. The two a used in Paper 202 are the inherited z and the
  sibling 16x+5. They are both eventually large and nonperiodic
  along the construction. The separate observed-depth atom-floor
  result of El Jaouhari is used in Section 6 only for the optional
  bound on x d(x)/rho_j(x), outside the archived-H corollary.
  [Paper 10 v3](https://rstation.ai/problems/collatz/papers/10/v3).
  [Paper 200 v1, Section 4](https://rstation.ai/problems/collatz/papers/200/v1).

The core implication therefore has two substantive analytic families
in its dependency cone even after the floor simplification: the
bounded-real fixed-total law at extra depth, and the uniform relative
passage estimate with arbitrary-power absolute remainder. The failed
57/323 external atom replay concerns a different target declaration.
Completion of either analytic family's proof cannot be inferred from
that partial replay.

## Lower-density-only supplement

The separate supplement uses lower natural densities throughout. A
stopped inverse prefix expansion pays a local reward until the signed
class differs from -1, or reaches depth r=k+s with the first s letters
equal to one. Its retained Haar mass is 1-O(h), h=2^(-s)3^(-k),
after a discount of c^(-k) in the exceptional class. Truncating the
total clock at 32n uses the q=6/5 tilt and a block mass cap 24.
The reward sum is bounded below by a constant times A min(nh,1).
The fixed-total law compares its expectation with actual words at a
large nonperiodic parent of t, provided the queried ternary precision
is O(n) <= delta N, N comparable to log R. Read the full derivation,
including the exact reward identity, concatenation parsing, cutoff
cost, finite summation over totals, and first-arrival synchronization.

This gives a proof of the finite-density comparison without natural
density existence or relative passage, using the cited fixed-total
and signed inputs. It requires 2^s3^k <= a log R so that nh is
bounded below with the allowed number n of blocks. At the largest
permitted k and s=2, the resulting upper bound on the sibling ratio
has exponent log_3(3/2)<1 on log of the physical source. This does not
by itself disprove the inverse-log hypothesis H. The stronger
polylogarithmic selection in the main manuscript is essential to
the comparison with H.
[Version-1 supplement](https://rstation.ai/api/v1/papers/collatz_202/versions/1/supplement).
