# The ordinary-clock phase of the actual first-exit mass

22 November 2026. The marked first-exit cut has a
unit-clock histogram with a universal height kernel
acting on the terminal correction law. The convergence
is in total \(\ell^1\) over integer clocks. This is a
transfer of Leen's ordinary fate–phase and height
sampling kernels to an event defined by a full actual
trajectory. It uses the exact first-exit profile and
the relative late-height estimate.
[Primary fate–phase law, Theorem B(a)](https://doi.org/10.5281/zenodo.23652463) ·
[Primary sampling kernels, Theorems A.15–A.16](https://doi.org/10.5281/zenodo.23252397) ·
[Actual first-exit mass](FIRST_EXIT_TRACE_LIMIT_EN.md)

## Exact histogram

Fix \(y,p,A\) as in the first-exit law, extend the
predecessor mark to all positive integers by allowing
initial halvings, and put \(r(v)=\log_2 P_y(v)\) on
the mark. Its unnormalized natural law on \(A\) is
\(\nu_A\), of mass \(\Delta\). The relative odd law
is identical: doubling leaves the mark and correction
unchanged, so the odd count of each fixed weighted test
is its total count below \(X\) minus its total below \(X/2\).
Then \(\int 2^{-r}\,d\nu_A(r)=\Lambda\).
Let \(\ell=\log_2 6\), \(\mu=3/\ln(4/3)\),
\(\sigma^2=2(\ln6)^2/\ln(4/3)^3\), and
\[
 g_X(t)=\frac{\exp[-(t-\mu\ln X)^2/(2\sigma^2\ln X)]}
               {\sigma\sqrt{2\pi\ln X}},
 \qquad \phi_X(t)=t-\log_2(X/y).
\]
For \(R\in(1,\infty]\) define the \(\ell\)-periodic
kernel and profile
\[
 \begin{split}
 k_R(\theta)&=\ln6
      \sum_{\substack{m\in\mathbb Z\\1\le 2^{\theta+m\ell}<R}}
                            q(2^{\theta+m\ell}),\\
 \Psi_{A,R}(\phi)&=\int 2^{-r}k_R(\phi-r)\,d\nu_A(r).
 \end{split}
\]
With \(H_{X,R}(t)\) the total raw gain of unit cut
sources in \([X,RX)\) first reaching \(y\) at the
ordinary clock \(t\), the histogram satisfies
\[
 \sum_{t\in\mathbb Z}
   \left|H_{X,R}(t)-\frac y3\,g_X(t)\Psi_{A,R}(\phi_X(t))\right|
        \longrightarrow0.
\]
For all odd cut sources use \(y/2\). The mean of
\(\Psi_{A,R}\) on its phase period is \(\Lambda Q(R)\),
consistent with the total-cut limit. For \(R\ge6\)
and \(\Lambda>0\), the profile is bounded below
by a positive absolute multiple of \(\Lambda\):
at least one radius in \([1,6)\) occurs at each phase
and \(q(6)>0\). At almost all clocks in every fixed
central window, the histogram therefore has weighted
size of order \(y\Lambda/\sqrt{\ln X}\).
The assertion follows from \(\ell^1\) convergence
with a fixed nonzero mark. It gives no per-clock
error for every central integer.

## Terminal law and scaled interval sampling

Partition \(A\) at its first ordinary entrance at
or below \(B=\max(y,p)\). On each cell with entry
\(a\), the eventual minimum \(m(a)\) is fixed,
and the first-\(y\) ordinary clock differs from the
first-minimum clock by the constant integer
\(\tau_y(a)-\tau_*(a)\). The correction \(r(v)\)
differs from the minimum correction by the same
fixed suffix difference in their respective products.
The odd-count difference is also fixed. The exact
lattice identity
\[
 \tau_y(v)=\ell J_y(v)+\log_2(v/y)+r(v)
\]
therefore gives the first-hit phase
\(\phi_X(t)-r\) in the shifted fate–phase formula.
The written terminal law and histogram for fixed
invariant subsets of a single fate apply on these
finitely many cells. Cells of zero density cost
\(o(X)\) observations. This proves existence of the
stated correction law and the first-hit total
histogram with its shifted terminal mixture.
For the relative odd law the same limiting terminal
law follows directly from the source-octave version
for odds, or from fixed-modulus label transfer of
the bounded terminal approximations below.

To insert the bounded correction weight \(2^{-r(v)}\),
refine by the first ordinary landing at most an
arbitrarily large fixed \(N\ge B\). Each refined
cell is likewise invariant above \(N\), has fixed
fate and fixed suffixes, and \(r(v)\) differs from
the landing's \(r\) by at most \(o_N(1)\), uniformly
by the high reciprocal packing tail. Replacing
the weight by the cell constant costs \(O(o_N(1))\)
in normalized histogram mass, and in the bounded
phase profile. Use the actual shifted terminal
law on each refined cell before letting \(N\) grow.
This order handles discontinuities in the lattice
kernel without requiring the correction law to
have no atoms.

For a fixed scaled interval \([a,b)\subset(0,\infty)\),
prefix histogram subtraction at \(bX,aX\) gives
the sampling kernel
\[
 \ln6\sum_{m:\,a\le z_m<b}z_m,\qquad
 z_m=2^{\phi_X(t)-r+m\ell}.
\]
Indeed the prefix kernel for height below \(bX\)
is \(b\) times the primary right-continuous
sawtooth at phase \(\phi_X(t)-r-\log_2 b\).
It equals \(\ln6\sum_{m:z_m<b}z_m\) by the
geometric series, including the strict upper
endpoint. The normal envelopes centered at
\(\mu\ln(aX)\) or \(\mu\ln(bX)\) differ from \(g_X\)
in \(\ell^1\) by \(o(1)\), since their shifts are
constant. Step-function approximation of \(1/z\)
on fixed positive scaled intervals removes the
factor \(z_m\). More generally this is exactly the
height sampling kernel in Leen's Theorem A.15.

## Fixed residue transfer and the true cut

For each integer \(v\), form the vector on integer
clocks consisting of the single weight \(w(v)=2^{-r(v)}\)
at \(\tau_y(v)\) if marked, or zero otherwise.
Replacing \(v\) by any fixed integer shift has
normalized averaged \(\ell^1\) vector difference
\(o(1)\) in every fixed positive scaled interval.
Use same-shortcut-clock, same-odd-count absorption
at \(k=\lfloor\log_2 X/2\rfloor\). All prefix states
are above the cutoff in both paths, and both
ordinary elapsed times are \(k\) plus the same
odd count. Thus the resulting labels, first-hit
times and suffix products agree, while the two
prefix correction factors are \(1+O((\ln X)/\sqrt X)\).
The absorption exceptions are exact parity cylinders,
and averaging finite shifts transfers the whole
weighted clock histogram to every fixed residue
class in the expected proportion.
[Leen, exact pair absorption](https://doi.org/10.5281/zenodo.23268755) ·
[Leen, stable-label distribution, Section 7](https://doi.org/10.5281/zenodo.23268759)

Now fix \(J\) and use the first \(J+1\) shortcut bits.
The finite high-odd test has only finitely many
height boundaries on each word. Off those
boundaries the affine head differs from its
homogeneous limit by \(O_J(X^{-1})\). The
discarded narrow height intervals have arbitrarily
small actual normalized weighted mass. In the
predicted profiles the weighted irrational rotation
\(\phi_X(t)\bmod\ell\) equidistributes against
\(g_X(t)\) as \(X\to\infty\), uniformly in the
initial phase. Thus a small height interval costs
at most its logarithmic length times a fixed
multiple of \(\Lambda\) in the \(\ell^1\) model.
This follows by summation by parts after uniform
equidistribution of the irrational rotation on
long consecutive blocks. It also covers boundary
atoms of the terminal law by integrating over
their phase translates.

Fixed-residue transfer supplies the factor
\(2^{-J}/3\) for each odd prefix with its two
unit classes. Summing the finite height kernels
of the passing words gives
\((y/3)g_X(t)\int 2^{-r}k_{R,J}(\phi_X(t)-r)d\nu_A(r)\)
where \(k_{R,J}\) is obtained using \(q_J\).
The discrepancy with the true last-high
condition costs at most \(O_R(y\Lambda\rho^J)\)
in the limiting \(\ell^1\) norm by the relative
weighted late estimate. The fair difference
\(q_J-q\) is uniformly \(O_R(\rho^J)\) on every
fixed \([1,R]\) by the same geometric parity
bound. Then let \(J\) grow. For \(R=\infty\) the
actual tail is \(O(y/R)\), and the kernel tail
is \(O(1/R)\) uniformly in phase by \(q(z)\ll1/z\).
[Relative late-height bound](COMPARABLE_BAND_OPTIMUM_EN.md)

## The full-cut clock detects the terminal phase

For imaginary \(s\ne0\) the Mellin transform of
the full height profile is
\[
 I(s)=\int_1^\infty q(z)z^{-s}\,\frac{dz}{z}
      =\frac{(1-\mathbb E e^{s\xi})\mathbb E e^{sM}}{s},
 \qquad \xi=\ln3-A_1\ln2 .
\]
This follows by integrating the random length
\((-M^+)_+\) and using \(M^+=\xi+M'\).
All terms are absolutely bounded for imaginary \(s\).
The characteristic function of \(\xi\) equals
\(3^s/(2^{1+s}-1)\). Equality to one forces
\(2^s=3^s=1\), impossible for nonzero pure
imaginary \(s\).

Also \(\mathbb E e^{sM}\ne0\). At the first strict
ascending ladder epoch \(L\), its probability
\(p=\Pr(L<\infty)\) is below one. For example one
negative early step and the exponential maximum
bound give positive probability of never exceeding
zero. The strong Markov property gives
\[
 \mathbb E e^{sM}=
  \frac{1-p}{1-\mathbb E[e^{sS_L};L<\infty]},
\]
whose denominator is nonzero since the second
term has modulus at most \(p\).
At each nonzero integer circle harmonic \(k\),
the Fourier coefficient of \(k_\infty\) with
period-normalized convention is \(I(2\pi i k/\ln6)\).
So the phase profile of the full cut determines
the circular law of \(2^{-r}d\nu_A\). It is flat
exactly when that weighted terminal phase measure
is uniform. When comparing named targets in the
same phase coordinate, rotate that measure by
\(-\log_2 y\).


The finite band also detects every harmonic. For \(U=\ln R>0\)
and real \(t>0\), the imaginary part of its Mellin transform
equals
\[
 -\frac1t\,\mathbb E\bigl[1-\cos(t\min\{(-M^+)_+,U\})\bigr].
\]
This is strictly negative. To see that, put
\(a=\ln(3/2)\), \(b=\ln(4/3)\). The law of \(M\) has
atoms at the positive numbers \(ka-jb\) with \(k,j\)
nonnegative integers. First take \(j\) increments
\(-b\), then \(k\) increments \(a\), and require no
strict ascent on the remaining independent tail.
The probability is positive by the preceding maximum
argument. The positive atoms are dense by irrationality
of \(a/b\). When the first valuation is two,
\((-M^+)_+=(b-M')_+\), hence it has positive atoms
arbitrarily close to zero from above. Some are
below both \(U\) and \(2\pi/t\), as needed. For
negative \(t\) take complex conjugates. Consequently
the circular terminal law is identifiable from any
fixed band profile, although no uniform inverse
stability is asserted.
