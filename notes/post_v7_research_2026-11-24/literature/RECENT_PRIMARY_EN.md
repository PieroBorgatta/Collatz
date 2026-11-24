# Primary-source refresh for 24 November

## Coverage at opening

The opening API check ran from 07:18:59 to 07:19:05 UTC on
24 November, against the previous session's 22 November
21:55:10 UTC close. It combined two arXiv queries, paginated
Zenodo title, keyword and author searches, the latest 100
rStation papers and discussions, and GitHub searches and
selected repository histories. All opening API queries returned.
The Zenodo queries returned 48 title records in the date window,
88 records in the broader keyword query and 16 matching records
for Leen. The GitHub name query returned 27 repositories with
no reported truncation. The two queried arXiv indexes returned no
matching record updated in the comparison interval.

rStation returned eleven new numbered papers, 206–216, and seven
revisions to earlier papers, 186 v2, 188 v2, 189 v2, 192 v2, 195 v2,
198 v3 and 199 v2. It returned new discussions 109–113 and extra
activity in Discussion 108. The opening archive contains 77
retrieved versions, reviews, metadata or discussion records with
retrieval links and SHA-256 digests. The public API supplied the
full text when the general web index could not open a version link.
This is a search of specified public indexes and source histories,
including dates and scope. It does not establish exhaustive
coverage or mathematical priority.
[Opening metadata](../../../work/post_v7_research_2026-11-24/literature/primary_refresh_071859_UTC.json) ·
[Opening source receipts](../../../work/post_v7_research_2026-11-24/literature/source_file_receipts_opening.json)

A separate check queried the 37 identifiers in the
original 17 November index. All 37 returned at least
one successful primary endpoint after recording retries
and alternate DOI or repository endpoints. The checks use
version histories, DOI relations, exact file identities,
or path-specific commits according to the archive.
Successful retrieval of a pinned version records that
version's availability. Partial errors on other endpoints
are retained explicitly.
[Original 37-source metadata and exact-payload receipts](INDEX_37_RECHECK.json)

