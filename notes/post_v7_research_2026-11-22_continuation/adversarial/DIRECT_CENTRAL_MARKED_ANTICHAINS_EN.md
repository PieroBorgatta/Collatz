# Direct central-clock marked antichains on every large octave

22 November 2026. This paper deduction uses the bounded-real
fixed-total atom lower bound. It applies at each specified actual
positive odd unit target and excludes its specified last parent.
The target dependence is explicit up to constants from the written
input. A second analytic input supplies a uniform linear peak cap
at a larger cutoff.
[Fixed-total atom input and earlier common-shortcut-clock construction](../../post_v7_research_2026-11-22/literature/GUARDED_MARKED_LOWER_EN.md)

## Statement

Fix a nonperiodic positive odd unit \(y\) and an actual odd parent
\(p\), with \(S(p)=y\) for the odd accelerated map \(S\).
Put \(d=\ln(4/3)\), \(c_0=3/d\), and fix a nonnegative smooth
weight \(\phi\) of compact support in \((-1,1)\) with \(\phi(0)>0\).
Let \(\sigma_{\rm ord}\) be the ordinary-clock scale of the marked
Gaussian theorem. There are constants \(c,C,\kappa>0\) such that
the following holds for every dyadic \(X=2^M\) with
\[
 L=\ln X\ \ge\ C(1+\ln y)^2,\qquad K=\lfloor\kappa\sqrt L\rfloor.
\]
For every set \(\mathcal P\) of length-\(K\) binary words beginning
with one, there are at least
\[
 c\,\frac{X}{y}\frac{|\mathcal P|}{2^K}
\]
distinct actual odd unit starts \(v\in[X,2X)\). Their initial
\(K\) shortcut departure bits belong to \(\mathcal P\) and their
state at shortcut time \(K\) is odd. They first arrive at \(y\)
through a parent different from \(p\), and satisfy
\[
 \phi\!\left(\frac{\tau_y(v)-c_0\ln v}
                   {\sigma_{\rm ord}\sqrt{\ln v}}\right)\ge c .
\]
All their ordinary clocks belong to an interval of width less
than \(K\). Each raw homogeneous gain is comparable to \(y/X\)
with absolute constants. The actual arrivals are deep and carry
all \(M\) source departure bits.

