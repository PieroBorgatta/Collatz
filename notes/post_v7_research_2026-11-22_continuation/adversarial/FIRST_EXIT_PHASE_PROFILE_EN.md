# Nonvanishing Fourier modes of the first-exit height profile

22 November 2026. This is an elementary deduction from the
actual first-exit profile. Its scalar Fourier argument uses
a regenerative ladder identity and does not require an
external fluctuation theorem. On actual integer exits the
ordinary arrival clock phase also has a separate factor from
the terminal correction.
[Actual first-exit mass limit](../FIRST_EXIT_TRACE_LIMIT_EN.md) ·
[Dyadic and trace consequences](FIRST_EXIT_DYADIC_TRACE_EN.md)

## The universal periodized height profile

Let \(\xi=\ln3-A\ln2\) with
\(\Pr(A=a)=2^{-a}\) for \(a\ge1\).
For the associated independent-increment walk let \(M^+\)
be the supremum over strictly positive times and
\(M=\max(0,M^+)\). Its drift is \(-d=-\ln(4/3)<0\),
and \(M^+=\xi+M'\) in law for an independent copy \(M'\)
of \(M\). The first-exit profile is
\(q(z)=\Pr(M^+<-\ln z)\), \(z\ge1\).
Write \(L=(-M^+)_+\), so \(\mathbf E L=d\).

For any complex \(s\ne0\) on the imaginary axis,
\[
 I(s)=\int_0^\infty e^{-su}q(e^u)\,du
     =\frac{1-\mathbf E e^{-sL}}{s}
     =\frac{(1-\mathbf E e^{s\xi})\,\mathbf E e^{sM}}{s}.
 \tag{1}
\]
The first identity follows by integrating through \(0\le u<L\);
the integral is absolutely convergent because \(\mathbf E L<\infty\).
For the last identity, on \(M^+<0\) the difference
\(e^{sM}-e^{sM^+}\) is \(1-e^{-sL}\). Both differences
vanish on the complementary event. Use the independent
description of \(M^+\). At \(s=0\), \(I(0)=d\).

The increment transform is explicit:
\[
 \mathbf E e^{s\xi}=\frac{3^s}{2^{1+s}-1}.
\]
For \(s=it\), \(t\ne0\), it cannot equal one.
If it did, \(|2e^{it\ln2}-1|=1\) would force
\(e^{it\ln2}=1\), and then \(e^{it\ln3}=1\).
The multiplicative independence of two and three
rules out both identities at a nonzero \(t\).

For the other factor let \(T_+\) be the first strict
ascending ladder time, and set \(p=\Pr(T_+<\infty)\).
The martingale \(e^{S_n}\) follows from
\(\mathbf E e^\xi=1\). Its maximal inequality gives
\(\Pr(M>u)\le e^{-u}\) for \(u\ge0\). Conditional
on \(A=a\ge2\) the first increment is negative, so a
strict ascent is avoided with probability at least
\(1-3/2^a\), by applying the same inequality to the
independent future. Therefore
\[
 1-p\ge\sum_{a\ge2}2^{-a}(1-3/2^a)=\tfrac14.
\]
On \(T_+=\infty\) one has \(M=0\). On a finite first
strict ascent, all earlier heights are at most zero and
the future maximum above \(S_{T_+}>0\) is independent
and has law \(M\). Consequently
\[
 \mathbf E e^{itM}
 =\frac{1-p}{1-\mathbf E[e^{itS_{T_+}};\ T_+<\infty]} .
\]
The denominator has modulus between \(1-p\) and \(1+p\).
In particular \(|\mathbf E e^{itM}|\ge1/7\) at every real
frequency. This proves \(I(it)\ne0\) for each \(t\ne0\).

For any fixed period \(\ell>0\), periodize \(q(e^u)\,du\)
from \([0,\infty)\) modulo \(\ell\). Its Fourier
coefficient of index \(k\) is \(I(2\pi ik/\ell)\), so
every nonzero harmonic is present. For the ordinary
clock period \(\ell=\ln6\), put
\(t_k=2\pi k/\ell\), \(u=e^{it_k\ln2}\).
Then
\[
 1-\mathbf E e^{it_k\xi}
   =\frac{(u-1)(2u+1)}{u(2u-1)} .
\]
Since both \(|2u+1|\) and \(|2u-1|\) are between one and
three, (1) gives the more precise two-sided estimate
\[
 |I(it_k)|\asymp
 \frac{\|k\ln2/\ln6\|_{\mathbb R/\mathbb Z}}{|k|}
 \qquad(k\ne0).
\]
The constants here are absolute. No uniform positive
lower bound in \(k\) is asserted.

