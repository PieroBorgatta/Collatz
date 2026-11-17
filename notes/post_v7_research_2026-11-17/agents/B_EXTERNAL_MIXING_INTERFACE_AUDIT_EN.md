# Independent narrow audit of the external mixing-law interface

17 November 2026. Static source and mathematical interface review by the
adversarial agent, separate from the literature agent's ongoing external
closure build. No compiler was launched for this review. This is not an
independent proof of Tao's Fourier argument or the external atom-floor
theorem.

## Exact source snapshot

The reviewed checkout is the atom-floor repository at commit
`17e43a340f22ccc0cbd7063a0862a93f72373979`:

<https://github.com/neljaouh/uniform-syracuse-atoms-lean/tree/17e43a340f22ccc0cbd7063a0862a93f72373979>.

I read `SyracuseLaw.lean`, `LawIdentification.lean`, `MixingBridge.lean`,
the `PaperStatements.thm_mixing` definition, and the imported statement
and assembly leaves for primitive decay, fine-scale oscillation,
high-regime mixing, all-upper-scale extension and bounded-lower-scale
fallback. Source hashes are recorded in the accompanying receipt.

## Actual positive geometric law

The manuscript-side law samples a geometric distribution with parameter
one half on nonnegative integers and shifts the sample by one. Its
positive letter probability is exactly `2^(-a)` for `a>=1`. The affine
step multiplies the whole numerator `3z+1` by the inverse of `2^a` in
the next ternary residue ring. The law starts from0 at modulus1 and
recurses by these independent letter samples.

The imported Tao law uses the same letter PMF and the same affine step;
their equality is definitional in the two short identification lemmas.
The recursion samples the fresh independent letter and the previous PMF
in opposite orders. `PMF.bind_comm` legitimately exchanges those two
independent draws. It does not assert that the affine maps themselves
commute, nor assume independence of valuations along an actual exceptional
integer orbit. No conditioned, stopped or atom-floored law is substituted
at this interface.

The source-side projectivity proof uses exact residue projection. A
different representative of an old ternary residue changes its lifted
numerator by a multiple of the next modulus after multiplication by3.
The subsequent projective PMF equality is therefore meaningful across
the changing residue rings.

## Scales and normalization

The imported fine-scale oscillation is the full finite L1 distance
between the actual level-`n` PMF and the normalized uniform lift of its
level-`m` projective law. The lift multiplier is `3^(m-n)`. This is not
merely a coarse TV estimate or a statement at adjacent scales.

The final imported statement has quantifiers

`for every positive natural A, there exists C>=0, for all 1<=m<=n,`

`Osc_(m,n) <= C/m^A`.

The constant is chosen before both scales. The displayed canonical
assembly does not retain an atom-floor, selected-cylinder or mixing
premise as a theorem argument; it consumes the separately proved
primitive-decay theorem from the imported Section7 assembly.

I checked how the stronger scale range is obtained at the visible
interface. The high-regime leaf retains one extra inverse power, giving
an `n^(-(A+1))` estimate when `0.9n<=m<=n`. Applying it at adjacent
scales `r,r+1` is valid for `r>=10`. The lossless projective L1 telescope
and inverse-power tail then give `m^(-A)` uniformly over all upper
scales. A global oscillation bound of2 pays the finitely many lower
scales below the fixed cutoff by enlarging the same constant. Thus the
final all-scale quantifier is supported by these actual wrappers, rather
than silently promoted from a high-regime-only input.

The manuscript density is `(2/3)*3^n` times the PMF mass. Its mean over
all `3^n` residues is `2/3`; unit normalization and all-residue mean must
not be confused. The exact finite identity in `MixingBridge` turns its
mean density difference into `(2/3)*Osc_(m,n)`. Consequently
`paper_thm_mixing` has precisely the manuscript's normalization and the
same common scale-independent constant. Only positive natural decay
orders are needed by this formal contract; a separate arbitrary-real
exponent adapter is not implicitly claimed.

## Boundary of this result

No semantic mismatch was found in these interfaces. In particular, the
law is an actual independent-positive-geometric finite PMF, both scales
are uniform under one constant, and no atom floor is assumed in the
visible mixing wrapper. These observations do not establish the entire
primitive Fourier-decay proof: I did not review all Section7 renewal
lemmas, the proof of its absolute packet, every transitive import, or the
kernel trust base. The literature agent's separately recorded build and
axiom audit have their own completion status and cannot be inferred from
this static review.

The external atom-floor conclusion therefore remains an explicitly
external input for the project. The new catalogue obstructions proved
this session are independent of it. This review only removes several
specific possible interface errors; it is not a blanket endorsement or
independent human refereeing.
