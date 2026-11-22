# A whole shortcut-clock cap beyond the source bit length

Paper deduction, 22 November 2026. This gives an unconditional
uniform upper mass for a physical clock restriction, with no
dictionary or forbidden-factor hypothesis and no relation assumed
between a selected source's height and its specified moving target.

Use the observed first-arrival setup and relative gains of
[the source-prefix theorem](PARITY_PREFIX_MASS_EN.md). As usual,
`v` is a selected actual positive odd source, `y=n_j` its
specified actual target, `M=floor(log2(v))`, `N=floor(log2(y))`,
`A=sum(w)` the shortcut clock and `k=len(w)` the odd depth.
Suppose every selected word at sufficiently large source satisfies

`A <= (1+alpha) M`,

where

`0<=alpha<[(1-beta)/(2-beta)] (log2(3)/2)`

for an available uniform trajectory packing exponent `beta<1`.
In particular `alpha=1/28` works with `beta=19/20`.

The total relative mass of every such finite catalogue is at most
a finite constant times `b exp(27)`, independent of the chosen
observed prefix and selected words. The same bound applies uniformly
over the finite selections on an infinite injective observed orbit.

**Proof.** Pay the shallow words `3^k<=2^N` by the quadratic
row theorem. Every remaining word has `A>=M`. At the source use
the full fair length-`M` parity window, and write `r` for its
odd count. The exception `r<(1/2-eps)M` is exponentially sparse
in `M` by the exact source-band count and Chernoff's inequality.
Its relative mass is uniformly finite. For the usual guarded
catalogues this follows from multiplicity at most two.

On a nonexceptional source, the positive affine intercept gives
`T^M(v)>=3^r`. Since each shortcut step is at least a halving,
the actual endpoint satisfies

`N >= g r-(A-M)-1 >= [g(1/2-eps)-alpha] M-1`,

where `g=log2(3)`. Meanwhile the full word identity gives
`3^k 2^M<=2^A y`, hence

`3^k < 2^(N+1+A-M)`.

Choose `delta<1-beta` and `eps>0` so that
`alpha<delta[g(1/2-eps)-alpha]`. The stated upper bound on
`alpha` permits both choices. At all sufficiently large bands
this gives `A-M+1<=delta N`, so `3^k<=2^((1+delta)N)`.
This lies in the extended shallow window proved in
[the quadratic row note](TERNARY_DEPTH_AND_FIXED_TOTAL_EN.md).
The finitely many remaining source bands cost a fixed amount.

For example take `delta=6/125`, `eps=1/200` and use the
integer witness `3^12>2^19` for `g>19/12`. The exact
strict comparison

`1/28 < (6/125)[(19/12)(99/200)-1/28]`

verifies the displayed margin.

In fact one can remove the alternative first-arrival and
different-parent assumptions from this particular upper theorem,
if the total clock cap also holds for the finitely many initial
bands or those bands are kept guarded. For a fixed physical
source and a fixed shortcut time there is at most one nonempty
actual exact odd word ending there, by deterministic iteration and
the exact odd clock. Its target index is unique on the observed
distinct segment. Thus at most `1+floor((1+alpha)M)` selected
incidences use one source, even with alternative returns. This
additional factor is polynomial in `M` and can still be paid
by the exponential exceptional probability. The shallow part and
gain comparison never used the alternative guards. The observed
first-arrival hypothesis remains essential to the stated gain
conversion. QED.

This proof leaves open clocks above the displayed cone. The
external-input [polylogarithmic clock estimate](POLYLOG_RIVAL_CLOCK_EN.md)
pays a much larger region when the actual target satisfies a
source-relative lower height threshold. Its additional hypothesis
cannot be silently added to this unconditional statement.
