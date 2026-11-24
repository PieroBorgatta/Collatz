# The critical logarithmic bound for integer Syracuse inverse weights

24 November 2026. This is the audited proof of the proposed v8 theorem.
The result concerns the actual integer inverse graph. The finite row
estimates on ternary residues are inputs to the construction.

## Statement

Let \(\mathcal U\) be the positive odd integers prime to three. Put
\[
 S(x)=\frac{3x+1}{2^{\nu_2(3x+1)}},\qquad
 I_e(y)=\frac{2^e y-1}{3},\qquad q=\frac32.
\]
On a nonempty \(D\subseteq\mathcal U\) closed under inverse unit parents,
define the positive operator
\[
 (Kh)(y)=\sum_{e\ge1:\,I_e(y)\in D}\frac3{2^e}h(I_e(y)).
\]
All sums of nonnegative terms include their monotone limits. A ternary
unit ball in \(\mathcal U\) means a class modulo \(3^j\), \(j\ge1\),
intersected with \(\mathcal U\), with residue prime to three.

**Theorem.** Let \(B_s,B_t\) be any two ternary unit balls in \(\mathcal U\).
Let \(\psi:[\ln 2,\infty)\to(0,\infty)\) be finite-valued and
nonincreasing. There are \(c>0\) and \(h:\mathcal U\to(0,\infty)\)
satisfying \(Kh\le qh\) and \(h(x)\ge c\psi(\ln(x+1))\) on \(B_s\),
with \(h\) bounded on \(B_t\), if and only if
\(\psi(t)=O(t^{-1})\). If the upper condition is instead that \(h(y)\)
tends to zero as \(y\to\infty\) through \(B_t\), the criterion is
\(\psi(t)=o(t^{-1})\).

On every such \(D\), the sufficiency statements give a weight
satisfying the floor throughout \(D\), bounded or decaying there as required.
The necessity in this theorem uses the full graph and its least positive
odd representatives. In particular the critical floor
\(f_1(x)=(1+\ln(x+1))^{-1}\) admits a global weight with
\[
 0<f_1\le h<307,\qquad Kh=q(h-f_1).
\]
For \(1\le\sigma\le17/16\) there is a global weight with
\[
 f_\sigma(x)=(1+\ln(x+1))^{-\sigma}\le h_\sigma(x)
       \ll_\sigma (1+\ln(x+1))^{1-\sigma}.
\]
On the full graph, every weight satisfying \(Kh\le qh\) and
\(h\ge c f_\sigma\) on \(B_s\) has a sequence \(y_n\in B_t\),
\(y_n\to\infty\), with
\(h(y_n)\gg (1+\ln(y_n+1))^{1-\sigma}\).

## 1. Row envelopes at the explicit tilt

For \(0<z<1\), let \(R_{k,z}(y)\) be the sum of \(z^{d-k}\) over the
\(k\)-letter positive-exponent words of total \(d\) whose inverse
congruence holds at \(y\bmod3^k\). The last inverse endpoint may
be a multiple of three. At depth zero put \(R_{0,z}=1\). For any
\(k\ge1\), a residue divisible by three has row zero. The direct
valuation expansion is
\[
 R_{k,z}(y)=\sum_{\substack{e\ge1\\2^e y\equiv1\ (3)}}
                   z^{e-1}R_{k-1,z}(I_e(y)).
 \tag{1}
\]
The endpoint on the right is used modulo \(3^{k-1}\). The reduced
endpoint, its row value and the integrality test repeat with period
\(2\cdot3^{k-1}\) in \(e\). The factor \(z^{e-1}\) is geometric.

Mahler's fair-law proof uses the following identity and the
shared-prefix induction below. Separating the \(e=1\) summand in (1) gives
\(R_{k,z}(y)=zR_{k,z}(2y)+\mathbf1_{y\equiv2\ (3)}R_{k-1,z}(I_1(y))\).
In class one this is \(zR_{k,z}(2y)\), and in class two it gives
\[
 R_{k,z}(y)=R_{k-1,z}(I_1(y))+z^2R_{k,z}(4y).
 \tag{2}
\]
Write \(M_k=R_{k,z}(-1)\). Then \(M_1=(1-z^2)^{-1}\) and
\(M_k=M_{k-1}+z^2R_{k,z}(-4)\).

