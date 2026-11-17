# A stronger quadratic barrier for positive one-valuation inverse weights

17 November 2026. This paper argument sharpens the earlier `131/84` lower
bound. Its arithmetic row witnesses and sequence algebra are stated
separately. The adversarial and literature agents checked the full paper argument.
Three additional Lean declarations check the strengthened sequence algebra,
from normalized bounded-profile and explicit row premises; the arithmetic
operator bridge remains on paper. See
`agents/A_REFINED_WEIGHT_FORMAL_BOUNDARY_EN.md`.

## Statement

Let `K` be the actual positive odd unit inverse operator with edge gain
`3/2^e`. Interpret `Kh<=q h` through every finite parent subsum, or as an
extended nonnegative sum bounded by the finite right side. Suppose

`h(n)=F_(nu_3(n+1))`, with every `F_k>0`,

and one finite real constant `q` satisfies the majorant on all unit targets.
The same statement holds on the nonperiodic unit domain or inside any one
supplied nonperiodic unit predecessor basin, using the unbounded ternary
witness classes constructed in `agents/B_NONPERIODIC_DOMAIN_WITNESSES_EN.md`.

Put

`c=195/16384`, `B=131/84-c/2=1069057/688128`.

Then

`q^2-B*q-585/32768 >= 0`,

so

`q >= (B+sqrt(B^2+6c))/2 = 1.56498055274852...`.

In particular, `q>1.56498`. The separate complete rational upper certificate
is `59978/38325=1.56498369210698...`; thus these bounds leave a gap less than
`0.00000314`. Neither endpoint is asserted optimal. The decimal values are
only explanatory; the proof uses exact rational coefficients and the
quadratic inequality.

## Normalize using the earlier positive-profile theorem

The single-edge bootstrap from `agents/A_VALUATION_WEIGHT_RIGIDITY_EN.md`
forces the positive sequence to be bounded above and away from zero. If
`q>=34/21`, the new conclusion is immediate by substituting `34/21` in the
quadratic and using its monotonicity above that point. Otherwise that note's
row argument proves `F_0=inf_k F_k>0` and `q>=131/84`.

Divide all weights by `F_0`. Write the normalized sequence as `f_k`, so
`f_0=1`, `f_k>=1`, with a finite upper bound. Define

`R=5/84+c*(f_1-1)` and `H=sup_(k>=2) f_k`.

Here `R>=5/84>0`, `H` is finite and positive, and
`q-3/2>=5/84>c/2`.

## Three strengthened true-row inequalities

The unweighted inverse totals are `34/21`, `17/21`, and `40/21` for targets
in classes `8`, `4`, and `2` modulo9, respectively. Retain selected
phase-one weights instead of bounding them by the global infimum.

1. If the target has phase `k>=3`, its exponent-one parent has phase `k-1`.
   Its exponent-seven and exponent-thirteen parents both have phase one.
   Their combined gain is
   `3/128+3/8192=2c`. Bounding all other parent weights below by one gives

   `q*f_k >= (3/2)*f_(k-1)+2R`, for every `k>=3`.      (1)

2. Choose a true exponent-two parent `x` of phase `k>=2`, with target
   `n=(3x+1)/4` positive odd and in class `4 mod9`. Such `x` exist in every
   prescribed ternary phase by CRT, with `x=1 mod8`. The exponent-eight and
   exponent-fourteen parents of `n` have phase one and combined gain
   `3/256+3/16384=c`. Consequently

   `q >= (3/4)*f_k+R`, for every `k>=2`.                (2)

3. Choose a true exponent-three parent `x` of phase `k>=2`, with target
   `n=(3x+1)/8` positive odd and in class `2 mod9`. Prescribe `x=5 mod16`
   to make the exponent exactly three. The exponent-nine and exponent-fifteen
   parents of `n` have phase one, with combined gain `c/2`. Removing those
   and the exponent-three parent from the `40/21` row leaves a baseline
   `40/21-3/8-c/2`. Therefore

   `q*f_1 >= (3/8)*f_k+3/2+R/2`, for every `k>=2`.    (3)

For clarity, the phase assertions can be checked directly. In (1),
`I_7(n)+1=[128(n+1)-126]/3` and
`I_13(n)+1=[8192(n+1)-8190]/3`; because `k>=3` and both constants have
ternary valuation two, each quotient has valuation one. In (2), the two
selected parent-plus-one values are `64(x+1)-42` and
`4096(x+1)-2730`; in (3) they are the very same two expressions. Both
constants have ternary valuation one, while `k>=2`.

All selected parents are positive odd units and are distinct because their
positive exponents differ. The CRT witnesses are actual integer arrivals,
not rational affine surrogates. Inside a supplied nonperiodic basin, choose
an unbounded target in the required ternary class instead of imposing a
binary condition on a prechosen parent; the actual inverse formulas then
supply the same exact odd parents.

## Supremum and scalar elimination

Apply (1) with `k=i+1` for every `i>=2`, and use `f_(i+1)<=H`. Taking the
supremum over `i` gives

`(q-3/2)*H >= 2R`.

Taking the supremum in (2) and (3) similarly gives

`q >= (3/4)*H+R`,

`q*f_1 >= (3/8)*H+3/2+R/2`.

There is no assumption that the supremum is attained or that `f_k`
converges. These inequalities use the same tail index set throughout.
The first two inequalities, since `q>3/2`, imply

`R<=q-3/2`.

The first and third imply

`f_1 >= 3/(2q)+R/[2(q-3/2)]`.

Write `a=5/84-c`, so `R=a+c*f_1`. It follows that

`R*(1-c/[2(q-3/2)]) >= a+3c/(2q)`.

The factor on the left is strictly positive. Using `R<=q-3/2` now yields

`q-3/2-c/2 >= a+3c/(2q)`.

Multiplication by positive `q` is exactly

`q^2-(131/84-c/2)*q-(3/2)*c >=0`,

as claimed. The constant term is negative, so the quadratic has one
positive root and one negative root; `q>0` selects the displayed lower
bound. For the simple rational corollary, the quadratic at `q=78249/50000`
is exactly `-31229039/35840000000000<0`.

## Contribution and limits

The improvement comes from six specified finite-exponent row contributions,
not numerical optimization or an unproved limit of operators. Infinite
row totals are geometric series already calculated in the first row note.
The boundedness and minimum-at-zero bootstrap is reused explicitly.

This remains a restricted-class obstruction. It does not construct an
inverse-superharmonic function, exclude more general arithmetic weights,
produce lower mass or resolve Collatz. Weighted-preimage majorants and
positive-operator pressure are classical. No matching specific radial
profile bound has been located in the consulted primary sources; this is
not a claim of worldwide priority.
