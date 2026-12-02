# The critical return operator

## What v3 measured

At the critical phantom node `(12,2,1)`, a hit is an odd integer
`n = 103 + 256t`. By the exact-cylinder theorem, the hits are precisely the
sources with Syracuse exponent prefix `w = (1,1,2,1,1,1)`. Write `L = 6`
for its length and `A = 7` for its exponent sum. The v3 sampling code
used the best-shadow rule described below. The pure rule retains the
same state, normalization and weights. For each of the `2^T` sampled
parameters, it follows the orbit to its first
subsequent hit or first descent below the source. A return to parameter
`t*` contributes weight `2^(-δ)`, where `δ = bitlen(t*) − bitlen(t)`.
The matrix divides each row by the number of sources in its class. The
state consists of capped valuation, odd part modulo four, and hit counter
modulo four. The counter just cycles the same reduced matrix through
four copies and preserves its spectral radius.

## Renewal theorem

**Paper proof.** Let `W` consist of positive exponent
words of length `k+L` starting and ending in `w`, with no intervening
occurrence of `w`, and satisfying `2^E_j < 3^j` for every `1 ≤ j ≤ k`,
where `E_j` is the exponent sum through step `j`. Set `β = E_k`, and
write `⟨·⟩_T` for the mean over `0 ≤ t < 2^T`.

1. Each word in `W` is realized on one source class modulo `2^β`.
   For its least nonnegative representative `t_e`, its return takes
   `t = t_e + 2^β u` to `t* = t*_e + 3^k u`.
2. The limits of the return fraction and mean return weight are
   `p = Σ_W 2^(-β)` and `ρ∞ = Σ_W 3^(-k)`, respectively.
3. On a source class modulo `2^s` for which compatible return words
   have `β ≥ s`, each arrival residue modulo `2^j` has the same
   limiting share `2^(-j)`, both for counts and for weights.
4. The reduced limit matrix is `a πᵀ`, with
   `π(v,o) = 2^(-v-2)` for odd part `o ∈ {1,3}` and `a` the
   vector of conditional mean return weights. Its nonzero eigenvalue
   is `πᵀa = ρ∞`.

**Proof.** The exact cylinder of the full word has modulus
`2^(β+A+1)` and is contained in the hit class. At step `j`,
`n_j = (3^j n_0 + C_j)/2^E_j` with `C_j > 0`. The slope condition
keeps all prefixes through step `k` above the source. The occurrences
of `w` determine the hits, hence the return at `k` is the first.
Increasing `t` by `2^β u` changes the integer at that return by
`256·3^k u`.

To control the tails, take `J ≥ L` and discard the fewer than `J`
sources with `n_0 < J`. Survival for `J` steps implies
`n_j = (3^j/2^E_j)n_0 P_j`, with
`1 ≤ P_j ≤ exp(1/3) < 2` for `j ≤ J`. In particular
`E_J ≤ J log₂3 + 1`. The eligible words comprise at most `3^J`
compositions with prefix `w`. Each exact cylinder contains at most
`2^(T−(E_J−A)) + 1` sampled sources. The sum of the density terms is a
lower-tail probability for `J−L` independent geometric exponents
with law `Pr(e=i)=2^(-i)`. The moment at `s=1/2` is
`E[2^(-s e)]=1/(2√2−1)`. Chernoff's inequality thus bounds the
surviving fraction by `C θ^J + (3^J+J)2^(-T)`, with
`θ=√3/(2√2−1)<1`. For fixed `J`, a surviving prefix with
`2^E_j > 3^j` at some `j ≤ J` must have
`n_0 ≤ C_j ≤ 2J·3^(J−1)`. This follows by using the preceding
survival bound `2^E_i ≤ 2·3^i` in the sum for `C_j`.
Such short exceptions have vanishing density. First taking
`T→∞`, then `J→∞`, justifies summing the limits over all words,
since each return weight is at most one.

On a fixed cylinder let `λ=3^k/2^β=2^g μ`, with `1≤μ<2`.
In the dyadic block starting at `2^i`, write `x=t/2^i`. Since
`t*=λt+c`, the limiting bitlength increment is
`floor(log₂(λx))` away from its jump. The cylinder is equally spaced,
so the weight average within it converges to the integral
`2^(-g)[(2/μ−1)+(2−2/μ)/2]=1/λ`. Multiplying by the cylinder
density `2^(-β)` gives `3^(-k)`. The same limit holds over
complete dyadic cutoffs by summing the blocks.

Under the hypothesis in part 3, a cylinder is contained in the
specified source class or disjoint from it. The congruence on `t*`
then restricts `u` to one class modulo `2^j` because `3^k` is odd.
This divides the count and weighted limits on the cylinder by
`2^j`, using the same integral for the subprogression. The survival
estimate permits summation. The exact source-class check documented
in the review verifies the hypothesis for the refined states. Taking
the arrival class `t* ≡ 2^v o (mod 2^(v+2))` gives the stated
row factorization. Averaging the row factor against the source
density gives the mean weight in part 2 and hence the eigenvalue.

## Closed form and numerics

**Finite executable checks.** Truncating the series as in the A1
replay gives `ρ∞ ≈ 0.030795205` and `p ≈ 0.104903753`. The radius
reported by direct matrix iteration is as follows.

| T | Script 75 (stored) | Script 75 (replay) | Pure (replay) |
|---:|---:|---:|---:|
| 12 | 0.029411 | 0.029411 | |
| 14 | 0.030297 | 0.030297 | |
| 16 | 0.030261 | 0.030261 | 0.030438 |
| 18 | | | 0.030742 |

The pure rule uses the first hit. Script 75 tracks the best
shadowed phantom, which can record a return later and reduce its
weight. The renewal theorem uses the pure rule.

## Scope of the averaged result

The fixed-cylinder counts and survival bound apply to arbitrary
integer cutoffs, giving natural densities for return frequencies.
The ratio `n_0/n*`, set to zero on nonreturns, converges within each
cylinder to its reciprocal slope and has mean `ρ∞` in natural
density. The bitlength-weighted mean has the same value along
dyadic cutoffs.
The limiting averaged statement associated with v3 Conjectures 9–10
is a renewal identity. The published uniform bound in `(T,j)` and
the signature closure in `j` are separate questions.

A sourcewise factor would make the recorded state sufficient
for the individual source's return behavior. Phase 10 excluded
this in `phase10_gate10B_provisional_decision.md` and
`phase10_gate10B_conditional_closure.md`. The averaged factor in
part 3 gives the arrival law within a sampled source class.
The comparisons in `phase10_master_report.md` (script 103) exhibit
its effect in the finite data.
In the binary cylinders themselves, the periodic phantom `−73/49`
has exponent sequence `(1,1,2,1)^∞` and keeps producing
slope-expansive first returns.

## Lean certificates

**Lean-checked finite matrices.** The `97/2000` bound is for the
complete `T=10, j=32` matrix, independently reconstructed in exact
arithmetic. The separate `T10CriticalSymbolic.lean` file contained
100 of 148 entries. The complete matrix in
`verification/lean/T10CriticalSymbolicComplete.lean` is now checked
to be row-substochastic and to satisfy `ρ ≤ 7/250`.

## Errata for v3

The original `T10CriticalSymbolic.lean` certificate concerned the
truncated matrix. In the table's “core action” column for `T≥12`,
the entry at `T=16, j=16` should be `0.0209`. The printed
`0.0169` is the radius of the core.

## Conclusion

The spectral line closes with an exact renewal formula for the
averaged critical return operator. Pointwise orbit bounds remain open.