For the direct nonfair replay in this proof use \(z=103/200\)
and \(r=19/20\). The exact finite checks give
\[
 \sum_{j=2}^{10} R_{j,z}(-4)<153/250,\qquad
 R_{10,z}(-n)\le V(n),\qquad
 \mathcal T_z V\le rV,\qquad
 (\mathcal T_z V)(4)<1/40.
 \tag{3}
\]
The last three estimates use \(n\ge4\), \(n\equiv1\bmod3\), and
\(V(n)=c_{n\bmod81}(n-1)^{1/4}\). The 27 positive rational
coefficients appear in both replay scripts. A numerical search
proposed them and the proof uses their exact rational checks.
The reflected operator is the Mahler–Weaver construction with the
unnormalized coefficients in (1). For each odd \(e\ge1\), form
\(m=(2^e n+1)/3\). Discard \(m\equiv0\bmod3\), take \(m\) with
coefficient \(z^{e-1}\) if \(m\equiv1\bmod3\), and take \(2m\)
with coefficient \(z^e\) if \(m\equiv2\bmod3\). The extra factor
\(z\) is the class-one identity for the negative input \(-m\)
at positive remaining depth. This gives the recurrence for
\(R_{k,z}(-n)\) under \(\mathcal T_z\) from every positive depth
to the next. The operator preserves the domain.

Here is the link from finite computation to (3). In each class
of \(n\bmod243\) and each fixed exponent, the child residue and
whether it is doubled are fixed. If the multiplier is \(u\in\{1,2\}\),
the relative height is
\[
 \frac{u(2^e n+1)/3-1}{n-1}
 =\frac{u2^e}{3}+\frac{u(2^e+1)/3-1}{n-1}.
\]
The last numerator is nonnegative. Thus the least representative
\(n\ge4\) maximizes the relative term. The ratio is at most \(2^e\).
Consequently, if \(A^4>2\) and \(zA<1\), the omitted terms
from exponent \(E\) onward are bounded by
\[
 \frac{(Az)^E\max c}{z(1-Az)\min c}.
\]
The two replays use \(E=81,\ A=6/5\) and \(E=63,\ A=5/4\),
respectively. Finite fourth powers of rational upper bounds
certify the height factors. For initialization at \(k=10\),
\(R_{10,z}(-n)\) is periodic modulo \(3^{10}\), and \(V(n)\)
increases in each such class. Hence the 19,683 least representatives
suffice. One replay encloses the rows by rounded iterations of
the doubling recurrence. The other sums 70 terms of (1) and
bounds the omitted row by \(z^{70}/(1-z)^k\), using the sum
over all words at depth \(k-1\). The bound (3) is common to
both methods.

By positive iteration from depth ten,
\[
 R_{k,z}(-4)<(1/40)r^{k-11}\quad(k\ge11).
\]
Define \(\epsilon_j=z^2(1-z^2)R_{j,z}(-4)\) for \(j\ge2\).
Both replays check the following rational comparison:
\[
 z+z^2+\sum_{j\ge2}\epsilon_j
 <
 z+z^2+z^2(1-z^2)
         \left(\frac{153}{250}+\frac{1/40}{1-r}\right)
 =\frac{199386467541}{200000000000}<1.
 \tag{4}
\]

We now verify the induction used to turn this gap into an all-depth
row bound. Let \(M_k^*=\max_yR_{k,z}(y)\). At depth one the maximum is
\(M_1\), by the even or odd geometric series. The induction has
two conclusions. The unique maximizing class modulo \(3^k\) is
\(-1\), and for type-two \(y\) with \(1\le s=\nu_3(y+1)<k\),
\[
 R_{k,z}(y)\le M_k
       \left(z+z^2+\sum_{j=2}^s\epsilon_j\right).
 \tag{5}
\]
For \(s=1\), \(I_1(y)\) is type one or zero. By induction and (2),
\(R_{k,z}(y)\le zM_{k-1}+z^2 M_k^*\le(z+z^2)M_k^*\).
Hence such a row cannot maximize. This proves (5) for \(s=1\)
once the current maximum has been identified.

