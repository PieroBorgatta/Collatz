# Finite calibration of the comparable-band optimum

24 November 2026. The weighted optimum restricted to a
certified first-entrance mark has a finite two-sided
calibration from a complete or partial bottom census.
A coarse upper clock tail suffices for late-height
control, so its time cost is linear in a measured bottom
clock scale on the logarithmic source axis. This is a
paper deduction with named analytic constants. It is
separate from the exact finite optimum of a scanned
band.
[Prior relative clock transport](../post_v7_research_2026-11-22_continuation/MARKED_CLOCK_TRANSPORT_EN.md) ·
[Prior power-cutoff proof](../post_v7_research_2026-11-22_continuation/POWER_CUTOFF_PEAK_EN.md)

## The certificate

Fix a nonperiodic positive odd target \(y\), its specified
odd parent \(p\), a cutoff \(B\ge\max(p,y)\), and
\(B^\alpha\le b\le B^{\alpha^2}\), \(\alpha=1001/1000\).
Give a set \(E\) of positive odd states at most \(B\)
with verified first arrivals at \(y\) off parent, including
\(y\) with the empty suffix. Extend the label \(A_E\) to
odd starts whose first odd entrance at or below \(B\)
belongs to \(E\). Put
\[
 f(v)=\mathbf1_{A_E}(v)/P_y(P_B(v)),\qquad
 w(v)=\mathbf1_{A_E}(v)/P_y(v).
\]
A failed landing has \(f=w=0\). Here \(P_B(v)\) denotes
the landing value, and \(P_y(v)\) the positive correction
product. Both use their actual trajectories. The function
\(f\) is invariant on the odd map above \(B\), and its
extension through initial even halvings is invariant for
the shortcut map above \(B\).

On the uniform odd census of \([b,2b)\), give verified
values of \(f\) and the first-\(y\) odd clock \(J_y\) at
each known positive label. Some sources may remain
unclassified. Let \(\epsilon_b\) be their fraction, and
write \(\lambda\) and \(V_b\) for the two finite sums
\[
 \lambda=\mathbb E_b[f;\ \text{known}],\qquad
 V_b=\mathbb E_b[f(J_y-\ln b/d)^2;\ \text{known}],
 \qquad d=\ln(4/3).
\]
Unknown sources contribute zero to these sums. The moment
can be stored through the three exact rational sums of
\(f\), \(fJ_y\), \(fJ_y^2\) before logarithmic centering.
Their summands become dyadic after multiplication by \(y\).
An elementary short bottom deadline also
gives the certificate with \(\epsilon_b=O(B^{-\xi})\)
for some absolute \(\xi>0\). A completely scanned
bottom octave permits \(\epsilon_b=0\) at its actual
finite clocks.

For any fixed \(D>0\), write
\[
 e_B=\lambda(\ln B)^{-c}+(\ln B)^{-D}+\epsilon_b
\]
where \(c>0\) is a fixed exponent allowed by the written
relative passage theorem. Constants multiplying expressions
below may depend on \(D,R\) and that theorem. They are
uniform in the certified target, parent and entrance
labels.

## Top mass and a linear-slack deadline

Let \(p_u=\mathbb E_u f\) on the odd octave \([u,2u)\),
and let \(F_u(\theta)=\mathbb E_u[f\exp(i\theta(J_y-\ln
u/d))]\). Apply the same adjacent comparison as in the
prior clock-transport proof, now using \(f\) in the
landing test. Its absolute value is the nonnegative
stable label \(f\). For \(u\ge b\) the result at zero
frequency gives
\[
 |p_u-\lambda|\ll_D e_B .
\]
For two source scales between \(\sqrt X\) and \(2RX\),
where \(\sqrt X\ge b\), a chain of bounded length
(depending on \(\alpha,R\)) keeps all log thresholds
comparable to \(L=\ln X\). At zero frequency this gives
\[
 |p_u-p_X|\ll_{D,R} (p_X+L^{-D})L^{-c}+L^{-D}.
\]
Thus calibration error from the bottom affects the overall
coefficient, and only top-scale error is repeated across
short height cells.

For \(|\theta|\le O(1)/\ln u\), relative timed transport
gives
\[
 F_u(\theta)=e^{-\sigma_J^2\theta^2\ln(u/b)/2}F_b(\theta)
                  +O_D(e_B).
\]
One can use a fixed compact frequency allowance in the
external theorem after \(u\) is large. Indeed
\(1-\Re e^{i\theta z}\le\theta^2 z^2/2\) bounds the
bottom deviation by \(\theta^2 V_b/2+2\epsilon_b\).
The exponential change costs \(O(\lambda/\ln u)\).
Using \(p_u-p_b=O(e_B)\) and averaging \(\Re F_u\)
on \([-a,a]\) for \(a\asymp1/\ln u\) therefore yields
\[
 \mathbb E_u[f;\ |J_y-\ln u/d|\ge2/a]
    \ll_D e_B+\lambda/\ln u+V_b/(\ln u)^2 .
\]
For the averaging step
\(1-\sin(az)/(az)\ge1/2\) when \(|az|\ge2\).
There is no smoothing loss involving a growing normalized
frequency and no quantitative endpoint local limit law.

