# Finite certificates for saturation at large band ratios

24 November 2026. A finite low-mass ternary cylinder
gives a lower bound on \(K(R;R)\), the optimum with
ordinary cap \(3RX\). Exact path counts make that
lower bound useful at materially smaller radii than
the general Chernoff certificate. The computation
takes the physical source scale to infinity before
varying the band ratio.
[Saturation proof and its finite-cylinder construction](adversarial/ASYMPTOTIC_BAND_SATURATION_EN.md)

## Counting finite first stops

For a unit cylinder \(C\) of precision \(a\), its
stationary mass is \(p=\nu(C)\). Test for this cylinder
at depths \(n=0,a,2a,\ldots,N\) of the inverse word.
Allow stopping only when the total gap \(D_n\) has
\(2^{D_n}\ge3^n\). For a small fixed root window
\(z\in[1,2^u)\) and a band ratio \(R=2^r\), require
all inverse heights up to a stop to obey
\(2^{D_i}\le3^i 2^{r-u}\). Stop at the earliest
tested depth where the tail residue belongs to \(C\)
and the two numerical constraints hold.

Under the independent geometric experiment, the gate
at depth \(n\) succeeds with conditional probability
\(p\) whenever all eligible prefix information through
depth \(n\) has been fixed. Unsuccessful earlier tests
each use one block of \(a\) gaps already in that
prefix. The integrated weight of the resulting
prefix-free stopping catalogue is \(\Pr(\mathrm{stop})/
(3^a p)\). Haar measure counts the permitted residual
cylinder and geometric measure counts it with mass
\(p\), so the exact ratio is constant across all
stopped words. The true sink weight with all future
odd states below one integrates as
\(\int_1^{2^u}q(z)dz/z=d(1-2^{-u})\). This uses
\(q(2z)=q(z)/2\) for \(z\ge1\), from the memorylessness
of the first gap. Thus the stopping probability gives
the lower bound
\[
 K(2^r;2^r)\ge
   \frac{d(1-2^{-u})}{2\cdot3^a p}\Pr(\mathrm{stop}).
\]
The two-digit verifier can instead sum the same bound
over several disjoint dyadic root windows, using their
respective inverse cap exponents.

At a trial depth, count each surviving prefix with
total gap \(D\), whose probability is \(2^{-D}\).
To advance, first count all one-gap extensions by
prefix sums, applying the cap at every intermediate
total. Subtract only the extensions whose previous
trial was eligible and whose full next block would
have made the residue gate succeed. To do this
efficiently, let \(R_i\) be the remaining gate
residue after \(i\) inverse steps in its block.
At absolute total gap \(D_i\) keep the reduced state
\(w_i=2^{-D_i}R_i\bmod3^{a-i}\). Then
\[
 w_{i+1}=(w_i-2^{-D_{i+1}})/3\pmod{3^{a-i-1}},
\]
when the numerator is divisible by three. For a
specified next total, this transition is independent
of the previous total. Per-residue prefix sums
therefore count all legal changes without enumerating
the full exponent compositions. The final probability
is dyadic times the exact atom \(p\). An independent
enumeration of the actual ternary series checks 1,280
small prefix states. At precision two a different
closed congruence count checks the same transition.
[General stopping replay](verification/check_ternary_stopping.py) ·
[Independent two-digit replay](verification/check_two_digit_stopping.py)

| Band ratio \(R\) | Gate cylinder | Tested odd horizon | Certified lower bound for \(K(R;R)\) |
|---:|---:|---:|---:|
| \(2^{16}\) | \(7\bmod9\) | 192 | 0.209465966019 |
| \(2^{64}\) | \(7\bmod9\) | 192 | 0.456777481853 |
| \(2^{256}\) | \(25\bmod27\) | 630 | 0.571766635591 |
| \(2^{512}\) | \(25\bmod27\) | 1200 | 0.743785913584 |
| \(2^{2048}\) | \(34\bmod81\) | 4800 | 0.867808120546 |

## Independent stationary floor bounds

Finite stationary rows are computed by cycling through
the powers of \(2\bmod3^a\) and summing the geometric
classes by an exact recurrence. An exact rational
implementation and the fixed-grid C++ implementation
agree through depth nine. The latter rounds every
stationary probability outward, checks conservation
and refinement, and reaches depth 15. The smallest
upper cylinder mass divided by its Haar mass there
is at most \(0.044113272878\), from the unit residue
\(6037900\bmod14348907\) with outward rounding.
Since the true stationary floor is at most this
number, the saturation limit is at least
\(3.260720115336\). No lower estimate of the floor's
exact value follows from these finite rows.

The same atom and the general Chernoff construction
give \(K(2^k;2^k)\ge3.246764557874\) at
\(k=156131589313\). This last ratio is a symbolic
sufficient bound rather than a scanned source scale.
It illustrates the difference between a finite
certificate for the radius and a practical guarantee
at a specified physical \(X\).
[Exact row replay](verification/stationary_ternary_floor.py) ·
[Outward interval program](verification/stationary_floor_intervals.cpp) ·
[Finite-radius certificate](verification/check_saturation_bounds.py)