## What transfers to an actual arrival clock

At fixed nonperiodic \(y\) and observed parent \(p\),
let \(A=P(y)\setminus P(p)\). For an odd start in
\(A\), write \(P_y(v)\) for its positive correction
product to its first hit at \(y\). Define the finite
complex weighted natural means
\[
 \Lambda_t=\lim_{V\to\infty}\frac2V
    \sum_{\substack{v<V,\ v\ {\rm odd}\\v\in A}}
                        P_y(v)^{-1+it}.
\]
These limits exist. For any fixed \(N\ge\max(y,p)\)
split the correction at the first odd state \(a\le N\).
Its earlier correction logarithm is at most
\(\varepsilon(N)\to0\) by uniform high-state orbit
packing. Thus the weights differ uniformly from
\(P_y(a)^{-1+it}\) by \(O((1+|t|)\varepsilon(N))\).
The finitely many first-entry cells have natural densities,
and the weighted limit follows by first taking \(V\)
and then \(N\) to infinity. In particular
\(\Lambda_0=\Lambda\).

The spatial comparison in the first-exit proof also applies
to the complex weight \(P_y(v)^{-1+it}\mathbf1_A(v)\).
On counted fusion above both fixed targets, the terminal
part is common. The initial logarithmic corrections
differ by \(O((\ln X)/\sqrt X)\) on fixed scaled intervals.
For fixed \(t\) their complex weighted difference tends to
zero. Finite exact parity conditioning, the height
restriction, and the absolute late and far-height tails
are therefore the same as for the positive weight.
Equivalently the first-exit mass at scale \(X\) has,
in this sense, a product distribution of the relative
height \(\ln(v/X)\) and the terminal correction logarithm
under its weighted mark.

At a first arrival to \(y\), the actual ordinary time
\(\tau_y(v)\) satisfies
\[
 \tau_y(v)\ln2-\ln(X/y)
   \equiv \ln(v/X)+\ln P_y(v)\pmod{\ln6}.
\]
Let \(E_X\) be the full actual odd-unit first-exit
cut with the \(p\)-branch excluded. For each harmonic
\(t_k=2\pi k/\ln6\) its ordinary phase therefore satisfies
\[
 \lim_{X\to\infty}
 \sum_{v\in E_X}
   \frac{y}{vP_y(v)}
   e^{it_k(\tau_y(v)\ln2-\ln(X/y))}
 =\frac y3\, I(-it_k)\Lambda_{t_k}.
\]
The same formula with \(y/2\) holds for the all-odd
first-exit cut. Without the terminal phase factor the
height-phase harmonic is \(\frac y3 I(-it_k)\Lambda\).