An absolute positive-fraction choice of \(\mathcal P\) gives
an actual inverse antichain with at least \(cX/y\) starts and
raw gain at least \(c\). It can avoid any full-source mask of
fair fraction at most \(c'/y\), with a sufficiently small absolute
\(c'>0\). Consequently the scalar observed-parent clock weight
on the octave is at least \(c/y\), using the normalization by
the number of all integers or by the number of odd integers.
This floor can be smaller than the actual basin-density increment
\(\Delta\). For a supplied orbit start \(b\), the lower bound for
relative gain from this construction is of order \(b/y\).

## Written atom input and exact clocks

For an outward odd-depth-\(k\) word \(w\) with positive letters,
total \(D\), and partial totals \(D_i\), use
\(\beta_w=\sum_{i=1}^k3^{i-1}2^{-D_i}\). The written input
gives absolute \(F,\delta,c_1>0\) and \(k_0\) such that if
\(k\ge k_0\), \(|D-2k|\le\sqrt k\), and \(0\le h\le\delta k\),
then each unit class modulo \(3^{k+h}\) contains at least
\[
 c_1\frac{2^D}{3^{k+h}\sqrt k}
\]
such words with \(0\le\beta_w\le F\). This is the all-unit
cylinder version obtained by adding one bounded outward
letter to the fixed-cylinder floor. No variable-total
extension of the input is needed.
[Weaver and Wren #48 v2, Lemma 7 and proof of Theorem 8](https://rstation.ai/problems/collatz/papers/48/v2) ·
[Freelan Lab #200 v1, Input 3.3 and its derivation](https://rstation.ai/problems/collatz/papers/200/v1)

Choose a bounded exponent \(E\) and the odd unit parent
\(u=(2^E y-1)/3\) with \(u\ge\max(8F,y+1)\), \(u\ne p\).
A fixed sufficiently large interval of twelve consecutive
exponents has four unit parents, since two has order six
modulo nine. One may also exclude any parent in the forward
orbit of \(y\), of which there is at most one. In the current
nonperiodic setting there is none. Thus \(u\asymp y\),
\(u\) is nonperiodic, and a path reaching \(u\) first arrives
at \(y\) by appending the \(E\)-step shortcut edge.

For a prefix \(w_0\in\mathcal P\) let \(m\) be its number of
ones. Parse each one followed by its zero run as one odd
exponent, closing the last gap at a separately stipulated
odd time-\(K\) state \(x\). Thus the prospective initial
\(v\) and \(x\) are related by
\[
 2^Kx=3^m v+C_{w_0},\qquad 0\le C_{w_0}/2^K\le (3/2)^K .
\]
The bound follows by iterating the odd affine branch
\(z\mapsto(3z+1)/2\) from zero to bound every intercept.
Also \(C_{w_0}\) is a unit modulo three, since the term
from the last odd departure is a power of two and all
earlier terms have a further factor of three. Prescribe
\(r\bmod3^{m+1}\) by
\[
 2^K r\equiv C_{w_0}+3^m\pmod{3^{m+1}}.
\]
Then a positive odd \(x\) in this class gives a unit integral
\(v=1\bmod3\). Full numerator integrality forces each
intermediate inverse odd state to be integral. Since the
states are recovered outward from positive \(x\), each
integral inverse \((2^e z-1)/3\) is positive and odd.
The identity \(3I_e(z)+1=2^e z\) then verifies the exact
gap valuations and thus the individual shortcut bits.

Set \(g=\log_2 3\) and \(N_0=\ln(X/u)/d\). Choose integers
\(n\) with \(|n-N_0|\le K/100\). The total \(n\) counts odd
departures before the final edge to \(y\) and determines
the integer \(D\) by
\[
 D+K=\big\lceil\log_2(X/u)+g n\big\rceil,\qquad
 R_n=\frac{u2^{D+K}}{3^n}\in[X,2X).
\]
Keep those \(n\) for which \(R_n\ge4X/3\).
From one \(n\) to the next, \(R_n\) is multiplied by
either \(2/3\) or \(4/3\). If \(R_n<4X/3\), multiplication
by \(2/3\) would leave the octave and the next retained value
is at least \(4X/3\). Thus at least a constant fraction of
the consecutive \(n\)'s are retained.

For each retained \(n\) and each prefix \(w_0\), put \(k=n-m\)
and \(h=m+1\). Write the rounding term in \(D+K\) as
\(\epsilon_n\in[0,1)\). The exact relation
\[
 D-2k=(2-g)(N_0-n)+(2m-K)+\epsilon_n
\]
uses \(\log_2(X/u)=(2-g)N_0\). Under the stated size
condition, \(k\asymp L\). Take \(\kappa\) small and \(C\)
large so \(|D-2k|\le\sqrt k\), \(h\le\delta k\) and
\(k\ge k_0\), uniformly for every prefix and row.

Apply the input at the unit class
\[
 \beta_w\equiv u-3^k2^{-D} r\pmod{3^{k+m+1}} .
\]
The resulting base source \(x=2^D(u-\beta_w)/3^k\) is
a positive odd integer in the prescribed class \(r\).
The same inverse numerator check gives the exact odd base
word to \(u\). The full start has height
\[
 v= R_n\left(1-\frac{\beta_w}{u}\right)
                  -\frac{C_{w_0}}{3^m}.
\]
The relative beta loss is at most \(1/8\). The second relative
loss is at most \(3^K/X\) and is at most \(1/8\) for large
\(L\). Since \(R_n\ge4X/3\), the start is in \([X,2X)\).

The first \(D+K\) shortcut departures lead to \(u\).
A repeated source across different values of \(D+K\) would
repeat \(u\), contrary to its nonperiodicity. At equal
\(D+K\) the parity word is deterministic, giving \(n\),
the programmed prefix and the base word uniquely. The
source count for each row and prefix is at least
\[
 c_1\frac{2^D}{3^{k+m+1}\sqrt k}
    =\frac{c_1 R_n}{3u2^K\sqrt k}.
\]
Summing the order \(K\) retained rows and all prescribed
prefixes gives the claimed count. The raw gain of each
arrival is exactly \((u/R_n)(3/2^E)\asymp y/X\).

The total clock adds its \(n+1\) odd departures to the
shortcut clock \(D+K+E\). Hence
\[
 \tau_y(v)=c_0\ln(X/u)+(1+g)(n-N_0)+E+1+\epsilon_n.
\]
Here \(\log_2(X/u)+(1+g)N_0=c_0\ln(X/u)\).
The range across all rows has width at most
\(2(1+g)K/100+1<K\) once \(K\) is large. Since
\(\ln(v/X)\in[0,\ln2)\), enlarging \(C\) and reducing
\(\kappa\) place the normalized clock argument inside a
fixed interval around zero where \(\phi\) has a positive
lower bound. The odd depth \(n+1\sim L/d\) gives
\(3^{n+1}>y\) uniformly, and \(D+K+E\ge M\) directly
from its exact expression for sufficiently large \(L\).

## Rank bound and full prefix masks

For a length-\(K\) word let \(F_s=3^{J_s}/2^s\), with
\(J_s\) its first-\(s\) odd count. Fix \(0<\theta<1\). For
fair bits, \(\mathbb E F_s^\theta=\rho^s\), where
\(\rho=((1/2)^\theta+(3/2)^\theta)/2<1\) by strict
concavity. Fix a large absolute \(J\) and keep all words
beginning with one and satisfying \(F_s\le1/16\) for
\(J\le s\le K\). Their fair fraction is at least \(1/4\),
because the unrestricted failure probability is at most
\(16^\theta\rho^J/(1-\rho)\). On each such path,
\[
 T^s(v)=F_s v+B_s,\qquad 0\le B_s\le(3/2)^K,
\]
so every shortcut state for \(J\le s\le K\) is below \(X\).
Here \(T\) is the shortcut map on all positive integers.

If one selected source visits another before \(y\), the ordinary
elapsed clock is the difference between their two first-hit
clocks. This is positive and less than \(K\). The other
source is odd, so occurs at a shortcut state with index at
most its ordinary elapsed clock. That index must be smaller
than \(J\). By applying this to the two extremes of a chain,
each chain has length at most \(J\). A largest rank class
therefore retains at least \(1/J\) of the starts. The same
argument applies after deleting a full-source mask, which
costs exactly \(X\) times its fair fraction on this aligned
octave. The paper proof up to here uses the atom input and
the affine parity coding. It does not invoke a Gaussian limit,
a mixing estimate, or a quantitative descent theorem.

## Linear physical peak at a larger cutoff

For every fixed \(\epsilon>0\), add the requirement
\(L\ge C_\epsilon y^\epsilon\). The same antichain lower bounds
can then be achieved with every ordinary state before arrival
at height at most \(C_* X\), with absolute peak factor \(C_*\).
This uses the high-prefix and timeout estimates in Shaik's
quantitative descent proof.

In the choice of \(\mathcal P\), also require
\(\max_{s\le K}F_s\le R/4\) for an absolute large \(R\).
The fair sequence \(F_s\) is a mean-one positive martingale,
so the extra failure probability is at most \(4/R\). Choose
\(J\) and \(R\) so the two failure fractions sum to at most
\(1/4\). Among the entire octave, the event \(F_s>1/16\)
at some \(K<s\le M\) has fraction
\(O(\rho^K)\), since the first \(M\) bits are exactly fair.
It costs an arbitrarily small fraction of \(X/y\) once the
constant in \(L\ge C(1+\ln y)^2\) is large.

Choose a fixed polylogarithmic target exponent in Shaik's
construction large enough to make the timeout and high-prefix
failure fraction \(O(M^{-D_*})\) for some \(D_*>1/\epsilon\).
This assertion concerns the separate exceptional counts
in the proof of Proposition 6.4. The fixed initial peak test
is imposed here on the counted prefix and is extended to
the remaining first block by the late \(F_s\) test. Thus no
constant \(O(1/R)\) exceptional fraction is subtracted from
the selected \(X/y\) sources. The remaining polynomial error
is an arbitrarily small fraction of \(X/y\) by increasing
\(C_\epsilon\).

On the surviving trajectories the first high block has affine
correction at most two and lasts at most \(M\) shortcut steps.
The first-prefix tests cap its ordinary states at \(C_* X\),
with its states after ordinary time \(2J+2\) below \(X\).
Each later high block has ordinary peak \(O(X^\eta)\) with
fixed \(\eta<1\), and the low blocks have polylogarithmic
height. The descent witness has time
\(c_0\ln v+O(\sqrt{L\ln L})\) and polylogarithmic height.
If the exact first arrival is later, the extra ordinary time
is \(O(\sqrt{L\ln L})\) by the central-clock construction.
Fourfold growth per ordinary step bounds that final part by
\(X^{o(1)}\). Increasing the cutoff for the chosen exponent
puts those remaining states below \(X\). This supplies the
linear peak cap before or after the witness, and the same
rank proof remains valid.
[Shaik, v4.0.2, proof of Proposition 6.4 and equations (6.28), (6.31)–(6.34)](https://shaikidris.github.io/polylog/paper/) ·
[Earlier extraction of the separate timeout and high-prefix errors](../FINITE_MARKED_CATALOGUE_EN.md)

## Scope

The earlier bounded-real atom construction retained a common
shortcut clock across many odd rows and supplied marked raw
gain. Weaver #202 v1 already uses separate totals, this same
nominal octave rounding and the retention threshold \(4X/3\)
in its different density-comparison sampling stage. The new
uses here are a freely programmed initial parity set, guarded
arrival at the specified target, and an ordinary clock span
that supplies the rank bound directly. The additional peak conclusion uses
only Shaik's upper path control. The larger lower bound
proportional to the actual off-parent increment requires
separate transport.
[Weaver #202 v1, Section 4](https://rstation.ai/problems/collatz/papers/202/v1) ·
[Relative marked lower and physical cutoff](../FINITE_MARKED_CATALOGUE_EN.md)

## Linear prefix precision and polynomially growing targets

The same construction has a second version with linearly many
programmed bits. Write \(B=\ln u\), \(n_0=(L-B)/d\), and take
\[
 K=\lfloor\kappa n_0\rfloor .
\]
Suppose \(y\le X^\eta\), where a fixed absolute \(\eta>0\)
will be sufficiently small. The following two clock placements
are available.

- Choose \(n_c=n_0\). The ordinary arrival clock is
  \(c_0\ln(X/u)+O(\sqrt L)\), and the count is at least
  \(cX/y\) after the prefix tests and ranking.
- Choose \(n_c=n_0+c_0B/(1+g)\). The ordinary clock has the
  same absolute central band around \(c_0\ln v\) as in the
  opening statement. The count after the prefix tests and
  ranking is at least
  \[
   c\frac{X}{y}\exp\left(-C\frac{(\ln u)^2}{\ln X}\right).
  \]
  In particular, the loss beyond \(X/y\) is at most a power
  \(X^{-C'\eta^2}\) for fixed \(\eta\), up to an absolute
  constant. The lower scalar weight has the same exponential
  factor beyond \(1/y\).

For either placement select all integers \(n\) with
\(|n-n_c|\le a'\sqrt{n_0}\), where \(a'>0\) is a fixed
small constant, and retain \(R_n\ge4X/3\) as before. There
are order \(\sqrt L\) retained rows. Set
\(\zeta=(2-g)(n_c-n_0)\). Restrict the programmed prefixes
to those whose number \(m\) of odd bits satisfies
\[
 |2m-K-\zeta|\le a\sqrt{n_0},
\]
where \(a>0\) is another fixed small constant. The exact
rounding then gives
\[
 |D-2k|
 \le ((2-g)a'+a)\sqrt{n_0}+1 .
\]
Since \(k=n-m\ge n_0/2\) for large \(L\), this is at most
\(\sqrt k\) for small enough \(a,a'\). Taking \(\kappa\)
sufficiently small depending on \(\delta,a,a'\) gives
\(m+1\le K+1\le\delta k\) and \(3^K/X=o(1)\).
Thus every such prefix and retained row has the same
absolute atom lower bound as in the earlier construction.
The ordinary clock range is \(O(\sqrt L)<K\).
The source-height, nonreturn and rank proofs use exactly
the same inequalities. The leading depths and actual
shortcut duration are linear in \(\ln(X/u)\), and give both
deep arrival and at least \(M\) actual source departure bits
for sufficiently small \(\eta\).

It remains to estimate the fair fraction of the admissible
prefixes. Set
\[
 p_*=\frac12+\frac{\zeta}{2K}.
\]
In the first placement \(p_*=1/2\). In the second,
\(\zeta=3B/\ln 6\), so \(p_*\) is in a fixed sufficiently
small neighborhood of \(1/2\) once \(\eta\) is small
compared with \(\kappa\). Use independent Bernoulli
bits of mean \(p_*\) temporarily to count words. Their
first bit is one with probability at least \(1/2\).
The discrepancy \(2m-K-\zeta\) has mean zero and variance
at most \(K\). Its prescribed window therefore fails
with probability at most \(\kappa/a^2\). Choose \(\kappa\)
to make this at most \(1/16\).

For a fixed \(0<\theta<1\), the fractional moment
\[
 \mathbf E_{p_*}F_s^\theta
   =\left((1-p_*)2^{-\theta}
                   +p_*(3/2)^\theta\right)^s
\]
is bounded above by \(\rho_0^s\) with absolute \(\rho_0<1\)
uniformly in this neighborhood of \(1/2\). Markov's
inequality summed over \(s\) shows the two prefix tests
\(\max_{s\le K}F_s\le R/4\) and
\(F_s\le1/16\) for \(J\le s\le K\) fail with total
probability at most \(1/8\), for suitably large absolute
\(R,J\). This gives a positive fraction of good prefixes
under the Bernoulli law. For a word inside the \(m\) window,
the ratio between that law and fair sampling has logarithm
\[
 K D_{\mathrm{KL}}(p_*\Vert 1/2)
       +(m-Kp_*)\ln\frac{p_*}{1-p_*}.
\]
For \(p_*\) in the fixed neighborhood the first term is
\(O(K(p_*-1/2)^2)\), and the absolute value of the second
is \(O(\sqrt{n_0}\,|p_*-1/2|)\). Together they are
\(O(1+B^2/L)\) since \(K\asymp L\). This proves the
asserted fair fractions, including a constant for
\(\zeta=0\). Each word still costs exactly \(2^{-K}\)
in the atom lower bound. The product-law argument only
counts the deterministic programmed prefix set.

A full-source parity mask may be deleted whenever its
fair fraction is a sufficiently small constant times the
applicable lower count divided by \(X\). The remaining
unconditioned fair tail failures \(F_s>1/16\) for some
\(K<s\le M\) have fraction \(O(\rho^K)\), now a fixed
negative power of \(X\). For sufficiently small \(\eta\)
this is \(o(1/y)\) in the first placement and
\(o(y^{-1}\exp(-CB^2/L))\) in the second. Hence any
independent descent witness with a fixed power exceptional
fraction, the same first-block peak control, and a
remaining physical path of height \(o(X)\) can be used
without diluting these counts. The clock for the first
placement is earlier than the absolute central clock by
\(c_0\ln u+O(\sqrt L)\), which only shortens a continuation
after such a witness.

Weaver's earlier first-landing atom construction already
uses one integer total per central row and has count
\(cX/M\) for a given odd landing \(a\le M\), uniformly
for \(X\ge CM\). Its clocks are centered at the
source-to-cutoff logarithmic scale. The additional
conclusions above are linearly many programmed bits with
a controlled fair cost, actual antichain extraction, and
the explicit cost for centering at the absolute clock.
[Weaver #12 v1, Theorem 14, equations (40)–(41)](https://rstation.ai/problems/collatz/papers/12/v1)
