# Exact row suprema for bounded monotone valuation profiles

17 November 2026. Paper derivation by the coordinator, with the mechanism
checked by the adversarial agent. This is an auxiliary exact reduction for
one class of inverse weights. Monotonicity is an explicit hypothesis here;
it is not assumed in the earlier class-wide lower barriers.

## Statement and notation

Let `F_0>0` and let `F_1,F_2,...` be a positive nondecreasing bounded
sequence, with limit `H`. Write

`u=1/64`, `Delta_j=F_(j+1)-F_j>=0`, for `j>=1`.

Define the finite quantities

`S_*=F_1/(1-u)+sum_(j>=1) Delta_j/(1-u^(3^j))`,

`S_a=F_1/(1-u)+sum_(1<=j<=a) Delta_j/(1-u^(3^j))`
`                   +sum_(j>a) Delta_j*u^(3^a)/(1-u^(3^j))`, for `a>=0`.

All series converge: their positive summands are bounded by
`Delta_j/(1-u)`, and `sum Delta_j=H-F_1`. For the true inverse operator
and `h(n)=F_(nu_3(n+1))`, the exact suprema of row ratios are:

| Target class | Supremum of `Kh(n)/h(n)` |
|---|---|
| `n=1 mod9` | `(16F_0/21+3S_*/16)/F_0` |
| `n=4 mod9` | `(F_0/21+3S_*/4)/F_0` |
| `n=7 mod9` | `(4F_0/21+3S_*/64)/F_0` |
| `n=2 mod9` | `(32F_0/21+3S_*/8)/F_1` |
| `n=5 mod9` | one quarter of the preceding expression |
| `nu_3(n+1)=k>=2` | `(2F_0/21+3S_(k-2)/2)/F_k` |

Consequently their supremum, over these classes and `k>=2`, is the exact
least row-majorant constant for this supplied profile. Each row series
converges because the weight is bounded. No extended-sum ambiguity occurs.

These are sharp suprema over actual positive odd unit targets. The same
suprema hold within any one supplied nonperiodic unit predecessor basin,
using its representatives of all finite ternary unit classes. For an
infinite profile the extremal ternary anchor need not itself be a positive
integer; the statement is a supremum, not a claim of attainment.

## 1. Six exact inverse rows

Every legal exponent belongs to one of two classes modulo six. One class
has parent phase zero; the other has parent phase at least one. Summing
only the phase-zero class gives the following decomposition:

| Target residue modulo9 | Constant coefficient of `F_0` | Variable exponent `e=e_0+6r` | Variable gain coefficient |
|---|---:|---:|---:|
| 1 | `16/21` | `e_0=4` | `3/16` |
| 4 | `1/21` | `e_0=2` | `3/4` |
| 7 | `4/21` | `e_0=6` | `3/64` |
| 2 | `32/21` | `e_0=3` | `3/8` |
| 5 | `8/21` | `e_0=5` | `3/32` |
| 8 | `2/21` | `e_0=1` | `3/2` |

The variable part is the indicated coefficient times
`sum_(r>=0) u^r*F_(nu_3(I_(e_0+6r)(n)+1))`. All these are actual positive
odd unit parents. The table follows directly from
`I_e(n)=(2^e*n-1)/3`, with `2^e*n=1 mod3` and `2^e*n!=1 mod9`.

## 2. Nested residue classes describe the variable phases

For a target in a specified row and every `j>=1`, there is exactly one
least residue `theta_j` in `[0,3^j)` such that

`nu_3(I_(e_0+6r)(n)+1)>=j+1` iff `r=theta_j mod3^j`.

The residues are compatible as `j` grows. To prove this, observe that
`2^(e_0-1)*n` is `-1 mod9`. The displayed phase condition is therefore
exactly

`64^r = [-2^(e_0-1)*n]^(-1) mod3^(j+2)`.

The element64 generates the subgroup `1+9Z` modulo `3^(j+2)`, with exact
order `3^j`. An elementary proof is
`nu_3(64^r-1)=2+nu_3(r)` for `r>0`: the case `3` not dividing `r` follows
by factoring a geometric sum, and each multiplication of the exponent by
three adds exactly one ternary factor. Indeed for `z=1 mod3`,
`z^2+z+1` has ternary valuation one. Thus both the order and uniqueness
claim follow without using a ternary logarithm.

When the target has phase `k>=2`, one has `e_0=1`. Put `a=k-2`.
The compatible residues then satisfy

`theta_j=0` for `j<=a`,

and, for `j>a`, `theta_j` is a positive multiple of `3^a` not divisible
by `3^(a+1)`. In particular `theta_j>=3^a`. This follows either by the
same valuation identity or directly by comparing `64^theta_j` with one
and using `nu_3(n+1)=k`.

## 3. Positive increments give the exact geometric sums

For every finite phase `m>=1`,

`F_m=F_1+sum_(1<=j<m) Delta_j`.

