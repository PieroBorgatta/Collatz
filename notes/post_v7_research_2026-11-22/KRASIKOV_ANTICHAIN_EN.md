# Deep antichains outside the linear prefix budget at supplied targets

22 November 2026. Paper deduction in the Krasikov–Lagarias
difference-inequality framework, with a separately generated and
exactly checked level-11 coefficient vector. Every supplied positive odd unit target with
a specified observed last parent has large actual inverse-prefix-free
catalogues through a different parent. For all sufficiently large
cutoffs \(X\) there are \(\gg_y X^{21/25}\) such sources, bounded
above by \(X^{1+o(1)}\), outside a specified bandwise linear piece
criterion. They can simultaneously evade every fixed transient
binary prefix automaton and the logarithmic gap cap. The gain lower
bound from this count decays with the source scale.
The final section strengthens the construction to exponent
\(109/125\) and logarithmic arrival clocks by using first-exit flow.

## The Krasikov–Lagarias inequalities for antichain width

Put \(T(a)=a/2\) for even \(a\), and \(T(a)=(3a+1)/2\) for odd
\(a\). Let \(a\) be a positive integer prime to three with no
positive return. For \(X\ge a\), let \(W(a,X)\) be the maximum
size of an antichain in the inverse \(T\)-tree of \(a\), restricted
to vertices prime to three whose paths to \(a\) stay at most \(X\).
Here an antichain means that no source path to \(a\) passes through
another source, including time zero. All such paths are first
arrivals because \(a\) is nonperiodic. They form a tree rooted at
\(a\) because \(T\) is deterministic. The finite maximum exists,
is at least one by the root singleton, and is nondecreasing in \(X\).

For \(a\equiv2\bmod3\) and \(X=2^z a\), \(z\ge2\), an even
arm leads to \(4a\) through \(2a\); the odd arm, when retained,
leads to \(u=(2a-1)/3\). If \(a\equiv2\bmod9\), then
\(u\equiv1\bmod3\) and we retain the subtree rooted at \(2u\).
If \(a\equiv8\bmod9\), then \(u\equiv2\bmod3\) and we retain
its subtree. If \(a\equiv5\bmod9\), we use just the even arm.
Any used subtree is nonperiodic and every attachment vertex is
at most \(X\). The two arms, when used, lie below distinct
immediate \(T\)-parents of \(a\), so their optimal antichains
combine. With \(g=\log_2 3\), this gives the following bounds.

| Class modulo 9 | Lower bound for \(W(a,X)\) |
|---|---|
| 2 | \(W(4a,2^{z-2}(4a))+W(2u,2^{z+g-2}(2u))\) |
| 5 | \(W(4a,2^{z-2}(4a))\) |
| 8 | \(W(4a,2^{z-2}(4a))+W(u,2^{z+g-1}u)\) |

Each odd-arm cutoff is \(2^z(a-1/2)\le X\). Any intersection
below \(a\) would give two distinct routes to its first hit.

For \(m\equiv2\bmod3\), let \(\varphi_k^m(z)\) be the infimum of
\(W(a,2^z a)\) over nonperiodic \(a\equiv m\bmod3^k\), for
\(z\ge0\). Each class has such roots by applying the primitive-root
one-parent construction to the nonperiodic unit five. The infima
are positive and nondecreasing. For a coarser class the infimum is
the minimum of the three finer infima. The displayed inequalities
give (D1)–(D3) in Proposition 2.1, with the correct coarser
precision on the odd arm after division by three.

Krasikov–Lagarias Theorem 2.2 applies to these profiles using
their published level-11 feasible solution. This session also
found a separate coefficient vector at \(\lambda=2^{21/25}\).
The exact integer checker verifies all 59,049 rows with strict
rational lower bounds on each of the three real coefficients.
Its entries satisfy \(10^9\le c_m<98\cdot10^9\).

