# Deficit of the optimum in a thin comparable band

24 November 2026. The first near equality between a power of
three and a power of two determines how much of the available
marked mass an antichain can lose at a small relative width.
The estimates below apply to uncapped paths and to paths with
ordinary cap at least three times the upper source height.

Fix a nonperiodic odd target and a full or off-parent mark of
positive weighted mass \(\Lambda\). Normalize gains by \(y\Lambda\).
Let \(R=e^\delta\), with \(0<\delta<\ln(3/2)/2\), and write
\(A(R;b)\) for the coefficient of the gain of all eligible unit
sources in \([X,RX)\) whose ordinary path to the target stays
below \(3bX\), where \(b\ge R\). Allow \(b=\infty\) and write
\(A(R;\infty)=(\ln R)/3\). Put
\(\Delta(\delta;b)=A(R;b)-K(R;b)\), with the analogous uncapped
interpretation. The existence of the raw capped coefficient
uses positive scalar passage, the fixed prefix transfer and
the late-height estimate used in the capped optimum theorem.
[Capped coefficient](CAPPED_CHARGE_EN.md) ·
[Untimed peak transfer](literature/UNTIMED_PEAK_TRANSFER_EN.md)

Put \(\eta=\ln 3/\ln 2\), let
\(H(t)=-t\ln t-(1-t)\ln(1-t)\), and define
\[
 \gamma=\ln 3-\eta H(1/\eta)>0,
 \qquad \beta_m=\min_{D\ge m}|m\ln 3-D\ln 2|.
\]
Write \(m(\delta)=\min\{m\ge1:\beta_m<\delta\}\).
There are absolute positive constants \(c,C\), uniform also in
\(b\ge R\), with
\[
 c(\delta-\beta_m)m^{-3/2}
   \exp[-\gamma m-C\sqrt m\ln(m+1)]
 \le \Delta(\delta;b)
 \le C\sum_{j\ge1}(\delta-\beta_j)_+j^{-1/2}e^{-\gamma j},             \tag{1}
\]
for every \(m\) with \(\beta_m<\delta\). In particular,
\[
 \Delta(\delta;b)\ll
      \delta m(\delta)^{-1/2}e^{-\gamma m(\delta)}.                       \tag{2}
\]
Taking \(m=m(\delta/2)\) gives a lower bound in (1) with
\(\delta-\beta_m\ge\delta/2\). The use of the strict overlap
accounts for a width that is arbitrarily close to a first
resonance.

## Upper bound

In an actual marked band keep the eligible sources whose later
trajectory before the marked target has no odd state in the
band. It is an antichain
even when capped eligibility is ignored in the deletion test.
Its loss is bounded by the total gain of eligible sources with
a later band visit. First take a finite odd depth. For fixed
positive gap values of a word, a source at height \(Xz\) can
return only if \(z\) and \(3^m 2^{-D}z\) both belong to
\([1,R)\), up to boundary layers tending to zero. The set of
such \(\ln z\) has length \((\delta-|m\ln3-D\ln2|)_+\). The
fixed source-cylinder transfer gives the odd-prefix geometric
mass \(2^{-D}\), the uniform unit factor \(2/3\), and the
weighted radial density \(dz/(2z)\) after normalization. For
fixed depth, a return also bounds the total gap, since the
positive affine correction is uniformly bounded along the
nonperiodic path. Thus the required comparison is finite.
The late-height estimate pays the discarded depth tail as the
truncation tends to infinity after \(X\). The unique resonant
integer \(D\) at depth \(m\) gives combined word probability
\(\binom{D-1}{m-1}2^{-D}\). For \(D=\eta m+O(1)\), Stirling's
inequalities bound this by \(C m^{-1/2}e^{-\gamma m}\).
The exponent is positive since \(H(1/\eta)<\ln2\) and
\(\eta\ln2=\ln3\). This proves the upper bound in (1).

## Many near-resonant words with few colliding parents

