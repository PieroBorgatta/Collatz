# Finite marked calibration when the target moves

24 November 2026. A uniform finite first-landing
lower bound provides a verified entrance mark for
the relative comparable-band theorem. The cutoff
and target may grow. The construction supplies a
restricted weighted mean of order at least the
reciprocal of the target-and-parent cutoff, with
an explicit short suffix certificate.
[Effective comparable-band theorem](../EFFECTIVE_BAND_OPTIMUM_EN.md) ·
[Weaver, Paper 12 v1, Theorem 14](https://rstation.ai/problems/collatz/papers/12/v1)

Take a nonperiodic positive odd unit \(y\), a
specified positive odd parent \(p\ne y\), and
an integer \(M_0\ge\max(2,y,p)\). Fix the
comparable band ratio \(R>1\) and a relative
tolerance \(\tau>0\). The absolute constants
in the source first-landing theorem include
its written joint atom and affine-prefix inputs.

Let \(\alpha=1001/1000\). Choose a large integer
\(B\) and \(\beta=\lceil B^\alpha\rceil\).
Apply Theorem 14 at entrance cutoff \(M_0\)
and source scale \(4\beta-1\), for which the
integer source interval is \([\beta,4\beta)\).
It supplies at least \(c\beta/M_0\) odd seeds
whose first odd landing at or below \(M_0\)
is \(y\), provided \(4\beta-1\ge C M_0\).
Every seed therefore avoids all positive odd
states \(d\le M_0\) other than \(y\) before that
arrival, simultaneously. In ordinary clock it
also avoids every even \(d\le M_0\) whose odd
part differs from \(y\). An even state at or
below \(M_0\) would halve to its odd part
before the next odd departure. Even lifts of
\(y\) can occur on the final halving coast.
The selected odd clock
is at most \(C_1\ln B\) by equation (41).
Its maximum odd height is at most \(B^{C_2}\),
because a single odd step grows by at most
a factor two. These constants are uniform in
the target and parent.

One of the two odd octaves \([b,2b)\),
\(b=\beta\) or \(2\beta\), contains at least
half these seeds. Both choices lie in the
required interval \(B^\alpha\le b\le
B^{\alpha^2}\) for all sufficiently large \(B\).
They can be tested by the finite clock bound
on the displayed paths. Collect in \(E_B\) the
distinct first odd landings at or below \(B\)
of the verified seeds in the chosen octave.
Every chosen anchor has a verified suffix
reaching \(y\) off parent with largest odd
state at most \(B^{C_2}\). Initial seeds
divisible by three cause no difficulty.
Their first odd landing below \(B\) is a unit
because at least one odd step has occurred.

Use the restricted entrance mark and bounded
weight
\[
 f(v)=
 \frac{\mathbf1_{\{P_B(v)\in E_B\}}}
      {P_y(P_B(v))}
\]
with first odd landing \(P_B(v)\), first-arrival
correction \(P_y\), and zero at failed landing.
These suffixes are verified finite objects.
On the bottom octave the short fair-prefix
test classifies all but \(O(B^{-\xi})\) of
starts. Every seed can additionally be included
using its already verified path, independently
of that test. The stated uniform correction
bound then gives a finite recorded bottom mean
\[
                  \lambda\ge c_3/M_0.
\]
Unknown starts are counted as zero in this
lower certificate. Their total fraction enters
the bottom mass and peak error, before applying
the top residue estimates. When \(X>B^{C_2}\) and
\(\sqrt X\ge b\), the verified suffix
condition makes the bottom bad-peak error
power-small in \(B\). The certificate does
not require discovering all actual low
ancestors of the moving target.
[Published correction bound](https://doi.org/10.5281/zenodo.24284425) ·
[Untimed peak transfer](UNTIMED_PEAK_TRANSFER_EN.md)

The faster scalar and relative residue errors
now apply when
\[
 \ln B\ge \exp(C_{R,\tau}\sqrt{\ln(2M_0)}),
 \qquad
 \ln X\ge C_{R,\tau}\ln B .
\]
The constants may absorb the finite onset
and the clock and suffix requirements above.
Choose the graph horizons depending on \(R\)
and \(\tau\). The resulting finite optimum
for the certified mark obeys
\[
 \left|G_X^{E_B}/y-\lambda K(R)\right|
      \le \tau\lambda
\]
after increasing the constants for the
chosen tolerance. In particular, taking
\(\tau<K(R)\) gives a uniform positive
lower bound of order \(y/M_0\) for the
original off-parent optimum at those top
scales. This is a relative estimate for the
specified certified mark. For the full mark
one would also need to pay the mass and peaks
of uncovered low entrances.

For any fixed \(b_{\rm top}\ge R\), the same
statement holds for the optimum with ordinary
physical cap \(3b_{\rm top}X\), using \(K(R;b_{\rm top})\)
and constants that may depend on \(b_{\rm top}\).
The finite selector retains the cap on the
connecting word and the common suffix. Every late
cap violation entails a late odd height at least
\(X\) for sufficiently large \(X\), so the same
relative high-event bound applies. The verified
bottom suffixes are below \(X\). The capped
coefficient is positive, because the first high-exit
cut restricted to \([X,RX)\) respects this cap
in the limiting model. Thus the capped lower
bound has the same uniform \(y/M_0\) scale.
[Relative residue comparison](RELATIVE_RESIDUE_TRANSFER_EN.md) ·
[Finite peak and charge calibration](../EFFECTIVE_BAND_OPTIMUM_EN.md) ·
[Capped coefficient](../CAPPED_CHARGE_EN.md)

Theorem 14 and Corollary 16 of Paper 12
already supply finite uniform landing counts
and one-direction amplification of arbitrary
nonnegative stable landing weights. Their
method also handles a nonunit anchor by
transport to \(4v+1\). Here the additional
object is the verified restricted entrance
mark used in the relative *optimum*, with a
uniform suffix-height certificate. The
statement is a written deduction from the
named analytic inputs. The constants have
not been numerically evaluated.
[Weaver, Paper 12 v1, Theorem 14 and Corollary 16](https://rstation.ai/problems/collatz/papers/12/v1)
