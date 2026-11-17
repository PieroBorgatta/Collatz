# Manual audit of the balanced-absorption input

17 November 2026. This note deepens the D dependency audit by reading one
actual upstream proof chain: Said Duran's fair-bit absorption theorem and
its finite-residue interpretation. It records a coherent manually checked
route, not a fresh Lean acceptance or a certificate that the entire external
archive is correct.

## Primary source and scope

Omar Javier Said Duran, *Consecutive integers coalesce with density one
under the Collatz map: a formally verified proof of a conjecture of Gao*,
paper version 1, publication date 27 September 2026, deposited 28 September
2026. [Paper DOI](https://doi.org/10.5281/zenodo.23003524),
[source supplement v1.0.0](https://doi.org/10.5281/zenodo.23003500).
The Zenodo record supplies the title, byline, version and dates. The actual
paper and source archive were downloaded and read, rather than relying on
the abstract. Their byte hashes and the precise local files are recorded
in `verification/C_Duran_absorption_read_receipt.json`.

The needed input is the paper's Corollary C: if `p_H` is the proportion of
initial residues modulo `2^H` whose two shortcut trajectories have equal
values **and equal accumulated odd counts** at time `H`, then `p_H -> 1`.
This is more specific than density one of the union of unrestricted
meeting events. The relevant formal ingredients are
`MartasGao.martas`, `TejonasGao.transporte`, and
`TejonasGao.canon_modulo`, together with the definition of the canonical
state. The ordinary-map logarithmic-time conclusion later in Tejonas is
not needed here.

Complete source files read in this block and its immediately preceding
continuation are the 20 modules from Momentos through Martas listed in
the receipt, the integer transition file `cadena_completa.lean`, and its
small `rachas.lean` helper outside the formal directory. Tejonas lines
1--500 were read, including the state identification, all one-step cases,
the affine residue transport and periodicity proof. Tejonas's later
ordinary-map/time-bound section was not fully audited. Paper Sections
1--4 were read, including the complete absorption outline in Section 3.

I did not run a Duran compiler or the supplied build scripts. The source
pins Lean 4.32.2 and its own Mathlib revision. Valbuena reports a compatible
port into a different toolchain; this manual read does not independently
accept either build or their transitive axioms. A textual scan of the
inspected source files found no `sorry`, `admit`, custom `axiom`,
`native_decide`, `unsafe`, `implemented_by`, `extern`, or `partial` token.
That scan is not a substitute for compiling the actual root and printing
its axiom closure.

## Exact process being analyzed

The shortcut is `T(x)=x/2` for even `x`, `(3x+1)/2` for odd `x`.
A counted pair stores both current integers and their accumulated odd
counts. Its anchor has the smaller odd count, breaking ties by the smaller
current integer. The canonical live state is `(k,c)`, representing the
other value as `3^k * anchor + c`. Equal values with unequal counts are
still live. Fusion means equality of both values and both counts, and is
absorbing.

The transition uses the next parity bit of the anchor. This bit is not
assumed independent under an arbitrary conditioning on survival. Instead,
the finite residue proof introduces an affine representation
`(3^p*m+a, 3^q*m+b, p,q)`. At `m=0` and `m=1` its anchor choice is the
same and the two anchor parity bits are complementary. Splitting an
integer into `m=2l+d` and iterating proves the exact finite identity

`sum_(n<2^H) f(canon(pair_H(n,n+1)))
 = 2^H * fair_bit_average_H(f, (0,1))`.

Multiplicities of distinct bit words reaching the same state are retained.
The separate affine-lift induction proves that the canonical state after
`H` steps depends only on `n mod 2^H`. These arguments check the actual
finite law used later; no stationary-model substitution is made here.

## Magnitude envelope and the physical excursion clock

For `u(k,c)=|c|/3^k`, the integer transition cases imply, for both signs of
`c` and also at `k=0,1` and fusion,

`u(next_0) <= u/2 + 1/2`,
`u(next_1) <= 3u/2 + 1/2`.

The rational square-root majorants `91/128` and `157/128` have squared
values at least `1/2` and `3/2`, and their mean is `31/32`. Consequently
the fair-bit expectation of `sqrt(u)` is at most 32 from `(0,1)` at every
deterministic time. A **finite** union over times `0,...,h`, with
multiplicities, gives

`P(max_(t<=h) u_t > h^4) <= 66/h`, for `h>=1`.

The extra time factor is paid explicitly. This is not a bound on a stopped
expectation inferred from a deterministic-time bound.

Inside an excursion `k>=2`, stop the process on first reaching `k=1`.
The height `k-1` is harmonic. A mixed step changes the height by `+1` or
`-1`; a shared step leaves it fixed. Stopping additionally at height `L`,
the energy `height*(L-height)` has expected loss exactly one per mixed
step. Its initial energy is `L-1`. Together with the stopped harmonic
height this yields, for any physical horizon, the mixed-count tail

`P(at least n mixed steps before exit) <= 1/L + (L-1)/n`.

The physical-time conversion is separately proved. At a fixed level `k`,
the shared-run recursion is an exact signed-integer word count with
coefficient `3^k-1`. Factoring out its exact power of two shows that a run
of `A+s` shared steps has probability at most `2^-s`, where
`A=nu2(3^k-1)`. The LTE bound used is `A<=2+floor(log2 k)`; both parity
cases and the zero-offset case in the word count are included. The helper
has a different count convention, but the actual clock uses
`RachasEnteras.cuenta`, which checks parity **before** each shared step.
I checked that this is the convention used by its recurrence and by the
clock; the helper's after-step count is not silently substituted.

Tracking the number of mixed steps gives the invariant
`height <= mixed_count+1`. Fixed blocks of length `a+s+1`, with
`a>=2+floor(log2(n+2))`, therefore yield

`P(still inside after n*(a+s+1))
 <= 1/L + (L-1)/n + n/2^s`.

Every comparison is a finite-horizon induction. The long shared run is
not claimed impossible from a large valuation; its small fair-word mass is
what is used. With `N=2^m`, `L=N^2`, `n=N^4`, `a=4m+2`, `s=6m`, this gives
the uniform excursion tail `3/N^2` after `N^4*(10m+3)` steps, for every
integer offset.

## One controlled opportunity and its absorption word

For a bounded entry offset, the proof produces a uniform finite success
probability; this is not yet the assertion of infinitely many successful
trials.

Write `rho=31/32`. During the first interior excursion, the signed
normalized offset equals its initial offset multiplied by the bit-factor
product plus an additive remainder. The one-step additive error is at
most `1/2`. A persistent exit flag shuts off subsequent additive errors;
the product and remainder continue to be multiplied after exit. This
extension is deliberate: it permits uniform deterministic-time moment and
maximum estimates while the exact coordinate identity is used only up to
the actual exit prefix.

The normalized product `Q_t=product_t/rho^t` has a square-root
superharmonic majorant with factor `61/62`. For every finite `D`, the
event `|Q_t|>1` at some time `t` in the inclusive interval `[T,T+D]` has
probability at most `(61/62)^T`. The additive remainder has square-root
moment at most 32, hence its maximum up to `H` exceeds
`R=[128(H+1)Q]^2` with probability at most `1/(4Q)`.
Harmonic height supplies the lower excursion-survival bound `1/(T+1)`.
The physical excursion tail supplies an upper bound on survival to `H`.
All these events are combined on **one common word space** by subtraction;
no independence of the three error events is asserted.

The resulting explicit parameters, chosen before the word, give an exit
prefix at a time in `(T,H]`, with resulting level-1 offset bounded by
`G=3(R+1)`, with probability at least `1/(4(T+1))`. Here
`T=32*max(32,ceil(log2(2+|C|)))` for the entry cap `C`,
`Q=T+1`, `L=16Q`, `n=L^2`, and
`H=n*(2+floor(log2(n+2))+3*ceil(log2(n+1))+1)`.
The integer/rational parameter inequalities are proved explicitly in
ParametrosVentana; the large base inequality is a fixed `decide` proof,
not an unrecorded numerical search.

The complete absorption-word construction was also read. From level 1,
repeated zero bits divide a nonzero even offset until it is odd. A final
one either fuses or gives a positive level-0 gap. At level 0, an even gap
can be halved; an odd gap at least three is sent through a negative
level-1 offset and returned to a positive gap at most `5/6` of the old
gap. Four such tours reduce the binary size by at least one because
`2*(5/6)^4<1`. Induction gives, for every signed offset `c`, an actual
fusion word of length at most

`D(c)=16*(ceil(log2(2+|c|))+1)^2`.

The special offset zero is handled by an explicit five-bit word. No
positive-sign restriction on a level-1 offset has been introduced.

The potentially delicate exit-to-absorption step is `Ensayo.relevo`.
It bounds a reward of the stopped excursion by actual fusion at the
fixed horizon `H+D`. Its proof inducts on the remaining horizon, treating
already-stopped and still-interior states separately. Thus it pays the
uniform word weight `2^-D` after any eligible first exit without merely
substituting the random exit time into a deterministic estimate. For all
entry offsets `|c|<=C`, the block of length `W=H+D` succeeds with

`p = 2^-D / (4(T+1)) > 0`.

## Repeated trials: the critical conditioning check

The state used by the trial protocol contains the original chain state
and a flag marking a newly made `k=1 -> k=2` entry. The guard requires a
current entry and a current offset cap. Restart clears this flag only;
it does not change the next chain transition. An admitted trial depends
on the current guarded state and on having at least `W` deterministic
steps left. It does not test a future exit, future survival, or future
success before deciding to start.

`Repeticion.media_busca` proves the search/continuation expectation by
splitting finite words. Its uniform guarded-state block estimate is
then applied recursively to bound `j` failed complete trials by
`(1-p)^j`. The trials need not be independent. `ConteoEnsayos` separately
proves that at least `1+j(W+2)` guarded entries along a live word force
`j` complete trials. Its count includes the endpoint; the conservative
`W+2` and the one-entry loss on resetting the flag pay those boundary
conventions.

The remaining obligation is to show there are many admissible entries.
Lagartijas does not union-bound a long gap at every one of `h` possible
start times. It kills a gap risk at a new guarded entry or a magnitude
envelope failure. For an augmented state with `i` entries and current gap
age `a`, it uses the nonnegative potential

`(N-1-i)*q + risk_(G-a)` when active and `i<N`, and zero otherwise.

A new entry spends one unit `q` of the remaining-entry budget. A
nonentry step follows the risk recursion. The cases `a>=G` and inactive
states are explicit. Finite superharmonic crossing bounds pay the
probability of any overlong gap by the initial potential. This avoids a
future-conditioned excursion count and avoids an unbudgeted factor `h`.

The frontier part `k=0,1` uses a separate valuation weight. For
`theta=1+1/[4(V+3)]`, `V=24m`, its drift is checked in all four
level/parity cases under the magnitude envelope. In particular the
unreachable/invalid live state `(k,c)=(0,0)` is excluded by the frontier
predicate rather than assigned a false uniform estimate. The inequality
`theta^(V+3)<=4-2theta` pays the two children of an even level-1 offset.
Any active entry is guarded because `|c|=9u` at level 2 and `C=9h^4`.

With `B=(96m+12)(19m+3)`, the frontier gap cost is
`beta=2/theta^B` and `N*beta<=1/(4h^3)`. The excursion cost is
`3/N^2`; the clock budget `N*(N^4*(10m+3)+B+1)<=h=N^6` is proved for
`m>=10`. Combining these gives

`P(alive at h and fewer than N guarded entries)
 <= 3/N + 66/h + 1/(4h^3)`.

This plus the failed-trial estimate is the CF_F inequality used by Martas.

## Limits and the exact downstream conclusion

The block duration and success probability depend on `m`; the proof does
not hold them fixed while sending `m` to infinity. It explicitly bounds
`W+2` by a polynomial in `T`, `D` by a quadratic in `log2(T)`, and
`T(9h^4)<=1024m`. Thus `J*p` grows without bound for
`J=floor((N-1)/(W+2))`. Martas supplies an explicit sufficiently large
`m` for each accuracy index `K`, and proves
`(1-p)^J <= 1/(1+Jp) <= 2^-K`.
The other three errors are each at most `2^-K`. Absorption monotonicity
extends the chosen horizon to every larger horizon. In symbols, the
actual theorem read is

`forall epsilon>0, exists h0, forall h>=h0,
  1-P(fusion by h from (0,1)) <= epsilon`.

Only then is the exact residue transport applied. There is no exchange
of an infinite sum with a target-dependent limit in this step. Fusion
identifies equal odd counts as well as equal shortcut values, which is
precisely the balanced meeting used in the subsequent fixed-basin
adjacent-variation argument. The time and modulus are fixed before the
ordinary source cutoff tends to infinity.

## Result of this read and remaining boundary

I found no specific mathematical mismatch in this inspected route from
the exact transition through Martas and finite-residue balanced meeting.
In particular, the prospective gaps involving stopped moments, future
conditioning, trial overlap, an unpaid physical-time factor, and moving
block parameters are addressed by explicit source arguments described
above. This result is a bounded manual coherence finding; it does not
turn an external manuscript into an independently accepted theorem.

The archive was not rebuilt, its axiom closure was not independently
printed, and the author's toolchain/Mathlib build receipt was not replayed.
The different Valbuena compatibility port was not rebuilt either. Full
Gao logarithmic-time statements and later Garner/Wu consequences were
outside this selected read. On the other upstream branch, Mazur's full
Fourier/renewal/selected-path construction has not been manually audited
to the same depth. Therefore the alternate uniform lower-count route in
`C_D_CESARO_DEPENDENCIES_EN.md` remains an explicitly conditional external
route; no common Cesaro floor has been established locally by this audit.