Fix the resonant pair \((m,D)\) and let \(D_i\) be its
partial gap totals. Take consecutive blocks of lengths between
\(\lfloor\sqrt m\rfloor/2\) and \(2\lceil\sqrt m\rceil\),
with a single block when \(m\) is bounded. At a block boundary
\(i\), prescribe \(D_i=\lfloor i D/m\rfloor\). Each block of
length \(l\) has a prescribed positive total \(lD/m+O(1)\).
All compositions of that block total into \(l\) positive
parts can be used. Stirling's inequalities in each block give
at least
\[
 \exp[\eta H(1/\eta)m-C\sqrt m\ln(m+1)]
\]
distinct words, after increasing the constant for small \(m\).
Monotonicity of \(D_i\) inside each block gives
\(D_i=iD/m+O(\sqrt m)\) throughout. Cyclically rotate each
word after a maximum of its log partial sums
\(i\ln3-D_i\ln2\), considering indices \(0,\ldots,m-1\).
The largest partial log gain of the rotated word is at most
the positive part of the net log gain. Indeed a prefix before
wrapping has gain at most zero, except at the final original
endpoint where the same positive-part bound holds. A wrapped
prefix has gain at most the net log gain. The absolute size
of every partial log gain stays \(O(\sqrt m)\). Each rotated
output has at most \(m\) preimages under this procedure.

For a word of odd depth \(m\) and total gap \(D\), the
affine odd map has numerator
\[
 3^m v+B,\qquad B=\sum_{i=0}^{m-1}3^{m-1-i}2^{D_i},\qquad D_0=0.
\]
The bounded excursions imply \(0<B\le 3^m m e^{C\sqrt m}\).
Distinct selected words have distinct \(B\). A word with that
numerator requires \(3^m v+B\equiv 2^D\pmod{2^{D+1}}\),
which determines the odd starting residue. Every prescribed
valuation word is realized by its unique such residue by
dyadic lifting. Equal \(B\) would therefore force equal
valuation words. At a fixed integer endpoint \(w\), all
incoming selected words must have \(B\equiv2^D w\bmod3^m\).
Hence there are at most \(1+m e^{C\sqrt m}\) incoming edges.

## From the word family to an actual lost gain

Choose endpoint heights \(w/X\) in the overlap where both
\(w\) and the initial source \(v\) are in the band. Retain a
closed middle portion of half the overlap's logarithmic
length, allowing a margin at each edge. For each fixed word,
choose actual marked first-high-exit roots \(w\), which have
all later odd states below \(X\). Among the ternary classes
of \(w\), the inverse word with unit initial state is available
on two classes modulo \(3^{m+1}\). Indeed the formula for \(B\)
gives the unique class modulo \(3^m\) in which all inverse
states are integral. The last digit excludes exactly the
class with \(3\mid v\). Positivity holds for large \(X\), and
oddness of each inverse state follows from the odd inverse
edge formula. Intermediates before the endpoint are units
because they are themselves outputs of odd steps. At these
fixed word lengths the scaled affine corrections tend to
zero. The rotated prefix bound therefore keeps every
intermediate odd height below \(RX\) by positive margin.
The suffix after the endpoint stays below \(X\) in the odd
clock. Thus each path is also admissible under the ordinary
cap \(3RX\) once \(X\) is sufficiently large.

The fixed-class first-exit law gives a number of such actual
edges at least \(cX\Lambda (\delta-\beta_m)3^{-m}\) per word
in the limit. Here the stochastic forward probability of
staying below the high cutoff after the endpoint is bounded
away from zero for \(1\le w/X\le e^{\ln(3/2)/2}\): an initial
gap of at least four puts the next state below one quarter,
and the geometric product martingale bounds the subsequent
upcrossing probability by that height. Fixed residue and
radial transfer applies to the chosen subinterval.

Every initial source has at most one selected outgoing edge,
since its valuation word of length \(m\) is unique. Every
antichain must lose at least one endpoint of each selected
edge. By the indegree bound, the number of lost eligible
vertices is at least the edge count divided by
\(2+m e^{C\sqrt m}\). Each lost vertex has actual gain
at least \(y/(RXe^{27})\) by the uniform first-arrival
correction bound. Inserting the cardinality of the rotated
word family and absorbing its polynomial factors proves the
lower bound in (1).

