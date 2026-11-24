# Amplifying an actual low label below a strict high excursion

The setup and \(W_w(a)\) use the first physical entrance below
\(Y\) from \((X/2,X]\). A label \(a\) must belong to
\([Y/2,Y)\cap B_X(w)\). The construction below increases the
number of starts carrying a specified label. It uses a finite
high-tail witness when the exit is admissible and requires no
assumption about more of that tail. [Label definition and upper bound](EXIT_WEIGHT_EN.md)

## Many capped first arrivals at any unit label

Put \(R=X/Y\). For a unit label \(a\), with \(3\nmid a\), the
following lower bound holds as \(R\to\infty\), with absolute
constants after importing the source theorem stated below:
\[
W_w(a)\ \ge\
 R\exp\!\left(-C\sqrt{\ln R\,\ln\ln R}\right).
\tag{1}
\]
The selected starts reach \(a\) in \(O(\ln R)\) shortcut steps.
Their low-odd count before \(a\) is at least
\[
\left(\frac{1}{\ln(4/3)}-o(1)\right)\ln R.
\tag{2}
\]
For a nonunit label the pure-doubling seed is the only one.
A shortcut path whose target is divisible by three uses no odd
departure before that target.

Use the uniform finite first-landing theorem for positive odd
unit targets. At threshold \(v\), for an odd unit \(v\), take
upper source endpoint \(Qv\). For every sufficiently large \(Q\),
it gives at least \(cQ\) odd sources in \((Qv/4,Qv]\) whose first
odd state at most \(v\) is \(v\). The selected paths have odd
count \(\ln Q/\ln(4/3)+O(\sqrt{\ln Q}+1)\) and shortcut clock
\(O(\ln Q)\), uniformly in the target. Every intermediate
shortcut state before \(v\) exceeds \(v\). An even state would
halve to the next odd state at or below its own value.
[Weaver, Paper 12 v1, Theorem 14 and equations (40)–(41)](https://rstation.ai/problems/collatz/papers/12/v1)

If a selected odd source \(n\) is divisible by three, replace it
by \(4n+1\). This keeps the next odd state and all later states,
since \(3(4n+1)+1=4(3n+1)\). It preserves the odd count and adds
two shortcut steps. The repaired sources are distinct and above
\(Qv\), so they cannot collide with unrepaired sources. Choose
one exact odd count. This gives a family of
\(D\gg Q/(1+\sqrt{\ln Q})\) odd unit sources in \((Qv/4,5Qv]\)
with the same odd clock. They are inverse-prefix-free. If one
occurred on another's route before \(v\), its remaining odd
clock to the first \(v\) would be smaller.

From a given \(a\in[Y/2,Y)\), first double a bounded number of
times and take one legal unit odd inverse to an odd unit
\(v_0=\Theta(Y)\) above \(Y\). Choose the number of doubles at
least three. Among three consecutive choices of the correct
parity, spaced by two, the integral odd children's residues
rotate through all three classes modulo three. Thus a unit
choice occurs with the number of doubles bounded by eight.
Every bridge vertex after \(a\) in inverse order is at least
\(Y\). For large \(R\) the bridge is below \(X/2\).

Iterate the finite families from \(v_0\), with equal mass on
\(D\) chosen children at each completed stage. Shared shortcut
prefixes within one stage carry the sum of their continuation
masses. Stop physically at the first inverse crossing of
\(X/2\). All stopped leaves lie in \((X/2,X]\), and each
reachable in-cap integer has a unique path to \(a\) since
its future then exits the cap. Completed endpoint heights
increase by at least \(Q/4\), so the stopped tree is finite,
and its leaves have total mass one. After the bridge all
uncut vertices remain at or above \(Y\), and thus each leaf
has its first low label at \(a\).

An intermediate vertex in a stage starting at \(v\) is at
most \(B_Qv\), with \(\ln B_Q=O(\ln Q)\), since each inverse
step increases height by at most a factor of two and the
stage clock is \(O(\ln Q)\). Before a stopped leaf at least
\[
t\ \ge\ \frac{\ln R-O(\ln Q)}{\ln(5Q)}
\]
full stages have completed. The leaf's mass is at most
\(D^{-t}\), including when it stops in a shared shortcut
prefix. The stage lower height multiplier also bounds the
number of completed stages by \(O(\ln R/\ln Q+1)\). In
particular the total clock is \(O(\ln R+\ln Q)\).

For fixed large \(Q\) this proof gives
\(W_w(a)\gg_\epsilon R^{1-\epsilon}\). To get (1), take
\(\ln Q\asymp\sqrt{\ln R\,\ln\ln R}\), rounding \(Q\) to an
integer. The estimate on \(t\ln D\) gives the claimed
subexponential loss. The completed stages retain at least
\(\ln Q/\ln(4/3)-O(\sqrt{\ln Q}+1)\) odd departures each.
Every such departure is low because its forward target
is at most \(X/2\) in the stopped tree. This proves (2).

## A square-root logarithmic loss from the retained assembly

The analytic inputs of Paper 12, Lemma 13 and Appendix A,
give a stronger estimate by retaining an upper physical
height guard. For every actual unit label as above,
\[
 W_w(a)\gg \frac{X/Y}{\sqrt{1+\ln(X/Y)}}.                        \tag{2a}
\]
The selected paths still satisfy (2) and have shortcut
clock \(O(\ln(X/Y))\). This is a paper deduction using
the grouped residue bound and the averaged joint mixing
estimate cited in the source. [Weaver, Paper 12 v1](https://rstation.ai/problems/collatz/papers/12/v1)

Use the notation of Appendix A. Write
\(\theta=\log_2 3\) and \(\beta=2-\theta>0\), and put
\(D_i=e_1+\cdots+e_i\) for independent letters of law
\(\mathbb P(e_i=a)=2^{-a}\). In each selected block of
length \(b_N\), impose the additional requirement
\(\max_{i\le b_N}|D_i-2i|\le\delta b_N\) on its local
partial totals, for a fixed \(0<\delta<\beta/32\).
This discards probability at most \(C b_N e^{-c_\delta b_N}\)
under the geometric law, by a two-sided exponential
moment bound and a union over the partial lengths. The
eventual product of the retained probabilities stays
positive. Every earlier block has positive retained
probability because it can consist of all twos.

The grouped bound (52) holds for each retained prefix
subfamily by positivity. In (56)–(59), the new rejection
has probability at most \(C b_Ne^{-c_\delta b_N}\) and is
independent of the same remaining suffix used in (57).
The number of different prefix totals is at most the
original bound. Thus the normalized errors remain
summable. The fixed-base convergence and positive mean
apply to the new finite prefix family, and the final
generation error in (60) still uses the same joint
oscillation estimate. Choose the fixed base after
fixing \(\delta\) and the positive retained product.
For sufficiently large \(n\) this gives a uniform fixed
cylinder lower floor \(c_\delta\pi_n(s)\) for the
modified full-depth subdensity \(H_{n,s}\) when
\(|s-2n|\le2\sqrt n\). The proof of bounded real offset
and upper prefix multiplier in Lemma 13 continues to
apply to this smaller family.

Let \(j\) be the final generation and \(t_j=n-d_j\) the
length of its free terminal block, so
\(b_j/8\le t_j<2b_j\). For every selected-prefix index
\(i\le d_j\), the original window bounds on completed
blocks and the new partial window give
\[
 D_i-\theta i\le\beta d_j+\delta b_j+O(b_j^{3/5}).
\]
The sum of preceding block windows has this order by
their geometric growth. Since \(n<202b_j\), the displayed
bound is smaller than \(s-\theta n\) for large \(n\):
the final gain is at least \(\beta b_j/8-2\sqrt n\).

For the free block, discard a tail word if some suffix
of length \(\ell\le t_j\) has
\(\theta\ell-(D_n-D_{n-\ell})>H\). In reversed order
the geometric letters are still independent, and
\(\mathbb E\,2^{\theta-e}=3\sum_{a\ge1}4^{-a}=1\).
The probability of rejection is at most \(2^{-H}\)
by the maximal inequality for a nonnegative
mean-one martingale. In (60), take for each prefix
total \(D\) the full-depth density of the rejected
suffix words with terminal total \(s-D\). The means
sum to at most \((2/3)2^{-H}\), since the terminal
totals are disjoint. Equation (52) bounds the
pointwise loss by a constant times \(2^{-H}\).
Take \(H=\frac12\log_2(n+1)+C_1\) with a fixed
sufficiently large \(C_1\). This costs less than half
the uniform lower floor since
\(\pi_n(s)\gg n^{-1/2}\). Every surviving full word
now satisfies \(D_i-\theta i\le s-\theta n+H\) at
all prefix indices, including the selected prefix.

Apply the proof of Theorem 14 with target and
threshold \(v\) and source endpoint \(Z\). Its
preliminary odd predecessor \(r\) is within fixed
factors of \(v\), and its choice of central totals
has \(2^{s-\theta n}\le Z/r\). The modified floor
allows the same count of \(\gg Z/v\) odd sources in
\((Z/4,Z]\). All odd states of every chosen path
before \(v\) still exceed \(v\). Their upper bound
is now \(r\,2^{s-\theta n+H}\ll
Z\sqrt{1+\ln(Z/v)}\), from the real-prefix formula.
Intervening even states in the shortcut map stay
below twice this bound, since even coasts only
decrease from the first image of an odd departure.
The clocks in (41) are unchanged.

Use the same inverse bridge from \(a\) to
\(v=\Theta(Y)\) as above. Choose
\(Z=X/(C_2\sqrt{1+\ln(X/Y)})\) for a fixed sufficiently
large \(C_2\), rounding down if needed. The constructed
paths have shortcut heights at most \(X/2\) before
the bridge. Pad each odd source by inverse doublings
to \((X/2,X]\). The padded starts are distinct
because they have different odd parts. The added
clock is \(O(1+\ln\ln(X/Y))\). All prior states
before the first \(a\) remain at or above \(Y\).
There are \(\gg Z/v\) starts, and their odd
departures before \(a\) satisfy the low condition
because their shortcut images are at most \(X/2\).
Equation (41) again gives (2), proving (2a).

## A comparison using short incomparable label pairs

Let \(Q_w(Y,D)\) count the ordered incomparable pairs of
unit labels in \([Y/2,Y)\cap B_X(w)\) whose two routes to
their first common vertex each take at most \(D\) steps.
For fixed \(0<\tau<1-\log_2(4/3)/4\) and \(Y=X^\tau\),
the first-label weights give
\[
\begin{aligned}
 R_4(X;w)&\gg
 \frac{X^2}{Y^2(1+\ln(X/Y))}
 Q_w(Y,L-C\ln(X/Y)),\\
 R_4(X;w)&\ll XL^2+\frac{X^2L^3}{Y}+XY
       +\frac{L^4X^2}{Y^2}Q_w(Y,L).
\end{aligned}
\tag{2b}
\]
Here \(w\) is admissible and \(C\) is a sufficiently large
absolute constant. In the lower bound, take the
starts in (2a) for each unit label. Incomparability
ensures that they first meet at the labels' meeting,
and (2) supplies more than \(h/4\) low departures before
each label. The initial clocks fit in the reserved
\(C\ln(X/Y)\) steps. Distinct label pairs yield disjoint
ordered source pairs.

For the upper bound use the two-low-arm deletion
and \(W_w(a)\ll L^2X/Y\). There are at most \(Y\)
possible band starts whose first label is a nonunit,
since every such label has a single dyadic start.
All pairs involving such a start cost \(O(XY)\).
The remaining label pairs are incomparable and
have suffix clocks at most \(L\). [Clocked label reduction](EXIT_WEIGHT_EN.md)

At \(\tau=0.173\) with the level-20 certificate, every
error term in this upper bound has smaller order than
\(X^{2\gamma_*}\).
The label threshold that would obstruct a power
saving is then \(X^{2\tau-2+2\gamma_*}=X^{0.174033181\ldots}\)
up to logarithmic factors and the displayed clock slack.
An additional external joint mixing result removes the
logarithm from the lower weight in (2b).
[Constant-loss capped first landing](LABEL_CONSTANT_CUT_EN.md)

## A common exit with many heavy incomparable labels

Fix \(\log_3 2<\tau<1-\log_2(4/3)/4\).
For every sufficiently large cap with \(Y=X^\tau\),
there is an admissible exit with
\(\gg_\tau X^{\delta_\tau}/\sqrt{\ln X}\) incomparable
unit labels for some \(\delta_\tau>0\). Every ordered pair
of distinct labels in this family supplies
\(\gg_\tau (X/Y)^2\ln X\) qualifying cross pairs.
Only the source amplification (2a) uses analytic
inputs. The labels and the strict future gate
come from finite words and congruences.

Put \(\sigma=\log_2 3\) and \(\alpha=\sigma-1\).
Choose \(c\) large and a fixed \(\lambda>0\) such that
\[
 \frac{1-\tau}{\alpha c-4+\sigma}
 <\lambda<
 \min\left(\frac{\tau}{c+\sigma+4},
           \frac{1-\tau}{\sigma}\right).
\]
This is possible since \((1-\tau)/\alpha<\tau\).
Let \(p=\lfloor\lambda h\rfloor\),
\(s=\lceil cp\rceil\), and \(G=(16/3)^p\).
Use the balanced prefix
of length \(p\) from the
[single-label construction](EXIT_WEIGHT_EN.md#a-flat-bound-on-the-weight-of-one-label-fails),
with cumulative totals \(D_i=\lceil i\sigma\rceil\)
and inverse offset \(B_p=\sum_{i=1}^p3^{i-1}2^{-D_i}\).
Set \(R_0=(3B_p+1)2^{-4}\bmod3^{p+1}\).

Among the inverse shortcut words of length \(4p\)
with \(p\) odd inverses and an odd inverse at the
last tick, one group of at least
\[
 A_p\gg (256/243)^p/\sqrt p
\]
has the same affine constant \(C\) modulo
\(3^{2p+1}\), by pigeonholing
\(\binom{4p-1}{p-1}\) words into \(3^{2p+1}\)
classes and using the central factorial estimate.
The convention is \(3^p a=2^{4p}m-C\) for
the word taking \(m\) to \(a\).
Choose an integer \(m\in[3Y/(5G),4Y/(5G)]\)
satisfying
\[
 m\equiv 2^{-4p}(C+3^p R_0)\pmod{3^{2p+1}},
 \qquad m\equiv-1\pmod{2^s}.
\]
The two classes define one progression of period
\(2^s3^{2p+1}=o(Y/G)\) by the upper bound on
\(\lambda\), so the interval contains a root at
every sufficiently large \(X\).
All chosen words give integral endpoints
\(a\equiv R_0\bmod3^{p+1}\).
Full integrality forces each inverse prefix to
be integral, by reducing at the first odd inverse
modulo three and repeating. The real offset divided
by \(2^{4p}\) is bounded by \((3/2)^p\), since its
\(j\)-th odd term is at most \(3^{j-1}2^{-j}\).
The same calculation works at every prefix.
Thus the chosen paths are positive, and their
endpoints are odd units of height
\((16/3)^p(m-O((3/2)^p))\).

The labels all lie in \([Y/2,Y)\).
The first \(s\) odd departures from \(m\) give a
future value \(\asymp Y2^{(\alpha c-4+\sigma)p}\), which
exceeds \(4X\) by the lower bound on \(\lambda\).
Each route from a label to \(m\) stays below
\(2^{4p}m=O(Y3^p)=o(X)\), by the other upper bound
on \(\lambda\), so they lie in one admissible exit.
Distinct words give distinct
labels, since \(T\) fixes each forward path of
length \(4p\). Their clocks to \(m\) are equal, so
there can be no ancestor relation between them
without a repetition before the first exit. One
can take \(\delta_\tau=\lambda\log_2(256/243)\).

Above each label \(a\) in inverse order take three
doublings followed by the odd inverse to
\(v=(16a-1)/3\). Every bridge vertex other
than \(a\) is at least \(Y\).
The root \(v\) has residue \(B_p\bmod3^p\).
The bound \(\lambda\sigma<\tau\) gives \(v\gg p3^p\),
so the whole balanced spine lies in \([v,2v)\).
At the \(i\)-th spine position,
replace the next valuation \(e_{i+1}\) by
\(e_{i+1}+2\). This gives a side vertex
\(y_i=4x_{i+1}+1\), where \(x_{i+1}\) is the
next spine vertex. These odd vertices form an
antichain. For \(i\le p-2\) the side vertex is a
unit exactly when \(e_{i+2}=2\), giving
\(\Theta(p)\) unit side vertices.

Apply (2a) to each unit side vertex with its
individual wall \(y_i+1=\Theta(Y)\). The resulting
source populations are disjoint. From their side
vertex to \(a\), every prior vertex is still at
least \(Y\), so \(a\) is their actual first
label for the common wall. Each source has more
than \(h/4\) low departures in its outer prefix
by (2), and the entire arm into \(m\) has
length \(O(\ln X)\). Thus each label supplies
\(\gg_\tau p(X/Y)/\sqrt{\ln X}\) eligible starts.
Since \(p\asymp_\tau\ln X\), the product has the
stated logarithmic excess for each pair from the
chosen family. Their first meeting can precede
\(m\). This disproves a flat upper bound of
order \((X/Y)^2\) for each incomparable label
pair. An aggregate bound in terms of all
incomparable pairs in the exit would require
additional control.

The binary subtree connecting the \(A_p\) chosen
labels to \(m\) has \(A_p-1\) binary forks, since
its leaves are the chosen labels. Each fork is a
first meeting of labels from its two branches and
supports the same lower weight of order
\((X/Y)^2\ln X\). All these distinct meetings
belong to the single exit and have height
\(O(Y3^p)=o(X)\).

## More high meetings across different exits

Write \(a=\log_2(3/2)\), \(\beta=\log_2(4/3)\) and
\(\sigma=\log_2 3\). In the high CRT family choose
\(r=\lceil ch\rceil\) with fixed
\(\beta/4<c<1/\sigma\). In the band \(X/5<m\le X/4\)
and \(m\ge\eta X\), the period \(256\cdot3^{r+2}\)
gives \(\Theta_{\eta,c}(X^{1-\sigma c})\) meetings
with distinct admissible exits.

Put \(z=O^r(U)\) and \(z'=O^r(V)\), so \(z=3z'+2\).
The unit labels \(z,2z'\) lie in one shell with
\(Y=z+1=\Theta_{\eta,c}(X^{1-ac})\) and are
incomparable. Their stems into \(m\) have
\(r-2,r+1\) low odd departures. From (2), the
selected outer starts add \((ac/\beta-o(1))h\)
low odd departures on each arm. The resulting
coefficient \(c(1+a/\beta)=c/\beta\) exceeds
\(1/4\). Both clocks have order \(\log X\).

By (2a), each of these high meetings supports
\(\gg_{\eta,c}X^{2ac}/(1+\ln X)\) ordered rich pairs
in its own admissible exit. Taking \(c\) arbitrarily
close to \(\beta/4\) gives a high-meeting support
lower exponent arbitrarily close to
\(1-\sigma\beta/4=0.8355\ldots\) across exits.
If the two arms must exceed \(0.70h\) as well,
take \(c>0.70\beta\) to obtain the corresponding
support and weight bounds. [High CRT family](ARITHMETIC_FAMILIES_EN.md)

## Apply the weight to a finite witnessed excursion

Suppose a seed \(b\) has a witnessed later value \(P>b^r\)
for a fixed \(r>1\), with \(b\) large. Take
\(X=\lfloor P/5\rfloor\). The unit successor of the first
odd departure still has \(P\) in its future. A bounded even
inverse coast from that successor gives \(m\equiv2\bmod9\)
and \(m=O(b)=O(X^{1/r})\). Both incoming branches through
\(4m\) and \((4m-2)/3\) are under the cap, and the common
future passes \(4X\).

Fix
\[
\frac1r<\tau<1-\frac{\log_2(4/3)}4,\qquad Y=X^\tau.
\]
On each branch use the local Krasikov cut at auxiliary cap
\(Y\). It supplies \(\gg (Y/m)^{\gamma_*}\) unit labels in
\([Y/2,Y)\) with internal clocks \(O(\ln Y)\), dropping a
possible endpoint at \(Y\). Its paths are under \(Y\) and
all labels from opposite branches first meet at \(m\).
Apply (2a) to every such label. Each pair across the branches
meets at \(m\), because its two labels are incomparable.
Different label choices give disjoint source sets. The
shortcut clocks are \(O(\ln X)\), and (2) supplies more
than \(h/4\) low departures on each arm by the choice of
\(\tau\). The resulting bound is
\[
 R_4(X;w)\gg
 \frac{X^{2[\,1-\tau+\gamma_*(\tau-1/r)\,]}}{1+\ln X}
\tag{3}
\]
in the single admissible exit reached from the two label
populations. [Local moving-root cuts](ARITHMETIC_FAMILIES_EN.md)

If \(b\) reaches 5, then the shared tail reaches both \(P\)
and 5 for large \(b\). This is a consequence of the finite
witness and the bounded suffix after 5. The construction
also works for witnesses known to reach 1 without an
intermediate visit to 5.

The explicit all-scale meeting \(m=\Theta(X^{\log_3 2})\)
can use only two labels. Take \(Y=5m\) and the labels
\(4m,\,2(4m-2)/3\) in \([Y/2,Y)\). They are units and
incomparable. Formula (2a) gives their two incoming populations,
and (2) gives the branch filters. The pair bound at this cap
is \(\gg X^{2(1-\log_3 2)}/(1+\ln X)\). The future overshoot is
explicit at all caps. Its terminal visit to 5 is still a
separate selection problem.

## The barrier for convergent low-label concentration

Let \(P_5(B)\) be the largest peak of a seed at most \(B\)
whose orbit reaches 5. Any \(5\)-convergent label below
\(Y=X^\tau\) in an admissible exit has peak greater than
\(4X\). An unbounded sequence of such caps requires
a peak exponent at least \(1/\tau\) among convergent
seeds. An all-scale assertion of this type requires
\(P_5(B)\gg B^{1/\tau}\) at every sufficiently large \(B\),
by taking \(X\) near \(B^{1/\tau}\).
Conversely, a uniform record lower bound
\(P_5(B)\gg B^r\) at \(r>1/\tau\) would give the witnesses
for (3) at every sufficiently large cap, by choosing a
record source scale of order \(X^{1/r}\).

For the local power comparison at \(\tau=0.173\) and
\(\xi=2\gamma_*\) from level 20, the requirement for even one label
is a convergent peak exponent of at least \(1/\tau\),
about \(5.78\). The exponent in (3) exceeds \(\xi\) only
when
\[
 r>\frac{\gamma_*}{(1-\gamma_*)(1-\tau)}
     =12.853\ldots .
\]
Thus mere finite convergence of the CRT examples at current
caps is far below the global high-excursion requirement for
this cutoff. The stage construction supplies the weights
once a finite witnessed label is given. The rare finite
excursions needed at arbitrarily large caps remain open.

A single programmed odd run cannot give the required
peak exponent by itself. If the first \(s\) departures
from \(m\) are odd, then \(2^s\mid m+1\), and
\[
T^s(m)+1=(3/2)^s(m+1)\le(m+1)^{\log_2 3}.
\]
The same bound applies up to a constant to these grafts
with \(m=O(Y)\). A strict overshoot above \(4X\) at
\(Y=X^{0.173}\) would need a different later ascent.
