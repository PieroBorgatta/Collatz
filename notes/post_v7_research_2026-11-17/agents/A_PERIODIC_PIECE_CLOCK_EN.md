# A semantic periodic-piece clock before a first arrival

17 November 2026. A mathematical proof and a standalone Lean verification
map for the local clock used in the structured-catalogue theorem. The
clock mechanism already appears in the local U05 note and has literature
precedents, including Weaver paper15. Its purpose here is to verify the
actual-word and nonreturn guards, including contracting pieces; it is not
claimed as a new periodic-shadowing theorem.

## The statement and its exact guards

Let `q` be a nonempty word of positive Syracuse exponents, of length `k`,
total exponent `a`, and affine constant `C`. Write the signed integer

`d=2^a-3^k`.

Let `q^t`, `t>=1`, be actual from a positive odd entrance state `x` to
`y`. Suppose this repeated piece lies within an actual trajectory before
its first arrival at a specified target. More precisely, there are
`b,j,L,n` with

`x=S^j(b)`, `j+t*k<=L`, `S^L(b)=n`,

and `S^i(b)!=n` for every `0<=i<L`, including `i=0`.
Then

`2^(a*t)*(d*y-C)=3^(k*t)*(d*x-C)`,

`2^(a*t) divides d*x-C`,

`d*x-C!=0`,

and consequently

`2^(a*t)<=|d*x-C|<=|d|*x+C<=(|d|+C)*(x+1)`.

In particular

`a*t<=log2(x+1)+log2(|d|+C)`.

The binary logarithms in the last display are real; the formal natural
logarithm corollary gives the corresponding integral upper bound
`a*t<=floor(log2((|d|+C)*(x+1)))`.
No expansive-gain hypothesis, no global absence of positive cycles, no
density theorem and no decision about the target's future is assumed.

## Proof

Write `P=3^k`, `Q=2^a` and let `C_t` be the affine constant of `q^t`.
The append identity gives

`C_(t+1)=P^t*C+Q*C_t`.

Induction, without dividing by `Q-P`, proves

`(Q-P)*C_t=C*(Q^t-P^t)`.

Actual matching gives the exact affine equation

`Q^t*y=P^t*x+C_t`.

Multiply by `d=Q-P` and combine the two equalities to obtain the signed
scaled identity in the statement. Coprimality of powers of two and
three then gives `2^(a*t)|d*x-C` over the integers.

If `d*x-C=0`, the first actual copy of `q` has endpoint `x`: its affine
equation becomes `Q*S^k(x)=P*x+C=Q*x`. Since `Q>0`, this is an actual
positive return after `k>=1` steps. But any trajectory through its first
arrival has distinct states, including the final target. The indices
`j` and `j+k` both lie at most `L`, so such a return is impossible.
Hence the signed residual is nonzero.

A nonzero integer divisible by `2^(a*t)` has absolute value at least
that power. The triangle inequality gives the upper bounds. Since `C>0`
for a nonempty word, the final positive upper bound can be logged. QED.

## Why a first-return interpretation would be wrong

Take `q=(2)` and `x=1`. Then `d=1`, `C=1` and the residual is zero.
Every power `q^t` is actual because one is fixed. For `t=2`, the proposed
unguarded height bound would read `16<=4`, which is false.
A positive first return to one must therefore not be called a first
arrival in this clock theorem: time zero already visits the target.
This example explains why the nonreturn guard cannot be silently
removed for contracting dictionary blocks.

For contrast, `q=(1,2)` has `d=-1`, `C=5`, so its residual is `-x-5`,
which is automatically nonzero at every positive entrance. The generic
signed argument includes that expansive case and the contracting case
without conflating them.

## Formalization boundary

The standalone source is `../verification/A_PeriodicPieceClock.lean`.
It uses the existing `PhantomWord` structure only for a nonempty list of
positive exponents; that structure imposes no expansive-gain condition.
The imported exact-word theorem turns actual
`SyracuseWordMatchesFrom` into the affine equation, and the append API
provides the repeated constant identity.

The accepted semantic chain checks:

1. repeated constant identity;
2. signed scaled identity from an actual repeated-word match;
3. residual divisibility by the full consumed power of two;
4. nonzero residual from an actual nonreturn;
5. absolute-value and source-height clock bounds;
6. nonreturn from an actual first-arrival repeated word;
7. the semantic clock for that first-arrival piece;
8. the same clock for a repeated window inside a global first-arrival
   trajectory;
9. the corresponding natural binary-logarithm exponent budget.

The global-window statement takes its actual repeated match, window fit,
actual global arrival and exclusion of every earlier target occurrence as
explicit premises. It does not merely assume the desired scalar affine
identity or nonzero residual. Thus it addresses the precise guard needed
by the source-band structured-word counting proof.

The final source snapshot passes `lake env lean` with one compiler thread
and a 4 GiB memory limit. The transitive `#print axioms` closures for all
nine roots contain exactly `propext`, `Classical.choice` and `Quot.sound`.
The receipt `../verification/A_PeriodicPieceClock_receipt.json` binds
source SHA-256 `89921bce784d40e12a3ee398224ce7043671958a8d57c022f048971f6fe44148` and the successful compiler
log. This acceptance uses the repository's pinned Lean 4.29.1 with cached
Mathlib revision `5e932f97dd25535344f80f9dd8da3aab83df0fe6`; it is not a cold
dependency rebuild or an independent/current-kernel replay. The full structured-description count, shallow/
deep split, composition with word-catalogue source multiplicity, and mass
theorem remain paper proofs;
checking this local clock does not formalize that entire chain.
