# Stable-label transfer inside each prescribed residue class

24 November 2026. Paper deduction. Counted pair coupling
gives a conditional error bound for every individual
residue class on a source interval. For a selected union
of residue classes the error is proportional to the size
of that union. This refines aggregate residue transfer
when the arithmetic selection is sparse.

## Uniform conditional bound

Call a bounded label \(f:\mathbb N_{>0}\to[0,1]\)
stable above \(B\) if two paths having equal states
and equal odd counts at a common shortcut time,
with both prefixes above \(B\), have equal labels.
This includes a first hit to a fixed odd target at
most \(B\) with its actual shortcut and ordinary clocks,
a fixed bottom entrance label, and a bounded function
of those data. Counted equality gives the same ordinary
clock and the same number of halvings in ordinary time.

Take the integer source interval \(I=[X,RX)\), \(R>1\)
fixed, and write \(M=2^pQ\) with \(Q\) odd. For any
fixed class \(a\bmod M\), assume
\((R-1)X\ge 4M+4\). For
an integer comparison horizon \(h\) with
\(X2^{-h}>B\), set
\[
 w=\lceil100(p+1+\ln(M+2))\rceil,\qquad t=h-p-w.
\]
When \(t\ge1\), the difference between the class mean
and the full interval mean of \(f\) is at most
\[
 O_R\left(
     \frac{1+p+\sqrt w}{\sqrt t}
      +\frac{Q2^h}{X}\right),
\]
uniformly in the label and the specified class.
For \(p=0\) it is enough to use directly
\[
 O_R\left(
     \sqrt{\frac{1+\ln Q}{h}}
      +\frac{Q2^h}{X}\right).
\]
If only odd starts are wanted, replace an odd modulus
with its double and take an odd class. With an already
even modulus use even offsets in the proof. This keeps
the comparison measure uniform on odd starts and
changes only the absolute constants.

**Proof.** Take the \(J\) complete blocks
\([q,q+M)\subset I\), whose left endpoints satisfy
\(q\equiv a\bmod M\). Choose \(q\) uniformly over
these left endpoints and \(d\) uniformly in
\(\{0,\ldots,M-1\}\). Then \(q+d\) is uniform over
their consecutive union. The omitted endpoints cost
\(O_R(M/X)\) in the two means. For the odd-only
comparison take \(q\) odd and \(d=0,2,\ldots,M-2\).