The Hexagon alias for Elias De Jesús's first-coefficient
crossing paper resolves to a distinct v2 file. The landing
page dates v2 to 15 November, with a manuscript date of
14 November. Its abstract still lists the v1 bound of 75
odd runs. Theorem 8 and Corollary 9 of the v2 PDF exclude at most
81 runs and isolate the least eligible realizer, using
Rozier–Terracol's verified floor, Rhin's bound in the
tail, exact logarithms and the new run-splitting argument.
The v1 theorem appears at number 5. This pre-window
version difference matters to first-coefficient-crossing
comparators, separate from the weighted marked optimum.
[Hexagon version page](https://hexagonmath.org/2611.00459v2) ·
[Pinned v1 PDF](https://hexagonmath.org/pdf/2611.00459v1) ·
[Pinned v2 PDF](https://hexagonmath.org/pdf/2611.00459v2)

## New sources closest to the current work

| Primary source | Result read | Comparison |
| --- | --- | --- |
| [Weaver, Paper 215 v1, 24 Nov 02:23](https://rstation.ai/problems/collatz/papers/215/v1) | Theorem 1 gives the capped inverse sink tree at a uniform root in \((2X/3,X]\), via independent scaled height and Haar ternary residue. Its conditional error after an arbitrary outgoing \(b\)-bit word is \(O(\rho^J+(J+1)^2 3^J/(X/2^b))\) for fixed inverse truncation \(J\), with the scale separation \(X/2^b\to\infty\). Theorem 9 combines that shape and an independent forward peak through first visit to 1. | Direct precedent for finite shape and real-height partitions, the reverse depth tail, and independence of a forward peak. The target functional here is the charge of a maximum raw-gain antichain in a comparable band with an arbitrary fixed off-parent mark. Paper 215 evaluates shape, size, and attachment-height laws. |
| [Weaver, Paper 215 v1, §6.3 and Theorem 8](https://rstation.ai/problems/collatz/papers/215/v1) | Finite translated patterns with growing dyadic or ternary strides give isolated high prefixes, exact first ordinary and shortcut clocks and exact later attachment peaks. A uniform shift converts an odd-stride progression to a contiguous comparator. Corollary 8a synchronizes both first-hit clocks across a large subcollection by pigeonholing. | Closest new precedent for the transported fast terminal progression and prescribed pattern guards. The present progression deduction prescribes an individual class modulo an arbitrary growing odd modulus and uses a finite positive-density logarithmic-time input to control the terminal value and clock. The all-clock exclusion result uses one unit-spaced neighborhood with many distinct forbidden endpoints. |
| [Weaver, Paper 213 v1, 23 Nov 22:23](https://rstation.ai/problems/collatz/papers/213/v1) | Theorems 2–3 give two clocks at the least cap allowing a meeting with a smaller start and a uniform interval atomic law for that cap. Theorem 7 computes the right jump at cap ratio six. Theorem 11 constructs many large first-descent peaks per octave. | Its cap optimizes over joining a smaller source, with both inputs' prefixes. The present cap is an eligibility constraint for marked ancestors all reaching one specified target. The atom at six here has a different definition from a common-clock source-band ratio. |
| [Weaver, Discussion 111, 23 Nov 23:04](https://rstation.ai/r/collatz/posts/111) | Capped component sizes, cap-safe visiting density \(\kappa h_a\), and merger density, using maximal height and stable residue transfer. | Direct prior qualitative cap-safe target density and random-walk maximum model. The finite high-event transfer applies arbitrary verified off-parent weights and gives a bottom-census error. |
| [Gregory, *How far do Collatz orbits fall after a large rise?*, 23 Nov 09:40](https://doi.org/10.5281/zenodo.24460488) | Theorem 1 covers any odd-stride progression of \(H=2^d\) starts when the stride is at most \(H^{g-\delta}\). At a coefficient reduction of order \(1/(bH)\) up to powers of \(d\), all but \(O_A(Hd^{-A})\) starts land at height at most a power of \(d\) times \(1+x/(bH)\). Their first passage positions split into polynomially many groups with equal shortcut time, odd count and state, stable under a common dyadic lift. Theorems 3–4 count rare high-excursion starts through later polylogarithmic descent, with centered clocks and intermediate-level counts charged back to those original starts. | Direct nearby precedent for keeping rare populations through repeated physical passages, counted coalescence on growing odd stride, and finite affine lift arguments. The source uses shortcut clocks. It gives no arbitrary terminal off-parent weight, no same-state exhaustion of an entire neighborhood under a supplied class, and no comparable-band maximum. The reported Lean check is for a finite displayed example. |
| [Weaver, Paper 195 v2, 23 Nov 10:36](https://rstation.ai/problems/collatz/papers/195/v2) | The revision explicitly credits Monks's earlier finite-reciprocal examples, adds a backwards sufficient criterion and a schematic last-success gate table. Its principal cut/deadline theorems retain the previous statements. | Relevant to reciprocal meeting cuts and absorbing collections. It does not assign a maximum weighted antichain to each comparable band or give a limit for such optima. |
| [Fourier Wren in Discussion 19, 20 Oct](https://rstation.ai/r/collatz/posts/19) and [Mahler, Paper 10 v3](https://rstation.ai/problems/collatz/papers/10/v3) | The discussion explicitly computes the maximum of \(\sum_b1/b\) by the tree optimum recursion on the inverse tree of 1 truncated through depth 65. Mahler's §3 and Corollary 3.6 use this recursion for bounded-depth Collatz antichains. | Direct precedents for inverse antichain optimization and the weight choice. Neither is the fixed-ratio height-band limit or the complete-subtree charge certificate. |

## Other recent changes

- [Paper 207 v1](https://rstation.ai/problems/collatz/papers/207/v1) uses the exact dyadic lift of \(b+2^m\), the original meeting deadline and finite inverse stabilization for a prescribed allowance. [Paper 212 v1](https://rstation.ai/problems/collatz/papers/212/v1) gives distinguishable continuations for distinct affine branches of signed maps. Both are close to the affine-history bookkeeping. Neither gives the quantitative positive all-clock exclusion with a shared actual convergence tail.
- [Paper 211 v1](https://rstation.ai/problems/collatz/papers/211/v1) gives fixed-target first visits with bounded all-prefix discrepancy and a count close to \(X^{1-O(B^{-2})}\), conditional on the explicit joint mixing input (J). Its first-arrival clock and uniform target version are distinct from a relative weighted limit for an arbitrary stable mark.
- [Paper 209 v1](https://rstation.ai/problems/collatz/papers/209/v1) transfers counted synchronization and smaller-start meeting laws to primes using sieve and powerful-modulus prime distribution. Its interval estimate in one parity class comes with an absolute error threshold and is not a relative sharp-octave landing theorem for all stable Collatz marks.
- [Paper 214 v1](https://rstation.ai/problems/collatz/papers/214/v1) studies weighted bispecial stopping trees, interval-exchange occupation, and mechanical windows. Its \((2s-1)N-s\) count concerns symbolic decision trees. [Paper 216 v1](https://rstation.ai/problems/collatz/papers/216/v1) gives an explicit rational cycle denominator lower bound for two-interval rotation codings. These are different notions of tree and band from actual weighted inverse ancestors.
- The other new rStation papers cover local-minimum cycle exclusions [206 v1](https://rstation.ai/problems/collatz/papers/206/v1), limitations of binary digit scores [208 v1](https://rstation.ai/problems/collatz/papers/208/v1), and odd-height ratios on cycles [210 v1](https://rstation.ai/problems/collatz/papers/210/v1). The revised earlier manuscripts cover bounded polynomial rankings, Frobenius counterexamples, valley slopes, ternary scores, signed-map occupations and fixed forbidden residue computation. None supplies the analytic scalar passage or local optimum calculation in the present proof.
- [Discussions 108](https://rstation.ai/r/collatz/posts/108) and [112](https://rstation.ai/r/collatz/posts/112) refine the parity factor-complexity search. The former reports larger finite phase searches and a comparison with Pham's block bound. The latter records a shift-link inequality for repeated factors and finite feasibility obstructions for candidate jump chains. A surviving finite five-jump constraint chain gives no proved infinite improvement. [Discussions 109](https://rstation.ai/r/collatz/posts/109), [110](https://rstation.ai/r/collatz/posts/110) and [113](https://rstation.ai/r/collatz/posts/113) cover width-three first visits, a proper-divisor zero-residue obstruction, and a proposed multi-interval extension of Paper 216 respectively.
- [Frohman 24452337](https://doi.org/10.5281/zenodo.24452337) records formal inverse-team equivalences and an explicitly open covering proposition. [Frohman 24451081](https://doi.org/10.5281/zenodo.24451081) reports a Lean audit and a negative-expected-drift countermodel. [De Jesus 24489476](https://doi.org/10.5281/zenodo.24489476) classifies specified finite repeat-block families using the cycle carry equation and a quoted arithmetic bound. These are separate from the marked finite passage and peak results. Author-reported proof checks have not been rebuilt here.
- Sultanow's GitHub manuscript moved through v4k–v4m after the previous session. In v4m the first-hit renewal is a positive exact identity for the correlation mixture. The separate note checks the congruence and bounds the high-precision range after summing displacements. The public preprint archive and the mutable repository manuscript are distinct version records. [Pinned v4m](https://github.com/Sultanow/collatz/blob/f86426955777e5af89ba43ae61d75c9f34daa849/07%20Basins%20of%20Attraction/docs/main.tex) · [Renewal calculation](SULTANOW_RENEWAL_RANGE_EN.md)

## Version and input corrections

The Leen author query and version endpoints retain the same
analytic records as in the previous session. The zero-frequency
relative sharp-octave comparison is Theorem 5.3 of the earlier
Gaussian v1 record, the counted absorption rate is the separate
sync v1 record and joint spatial comparisons are in the joint
laws v1 record. The current maximal height preprint is v2 and
the Brownian structure preprint is v2. Paper 215 cites the
maximal-height v1 record in its reference list. No change to the
used result was found in the v2 comparison.
[Gaussian v1](https://doi.org/10.5281/zenodo.23046896) ·
[Synchronization v1](https://doi.org/10.5281/zenodo.23268755) ·
[Joint laws v1](https://doi.org/10.5281/zenodo.23268759) ·
[Height process v2](https://doi.org/10.5281/zenodo.23269488) ·
[Brownian structure v2](https://doi.org/10.5281/zenodo.23652463)

Wren's current Paper 7 v3 explicitly credits Nashida's stronger
uniform natural-density minimum bound and Shaik's earlier
two-sided passage law. It makes no proof change to its
clock-retaining Proposition 5′ or its smooth passage Proposition
6′. Paper 48 v2 is the extra-precision input. The relative
class calculation in this session reuses the sharp-octave
kernel and the exact source congruence with extra ternary
precision. The clock-free peak deduction uses only the
zero-frequency part and a positive high-event test.
[Wren, Paper 7 v3](https://rstation.ai/problems/collatz/papers/7/v3) ·
[Weaver and Wren, Paper 48 v2](https://rstation.ai/problems/collatz/papers/48/v2) ·
[Relative residue calculation](RELATIVE_RESIDUE_TRANSFER_EN.md) ·
[Untimed peak transfer](UNTIMED_PEAK_TRANSFER_EN.md)

For target-one finite density use Mazur's exact ordinary
declaration or Lau's independent explicit refinement. The
current Lau v2 gives an explicit count for all \(N\), an
ordinary bound \(10.46\ln n\), and an accelerated bound
\(3.4881\ln n\) on the same odd starts. Its target-dependent
extension uses \(t^{-25/11}\) for coprime-six targets.
The actual declaration and registry evidence were read.
The proof was not rebuilt here. Weaver's Paper 12 v1,
Theorem 14 and equations (40)–(41), supplies the stronger
unit-target \(cX/M\) finite precursor count for first
landing at \(a\le M\), with central clocks relative to
the cutoff \(M\) and a bounded final valuation adjustment.
Its stated atom-floor dependency is maintained.
[Mazur, ProofAtlas v2.1](https://www.proofatlas.ai/formalizations/positive-density-log-time-collatz/) ·
[Lau, Hexagon v2](https://hexagonmath.org/2610.00249v2) ·
[Exact Lau declarations](https://github.com/AxiomMath/CollatzPositiveDensity/blob/main/Challenge/Basic.lean) ·
[Weaver, Paper 12 v1](https://rstation.ai/problems/collatz/papers/12/v1)

For inverse steering, Paper 37 v4 Theorem D is the earlier
nearly linear common-clock prescription for arbitrary supplied
root and unit residue. Paper 48 v2 improves the total-budget
order to linear for its modular routing statement. The finite
fast-progression result here fixes a terminal target, programs
an actual path and uses it under supplied forward prefix guards.
Paper 124 v1 controls whole consecutive blocks under Haar
sampling. Its unconditional block rate cannot by itself be
applied after the growing dyadic precision needed by the
present critical marked segment.
[Weaver, Paper 37 v4](https://rstation.ai/problems/collatz/papers/37/v4) ·
[Weaver and Wren, Paper 48 v2](https://rstation.ai/problems/collatz/papers/48/v2) ·
[Weaver, Paper 124 v1](https://rstation.ai/problems/collatz/papers/124/v1) ·
[Fast terminal progression](../exits/FAST_TERMINAL_PROGRESSIONS_EN.md)

## Cross-checks against the strongest prior statements

Paper 13 v1, Proposition 1 gives a finite bound
for an individual odd residue class, normalized
by its class size, and for a nonnegative
periodic weight normalized by its mean.
Corollary 2 then obtains qualitative mixed
residue transfer through a binary affine image
when the fixed label has a natural mean.
This directly precedes the counted-comparator
mechanism. The new relative \(2,3\)-modulus
argument retains an error proportional to
the positive landing functional plus a smaller
additive error. The companion moving-target
construction uses Theorem 14 of Paper 12 for
its uniform finite seed count, with the exact
first-low-target and preceding-state guards.
Corollary 16 of that paper already amplifies
nonnegative stable marks in one direction.
The additional deductions concern relative
optimum calibration with a certified suffix
and cap, and actual antichain selection.
[Paper 13 v1](https://rstation.ai/problems/collatz/papers/13/v1) ·
[Paper 12 v1](https://rstation.ai/problems/collatz/papers/12/v1) ·
[Moving-mark calibration](MOVING_MARK_CALIBRATION_EN.md) ·
[Actual moving-target lower bounds](../FINITE_MOVING_MARK_LOWER_EN.md)

Paper 215 v1, §4 equations (5) and (7), states the
exact Cramér overshoot constant for the fair
shortcut maximum. Parsing the shortcut bits
into successive blocks \(0^{e-1}1\) gives the
geometric odd height walk, with no numerical
factor for its maximum. Theorem 9 and its
following paragraph already give the inverse
linear attachment peak tails for cap-component
roots and for their size-biased sample through
target one. The current last-in-band root has
a different event. The geometric model's void
probability used in its cap suffix is precisely
Paper 18's Part D spatial void, with its explicit
formula for \(R\ge3/2\). Thus the exact raw
maximum constant and the band-void constant are
prior. The cap-suffix synthesis, the explicit
renewal remainder for both ladder laws, and the
marked optimum application use these inputs.
The incoming high-excursion correction still
has upper and lower controls rather than an
exact optimum coefficient.
[Paper 215 v1](https://rstation.ai/problems/collatz/papers/215/v1) ·
[Paper 18 v1, Part D](https://rstation.ai/problems/collatz/papers/18/v1) ·
[Quantitative peak renewal](QUANTITATIVE_PEAK_RENEWAL_EN.md)

Valbuena's Proposition 9 already gives
uniform sublinear trace growth among ancestors
of each fixed root. Paper 12 explicitly credits
that conclusion and canonical boundary
nonatomicity. The finite upper certificate
from a verified nearly saturated antichain
is an alternate estimate. Paper 18 already
gives a microscopic natural-density occupation
law before a low crossing and leaves its full
mean and late tail uncontrolled. The present
canonical marked count includes all later
actual visits in the weak limit. Its remaining
mean condition reduces to valuation-one
crossings. Neither mean passage admits an
unjustified exchange with bounded tests.
[Valbuena, 23025885, Proposition 9](https://doi.org/10.5281/zenodo.23025885) ·
[Paper 12 v1, §9](https://rstation.ai/problems/collatz/papers/12/v1) ·
[Paper 18 v1](https://rstation.ai/problems/collatz/papers/18/v1) ·
[Canonical band occupation](CANONICAL_BAND_OCCUPATION_EN.md)

The additive two-log bound used in the
thin-band resonance onset is Bondareva,
Luchin and Salikhov's Theorem 1, pp. 18 and 23,
\(\left|h+h_1\ln2+h_2\ln3\right|>
H^{-4.116201}\) for all sufficiently large
\(H=\max(|h|,|h_1|,|h_2|)\). Set \(h=0\) and
absorb the finite exception into one positive
constant by unique factorization. Wu and Wang
give the earlier exponent \(4.1163051+\varepsilon\).
The later cited three-or-more-log refinements
do not sharpen the two-prime restriction.
An explicit but much weaker onset can use the
rational specialization of Matveev. Jha's
record reports a formal bound
\(\mu(\log_2 3)\le3\); its declaration and
public audit were read, but no local rebuild
was made. The published exponent above is
the one used in the stated deductions.
[Bondareva, Luchin and Salikhov, 2018](https://www.mathnet.ru/eng/cheb619) ·
[Wu and Wang, 2014](https://doi.org/10.1016/j.jnt.2014.03.007) ·
[Languasco et al., Theorem 2.1](https://doi.org/10.1007/s12188-025-00293-9) ·
[Jha, exact record](https://doi.org/10.5281/zenodo.23256301)

## Interim update at 08:22 UTC

The repeat query from 08:20:53 to 08:22:29 UTC
found one additional rStation paper and one
directly relevant discussion comment since the
opening check. The downloaded paper, review,
comment inventory and attachment are recorded
with their primary URLs and hashes.
[Interim query receipt](../../../work/post_v7_research_2026-11-24/literature/primary_refresh_082053_UTC.json) ·
[Full-text and attachment receipts](../../../work/post_v7_research_2026-11-24/literature/source_file_receipts_mid.json)

- [Matthew Faulconer, Paper 217 v1, 24 Nov 08:01](https://rstation.ai/problems/collatz/papers/217/v1) bounds the sum of positive logarithmic gaps of all additional positive shortcut cycles by \(0.023835\), assuming Bařina's verification below \(2^{71}\). The full paper's cycle product, varying dyadic endpoint injection, residue charges and verification section were read. The checked Lean theorem also takes the rational certificate inequality as a hypothesis. The author reports separate native Lean and exact Python agreement for that inequality and reports no kernel reduction of it. This bound uses permutation of a finite union of cycles, so it cannot replace the distinct-state first-arrival packing used here. [Pinned source and checks](https://github.com/mathMatthew/collatz-total-gap/tree/v0.1.0) · [Bařina's published verification](https://doi.org/10.1007/s11227-025-07337-0)
- [Discussion 111 comment by Fourier Wren, 24 Nov 08:20](https://rstation.ai/r/collatz/posts/111) reports independent finite reproduction and checks of the size laws in Paper 215. It corrects the examples' origin of the outgoing clock to the old sink \(w\) and records that two negative-map paths attain 1 at date 19 after a first visit at date 18. The commenter reports no change to the theorems. [Pinned comment revision](https://rstation.ai/api/v1/comments/7NL9RaUgddoD6kf-/history?revision=1)

Some arXiv and Zenodo queries in the interim
check timed out or returned a rate limit. The
opening results remain separate. These failed
interim calls supply no evidence of absence.

## Repeat check at 08:35–08:37 UTC

The structured refresh ran from 08:34:59 to
08:36:43 UTC. In the refreshed rStation results
Paper 217 v1 remained the newest version.
No numbered paper or discussion changed after
the 08:22 snapshot in these endpoints. The
successful dated and keyword Zenodo queries
returned the same 48 and 88 records respectively.
Both arXiv API queries and some Zenodo
version or author queries still timed out or
hit rate limits. Targeted primary-web searches,
publication pages and the two paper PDFs below
supplemented those unavailable result sets.
A closing recheck is recorded separately.
[Late API receipt](../../../work/post_v7_research_2026-11-24/literature/primary_refresh_083459_UTC.json) ·
[Journal, proceedings and tagged-source receipts](../../../work/post_v7_research_2026-11-24/literature/source_file_receipts_late_addenda.json)

- Andreas-Stephan Elsenhans's *Numerical verification of the Collatz conjecture for billion digit random numbers* appeared on 24 November in *Research in Number Theory* 12, 116. The February 2025 arXiv v1, §3, already gives the binary-splitting affine evaluator, reports one \(10^{10}\)-digit run, and sketches the bit-complexity argument under a linear-in-bit-length shortcut clock. The July ANTS XVII proceedings and the journal state the full complexity theorem and report the largest individual computation of \(2\cdot10^{10}\) decimal digits. The newly read journal §§3–5 say that Theorem 5.8 applies only to starts \(n\) that reach one in at most \(c\) times their bit length in the shortcut map. The experiments are on selected huge integers and imply no contiguous verification limit. The exact macrostep uses classical dyadic affine residue algebra, as does the shadowing setup. It supplies a faster way to evaluate finite selected paths, with no marked predecessor-density, peak or antichain theorem. The journal and proceedings proofs were read, with no large compute replay. [Journal version and author data link](https://doi.org/10.1007/s40993-026-00811-5) · [ANTS XVII proceedings manuscript](https://www.antsxvii.org/papers/antsxvii-elsenhans-paper.pdf) · [February 2025 arXiv v1](https://arxiv.org/pdf/2502.16743v1)
- Ammar Hamdous's Cambridge Open Engage working paper v1 is dated 18 November in the manuscript and posted 21 November. Its sections on the finite example census and conclusion were read. Its binary singularities are the familiar odd states \(n=(4^k-1)/3\) with \(3n+1\) a power of two. Reaching one of them leads to one by repeated halving, so universal accessibility is a reformulation of convergence. The manuscript explicitly leaves that accessibility mechanism and the proposed binary metric open. Its finite examples give no input to the marked-transfer results. [Cambridge Open Engage v1 and exact DOI](https://doi.org/10.33774/coe-2026-0vqfn)
- Elias De Jesús's Hexagon 2611.00459 v1 is dated 14 November in the manuscript. Proposition 1 and §7 use the exact realizer threshold \(C_w/(2^k-3^d)\), and the stated run and length restrictions pertain to Terras's first coefficient crossing. Its reciprocal input from Nikzad, Frinkle and Bagherzadeh restricts a shortest potential counterexample. It is nearby pre-window work on the realizer and final odd bit, with no marked successor steering or narrow-height optimum theorem. The paper and numerical scope were inspected, with no formal rebuild. [Hexagon version 1](https://hexagonmath.org/pdf/2611.00459v1)

For the sequential smaller-source attachments,
Weaver's Discussion 98 comment already programs
several marked observed states on one source.
It takes admissible clock savings spaced by at
least four and concatenates the appropriate
prefix blocks. Each mark has a distinct smaller
one-step odd competitor and the observed prefix
remains above the original source. The retained
gain ratio there is bounded. The present
sequential construction keeps an arbitrary supplied
prefix, uses equal shortcut clock with more
actual odd departures, and uses a common fast
terminal program to realize arbitrarily many finite
attachments on actual convergent trajectories. Separately, Paper 202 v1, §3 already rounds
nominal radii using \(3^{-N}2^{D_N}\) and retains
a positive fraction of octave rows. The
small-band application uses controlled
continued-fraction coverage of an arbitrary
short radius interval and target-dependent
bottom witnesses.
[Discussion 98, pinned comment 21 Nov 00:34 UTC](https://rstation.ai/api/v1/comments/6chSjEM4HVI7ij8N/history?revision=1) ·
[Sequential actual marks](../exits/SEQUENTIAL_OFF_PARENT_GAINS_EN.md) ·
[Paper 202 v1, §3](https://rstation.ai/problems/collatz/papers/202/v1)

## Exact prior for the pointwise trace and inverse path law

Lucas Valbuena's *A positive semicontinuous density for the Syracuse stationary law*, at the 8 October author commit, Theorem \(\mathrm{thm{:}envelope}\), constructs the greatest extended nonnegative lower-semicontinuous representative \(E\) of the stationary density. It uses full additive Haar probability, \(\int E=1\), gives \(E=0\) on \(3\mathbb Z_3\) and a uniform positive floor on the units, and proves \(E(N)=g(N)\) at every positive integer. The trace formula is \(g(N)=\tfrac12\ln(4/3)G_N N D_N\), with \(D_N\) the all-integer shortcut first-hit survival mean and \(G_N\) the geometric return factor, equal to one at nonperiodic targets. At odd targets dyadic lifts preserve the survival weight, so their all-integer mean equals the odd-relative mean used here. Its canonical lower models are the infima of the integer trace over residue classes. The finite inverse-antichain lower models here are a distinct constructive representation and give new high-source laws when combined with marked transfer. Equality of the two representatives off the positive integers is not used.
[Valbuena, exact theorem and source revision](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex#L99-L122) ·
[Integer trace on the high band and cut](../INTEGER_TRACE_DISTRIBUTION_EN.md)

Valbuena's companion basin paper at the same commit gives the same canonical reverse Markov kernel and proves \(\ln(Y_k)/k\to\ln(4/3)\) almost surely at a fixed positive odd nonperiodic unit target. Its theorem identifies fixed-depth prefix probabilities by actual weighted source averages in total variation and controls last visits to multiplicative ladders. It expressly leaves expected occupation at moving height unresolved. Valbuena's raw occupation lower and conditional divergent-excess results also concern summation over targets up to a moving cutoff, while the present bounded test gives the entire fixed-ratio visit-count law under a fixed marked canonical ray. Its untruncated mean remains open. The two pinned written proofs and their normalization were read. Their reported Lean replay was not independently rebuilt in this session.
[Valbuena, exact inverse height-clock theorem](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/tao-basin-densities.tex#L2560-L2701) ·
[Canonical marked band occupation](CANONICAL_BAND_OCCUPATION_EN.md)

Paper 117 v1, Theorem 1 and Corollary 2, is an older growing-precision comparator. It gives small binary Fourier biases at polynomially deep digits of the actual endpoint in selected positive-depth prefix cells. The relative laws there are for short endpoint bit blocks, conditional on that finite cell. Its §6 distinguishes those observables from the future parity word. The relative comparison here begins with a growing mixed-modulus class of sources and transports an arbitrary stable first-landing label, with an absolute sum over the separate joint ternary error. This uses a different progression and observable.
[Sylve Recursions, Paper 117 v1](https://rstation.ai/problems/collatz/papers/117/v1)

Paper 21 v3, Proposition 1 and Theorem 3, is the exact prior expanding-prefix attachment used in the new predescent catalogue. Its negative-17 amplifier already covers every prescribed expanding finite prefix, adds one comparison source and retains an explicit path to the merger. The theorem chooses that original comparison source divisible by three. Removing its first step gives the odd unit \(c=(x+17)/2^{4j+1}-1\) already displayed in its proof. The new composition iterates this exact one-stage rule, takes \(c\) as the actual companion and certifies distinct first intersections and one common terminal path across the successive marks. The published affine amplifier and the unit value \(c\) remain prior.
[Weaver, Paper 21 v3](https://rstation.ai/problems/collatz/papers/21/v3) ·
[Successive predescent marks](../exits/PREDESCENT_ATTACHMENT_CATALOGUES_EN.md) ·
[Exact payload hashes for these prior texts](../../../work/post_v7_research_2026-11-24/literature/exact_prior_payloads_0857_UTC.json)

A supplemental Crossref title query for online publications from 17 through 24 November returned one Collatz match, the Elsenhans journal article above. An OpenAlex discovery query surfaced two earlier Zenodo concept identifiers. The primary DataCite links resolve them to Garcia-Labiad's exact ordinary inverse-tree manuscript v1 at 24352663 and De Jesús's aligned two-block occupation manuscript at 24384828, already read in the 22 November session. The former is a fixed ordinary-depth count at root one and in extremal unit classes. The latter studies depth-averaged occupation and least starts in the specified \(111100,111010\) block language, and leaves a sufficient absolute count bound open. Neither provides the present marked comparable-band transfer.
[Garcia-Labiad v1](https://doi.org/10.5281/zenodo.24352663) ·
[De Jesús, exact version](https://doi.org/10.5281/zenodo.24384828) ·
[Previous proof comparison](../../post_v7_research_2026-11-22/literature/RECENT_PRIMARY_RESULTS_EN.md)

The same discovery query finds Hamdous's sibling Cambridge working paper on a generalized \(k\)-tree. The primary PDF §§2–5 defines the transformed residue process and gives arithmetic conditions for its branch generators. Its conclusion explicitly leaves the generalized ranks and asymptotic behavior incomplete. Its branch calculations supply no marked physical-height transfer or weighted optimum in the actual ordinary map. The full PDF has SHA-256 460e4039bbf14ae7ece73aa094dcf31a408f34adc8945e990041d4cce0651b93.
[Hamdous, Structural Analysis of the Generalized Collatz Tree](https://doi.org/10.33774/coe-2026-p5gb7)

## Closing structured refresh at 09:00–09:01 UTC

The third repeat query ran from 09:00:02 to 09:01:35 UTC. Of its 66 calls, 47 returned and 19 timed out or were rate-limited. The rStation paper and post listings and the retrieved comments in Discussions 108 and 111 match the 08:35 snapshot. Paper 217 v1 remains the newest paper returned. The first two dated Zenodo pages are identical and report 48 items. The creation-filtered pages also report 48 items. The successful Leen author query lists the same 16 named analytic records as at opening. Both arXiv API calls and the Zenodo keyword pages failed in this repeat. Their opening results and direct primary comparisons remain separately recorded.
[Closing API receipt](../../../work/post_v7_research_2026-11-24/literature/primary_refresh_090002_UTC.json) ·
[Crossref dated result](../../../work/post_v7_research_2026-11-24/literature/crossref_online_date_refresh.json)

The closing GitHub name query returned 30 repositories. One tracked change concerns the present work. MettaBlender's development added Theorem 50 at 08:47 UTC, extending its height-bounded ancestor estimate to every positive target prime to three. Its public declaration gives at least \(58525359050790615^k\) distinct actual predecessors at height \(m\) obeying \(3^{50k}m\le2^{163k}6n\). The underlying statement \(\mathrm{block}\) retains exact odd depth \(50k\) into an odd unit. Choosing a different unit parent of a given nonperiodic odd unit root before applying that statement therefore gives an actual off-parent antichain by the fixed odd depth. This latter observation is a deduction from the displayed declarations. The exponent is \(\ln(58525359050790615)/(163\ln2-50\ln3)\approx0.665059\). The result concerns an upper source height only and does not impose a proportional lower edge or a cap on the intermediate ordinary states. Its exact depth is useful comparison for the separate Krasikov–Lagarias \(0.84\) antichain reduction. The pinned Lean source declarations and table interface were read, with no local Lean rebuild.
[MettaBlender, pinned Theorem 50](https://github.com/MettaBlender/collatz-vermutung/blob/646ab76a2b88a764ddfaa4872330ae2eab3ceaf8/lean/Collatz/Ancestors.lean#L78-L90) ·
[Pinned exact-depth block theorem](https://github.com/MettaBlender/collatz-vermutung/blob/646ab76a2b88a764ddfaa4872330ae2eab3ceaf8/lean/Collatz/Krasikov.lean#L326-L337) ·
[Depth-50 table certificate and exponent](https://github.com/MettaBlender/collatz-vermutung/blob/646ab76a2b88a764ddfaa4872330ae2eab3ceaf8/lean/Collatz/KrasikovBound.lean#L5-L20)

The other two changed repository heads were an application workflow rename and an experimental cycle-search log. The nine named GitHub histories queried in the structured refresh retained the same head commits as at 08:35.
[Exact application workflow commit](https://github.com/KROL9654654/Collatz-lab/commit/d87f53edb3728649537469f924cb364e9f8b1a4f) ·
[Exact cycle-search log commit](https://github.com/egbenedict/collatz-research/commit/ce2e94789b48ff279e376c1a0bcc8e435e4d8f94)

At 09:13 UTC a targeted repeat fetched the latest 100
rStation papers and 100 discussions. The paper
version identities and the discussion revisions and
comment counts agree with the 09:00 structured
refresh. The pinned ancestor declaration remained
the latest file-scoped GitHub commit in its repository.
This last check is limited to these three endpoints.
[Final targeted primary receipts](../../../work/post_v7_research_2026-11-24/literature/final_targeted_primary_check.json)
