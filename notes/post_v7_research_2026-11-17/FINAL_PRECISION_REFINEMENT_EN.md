# Final precision and periodic-piece refinement

17 November 2026. This improves the earlier valid `p=d+1` theorem and
`3/8` periodic-piece coefficient; the earlier sources are retained unchanged.
The coordinator proposed the refinement and both adversarial and literature
agents independently checked the complete arithmetic argument. This is not
independent human review. Formal status is recorded in the dedicated
`agents/A_REFINED_CODED_DEEP_GAMMA_EN.md` and its acceptance receipt.

## 1. Retaining the numerator in the actual affine identity

Let `d>=1` be an integer. For a nonempty actual positive-exponent word,
let `ell` be its length and `A` its exponent sum, so `ell<=A`. Put
`M=floor(log2(v))` for its source and `N=floor(log2(n))` for its endpoint.
Assume the deep condition `N<d*ell`. The full exact affine identity is

`2^A*n=3^ell*v+C`, with `C>=0`.

Integer strictness gives `N+1<=d*ell`, hence `n<2^(d*ell)`. Retaining
`3^ell>=2^ell`, rather than discarding the numerator, gives

`2^(M+ell)<=3^ell*v<=2^A*n<2^(A+d*ell)`.

Thus `M+ell<A+d*ell`, and
`M<A+(d-1)*ell<=d*A`. In particular
`floor(M/d)+2<=A+1`. The final odd bit therefore places all sources of a
fixed word in one residue class modulo `2^(floor(M/d)+2)`.

For this same word, the source reciprocal mass in band M is at most
`E_M=2^(-floor(M/d)-2)+2^(-M)`, retaining the finite-progression rounding
term. With an injective nonempty binary uniquely decodable code of full
words, and cap `L(w)<=M/d+c`, the existing exact tail calculation and
Kraft bound give

`sum_(word,source) 1/source <= ((d+4)/2)*2^c`.

The observed path must still be an actual first arrival through the final
index, equivalently have distinct displayed states. Its v7 bound and affine
positivity give `Gamma<=b*exp(27)/source`, hence

`sum Gamma <= ((d+4)/2)*2^c*b*exp(27)`.

Distinct pairs are counted: sources may occur in different words. Alternative
first arrival, last-parent and inverse-prefix guards are unnecessary for
this upper bound. All three remain in the separate v7 lower-allocation interface. Only the
first-arrival and different-last-parent guards are needed by multiplicity
to remove unrestricted finite-source exceptions.
For d13 the deep constant is `17/2`; for d23 and c0, adding the established
paper shallow bound19844 gives `39715/2 <19858`, with code cap M/23.

## 2. A tighter shifted-height clock

For each dictionary piece, the established residual/nonreturn argument gives
consumed exponent `A_piece<=H+c_D`, where `H=log2(x+1)` and `c_D>=0` is fixed.
The same bound holds for a free exponent. One shortcut step satisfies
`S(x)+1<=3(x+1)/2`. A piece contains at most A_piece steps, so

`H_next+c_D <= log2(3)*(H+c_D) < (5/3)*(H+c_D)`.

The strict rational comparison uses `3^3<2^5`. Starting in source bandM,
the integer parameter at positioni is therefore at most
`(5/3)^i*(M+1+c_D)`.
Set `b_M=ceil(log2(M+1+c_D))`, so `M+1+c_D<=2^b_M`.
Since `(5/3)^4<2^3`, a literal field of width `b_M+ceil(3i/4)` stores the
parameter minus one. This includes the endpoint parameter2^width.
Writing s=4q+r, the first4q terms sum6q² and the remainder is
3qr+[0,0,1,3]_r; this proves for every s the exact width overhead

`sum_(i=0)^(s-1) ceil(3i/4)=floor(3*s^2/8)`.

The revised unconditional encoder retains the old charged headers for the literal dictionary,
source band M, piece count s and every type field. Those headers and type
fields have cost `O_D(s+log(M+1)+log(s+1))`. Its body widths are known after
reading the headers, so the original parsing/prefix argument is unchanged.
The complete cost is

`floor(3*s^2/8)+s*log2(M+1)+O_D(s+log(M+1)+log(s+1))`.

Combining the attributed shallow depth13 packing estimate with the improved
deep precision gives the growing budget `(4/9)*sqrt(M)`:
`(3/8)*(4/9)^2=2/27<1/13`, with exact margin1/351. The fixed exceptional
source cutoff is chosen before the finite catalogue. All original actual
first-arrival, nonreturn and different-parent guards remain in force;
finite small-source mass is paid by the existing multiplicity-at-most-two
lemma. This is a paper encoder/packing deduction, not a newly checked Lean
clock or a new external estimate.

## 3. Scope and attribution

This retains classical exact cylinders, arithmetic-progression bounds,
Kraft and elementary shifted-height growth. No worldwide priority claim is
made. No equivalent combined coded moving-target mass theorem was found in
the consulted primary portions. This is a quantitative strengthening of the
session's candidate interface, not a lower allocation, global exit coverage,
composition theorem, divergence exclusion or cycle exclusion.
