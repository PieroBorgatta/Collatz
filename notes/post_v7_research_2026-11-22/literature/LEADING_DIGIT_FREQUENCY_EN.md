# Explicit high-window numeral digit frequency

Freelan Lab's Theorem D gives high-window frequency of any numeral
word within a bounded number of leading digits. It gives computable
constants in radices other than powers of two and existence for
consecutive odd states when the radix is a power of two. A finite
rational-approximation argument gives computable constants in the
second case. It also gives a direct recipe in the mixed `2`–`3` case.
The result concerns most significant digits of individual integer states.
[Freelan Lab, paper 203 v1, Theorem D and Sections 7.1–7.2](https://rstation.ai/problems/collatz/papers/203/v1)

## A finite grid estimate

Let `A` be a union of `J` closed arcs on the unit circle, and
let `p/q` be a reduced rational with `|alpha-p/q|<1/q^2`.
Suppose the observed phases have the form `z+n alpha+u_n`
for distinct `0<=n<q`, with `|u_n|<=1/q`.
If an observed phase lies in `A`, its grid point `z+np/q`
lies in the `2/q` neighbourhood of one of the arcs. The grid
points form a subset of `q` points spaced exactly `1/q` apart.
An arc of length `t` expanded by `2/q` on each side catches
at most `qt+5` grid points. One may first merge overlapping
arcs so the lengths sum to the measure `lambda(A)`. The
number of observations in `A` is at most `q lambda(A)+5J`.
The bound is uniform in the phase `z` and subset of indices.
The same proof applies to `-alpha`.

Fix a radix `r>=2`, a digit word of length `m>=1`, and a
rational tolerance `0<epsilon<1`. For large enough `L`, the
normalized significands in `[1/r,1]` of integers that omit the
word among their first `L` digits lie in a union `B_L` of closed
base-`r` cylinders of length `r^(-L)`. For integers with at least
`L` digits take the length-`L` words with nonzero first digit
that omit the prescribed word everywhere. Counting just the
disjoint `m`-letter blocks bounds their total cylinder length by

`b_L=(1-r^(-m))^floor(L/m)`.

The closed endpoints also cover the finite-expansion convention.
For the transform `f(y)=c log_r(y) mod 1`, the image of each
cylinder is an arc and `lambda(f(B_L)) <= c r b_L/ln r`.
An upper bound for the number of arcs is the corresponding
finite cylinder count. The choices of `L` below use rational
inequalities, so they can be determined by finite computation.

## Radix a power of two

Let `r=2^a`, `a>=1`, and take the transform
`f(y)=log_2(y) mod 1`. The Lipschitz bound is at most `2r`.
Choose `L` so that `b_L<=epsilon/(4r)`. Then the omission
phase set `A=f(B_L)` has measure at most `epsilon/2`.

Take the first continued fraction convergent `p/q` of
`alpha=log_2 3` with `q>=max(2,10J/epsilon)`. Put

`K=q`, `H=max(q^2,r^(L-1))`.

In any consecutive block of `K` odd states `z_i>=H`
under either sign `e=+1` or `e=-1`, the phase increment is
exactly `alpha+log_2(1+e/(3z_i)) mod 1`. This holds for
every positive odd valuation because the halving count is an
integer. The absolute error at the `i`-th observation is at most
`i/H<=1/q`, since `|log_2(1+e/(3z_i))|<=1/z_i`.
Apply the grid estimate with `n=i`. At most
`q epsilon/2+5J<=epsilon K` of these odd observations
can omit the word. No convergence assumption is used.

The logarithms and continued fraction can be computed from
nested rational intervals. Irrationality of `log_2 3` follows
from unique factorization, so every finite continued fraction
prefix stabilizes as the intervals shrink. For example, at
`r=2`, word `11`, and `epsilon=1/4`, the recipe gives
`L=26`, `J<=121393`, `p/q=16785921/10590737`, and
`H=112163710203169`. An exact `Fraction` checker certifies
the continued fraction and the strict rational approximation
inequality. Checker and output are retained under
`work/post_v7_research_2026-11-22/literature/`.
The script `check_binary_leading_constants.py` has SHA-256
`db8712daffd664fd14398d7d7d81aa633966d0b42f518441162000aee5a0fe00`.

## Mixed radices with only prime factors two and three

Let `r=2^a3^b`, `a>=0`, `b>=1`, and set `s=a+b`.
Use the transform `f(y)=b log_r(y) mod 1` with Lipschitz
bound at most `r`, since `b/ln r<=1/ln 3<1`.
Choose `L` so that `b_L<=epsilon/(4sr)`.
Take a convergent `p/q` of the irrational `alpha=log_r 2`
with `q>=max(2s,20sJ/epsilon)`, and set

`K=floor(q/s)`, `H=max(q^2,r^(L-1))`.

Write `a_i` for the number of odd departures through time
`i` in a shortcut window, just before observing its state at
time `i`. At that time the phase `b log_r x_i mod 1`
differs from `b log_r x_0-(a a_i+b i)alpha` by at most
`i/H`, because `a alpha+b log_r 3=1` and each odd multiplicative
correction is `1+e/(3x_i)`. The indices `a a_i+b i` are
strictly increasing and smaller than `q` for `i<K`.
The grid bound counts at most
`q epsilon/(4s)+5J <= q epsilon/(2s)<=epsilon K`
omissions when all shortcut states in the window exceed or equal
`H`. This is an explicit specialization of the rotation argument
in the paper's mixed-radix portion of Theorem D.

The radix with a prime factor at least five needs the source's
other argument. Section 5 treats the odd-radix denominator by
the dyadic solenoid, obtains exponential separation of repeated
modular frequencies with Yu's bound, and uses finite-fibre
entropy and joining bootstrap to turn positive entropy into
frequency cancellation. I checked the projections in steps 1–2,
the normalized Parseval factor in step 5, and the passage from
the inverse-limit joining to the circle convolution in step 6.
This is manuscript reading with its cited analytic inputs.
The elementary computability argument above uses only the
rotation reductions in Sections 7.1–7.2.
[Freelan Lab, paper 203 v1, Proposition 5.3](https://rstation.ai/problems/collatz/papers/203/v1)