Let \(\mu=3/d\). The exact ordinary-clock identity
\[
 \tau_y=(1+\log_2 3)J_y+\log_2(v/y)+\log_2 P_y(v)
\]
and the uniform first-arrival correction bound imply that
\(\tau_y>\mu\ln v+\frac1{50}\ln v\) forces
\(J_y-\ln u/d\ge c_1\ln u\) on the octave, once \(u\)
is sufficiently large. The constant \(c_1>0\) is absolute,
since \(y\ge1\). This gives the previous bound for that
weighted ordinary-clock exception. A maximum stored odd
clock \(M_b\) is sufficient if
\(V_b\le\lambda(M_b+\ln b/d)^2\). The natural source
condition is \(\ln X\) large relative to \(M_b+\ln b/d\),
instead of its square.

## Effective residue and height averages

On a fixed scaled interval \(I=[aX,cX)\subseteq[X,RX)\)
and an even modulus \(Q\), let \(h\) be a periodic test
with values in \([0,1]\). Average over all even shifts
from zero to \(Q-2\). Use \(t=\lfloor\frac12\log_2 X\rfloor\)
and require \(X2^{-t}>B\). On a counted merger by \(t\),
both initial paths stay above \(B\), and \(f\) agrees
exactly. The failed merger is a cylinder modulo \(2^t\).
Its odd-restricted density is at most twice the Haar
bound. Counting over an incomplete interval costs
\(O(2^t/X)\) after normalization by \(X\).
Thus the weighted correlation with
\(h-\overline h_{\rm odd}\) is bounded by
\[
 O_R\left(\frac{|I|}{X}
          \sqrt{\frac{1+\ln Q}{L}}+\frac{Q+2^t}{X}\right).
\]
Here \(|I|\) denotes real interval length. This use of
shift averaging is for a bounded scalar test of each source.
[Leen, uniform pair absorption](https://doi.org/10.5281/zenodo.23268755) ·
[Leen, stable-label transfer](https://doi.org/10.5281/zenodo.23268759)

Dyadically partition any prefix \([1,aX)\) with
\(1\le a\le R\) down to \(\sqrt X\). On the retained
octaves use the bounded-length top comparison for \(p_u\).
The discarded initial piece is \(O(\sqrt X)\). Subtracting
two prefixes gives the finite weighted-mean error, with
the same normalization,
\[
 O_{D,R}(p_X L^{-c}+L^{-D}+X^{-1/2}).
\]
Multiply the centered residue test by the smooth weight
\(X/v\) through summation by parts on each interval. The
same bounds apply there. Summing over a partition with
\(N_I\) cells uses the sum of their lengths for the
shift-averaged main error and costs \(N_I\) times the
boundary and top-mean errors. The uniform high-state
reciprocal tail from the published packing bound gives
\(w(v)=f(v)(1+O(B^{-\eta}))\) on the mark for some
absolute \(\eta>0\). Thus replacing \(f\) by \(w\)
costs \(O_R(p_X B^{-\eta}+L^{-D}+X^{-1/2})\) in
a total gain divided by \(y\).
[Published reciprocal packing](https://doi.org/10.5281/zenodo.24284425) ·
[Explicit high-tail bound](../post_v7_research_2026-11-22_continuation/adversarial/SHARP_COMMON_CLOCK_HEIGHT_RATIO_EN.md)

## Provisional terminal groups and weighted late loss

Use the full band \([X,RX)\) for integer \(X\), \(R>1\)
fixed, and its
marked odd unit starts. For \(H\ge J\ge1\), call a vertex
provisional if no later band odd vertex occurs in its
next \(H\) shortcut departures up to first \(y\). In each
provisional vertex's inverse subtree keep only band
vertices at shortcut distance at most \(J\), and solve the
finite weighted antichain problem in that group. Call the
sum \(G_{X,J,H}\). Two such groups have disjoint vertices:
if a source reached two provisional sinks within \(J\),
the earlier sink would see the later in at most \(H\)
departures. Distinct false groups may be comparable.
When transferring their local description require
\(X2^{-(H+J)}>B\), so the entire finite fragment shares
the entrance mark and occurs before first \(y\).

Each true terminal band vertex is provisional. The exact
optimum with its true groups restricted by \(J\) loses at
most the total weight of sources with a band return after
\(J\). Every vertex belonging to a false provisional
group has a band return after \(H\), because the
provisional sink itself does. It follows that
\[
 |G_X^E-G_{X,J,H}|\le \sum_{v\in L_{X,J}}y\,w(v)/v
\]
where \(L_{X,J}\) can be enlarged to the marked starts
with any high odd state at or after the specified late
clock. The inequality follows separately in each direction
from these two nonnegative losses. For a cap \(SX\),
\(S\ge3\), one may build the groups on the uncapped
band and set a vertex's weight to zero if the cap test
fails through its path to the sink and the sink's first
\(H\) shortcut clocks. A missed cap gives a later odd
height at least \(X\); this costs the same form of late
loss. True unrestricted eligibility gives the same
comparison outside the late set.

To estimate the late loss before the actual first \(y\),
apply the earlier high-rank power cutoff on the finitely
many covering complete dyadic bands. Its proof continues
to apply for \(\tau_y\le\mu\ln v+\frac1{50}\ln v\):
the witness deficit is at most \(0.09M\) and
\(0.09+\ln2/50<1/8\). Later high-rank blocks and the
post-witness remainder are below \(X\) for large \(X\)
uniformly on that fixed-ratio band. In the first block
the exact height correction is at most two. A late
high state there implies \(F_i\ge1/(4R)\) with \(i>J\).
For \(J<i\le H\) this is a single periodic union of
binary prefixes. Use the finite residue average and
the fair bound \(O_R(\rho^J)\). After \(H\), through
the full starting precision, exact parity on complete
bands gives absolute mass \(O_R(\rho^H)\).
The initial power-cutoff exceptions cost \(O_R(X^{-c_2})\)
for some absolute \(c_2>0\); the weighted clock tail
costs the preceding sinc bound. Summed over the band,
the late loss divided by \(y\) is at most a constant
times
\[
  p_X\rho^J+\rho^H+X^{-c_2}
  +e_B+\lambda/L+V_b/L^2
  +p_X L^{-c}+L^{-D}
  +\sqrt{(1+H)/L}
  +(2^H+\sqrt X)/X .
\]
The estimate assumes \(H\) is at most the minimum
starting dyadic precision among the covering bands.

## A finite coefficient and the resulting error

Compute the provisional groups by homogeneous heights
and exact finite residues. In each group choose the
optimal antichain with a fixed deterministic tie rule,
preferring the current vertex at equality. Remove any
zero-weight ineligible vertices from the reported
selection. For each source \(v\), the indicator of
remaining selection is bounded by one. To determine it,
follow the source through \(J\)
shortcut steps, find its unique provisional sink if one
exists, and enumerate that sink's inverse words through
\(J\). Test scaled height for the candidates. The
optional cap test uses the actual finite bits on the
connecting word and on the sink's common forward suffix.
For the uncapped problem, modulus \(2^{H+J+1}3^{J+1}\)
suffices for the needed future bits, inverse integrality
and unit tests. An enlargement by another exponential
factor in \(H+J+1\) also covers additional fixed
residues or the finite cap. The relevant boundaries
are from rational products \(3^m2^{-s}\) with both
exponents \(O(H+J)\), and fixed multiples of the band
or cap limits. There are \(O((H+J+1)^2)\) distinct
height boundaries. Their affine displacements are
bounded by \(C_R^{H+J+1}/X\), including the inverse
candidates, and cost \(O_R((H+J+1)^2 C_R^{H+J+1}/X)\)
in unconditional mass. Away from these seams the
graph is exactly the finite model. The optimal choice
uses exact weights \(3^m2^{-s}\) relative to the common
sink, so a tie needs no floating-point tolerance or
limiting weight argument.

Let \(K_{J,H}(R)\) be the integral of this zero-one
selector against uniform residues and \(dz/z\) on
\([1,R)\), where only odd unit residues can be selected.
It is a computable finite sum of rational multiples
of logarithms for rational \(R\). Using the bounds
above, one obtains
\[
 G_X^E/y=\lambda K_{J,H}(R)+O_{D,R}(\mathcal E),
\]
where, putting \(m=1+H+J\), one may take
\[
 \begin{split}
 \mathcal E={}&e_B+\lambda/L+V_b/L^2+
                    p_X(B^{-\eta}+\rho^J)
                    +\rho^H+X^{-c_2}\\
 &+m^2\bigl(p_X L^{-c}+L^{-D}+X^{-1/2}
                         +C_R^m/X\bigr)
       +\sqrt{m/L}.
 \end{split}
\]
Every occurrence of \(p_X\) may be bounded by
\(\lambda+C_D e_B\). The final constant \(C_R\) can
absorb the modulus sizes. Alternatively use the purely
backward coefficient for a one-sided upper estimate:
then no timed or late-path estimate is needed, only
the spatial errors and calibration.
[Purely backward upper coefficients](BACKWARD_CHARGE_EN.md)

Taking \(X\to\infty\) on any fixed positive-density
reference mark with \(J,H\) fixed, using the qualitative
late-height proof instead of this finite error, gives
\(|K_{J,H}(R)-K(R)|=O_R(\rho^J)\) for \(H\ge J\).
For a prescribed relative tolerance one can take \(J\)
depending on the tolerance, then \(H=O_R(J+1+\ln(1/\lambda))\)
to pay the absolute parity tail. The analytic constants
are independent of the certified marked entrances but
are not numerically evaluated. A full marked optimum
requires either all qualifying \(u\le B\) or an upper
bound on the omitted weighted mass. A second verified
census with unknown entries counted as one gives the
corresponding transport upper bound. The verified
restricted optimum is always a lower bound on the
full one.
