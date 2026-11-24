# Monotone finite approximations to the comparable-band optimum

24 November 2026. This paper deduction gives a one-sided version
of the earlier comparable-band finite model. A true last vertex in
the band separates its future parity test from the ternary arithmetic
of its incoming tree. This removes the growing two-adic modulus from
the backward computation. The numerical enclosures below use exact
integer and rational arithmetic.
[Earlier comparable-band optimum](../../post_v7_research_2026-11-22_continuation/COMPARABLE_BAND_OPTIMUM_EN.md) ·
[Earlier actual first-exit limit and weighted spatial transfer](../../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md)

## Truncating at the true last vertex in the band

Keep a fixed nonperiodic actual odd unit target \(y\), its specified
odd parent \(p\), and the set \(A=P(y)\setminus P(p)\) of marked
sources. Let \(R>1\) be fixed, \(X>\max(y,p)\), and take actual odd
unit sources in \([X,RX)\). Their gain is
\(\Omega_y(v)=y/[vP_y(v)]\), and \(\Lambda\) is the relative odd
natural mean of \(w(v)=1_A(v)/P_y(v)\). Write \(K(R)\) for the
limiting optimum divided by \(y\Lambda\), as in the earlier result.

Each band source has a unique last odd state \(u\) in this same
band before arriving at \(y\). Call \(u\) a sink for that band.
These are all unit states, because the source is a unit and the
forward map preserves this property. Two different sinks have
disjoint predecessor groups in the band. More strongly, a pair of
comparable marked band sources has the same sink. Hence the whole
finite antichain optimization is the sum of the group optima.