For these integer-valued profiles a short direct comparison
turns the exact vector into a theorem. Take
\(f_m(z)=c_m\lambda^z/(4\max c)\), which is at most one for
\(0\le z<2\). From a point where \(\varphi_m(z)<f_m(z)\),
choose an actual minimizer on the odd arm if there is one.
The coefficient inequalities give a sum of the corresponding
child comparison values at least \(f_m(z)\). At least one
child therefore also violates its lower bound. Every step to
such a child preserves or decreases the integer profile value.
Taking the odd arm strictly decreases it because the other arm
has positive value. There can only be finitely many such
steps. A chain of further violations would then take the
even arm indefinitely, subtracting two from \(z\) at each step.
This would reach the already valid interval \(z<2\).
The lower bound therefore holds for every profile.

This gives \(W(a,X)\ge (X/a)^{21/25}/392\) for \(a\equiv2\bmod3\).
For \(a\equiv1\bmod3\) attach the even arm at \(2a\), and use
the singleton at \(a\le X<2a\). In both classes we obtain
\[
 W(a,X)\ge (X/a)^{21/25}/784\qquad(X\ge a).
\]
An allied comparison for positive nondecreasing real profiles
is in the companion proof. The width argument places no
restriction on the clocks to the selected source vertices.
[Krasikov and Lagarias, Proposition 2.1 and Theorems 2.2 and 6.1](https://arxiv.org/pdf/math/0205002)
[Direct comparison and certificate](adversarial/DIRECT_KRASIKOV_COMPARISON_EN.md)

## Attach the antichains to a supplied observed target

Fix \(y=n_j\) and its actual observed odd parent \(n_{j-1}\).
Choose an odd unit parent \(a\) of \(y\) different from the
observed parent and outside a cycle. Exponents \(3,\ldots,14\)
give four unit parents by the six-exponent calculation. At most
one can lie on the cycle of \(y\), and all four candidates exceed
\(y\). A permitted \(a\) exists even when \(y\) is periodic.

Choose a maximum antichain at \(a\) with cutoff \(X\).
Discard its vertices at most \(X^{83/100}\). Their count is
at most \(X^{83/100}\), so the remaining count is still
\(\gg_y X^{21/25}\). For each remaining vertex \(x\), choose
one odd unit predecessor \(u=(2^e x-1)/3>x\) with \(3\le e\le8\).
This works whether \(x\) is odd or even. Its shortcut path
passes through \(x\) after exactly \(e\) steps. The added
segment has size \(O(X)\), and each extended source lies
in its own old antichain subtree.

To impose a common parity block, apply the
[programmed bridge](PROGRAMMED_BRANCHING_EN.md) at each such
odd unit \(u\). With \(R=\log_2 X\), take the same prefix
\(p\) beginning with \(1\) and then containing all words of
length \(\lfloor\frac12\log_2\log_2 R\rfloor\).
Its length \(D\) is \(o(\log R)\), and its odd depth \(k_0\le D\).
Choose the bridge lower endpoint
\(\max(k_0+4,9+2\lceil\log_2(R+2)\rceil)\). The bridge exponent
\(E\) satisfies \(D+E=o(R)\) uniformly by the period bound
\(2\cdot3^{k_0+1}\). Every bridge state before \(u\) exceeds
\(u\), and the new source \(v\) satisfies
\[
 X^{83/100}<v\le 2^{O(1)+D+E}X=X^{1+o(1)}.
\]
The new sources remain distinct and incomparable before reaching
\(a\). Append the fixed odd step from \(a\) to \(y\). Any earlier
visit to \(y\), including time zero, would make \(a\) periodic,
since its successor is \(y\). The paths thus give actual first
arrivals through the specified different parent. As all selected
sources are odd, shortcut incomparability gives inverse-prefix
freedom for the accelerated words.

The programmed block and gap occupy the first \(D+E\) departures.
They are within the first \(M=\lfloor\log_2 v\rfloor\) bits for
large \(X\), since \(M\ge(83/100)R-1\). The zero run of length
\(E-1\) exceeds \(\log_2 M\) because \(M\le R+o(R)\).
The factor length tends to infinity, so these prefixes eventually
fail any fixed transient binary prefix automaton, by the
killing-word argument in the programmed-bridge note.

The same bridge allows a growing uniform state budget. Put
\(L=\log_2\log_2 R\) and
\(m=\lfloor L-2\log_2(L+1)\rfloor\). Replace the chosen prefix
by \(1\) followed by a common killing word for all transient
automata of at most \(m\) live states. The run comparison and
a union bound give one such word of length
\(O(2^m m\log(m+1))=o(\log R)\). This length preserves the
source and bridge estimates. The construction then defeats
all machines in this growing budget, including different
choices for individual bands. A pattern-avoidance automaton
for any factor of length at most \(m\) is covered too.
[Uniform killing words](literature/TRANSIENT_DFA_SURVIVAL_EN.md)

## Remove the linear piece class and check the gain

At fixed \(y\), shallow words have depth bounded in terms of \(y\)
alone by \(3^{\ell(w)}\le2^{\lfloor\log_2 y\rfloor}\).
At such depths every odd state grows by at most two per step,
so every exponent is \(O_y(\log X)\). Each word determines at
most one source for that endpoint. Thus the \(O_y((\log X)^{C_y})\)
shallow words can be removed. Every remaining word is deep and
contains its first \(M\) bits before the endpoint.

Fix the common stream dictionary and piece budget in each source
band in advance. Under \(2P_M s_M\le M\) and \(4K_M\le 2^{P_M}\)
the [prefix mass theorem](PARITY_PREFIX_MASS_EN.md) bounds the
number of allowed prefixes by \(2^{\lfloor M/2\rfloor}(5/4)^M\).
Each prefix appears only once in that aligned band. Summing up
to any source cutoff \(U\) bounds the allowed sources by \(O(U^\zeta)\),
where
\[
 \zeta=\tfrac12+\log_2(5/4)<21/25 .
\]
The strict comparison follows from \(5^{50}<2^{117}\). For
\(U=X^{1+o(1)}\) the excluded count is \(X^{\zeta+o(1)}\),
and \(\gg_y X^{21/25}\) arrivals remain outside the linear
piece class. A fixed finite union of predetermined dictionary
schedules costs the corresponding fixed multiplicity.

For each retained first arrival, the observed and rival affine
correction products \(P_j,P_v\) give
\[
 \Gamma(v,j)=\frac{b}{v}\frac{P_j}{P_v}
 \ge \frac{b}{v\exp(27)}.
\]
Thus the catalogue has a relative gain lower bound
\(c_y b X^{-4/25-o(1)}\). This is a lower bound at the supplied
target with no density or mixing input. Its right-hand side decreases
with \(X\). A positive uniform lower bound for these catalogues,
or a nonsummable allocation along the supplied orbit, would
require additional information beyond this counting argument.

Applegate and Lagarias use many leaves at a common shortcut
depth in their earlier tree search. Krasikov and Lagarias obtain
the \(0.84\) exponent for height-bounded predecessor counts.
The local deductions apply the same inequalities to antichain
width, program their source prefixes, and compare with the
current piece masks. The primary portions consulted contain
these ingredients as separate steps. An exact small replay
checks the width inequalities at finite heights and guarded
grafts at two observed targets. The large checker verifies the
new coefficient vector independently of the numerical search.
[Applegate and Lagarias, Density Bounds I, Theorem 1.2](https://doi.org/10.1090/S0025-5718-1995-1270612-0)

## A uniform window of supplied target heights

The same proof is uniform for every supplied \(y\le X^{1/64}\) and
its specified observed parent, for all sufficiently large \(X\).
The chosen nonperiodic arm satisfies \(a<2^{14}y\). Its width is
at least \(c(X/y)^{21/25}\) with a universal \(c>0\), hence at
least \(cX^{1323/1600}\). Discard initial vertices up to
\(X^{33/40}\). Their number is smaller in order than this width,
and the remaining inequality \(M>(33/40)\log_2X-1\) still places
the whole programmed block and long gap within the first \(M\)
source departures. All graft height estimates are uniform in the
entrance, so the new sources are at most \(X^{1+o(1)}\). The
common piece masks cost \(X^{\zeta+o(1)}\), where
\(\zeta<33/40\) by \(5^{40}<2^{93}\).

Write \(R=\log_2X\). A shallow word has \(k\le(\log_2 y)/\log_2 3
<R/64\) for positive depth. Its actual first-arrival correction
\(P_v\le e^{27}\) gives \(2^A y=3^k vP_v\). Since \(3^k\le y\)
and \(v\le X^{1+o(1)}\), its total satisfies \(A\le2R\) for large
\(X\). The cumulative number of positive exponent compositions
of length \(k\) and total at most \(\lfloor2R\rfloor\) is
\(\binom{\lfloor2R\rfloor}{k}\). Each word determines at most one
source at the fixed endpoint. Summing over \(k\le R/64\) and
weighting this binomial sum at \(1/16\) gives
\[
 \sum_{k\le R/64}\binom{\lfloor2R\rfloor}{k}
 \le 16^{R/64}(17/16)^{2R}\le X^{5/16},
\]
using \(17^8<2^{33}\). This removes the shallow words uniformly.

Thus at least \(c'(X/y)^{21/25}\) deep off-parent antichain sources
remain, for a universal \(c'>0\) and a fixed prescribed family of
band masks as above. Their total normalized gain has lower bound
\(c''y^{-21/25}X^{-4/25-o(1)}\). With \(X=y^{64}\) this is a
decaying scale \(y^{-277/25-o(1)}\). The estimate provides no
nonsummable allocation on one supplied trajectory.

More generally, write \(\gamma=21/25\). A window
\(y\le X^\nu\) works for every fixed
\(0<\nu<1-\zeta/\gamma\), choosing the initial deletion exponent
strictly between \(\zeta\) and \(\gamma(1-\nu)\).
Here \(\nu<1/32\), and the same shallow word count with
\(k\le R/32\) is at most \(X^{3/8}\).
For example \(\nu=1/48\) is valid by
\(5^{400}<2^{929}\), and taking \(X=y^{48}\)
gives the normalized lower scale \(y^{-213/25-o(1)}\).

The count-to-gain estimate has a general limitation. Its basic
quantity \(b y^{-\gamma}X^{\gamma-1}\) is at most \(b/y\) when
\(X\ge y\) and \(\gamma<1\). Reciprocal target heights sum
uniformly along the observed injective segment. Thus even
summing this particular guaranteed lower estimate across
targets cannot imply the required unbounded gain. An estimate
for the actual gain of the selected families could differ from
this guarantee.

## Comparable peak bounds and a logarithmic arrival clock

The [first-exit construction](KRASIKOV_EXIT_CUT_EN.md) gives a
more direct starting antichain at \(a\). Use the half of its
flow that exits by the logarithmic clock bound. These sources
already lie in \((X,2X]\), with \(\gg (X/a)^\gamma\) leaves.
This removes the initial low-height deletion. The unit lift
and common parity bridge add \(o(\log X)\) shortcut departures,
and the final step to \(y\) adds at most 14. Hence all the
grafted arrivals have shortcut and ordinary clocks \(O(\log X)\).
Their entire paths have peak at most \(X^{1+o(1)}\).
For a fixed programmed block the bridge can use an exponent
bounded independently of \(X\), giving a fixed multiple of
\(X\) for the peak when the growing zero-run condition is omitted.

The count argument works for either of the checked exponents
\(\gamma=21/25\) and \(\gamma=109/125\), and uniformly on the
window \(y\le X^\nu\) for \(0<\nu<1-\zeta/\gamma\).
For the latter exponent this implies \(\nu<1/16\) since
\(\zeta>327/400=(15/16)(109/125)\), by \(5^{400}>2^{927}\).
The binomial shallow-word deletion above uses \(k\le R/16\)
and costs at most \(X^{1/2}\). Mask deletion still costs
\(X^{\zeta+o(1)}\), so a fixed fraction of the initial leaves
remains. The window includes \(\nu=1/18\) since
\(\zeta<1853/2250=(17/18)(109/125)\), by \(5^{2250}<2^{5228}\).
At \(X=y^{18}\) the resulting guaranteed gain divided by \(b\)
is bounded below by a constant times \(y^{-397/125-o(1)}\).
The logarithmic arrival clock refers to an absolute upper
constant depending on the finite certificate. It does not
give the short-clock ratio \(A/M\le29/28\).
[Level-14 replay and earlier exponents](literature/EXACT_KL_CERTIFICATES_EN.md) ·
[Short-clock upper bound](SHORT_CLOCK_MASS_EN.md)
