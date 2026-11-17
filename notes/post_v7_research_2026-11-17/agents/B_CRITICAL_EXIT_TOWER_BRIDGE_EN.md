# The critical small-f exits return to the existing tower family

17 November 2026. Paper bridge to the recovered post-v6 context. This
does not establish a new tower bound, solve a supplied source's future,
or extend the existing Lean declarations beyond their stated hypotheses.

## Two exact retained-companion controls

The construction agent's critical-exit families have a positive even
parameter `f` with `f=16 mod18`.

For the f3 family, take `f=34 or52 mod54` and

`b3=(2^(f+6)-43)/27`.

Its original companion follows the actual word `(3,3,f)` to1, while
the observed word is

`1113 (1)^(f-1)`

and ends at `N=2*3^f-1`. Every observed nonempty prefix has gain greater
than one; the smallest gain is `81/64`.

For the f4 family, take `f=16 or52 mod54` and

`b4=(2^(f+5)-35)/27`.

Its original companion follows `(4,1,f)` to1, while the observed word

`112 (1)^f`

ends at the same `N`. All its observed nonempty prefix gains exceed one,
and its observed exponents are at most two. The companion in each case
starts at `b_i-2`. These identities and unit congruences have separate
proofs in the construction note and were checked algebraically by the
adversarial agent. They concern varying finite sources, not divergence.

## The exact tower landing

For any positive even `f`,

`S(2*3^f-1)=(3^(f+1)-1)/2`.

The first valuation is exactly2: `f+1` is odd and
`nu2(3^(f+1)-1)=1`. Put `t=nu2(f+2)>=1`. The next valuation is exactly
`1+t`, by the elementary identity
`nu2(3^(f+2)-1)=2+t`. Hence the next state is

`(3^(f+2)-1)/2^(t+2)`.

Write `v=t-1>=0` and `q=(f+2)/2^t`, which is positive odd. Then

`S^2(N)=Q_v(q)=(9^(2^v*q)-1)/2^(v+3)`.

This is precisely the parameterized tower already studied in
`TowerParameter.lean` and `TowerSuffix.lean`. No new unexplained family
is created by these critical exits.

The common congruence class `f=52 mod54` permits every fixed `v>=0`:
choose any positive odd `q=0 mod27` and set

`f=2^(v+1)*q-2`.

Then `nu2(f+2)=v+1` and `f=52 mod54`, so both critical families land
at this `Q_v(q)` after their displayed bursts and the two extra steps.
In this common class `b_i=2 mod3`, so `b_i-2` is a leaf divisible by3.
Its first actual step, of exponent3 or4 respectively, gives a positive
unit below `b_i` and the remaining two companion steps reach1. The leaf
must not be silently called a unit companion.

If one insists that the original `b_i-2` itself be a unit, choose
`f=34 mod54` in the f3 family or `f=16 mod54` in the f4 family.
For each fixed `v`, these are respectively one prescribed nonzero
multiple-of-nine class for `q mod27`:
`2^v*q=18 mod27` for f3 and `2^v*q=9 mod27` for f4.
They remain compatible with every
odd binary residue class by the Chinese remainder theorem. Thus the
same finite-word conclusion below also has a version with original
unit companions.

## Finite universality survives the ternary parameter restriction

The formal theorems `TowerParameter.quotient_modEq_iff`,
`quotient_residue_bijective`, and `quotient_mod_two` currently assume
`v>=1`. With that hypothesis they imply that `q -> Q_v(q)` is a
bijection on every finite binary residue ring and preserves parity.
For every finite positive-exponent word `w`, its exact odd-source
cylinder therefore corresponds to one odd parameter class modulo a
power of two. Imposing `q=0 mod27`, or either unit-companion class
just described, preserves an unbounded set of compatible positive
parameters by the Chinese remainder theorem.

Consequently every admissible finite Syracuse word occurs at the tower
landing of a suitable member of each critical-exit family. Here the
parameter is chosen after the finite word. This is a paper corollary of
the exact-cylinder criterion and the existing quotient residue theorem;
it is not a new checked declaration.

For `v=0` the same conclusion has a direct paper proof: for `q>r>=0`,

`nu2(Q_v(q)-Q_v(r))=nu2(q-r)`

follows from `nu2(9^m-1)=3+nu2(m)` after cancelling `2^(v+3)`.
This gives a finite residue bijection and parity preservation exactly as
above. It does not change the `v>=1` hypothesis of the existing Lean
declarations.

Care is needed with the other module. The existing
`TowerSuffix.finite_suffix_arbitrarily_large` transports words at
`burstEnd(v,s,q)=2*3^s*Q_v(q)-1`, with its specified initial-exponent
guard. It is not literally a theorem that every word matches directly
at `Q_v(q)`. The direct-Q statement here uses the quotient-bijection
and exact-cylinder argument just given.

## The finite prefix can still avoid descent below its original source

Fix `v` and a finite word `w`. The compatible parameter classes above
contain arbitrarily large `q`, hence arbitrarily large `f`. The complete
observed gain through the tower landing is

`[243/2^(v+9)]*(3/2)^f` in the f3 family,

`[243/2^(v+8)]*(3/2)^f` in the f4 family.

Both tend to infinity. The only new losses after the already expansive
burst are the two fixed exponents `(2,v+2)` and the finitely many prefix
gains of `w`. Choosing `q` sufficiently large makes every full observed
prefix, including those two steps and all of `w`, have gain greater
than one. Their actual states therefore exceed the original `b_i`.
Meanwhile the retained companion has already reached1.

This rules out forbidding a fixed finite tower suffix uniformly across
these chosen parameter families, even under the displayed absence of
observed descent. It does not rule out a height-dependent argument,
a new useful companion, or a global rank tracking the inherited data.
The constants and original source vary; no arbitrary `b`-dependent
amortization theorem is refuted.

## Fixed-parameter boundary and research decision

The common restriction `q=0 mod27` excludes the distinguished parameter
`q=1`. In fact all the critical classes above have `f+2=0 mod18`,
so their odd parameter `q` is divisible by9; none contains `q=1`.
No result for that one fixed tower is claimed. More generally,
realizing each finite word using a newly chosen positive parameter does
not show that one positive parameter realizes an arbitrary infinite word.

The concrete lesson is to reuse the project's existing tower boundary:
small critical exits can feed the same unrestricted finite parameter
future. Repeating finite forbidden-suffix filters there would repeat an
already established obstruction. The missing work is a source-specific
height-dependent inequality, a rank, or a controlled new companion.
