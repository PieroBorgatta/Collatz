# How high can two Collatz paths merge above their respective minima?

Piero Borgatta formulated the rich-pair question below and authored the
[Collatz research series on Zenodo](https://doi.org/10.5281/zenodo.20021537).
Versions v1–v4 trace the spectral program and its Lean formalization.
[Version 5](https://doi.org/10.5281/zenodo.20554750) reviews the method and
the verified core. [Version 6](https://doi.org/10.5281/zenodo.22936057)
develops exact exponent cylinders and precision budgets, and corrects
the v4 claim about 2-adic continuity. [Version 7](https://doi.org/10.5281/zenodo.24284425)
develops finite orbit budgets and paired-path certificates. The present
question concerns later joint work. Codex agents helped develop the proofs,
search for examples, and independently replay the counts.

## The question

Use the shortcut map $T(n)=n/2$ on even $n$ and $T(n)=(3n+1)/2$ on odd $n$.
Let $X\ge 2$ be real, $h=\log_2 X$, $L=\lceil h\rceil^2$, and fix
$0<\eta<1/4$. Let $a,b\le X^{0.173}$ be distinct positive odd integers
coprime to $3$. Suppose their paths first share a vertex $m\ge\eta X$,
with disjoint prefixes before $m$ and at most $L$ steps on each arm.
Arrival times may differ. The two paths through $m$ stay in $[a,X]$
and $[b,X]$, respectively. Require $T^t(m)>4X$ for some $t\ge0$,
allowing every intermediate reentry below $X$.

Let $H_2$ denote binary entropy and put
$$
\delta=H_2(1/\log_2 3),\qquad W(a,b)=\max(a,b)\min(a,b)^{1-\delta}.
$$
**Can one prove a uniform bound $m\le C_\eta W(a,b)^{293/50}$,
or construct a family satisfying these conditions with
$m/W(a,b)^{293/50}\to\infty$ for a fixed $\eta$?**

## Why this would control the number of pairs

Consider ordered distinct seeds in $(X/2,X]$ that first exit through the
same edge $w\to T(w)>X$ and have a common future above $4X$. Before the
first common vertex $m$, require both lengths to be at most $L$. On each
arm count odd departures $u$ with $3u+1\le X$, excluding the departure
from $m$. A pair is rich if both counts exceed $\lfloor h/8\rfloor$ and
their sum exceeds $\lfloor h/2\rfloor$.

For rich pairs with $m\ge\eta X$, take $a,b$ to be the two actual minima
before the meeting, including $m$ in each minimum test. The following
estimates are paper deductions summed over all admissible exits.

- Arms staying above $Y=X^{0.173}$ contribute
  $O(XL^2+X^2L^3/Y)$ pairs. In the affine path formula, the correction
  product for such an arm is between $1$ and $\exp(L/(3Y))$. At a fixed
  endpoint and length, only $O(1)$ odd totals are possible, and each
  gives an interval of $O(1+XL/Y)$ candidate seeds. Charge each such
  arm to the other seed and a meeting among its first $L+1$ vertices.
- For large $X$, the remaining minima are strictly before $m$ and
  are odd. A minimum divisible by $3$ can have only
  a dyadic lift as its band seed, since once an odd step occurs all
  subsequent states are units modulo $3$. This costs $O(XY)$ pairs.
- In dyadic bins $a\in[A,2A)$ and $b\in[B,2B)$, with $A,B\le Y$,
  the ordered pair count is
  $$
  O_\eta\left(\frac{X^2(L+1)^9}{\max(A,B)\min(A,B)^{1-\delta}}\right).
  $$
  The first $\lfloor\log_2 A\rfloor$ steps from a minimum precede
  the meeting and stay above that minimum. The affine product formula
  forces at least $(\log_2 A)/\log_2 3-O(1)$ odd steps there.
  Each such parity word specifies one residue modulo the corresponding
  power of $2$. The entropy bound leaves $O(A^\delta)$ candidates.
  Applying this to the smaller bin gives $O((L+1)\min(A,B)^\delta)$
  meeting locations. At a fixed meeting there are $O((L+1)^2)$
  candidates per minimum bin, by fixing the minimum-to-meeting clock
  and bounding the affine correction by $\exp(L/(3A))$ or
  $\exp(L/(3B))$. The same calculation on the seed-to-minimum prefix
  gives $O(X(L+1)^2/A)$ or $O(X(L+1)^2/B)$ seeds per minimum.
  The cardinality bound suffices for bins below $L$.

The proposed merger bound gives $W(a,b)\gg_\eta X^{50/293}$.
Summing the bin estimate would leave $O_\eta(X^{536/293}\operatorname{polylog}X)$
pairs with $m\ge\eta X$, including the preliminary losses above.
The exponent $536/293$ is strictly below $2287/1250=1.8296$.
The latter is the comparison power from doubling the exponent
$0.9148$ in a separate local Krasikov–Lagarias row calculation.
The implication above uses the exact rational comparison. This
question concerns high meetings. The contribution from low meetings
requires separate control.

## A finite concentration test

At $4X=1092455154978505$, $w=215793610859951$ and
$m=33679722225359$, restrict both minima below the wider wall $2^{32}$.
There are $46{,}747{,}908{,}204$ rich ordered seed pairs at this meeting
under that restriction. The minima $1873524827$ and $2667577343$,
assigned to the even and odd incoming branches, account for
$24{,}772{,}302{,}702$ of those pairs, counting both orders of the seeds.
The shared future reaches $4X+1$. This is a finite test at the wider wall.
The attached replay also checks equality at the strict peak threshold.

Related questions about a smaller visitor merging before a reference
orbit's first descent and first meetings with smaller orbits are discussed
in [Paper 177](https://rstation.ai/problems/collatz/papers/177) and
[Paper 178](https://rstation.ai/problems/collatz/papers/178).