At a fixed shortcut distance \(J\), retain in each group only
those sources reaching its sink in at most \(J\) shortcut steps,
including the sink itself. A global antichain can lose only sources
with a later odd band vertex beyond \(J\), since every removed
source belongs to that set. Thus the restricted optimum is
nondecreasing in \(J\), is always at most the full optimum, and
its error is bounded by the raw gain of those late sources.
The relative late-height argument in the earlier proof gives
\(O_R(y\Lambda\rho^J)\) for the limiting error. In particular
this comparison retains the actual target and different-last-parent
guard. No infinite collection of integer vertices is introduced
at a finite \(X\).
[Relative late-height bound](../../post_v7_research_2026-11-22_continuation/COMPARABLE_BAND_OPTIMUM_EN.md) ·
[Leen, quantitative meaning of the qualitative height-process input](https://doi.org/10.5281/zenodo.23269488)

## The separated coefficient

For \(z\in[1,R)\), let \(q_{R,H}(z)\) be the fair probability,
conditional on an odd initial departure, that no later odd
shortcut state from time one through time \(H\) has homogeneous
height in \([1,R)\), starting at scaled height \(z\).
Its decreasing limit \(q_R(z)\) is the true band-avoidance model.
In terms of independent geometric odd valuations \(A_i\) with
\(\Pr(A_i=e)=2^{-e}\), this is
\[
 q_R(z)=\Pr\!\left(z\exp\!\left[\sum_{i=1}^k
              (\ln3-A_i\ln2)\right]\notin[1,R)
                 \text{ for all }k\ge1\right).
\]
There may be odd states above the band before the target. The
condition only forbids returning to the same band.

Let \(M_J\) be the largest \(m\le J\) with \(3^m\le R2^J\),
and put \(Q_J=3^{M_J+1}\). For a residue \(r\bmod Q_J\)
prime to three and a scaled root height \(z\), define
\(V_{J,r}(z)\) by the exact finite inverse model. The root
is odd with weight one. For each integral inverse odd word
of shortcut duration \(D\le J\) and odd depth \(m\), include its
source if it is a unit and \(z2^D/3^m\in[1,R)\).
Give this vertex weight \(3^m/2^D\). Two such sources are
comparable precisely when one inverse word is a prefix of the
other, with words written outward from the root. The maximum
weighted antichain value is \(V_{J,r}(z)\).
The comparable height condition implies \(m\le M_J\) for
every supported source. Integrality and the unit test only
need the \(m+1\) ternary digits retained in \(Q_J\).

The normalized limiting true truncated optimum is
\[
 L_J(R)=\frac{1}{2Q_J}
     \sum_{\substack{r\bmod Q_J\\3\nmid r}}
       \int_1^R V_{J,r}(z)\,q_R(z)\,\frac{dz}{z}.
 \tag{1}
\]
The factor \(1/2\) conditions on an odd start. The \(r\)-sum
already keeps precisely the unit roots.

For a fixed \(J\), an actual local source \(v\) reaching a
candidate sink \(u\) has a scaled height equal to its homogeneous
value up to \(O_J(X^{-1})\). Its true gain is precisely
\((3^m/2^D)\Omega_y(u)\). The path stays above \(y,p\) on this
fixed fragment for large \(X\), so it inherits the mark. The
finitely many affine height comparisons partition the real band
into finitely many constant inverse shapes, up to neighborhoods
of their endpoints. On each such interval, first approximate the
sink property with \(H\) forward bits. Joint parity and ternary
classes have their exact product proportions by the Chinese
remainder theorem and weighted spatial transfer. The missed
returns have vanishing relative mass as \(H\to\infty\) by the
late-height bound. These facts prove (1), and therefore
\[
 0\le K(R)-L_J(R)=O_R(\rho^J),\qquad L_J(R)\uparrow K(R).
\]
If \(\Lambda=0\), the actual optimal mass tends to zero by
the total comparable band bound, so the normalized expressions
are used through a fixed positive mark as before.

An ordinary peak cap \(S X\), with fixed \(S\ge3\), admits
the same separation. Include the cap on all ordinary states
from a candidate to its sink in the backward model. The
common suffix of the sink is checked by a forward test with
the additional condition that every future odd scaled height
is at most \(S/3\). The sink's own odd image imposes the
same bound on \(z\). A failed suffix cap disqualifies every
candidate leading to that sink, including when the sink itself
would otherwise be an eligible source. The original late-height
argument covers the remaining forward exceptions. The current
numerical computation uses the unfiltered model (1).

## Numerically certified two-cutoff bounds

For \(H\ge J\) let \(B_{J,H}(R)\) be the right side of
(1) with \(q_R\) replaced by \(q_{R,H}\). At finite \(X\),
call a band root provisional if it has no later odd band
state through shortcut time \(H\). Two provisional roots
cannot be comparable within \(J\). Thus the groups of
sources which reach different provisional roots in at most
\(J\) steps are disjoint. Every group at a true sink is
included. If a provisional root later returns to the band,
each source counted in its group has a band return after
\(H\). Consequently the additional gain is at most the
raw mass of sources with that late event, without any
factor for the number of short inverse words.

Let \(F_\ell=3^{O_\ell}/2^\ell\), where the first departure
is conditioned odd and the remaining bits are fair.
Define the explicit bound
\[
 E_H(R)=\frac13\int_1^R
                \mathbf E\min(1,zF_{H+1})\,\frac{dz}{z}.
\]
Given the first \(H+1\) bits, the future positive
multiplier process from \(zF_{H+1}\) is a mean-one
martingale after scaling by its initial value. Its
maximum reaches one with conditional probability at
most \(\min(1,zF_{H+1})\). For the actual late-return
mass, first use a fixed finite lookahead after \(H\);
the same AP and height argument transfers to the bits.
Then let that lookahead grow, paying the earlier
relative late-height estimate. Thus \(E_H(R)\)
bounds the limiting normalized gain of late band
sources. In particular
\[
 B_{J,H}(R)-E_H(R)\le L_J(R)\le B_{J,H}(R).
 \tag{2}
\]
The separate upper charge model gives a stronger practical
upper on \(K(R)\) than the generic late-return bound:
for each actual band vertex take the positive part of
one minus the optimum relative gain of its proper
ancestors within distance \(J\). Over the true finite forest
the exact charges telescope to the sum of sink optima.
Truncating proper ancestors can only increase a charge.
The resulting integrated coefficient \(U_J(R)\) is an
upper bound and is nonincreasing in \(J\).
[Parent proof of the complementary upper model](../BACKWARD_CHARGE_EN.md)

The program computes the forward probabilities by integer
dynamic programming on the shortcut clock \(j\) and the
odd count before the next bit. The odd branch is killed
when its current homogeneous height is inside the band.
There are only \(O_R(H)\) possible real breakpoints,
since the relevant odd counts at each clock are in a
bounded interval. Integration on the fixed cells produces
a finite rational combination of logarithms. The
distribution of \(O_{H+1}\) is \(1+\operatorname{Bin}(H,1/2)\),
so the explicit \(E_H(R)\) is a rational combination of
logarithms and constants by splitting at \(z=1/F_{H+1}\).
The program encloses each logarithm with an exact rational
partial sum of the \(\operatorname{atanh}\) series
and its geometric bound, then rounds outwards.

## Sparse ternary event computation

Write an outward word with total shortcut duration \(D\)
and depth \(m\) as \(v=(2^D u-C)/3^m\).
Appending an inverse valuation \(e\) updates
\[
 (D,m,C)\mapsto(D+e,m+1,\,2^eC+3^m).
\]
A word contributes its candidate on exactly two classes
modulo \(3^{m+1}\): among the three lifts of the
integrality class, exclude the class where \(2^D u-C\)
vanishes modulo \(3^{m+1}\). Every recovered integral odd
source then realizes the full exact prefix. Intermediate
positive inverse states are automatically units when
the source is a unit.

The sparse implementation enumerates only gap words
that can have comparable endpoints and records these
two terse membership events in a ternary trie. During
a trie traversal a candidate becomes active on its
prescribed classes. Its local antichain value is updated
along the inverse-word ancestors with the recursion
\(\max(\text{own weight},\text{sum of child values})\).
A missing ternary subtree has no further events and
is counted by its exact residue multiplicity. The same
traversal returns the optimum or the positive root
charge, with all weights scaled by \(2^J\).
Pruning uses the range possible after the remaining
shortcut steps: even inverse steps multiply the
homogeneous height by two, and odd inverse steps by
\(2/3\). The lower endpoint of this range increases as
the next prescribed gap grows, which justifies stopping
that loop once it can never return to the band.

For comparison, the earlier symmetric finite model
\(K_J(R)\) may be computed without recognizing its sinks.
Sum \(F(v)-\sum_{\mathrm{children}}F(u)\) over all kept
vertices. This telescopes on its finite comparison forest.
Each such increment uses only the inverse subtree of
shortcut radius \(J\). The medium deletion condition
on a candidate at depth \(\ell\) looks at the root's
future positions \(J+1-\ell,\ldots,2J-\ell\), all
strictly after it has reached the root. This reduces
its two-adic requirement to \(2J+1\) parity bits.
A direct implementation with the original \(3J+1\)
bits independently reproduces the integrated coefficients.
The functions of the scaled sink height can differ
between the two implementations, since the increments
may be charged at different vertices. The integrated
comparison is exact as a linear form in logs of primes.

## Verification scope

See the retained [rounding and replay receipt](verification/NUMERICAL_REPLAY_EN.md)
for the numerical bracket, build and actual replay scopes.
The scripts implement deterministic finite recurrences.
Their results are not Lean proofs of the stochastic model
transfer, nor computations of predecessor densities or
of asymptotic rates of convergence at a moving target.