Without a physical cap, one can use all
\(\binom{D-1}{m-1}\) words and rotate after a minimum,
instead. Every partial log gain then lies above the
negative part of the net gain. The affine constant satisfies
\(B\le m e^\delta 3^m\), and the indegree is \(O(m)\).
The same overlap, two fixed residue classes per word and
edge deletion argument give
\[
 \Delta(\delta;\infty)\ge
 c(\delta-\beta_m)m^{-5/2} e^{-\gamma m}.                               \tag{3}
\]
This lower bound keeps the full geometric exponential rate
with only polynomial loss.
[First-high-exit weighted law](../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md) ·
[Capped rotation predecessor](literature/CAPPED_BAND_STRICTNESS_EN.md) ·
[First-arrival correction bound](https://doi.org/10.5281/zenodo.24284425)

## Consequences and scope

Any finite irrationality measure for \(\ln3/\ln2\) gives
\(m(\delta)\gg \delta^{-c_0}\) for some \(c_0>0\).
Consequently the deficit is smaller than every fixed power
of the width as \(\delta\) decreases to zero. The
Bondareva–Luchin–Salikhov estimate with exponent \(4.116201\)
for the linear form in \(\ln2,\ln3\) gives
\(c_0=1/4.116201\), after adjusting the constant for
finitely many pairs. This flat contact concerns the gap
between the optimum and the eligible mass. The eligible
mass itself includes the forward peak survival factor when
the cap is finite. No numerical onset constant is inferred
from the cited irrationality bound.
[Bondareva, Luchin and Salikhov, Theorem 1](https://www.mathnet.ru/eng/cheb619)

On widths with \(\delta-\beta_{m(\delta)}\ge
\delta m(\delta)^{-C_0}\) for a fixed \(C_0\), the two sides
give \(\ln(\Delta/\delta)=-\gamma m(\delta)+o(m(\delta))\),
uniformly over the allowed caps. In the uncapped case the
remainder improves to \(O(\ln m(\delta))\). There are
infinitely many such widths. The continued fraction
convergents of \(\ln3/\ln2\) supply the successive records
of \(\beta_m\) after the initial denominators. If the
consecutive errors are \(e_{j-1},e_j,e_{j+1}\), then
\(e_{j-1}=a_{j+1}e_j+e_{j+1}\) and \(a_{j+1}\ge1\).
Thus a ratio \(e_{j-1}/e_j<3/2\) forces the next ratio
greater than two. Infinitely many records have a ratio
at least \(3/2\), and \(\delta=5 e_j/4\) then has the
specified slack with \(m(\delta)\) equal to that record's
denominator.

## An exact single-resonance coefficient

Fix a resonant depth \(m\), its total \(D\), and put
\(F=3^m2^{-D}\). Suppose \(\beta_m<\delta<2\beta_m\).
In the uncapped marked graph keep only edges with this
depth and total. A path of two kept edges would have
homogeneous endpoint ratio \(F^2\), which is outside
the band ratio in one direction. The uniform finite-word
affine correction makes such paths impossible for all
sufficiently large \(X\). Each source has at most one
outgoing edge. Thus every component with an edge is a
star whose central node is the common future endpoint.

For \(r\bmod 3^{m+1}\), let \(n_m(r)\) count the words
with a positive odd unit inverse source when the endpoint
is in class \(r\) and is sufficiently large. The count
is exact by the affine constant and the two admissible
lift classes above. On a star with center \(w\), an
optimal deletion removes the center or all its leaves.
The exact normalized weight of each leaf relative to the
center is \(F\), because \(\Omega_y(v)=F\Omega_y(w)\).
The fixed ternary class transfer at the central vertices
therefore gives this limiting deletion cost:
\[
 D_m(R)=\frac{\delta-\beta_m}{2\,3^{m+1}}
       \sum_{r\bmod3^{m+1}} \min(1,F n_m(r)).                          \tag{4}
\]
The constancy requires the endpoint and its inverse
source to lie in the strict overlap. Outside a set of
vanishing normalized size near its height boundaries,
this condition is the same for every word. The central
vertex is marked whenever its leaf is marked, and the
inverse is also true, because the marked target is
nonperiodic. The sum thus uses the full stable mark at
the center, with no true-sink condition.

For the full optimum, \(D_m(R)\le\Delta(\delta;\infty)\).
Starting with an optimizer on the star graph, delete
every retained source with a later band vertex at any
other depth. This proves
\[
 0\le\Delta(\delta;\infty)-D_m(R)\le
 \frac13\sum_{j\ne m:\,\beta_j<\delta}
     (\delta-\beta_j)\binom{D_j-1}{j-1}2^{-D_j},                         \tag{5}
\]
where \(D_j\) is the unique corresponding total. In the
capped case (4) has the same form under the integral
over the logarithmic overlap: multiply by forward cap
survival at the center and count only inverse words
whose intermediate heights satisfy the cap. The bound
(5) still applies, since the unrestricted raw late
mass upper bounds capped edges as well.