Thus the universal height profile has no vanishing harmonic.
For an actual clock, any cancellation must occur in its
terminal correction mean. For every fixed finite list of
harmonics one can choose an actual high-minimum target
with no predecessor below a large prescribed \(B\), as
in the width obstruction, and with positive off-parent
increment by the uniform density floor. All its correction
logarithms then lie in an interval shorter than \(\pi/(2|t_k|)\)
for each nonzero frequency on the list. The weighted real
parts are positive, so every harmonic on this list remains
nonzero for that actual mark. This finite-list construction
makes no claim that all infinitely many terminal means
are nonzero for one fixed target.
[High-minimum actual target construction](SHARP_COMMON_CLOCK_HEIGHT_RATIO_EN.md) ·
[Invariant terminal labels, Leen v2](https://doi.org/10.5281/zenodo.23269488)

## Truncated height profiles also have every harmonic

Let \(U=\ln R>0\) and
\(I_R(s)=\int_0^U e^{-su}q(e^u)\,du\).
Using \(L=(-M^+)_+\), for every real \(t>0\),
\[
 -\operatorname{Im} I_R(it)
 =\frac{\mathbf E[1-\cos(t\min(L,U))]}t .
\]
This is strictly positive. To see the strictness, write
\(\alpha=\ln(3/2)\) and \(\beta=\ln(4/3)\), the
increments for \(A=1\) and the magnitude of that for
\(A=2\). The ratio \(\alpha/\beta\) is irrational by
multiplicative independence of two and three. Values
\(k\alpha-l\beta>0\) with \(k,l\) nonnegative integers
are dense in the positive reals. Each is an atom of \(M\).
Prescribe \(l\) negative increments followed by \(k\)
positive ones, making the last value the unique maximum
through that time. With independent probability at least
\(1/4\), the future never exceeds that value. The
specified finite word itself has positive probability.

Conditional on \(A_1=a\) with
\(a\ln2-\ln3>0\), the variable
\(L=(a\ln2-\ln3-M')_+\) therefore has positive atoms
obtained by translating those of \(M'\). Taking \(a=2\)
gives atoms arbitrarily close to zero from above.
Allowing all large \(a\) gives dense positive atoms on
the full positive half-line. In particular one can find
an atom in \(0<L<\min(U,2\pi/t)\), where the cosine
difference is positive. The same argument works for
\(U=\infty\). Thus every height truncation with \(R>1\)
has nonzero Fourier modes at every nonzero real
frequency, even before periodization. This argument
gives a qualitative nonvanishing statement. Formula (1)
gives the additional full-cut amplitude estimate.

## Gaussian clock windows retain the same phase profile

Fix \(y,p\) as above, put \(\mu=3/d\) and
\(\sigma_{\rm ord}^2=2(\ln6)^2/d^3\), and define
\[
 Z_y(v)=\frac{\tau_y(v)-\mu\ln v}
                    {\sigma_{\rm ord}\sqrt{\ln v}}
 \qquad (v\in A).
\]
For any fixed bounded continuous test \(\psi\) and
standard normal \(Z\), the first-exit mass with weight
\(\psi(Z_y(v))\) gains the factor \(\mathbf E\psi(Z)\)
in the preceding phase limits. For instance at the
fixed ordinary harmonic \(t_k=2\pi k/\ln6\) and
on the full unit cut,
\[
 \lim_{X\to\infty}
 \sum_{v\in E_X}\frac{y\,\psi(Z_y(v))}{vP_y(v)}
    e^{it_k(\tau_y(v)\ln2-\ln(X/y))}
 =
 \frac y3\,\mathbf E\psi(Z)\, I(-it_k)\,\Lambda_{t_k}.
\]
At a finite height ratio \(R>1\) replace \(I\) by \(I_R\).
The same conclusion holds for an indicator of a fixed
normalized interval, by continuity of Gaussian interval
probabilities.

For the proof, approximate the finite complex correction
weight by its value at the first odd entry below \(N\),
as in the preceding section. The entry value with a
failure sentinel, together with the mark \(A\), is a
finite terminal label invariant above \(N\). On this
fixed mark the difference between the first ordinary
clock to \(y\) and the first ordinary clock to the
eventual minimum is bounded. Indeed first enter the
ordinary cutoff \(\max(y,p)\). The qualifying entrances
are finitely many, and their suffixes to \(y\) and to
their minima are fixed. No earlier state is at most
the entrance value.

Leen's fixed-modulus progression and terminal-label
theorems give a standard normal ordinary endpoint
independent of these finite terminal data and fixed
initial residue. A fixed parity prefix and a unit
condition are precisely such residues. The bounded
suffix-clock difference does not change the limit.
Count on any fixed scaled interval within a comparable
height band by subtracting prefix counts. Thus each
term in the finite last-high parity test has the same
extra factor \(\mathbf E\psi(Z)\) in its limit. The
previous late-path and far-height exceptions remain
bounded by absolute unweighted counts times the
bounded test. After taking the height, parity precision
and terminal cutoff limits, the stated factorization
follows. This concerns any fixed normalized clock
window and does not estimate the mass at one individual
ordinary integer clock.
[Leen, Brownian descent v2, Arithmetic progressions, Terminal data and ordinary-clock remark](https://doi.org/10.5281/zenodo.23269488)