For \(2\le s<k\), \(4y\) and \(-4\) have the same admissible
prefixes of length \(s-1\), with corresponding endpoints equal
modulo three. For the remaining depth \(m=k-s+1<k\), the previous
maximum together with the class-one identity gives
\[
 R_{m,z}(u)\le(1-z^2)M_m R_{1,z}(u\bmod3).
\]
Indeed \(R_{1,z}\) on classes \(0,1,2\) is
\(0,z/(1-z^2),1/(1-z^2)\). Summation over the shared prefixes
therefore gives \(z^2R_{k,z}(4y)\le \epsilon_s M_m\le\epsilon_s M_k\).
The \(I_1(y)\) term has \(s-1\) digits and obeys (5) at depth \(k-1\).
Adding the bounds proves (5) for \(s\ge2\); by (4) these rows are
strictly below \(M_k\). A type-one row cannot be maximal because
it is \(z<1\) times a positive type-two row. The only remaining
class is \(-1\). This completes both parts of the induction.
Finally (4) and the recurrence for \(M_k\) give
\[
 \sup_{k,y}R_{k,z}(y)
 \le M_1+z^2\sum_{j\ge2}R_{j,z}(-4)
 <1+\frac1{1+z}<\frac53.
 \tag{6}
\]

The strict margin in (4) holds also for each
\(z'\in[1/2,103/200]\). Every \(R_{j,z'}(-4)\) is nondecreasing in
\(z'\), and \(z'^2(1-z'^2)\) increases on this interval. Applying
the same induction there gives the unique maximizing class \(-1\)
and \(\sup_{k,y}R_{k,z'}(y)<5/3\) for each such parameter. The
fair endpoint of this interval is the Mahler–Weaver result.

## 2. An elementary tail at a fixed positive target

We use \(K^k1(y)\le (6k+2)y+1\) for \(k\ge1\).
For a legal inverse word \(e_1,\ldots,e_k\) with total \(d\),
put \(D_i=\sum_{j\le i}e_j\) and
\(B=\sum_{i=1}^k3^{i-1}2^{-D_i}\). The source is
\(x=2^d(y-B)/3^k\). For fixed \(d\) the odd integer \(2^d B\)
determines the word: subtract \(3^{k-1}\), recover the last exponent
from the valuation, and recurse, with the first exponent fixed
by the total. At positive \(y,x\) these integers lie in one class
modulo \(3^k\) in \((0,2^d y)\), and an eligible total satisfies
\(3^k2^{-d}\le y\). For \(k\le d<7k\) the weighted count is at most
\(6ky+2y\), using the spacing bound and the geometric sum of the
eligible \(3^k2^{-d}\). For \(d\ge7k\), sum over all words.
Under the law \(\Pr(e)=2^{-e}\), the one-letter moment
\(\mathbb E[(4/3)^e]=2\). Markov's inequality then gives the
remaining weighted mass at most \([6(3/4)^7]^k<1\).
Restricting the actual words to the inverse-closed domain can only
lower this bound.

## 3. Sufficiency at the critical order

Let \(g=\log_2 3\), \(\ell=\ln q\),
\(L=\log_q(y+1)>1\), and \(\theta=\ln(2z)/\ln g\).
We have \(1/16<\theta<1\). The lower inequality follows from
\((2z)^{16}>8/5>g\), with the first comparison exact rational
and the second equivalent to \(3^5<2^8\). The upper follows from
\(2z<3/2<g\). Define the Green sum
\[
 h_\sigma(y)=\sum_{k\ge0}q^{-k}K^k f_\sigma(y).
 \tag{7}
\]
For a path from \(x\) to \(y\) with \(k\) odd-to-odd edges and
\(E\) extra division ticks, its normalized gain is \(2^{-E}\).
The shifted height grows by at most \(q\) per edge. A run of \(j\)
exponent-one edges starting at \(u\) has endpoint \(v\) with
\(v+1=q^j(u+1)\) and \(2^j\mid u+1\). It follows that
\(\ln(v+1)\le g\ln(u+1)\). Each other edge is nonincreasing and
there are at most \(E\) of them. Thus
\(\ln(y+1)\le g^{E+1}\ln(x+1)\).

Put \(t=L-k+1\) for \(k\le L\) and \(t=1\) otherwise. The bound \(g/\ell<4\)
follows from \(g<8/5\) and \(\ell=\ln(3/2)>2/5\). For the latter,
write \(\ln(3/2)=2\int_0^{1/5}(1-v^2)^{-1}\,dv\). The height estimates give
\[
 f_\sigma(x)\le4^\sigma
        \min((g^E/L)^\sigma,t^{-\sigma}).
\]
For \(t=1\) the second bound comes from \(f_\sigma\le1\).
Putting \(u=g^E\), the elementary geometric interpolation
\(\min(A,B)\le A^\lambda B^{1-\lambda}\) at
\(\lambda=\theta/\sigma\) gives
\[
 (2z)^{-E}f_\sigma(x)
       \le 4^\sigma L^{-\theta}t^{\theta-\sigma}.
 \tag{8}
\]
Multiply by \(z^E\), sum the paths, and use (6). This is valid
with or without multiple visits to a periodic target, since the
row counts words at a specified length.

For \(\sigma=1\), take \(N=\lfloor L+\ell^{-1}\ln(L+2)\rfloor+1\).
The sum up to \(\lfloor L\rfloor\) is at most
\((20/3)(1+2^\theta/\theta)<(20/3)\cdot18\), by summing
the decreasing power \(t^{\theta-1}\) and \(2^\theta\le1+\theta\).
The remaining \(k<N\) contribute less than
\((20/3)\cdot(37/2)\). To see this, \(\ell>2/5\) and their number is at
most \((5/2)\ln(L+2)+1\), while
\[
 L^{-\theta}\ln(L+2)\le\ln3+\frac{1}{e\theta}<7 .
\]
Here \(e\) denotes Euler's number. The exponential series gives
\(e>163/60\) and \(\ln 3<11/10\). The resulting rational comparison
gives the strict bound. For \(k\ge N\),
the positive-target tail of Section 2 and the two geometric sums
give at most
\[
 q^{-N}\big[y(18N+42)+3\big]
 \le\frac{18N+45}{L+2}<63.
\]
The last inequality follows from
\(N\le(7/2)(L+1)\). These three contributions total less than 307.

For \(1\le\sigma\le17/16\), instead take
\(N=\lfloor L+2\ell^{-1}\ln(L+2)\rfloor+1\).
The early sum in (8) is \(O(L^{1-\sigma})\) because
\(\theta-\sigma>-1\). The middle sum is
\(O(L^{-\theta}\ln(L+2))=O(L^{1-\sigma})\).
The tail is \(O(L^{-1})\) by the extra discount
\((L+2)^{-2}\); this order is sufficient throughout the range.
The time-zero term makes \(h_\sigma\ge f_\sigma>0\).
Nonnegative interchange in (7) gives \(Kh_\sigma=q(h_\sigma-f_\sigma)\).

If \(\psi(t)=O(t^{-1})\), a global positive multiple of
\(h_1\) dominates the floor. The finitely many small sources
are covered by enlarging the multiplier.

If \(\psi(t)=o(t^{-1})\), use (7) with
\(f_\psi(x)=\psi(\ln(x+1))\). For large sources \(f_\psi\le
\varepsilon f_1\), so this part of the sum is at most
\(307\varepsilon\). For a fixed source \(x\), its first-hit
coefficient at \(y\) is bounded by
\(2(\ln(x+1)/\ln(y+1))^{\ln 2/\ln g}\).
This follows from the same run inequality with the number of
non-one edges in place of \(E\). If the target lies on a
cycle, that cycle has a non-one departure, so the sum of repeat
coefficients costs at most another factor two. Thus the finitely
many small sources give a contribution tending to zero as \(y\)
tends to infinity. Since \(\varepsilon>0\) was arbitrary, this
gives global decay and completes sufficiency.

## 4. Necessity in any pair of unit classes in the full graph

Write \(B_s\) as \(x\equiv b\bmod3^k\) and \(B_t\) as
\(y\equiv a\bmod3^\ell\). Choose fixed positive exponents
\(e,f\) satisfying
\[
 2^e a\equiv-2\pmod{3^\ell},\qquad
 2^f\equiv-(3b+1)\pmod{3^{k+1}},\qquad f\ne1.
\]
These choices exist because \(2\) generates the unit group modulo
each power of three; the order follows from
\(\nu_3(4^{3^j}-1)=j+1\) by binomial induction. Add one group
order to \(f\) if necessary.

For a chain length \(n\ge1\) set \(R=\max(\ell,k+n+1)\).
Choose \(y^{(n)}\) to be the least positive odd representative of
\(-2(2^e)^{-1}\bmod3^R\). It belongs to \(B_t\). Its height
satisfies
\[
 \frac{3^R-2}{2^e}\le y^{(n)}<2\cdot3^R,
\]
since \(2^e y^{(n)}+2\) is a positive multiple of \(3^R\).
In particular \(\ln(y^{(n)}+1)=n\ln3+O(1)\).
Set \(y_0=I_e(y^{(n)})\), \(y_{i+1}=I_1(y_i)\) and
\(z_i=I_f(y_i)\) for \(0\le i<n\). The identities
\(I_1(y)+1=2(y+1)/3\) and \(3I_f(y)+1=2^f y\) give
\(y_i\equiv-1\bmod 3^{k+n-i}\) and \(z_i\equiv b\bmod3^k\).
All the displayed edges are actual positive odd unit edges:
division by three gives a positive odd integer, the stated
residues give units, and the odd target fixes the valuation exactly.
The two parents at each row are distinct because \(f\ne1\).
The backbone decreases, and the side heights satisfy
\(\ln(z_i+1)\le C_0+n\ln3\) with a fixed \(C_0\).

At \(q=3/2\) the normalized exponent-one coefficient is one.
Keeping the two terms in each row and the initial portal term
and telescoping gives
\[
 h(y^{(n)})\ge 2^{2-e-f}\sum_{i<n}h(z_i)
    \ge 2^{2-e-f}c\,n\,\psi(C_0+n\ln3).
 \tag{9}
\]
A finite upper bound on \(B_t\) bounds the last products; decay
forces them to tend to zero since \(y^{(n)}\to\infty\).
For real \(t\) large, take
\(n=\lfloor(t-C_0)/\ln3\rfloor\) and use the nonincrease of \(\psi\)
to obtain \(O(t^{-1})\) or \(o(t^{-1})\), respectively.
For the power floor \(f_\sigma\), (9) also proves the matching
lower order \((1+\ln(y^{(n)}+1))^{1-\sigma}\) along these targets.

## Evidence boundary

The fair-law maximum mechanism and the earlier nine-coefficient
potential are from Mahler and Weaver. The retained 27-coefficient
potential and direct nonfair replays, the use of
shifted physical height in (8), and the combination with the
two-ball obstruction are the local parts under review.
Ternary finite row sums and physical integer orbit weights have
different domains. The transfer between them uses inclusion of
each actual inverse word in its residue row.

The exact arithmetic is recorded in the [audit and replay guide](AUDIT_EN.md).
The three local Lean files check finite chains and congruences,
geometric interpolation, exponent-one run arithmetic, and the
abstract nonnegative first-step identity for a Green sum.
The all-depth row bound, the Green convergence estimates and
the asymptotic graph theorem are paper proofs.