The same formula with all increments gives `H` at infinite phase. Since
all increments and all geometric weights are nonnegative, finite partial
sums followed by monotone limits give exactly

`sum_(r>=0) u^r*F_(parent phase)`
`=F_1/(1-u)+sum_(j>=1) Delta_j*u^(theta_j)/(1-u^(3^j))`.  (1)

Each coefficient is simply the geometric mass of one residue class
`r=theta_j mod3^j`. Thus no distributional approximation is involved.

Without a restriction on the phase of the target, every `theta_j>=0`,
so (1) is at most `S_*`. The compatible tower `theta_j=0` for every `j`
simultaneously maximizes every increment term.

For a target of fixed phase `k>=2`, the constraints of Section2 give
exactly the upper bound `S_a`, with `a=k-2`. The compatible tower
`theta_j=3^a mod3^j` simultaneously minimizes every allowed least residue
and hence maximizes every term. This is a positive-increment argument;
for a nonmonotone profile the conclusion would not follow.

## 4. Sharpness uses finite congruences, not negative target states

The ideal compatible towers correspond to rational ternary anchors,
which need not be positive integer targets. Fix a finite truncation `J`.
Solving its single ternary congruence gives arbitrarily large actual
positive odd targets by CRT. For a prescribed target phase `k`, take
`J>=k-1`, so the same congruence also fixes that phase exactly.
The first `J` increment terms in (1) then equal their asserted maxima.
The remaining total error is bounded by

`(H-F_(J+1))/(1-u)`,

which tends to zero. This proves the sharp supremum assertions.
Inside a supplied nonperiodic basin, use its unbounded representatives
of each finite ternary unit class, as proved in
`agents/B_NONPERIODIC_DOMAIN_WITNESSES_EN.md`. Every unit parent remains
in that same basin. No density lower bound or efficient search is needed.

## 5. A shorter independent derivation of the earlier upper certificate

Take `F_0=1`, `F_1=2917/2000`, and `F_k=2` for `k>=2`. Only `Delta_1`
is nonzero, so the series reduce to

`S_*=232612/114975`, `S_0=856628/574875`,

and `S_a=S_*` for all `a>=1`.

The six relevant maximum ratios are then exactly:

| Row | Maximum ratio |
|---|---:|
| phase zero, `1 mod9` | `174953/153300` |
| phase zero, `4 mod9` | `59978/38325` |
| phase zero, `7 mod9` | `174953/613200` |
| phase one, `2 mod9` | `6998120/4471761` |
| phase two | `223282/191625` |
| every phase at least three | `59978/38325` |

The omitted `5 mod9` ratio is one quarter of the phase-one maximum.
Their maximum agrees exactly with the separate complete18-row periodic
certificate. Thus that upper bound has both a finite-residue proof and
this positive-increment derivation. No floating-point optimizer is used
in this derivation.

## 6. A capped3 profile as an independent exact test

The formula also yields a slightly smaller supporting upper certificate:

`F_0=1`, `F_1=729239/500000`, `F_2=149/100`, `F_k=2` for `k>=3`.

It is a bounded positive monotone profile. Substituting its two nonzero
increments in the displayed formula gives the exact maximum

`Q_3=2175324759894489871/1389999884990893750`
`   =1.56498197113789... < 782491/500000=1.564982`.

The maximum is the phase-zero `4 mod9` row and every phase at least four.
All the other class suprema are strictly smaller. This narrows the gap
with the earlier quadratic lower barrier, without claiming optimality.
The earlier18-row profile remains the input to the depth13 proof, which
already crosses the required integer threshold.

The exact script `verification/R_check_monotone_rows.py` independently
checks all54 unit target classes modulo81 and all54 exponent representatives.
This is a complete periodic table, not a sampled height test: the parent
profile depends only on its residue modulo27; targets modulo81 suffice,
and `2^54=1 mod81` makes the parent phase class repeat. Exponent increases
by54 multiply the gain by `2^(-54)`, so the full row is exactly the finite
representative sum divided by `1-2^(-54)`. Odd positive target representatives
are used explicitly. All row maxima match the positive-increment formulas
exactly, and normal and optimized Python outputs are identical.

No search or optimization of further profiles is needed for this check.
Its purpose is to test the analytical reduction independently and give a
concrete positive example; it is not a proof that arbitrary positive
profiles have a monotone optimizer.

## Scope and research value

The formula reduces verification of a bounded monotone radial profile
with finitely many jumps to finitely many exact rational inequalities.
It also gives a concrete representation for infinite monotone profiles.
It does not show that an optimal arbitrary positive valuation profile
must be monotone, that the global infimum is attained, or that the stated
lower barrier is sharp. Those are different questions.

Positive-kernel row bounds, geometric residue sums and positive-increment
rearrangement are classical mechanisms. This is their explicit application
to these inverse Collatz rows. No priority guarantee is asserted. The
full statement is a paper proof; no Lean verification of the residue/layer
argument is claimed here.