Write \(q=q_0+Mk\). For each fixed \(d\), both
departure words through shortcut time \(p\)
are fixed. At that time the canonical pair level
is \(s\le p\). Its normalized offset \(z=C/3^s\)
satisfies \(|z|\le(M+2)(3/2)^p\). The current base
is an affine function of \(k\) with odd coefficient,
so Haar \(k\) gives a Haar current base. For the
first \(w\) free bits, the normalized square-root
drift gives expected moment at most 35. The
level-square drift gives expected level at most
\(\sqrt{p^2+w}\). The conditional remaining-time
estimate from that state now gives a failure
probability \(O((1+p+\sqrt w)/\sqrt t)\) by total
shortcut time \(h\). The proof is the same as
the conditioning calculation for a finite pool,
and uses the arbitrary-state bound.
[Leen, quantitative pair synchronization, Sections 2–4](https://doi.org/10.5281/zenodo.23268755),
[conditional canonical-state bounds](PARALLEL_NEIGHBOR_EXCLUSION_EN.md)

For the physical progression the absorption event
is constant in \(k\bmod2^{h-p}\). Changing \(k\)
by \(2^{h-p}\) changes both initial sources by
\(Q2^h\), which fixes their first \(h\) bits. With
equal odd counts, the same change adds identical
values to their two current states, so counted
equality itself is preserved. The incomplete
period costs at most \(2^{h-p}/J\). Since
\(J\asymp_R X/M\), this is \(O_R(Q2^h/X)\).
When \(p=0\), apply the initial displacement tail
directly to \(q,q+d\) at time \(h\). The exponent
condition \(X2^{-h}>B\) keeps both prefixes and
inserted ordinary states above \(B\). Hence the
label values agree on success. Averaging over
\(d\) proves the two bounds.

The same statement applies to the means of \(f(v)X/v\)
with an additional error \(O_R(M/X)\), already covered
above. On a compared pair the factor \(X/v\) changes
by at most \(M/X\). The denominator for the fully
reciprocal-weighted means can also be retained by
applying the same estimate to the function one.

## Sparse arithmetic selections

Let \(S\subset I\) select any nonempty union of residue
classes modulo \(M\). Write \(e\) for the applicable
uniform error above. The unconditional correlation obeys
\[
 \left|\mathbb E_I[f\,\mathbf1_S]
       -\mathbb E_I[f]\,\Pr_I(S)\right|
      \le e\,\Pr_I(S).
\]
Indeed each class contributes its own interval
probability times its conditional difference.
There is no summation over a large modulus in
the conditional error. The analogous weighted
statement uses reciprocal mass in place of
unweighted source counts.

For example take \(h=\lfloor(\log_2X)/2\rfloor\),
\(p=o(\sqrt{\ln X})\), \(\ln Q=o(\ln X)\), and
\(B=o(\sqrt X)\). Every single mixed-modulus class
then has the same limiting mean as the whole interval,
whenever that interval has a limit. The comparison also
works with an exact fixed cutoff label at finite scale.
For piecewise-constant local residue selections, apply
it on each nonempty height cell. The remainder term uses
the physical length of that cell in place of \(X\), with
the lower endpoint still supplying the prefix guard.
The bound is relative to the size of the selected
arithmetic class. An arbitrarily small label mass
is not divided out.

Leen's growing-residue theorem gives an aggregate
absolute error over the starting classes. Weaver's
Proposition 1 already proves the odd-modulus classwise
and periodic-weight bounds, including reciprocal weights,
for invariant labels. His Corollary 2 handles the
qualitative mixed-modulus case using an invariant label's
natural mean. Weaver's fixed-word comparator likewise
uses complete-block coupling in an image progression.
The additional conclusion here is the finite conditional
bound for mixed moduli and general counted-stable labels,
including actual raw arrival-clock tests.
[Leen, joint laws and local synchronization, Section 7](https://doi.org/10.5281/zenodo.23268759),
[Weaver, Paper 13 v1, Proposition 1 and Corollary 2](https://rstation.ai/problems/collatz/papers/13/v1),
[Weaver, Paper 215 v1, Section 6.3](https://rstation.ai/problems/collatz/papers/215/v1)

## Relative error can fail for a fixed rare clock label

For \(A\equiv2\pmod{18}\) tending to infinity, put
\(X_A=(2^A-1)/3\). This odd source reaches one in
exactly \(A+1\) ordinary steps after its single odd
departure. It is the only odd source of \([X_A,2X_A)\)
that reaches one by that time. Indeed if the full
word from an odd \(v\) has \(N\) odd departures,
affine positivity gives
\(\tau_1(v)-\log_2 v\ge (1+\log_2 3)N\).
The deadline \(A+1\) and \(v\ge X_A\) therefore
force \(N=1\) for all large \(A\).
Such a source has \(3v+1=2^E\) with ordinary
clock \(E+1\). The deadline and the lower source
bound give \(E=A\).

One can use a single fixed stable label, rather than
a changing deadline. Choose \(A_i\equiv2\pmod{18}\) recursively
so that \(A_{i+1}+1\) exceeds the largest actual
finite first-hit clock in all the preceding finite
bands \([X_{A_j},2X_{A_j})\), and
\(\log_2 X_{A_{i+1}}>A_i+1\).
Define the fixed label \(f(v)\) by whether its first
ordinary clock to one lies in
\(\{A_i+1:i\ge1\}\), and take zero if it never
reaches one. Use the odd starts in the source
census. At each selected band only its current
scheduled deadline can contribute. The unique
marked odd source is \(X=X_{A_i}\), which is one
modulo four and one modulo nine. Thus the odd-band
mean is \(2/(X+1)\), and the conditional means
on the odd classes one and three modulo four are
\(4/(X+3)\) and zero, respectively. The latter's
relative error to the odd-band mean is exactly one.
The support on these bands is also one modulo twelve, so the
failure persists among odd-unit classes.

The label is stable under counted merger above
one because such a merger preserves the raw first
clock. It is neither shortcut-invariant nor
odd-map-invariant on high states. The shortcut
from \(X_{A_i}\) reaches \(2^{A_i-1}\), whose
first ordinary clock is \(A_i-1\), outside the
scheduled set. For the odd map, the positive odd
unit \((4X_{A_i}-1)/3\) reaches \(X_{A_i}\)
by exponent two. Its first ordinary clock is
\(A_i+4\), which is even and hence not scheduled.
Both pairs can lie above any fixed cutoff.
Consequently this obstruction applies to arbitrary
raw clock labels under counted-stable transport.
For an invariant bottom-entrance weight, zero-frequency
transport has exact invariance. Its Fourier clock label
at frequency \(\theta\) changes across a known time
increment by the factor \(e^{\pm i\theta\Delta}\), whose
change is bounded by \(|\theta\Delta|\).
The scheduled-clock indicator above has a full unit
jump even between high odd units, so it lies outside
both the zero-frequency invariant setting and that
small-phase interface.
[Affine clock identity](FAST_TERMINAL_PROGRESSIONS_EN.md)

An independent finite replay checked 85,508 mixed-modulus
pair comparisons, including 14,085 balanced absorptions
whose raw first clocks were computed directly. It also
checked four finite rare-clock bands, through a band of
174,763 odd sources with the unique scheduled hit.
Normal and optimized Python results agreed.
[Exact integer replay](../../../work/post_v7_research_2026-11-24/exits/check_stable_class_transport.py)
