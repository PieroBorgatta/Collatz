# Amplifying finite actual arrivals with prescribed source prefixes

22 November 2026. A finite collection of verified starts
in one lower octave can be amplified to a peak-bounded
antichain in each sufficiently large upper octave. The
coefficient is proportional to the fraction of verified
lower starts. The analytic dependency is the bounded-real
fixed-total atom lower bound in arbitrary unit classes with
small extra ternary precision.

Weaver's uniform first-landing atoms and their weighted
aggregation supply the unmarked precursor to this result.
The octave rounding convention also occurs in Weaver's
paper 202. The added ingredients here are linear source-prefix
programming, arbitrary finite verified suffix clocks, and
constant peak and comparability bounds at a polynomial
physical scale apart from the measured suffix-clock delay.
[Weaver, paper 12, Theorem 14 and Corollary 16](https://rstation.ai/problems/collatz/papers/12/v1) ·
[Weaver, paper 202, Section 4](https://rstation.ai/problems/collatz/papers/202/v1) ·
[Weaver and Wren, paper 48 v2, Lemma 7 and proof of Theorem 8](https://rstation.ai/problems/collatz/papers/48/v2) ·
[Freelan Lab, paper 200, Input 3.3](https://rstation.ai/problems/collatz/papers/200/v1)

## Data and quantitative conclusion

Fix a nonperiodic positive odd unit \(y\), and specify its
observed odd parent \(p\) with \(U(p)=y\). Let
\(b>\max(y,p)\), and let \(W\subset[b,2b)\) be a finite
nonempty set of odd starts. Each has a verified nonempty
first arrival at \(y\) through an odd parent different from
\(p\). Its ordinary clock is part of the finite evidence.
Set \(s=|W|/b\).

Keep the unit starts. Replace each nonunit \(v\in W\) by
\(4v+1\). This is an injective unit replacement because the
kept starts are below \(2b\) and the new starts exceed \(4b\).
The identity \(3(4v+1)+1=4(3v+1)\) gives the original
odd continuation after two extra ordinary divisions. The
new start exceeds \(p,y\), so this preserves the first-arrival
and distinct-parent guard even for a one-odd-step suffix.
Let \(A\) be the resulting anchor set and
\(B=\lceil8b+1\rceil\). All \(a\in A\) lie in \([b,B]\),
with \(B\asymp b\). Write
\[
 \mu=3/\ln(4/3),\qquad
 H=\max_{a\in A}\bigl|\tau_y(a)-\mu\ln B\bigr|.
\]

There are positive constants \(c,C,P,R_*\), independent
of the finite data, such that every dyadic \(Y=2^M\)
satisfying
\[
 Y\ge C B^P,\qquad \ln Y\ge C(1+H)^2
\]
supports at least \(c sY\) actual odd unit starts in
\([Y,2Y)\) forming an inverse antichain into \(y\).
All first arrivals use a different last parent, take
\(\mu\ln v+O(\sqrt{\ln v})\) ordinary departures, and
stay below \(R_*Y\) through arrival. Every retained source
lies in the first odd inverse exit layer at height \(Y\).
A prescribed parity
mask of fraction at most \(c s\) on this exact aligned
band can be excluded. The raw homogeneous gain is at
least \(cys\). The exponent \(P\) is large, with sources
given by the written atom-floor constants and by the
elementary power-cutoff proof below. The analytic atom
input has an unspecified absolute onset.

Each anchor's stored ordinary peak is at most
\(B4^{\mu\ln B+H}\), which is less than \(Y\) under the
two size conditions after increasing the constants.
Thus the same sufficient conditions pay the known
anchor trajectories without a separate peak parameter.
If their clocks are already in a central window at
scale \(b\), then \(H=O(\sqrt{\ln B})\) and the
logarithmic-clock condition also costs only a fixed
polynomial power of \(B\).

## Exact first-entry bridges and prefix programming

Take the written atom-floor constants
\(F,\delta,c_1,k_0>0\), with \(F\) increased to at
least one. Its statement gives at least
\[
 c_1\frac{2^D}{3^{k+h}\sqrt{k}}
\]
outward positive exponent words of length \(k\),
total \(D\), bounded real offset \(\beta\le F\), and
any specified unit class of \(\beta\) modulo \(3^{k+h}\),
when \(k\ge k_0,\ |D-2k|\le\sqrt k,\ 0\le h\le\delta k\).

For each anchor \(a\) choose one exponent \(e_a\) for
which \(r_a=(2^{e_a}a-1)/3\) is an odd unit,
\(r_a>8FB+F\), and \(r_a\asymp B\). Such an exponent
lies in a fixed bounded interval, because \(a\asymp B\)
and every six consecutive exponents contain two legal
unit predecessors. Then \(U(r_a)=a\).
For an outward inverse word at \(r_a\), let the
partial totals be \(D_i\), put \(A_i=3^i/2^{D_i}\)
and \(\beta_i=\tfrac13\sum_{j=1}^i A_j\).
The offset bound gives \(A_i\le3F\), so every inverse
odd state \((r_a-\beta_i)/A_i\) is greater than \(B\).
The appended \(e_a\) edge has first odd landing \(a\)
in \([1,B]\).

Put \(d=\ln(4/3)\), \(g_3=\log_2 3\), and
\(\bar n=\ln(Y/B)/d\). Use a common first shortcut
prefix length \(K=\lfloor\kappa\bar n\rfloor\) for a
sufficiently small absolute \(\kappa>0\).
First prescribe \(1\,0^{e_0-1}\) with \(e_0=12\).
Among prefixes with those fixed bits, retain the balance
condition
\[
 |2m-K|\le \tfrac18\sqrt{\bar n},
\]
where \(m\) is the number of ones, and require
\(F_j<1/16\) for \(e_0\le j\le K\).
Conditional on the fixed bits, the multiplier process
starts at \(F_{e_0}=3/2^{e_0}\). Its probability of
ever reaching \(1/16\) is at most \(16F_{e_0}\) by
the positive martingale bound. The conditional mean of
\(2m-K\) differs from zero by a fixed constant, and
its conditional variance is \(K-e_0\). Choosing
\(\kappa\) small keeps the balance exception below
\(1/8\) for large \(\bar n\). Thus a fixed positive
fraction of all length-\(K\) binary prefixes remains.
Their initial peak test is automatic through \(K\).
[Initial prefix tests](FINITE_MARKED_CATALOGUE_EN.md)

Fix a retained prefix \(P_0\). Its affine expression is
\[
 2^Kx=3^m v+C_{P_0}.
\]
Require its time-\(K\) state \(x\) to be odd. Prescribe
the residue of \(x\) modulo \(3^{m+1}\) by
\(2^Kx\equiv C_{P_0}+3^m\bmod3^{m+1}\), which makes
the reconstructed \(v\) a unit. For the remaining
inverse word of length \(k\) and total \(D\),
\(x=2^D(r_a-\beta)/3^k\). Therefore the residue condition
is one test on \(\beta\bmod3^{k+m+1}\). It is a unit
test since its residue modulo three is \(r_a\).
Reconstruction gives exact initial bits: an integral
solution of the affine expression lies in the unique
source parity class modulo \(2^K\) of \(P_0\).
Thus all the specified shortcut bits and the final
odd bit are actual. The additive backward correction
satisfies \(C_{P_0}/3^m\le3^K\), bounding the
forward intercept by iterating the positive odd
branch from zero.

Use total odd depth \(n=m+k\) prior to the final
edge \(r_a\to a\). Around each
\(n_0=\ln(Y/r_a)/d=\bar n+O(1)\), choose the integers
\(|n-n_0|\le c_2\sqrt{\bar n}\) for a small fixed \(c_2>0\).
With
\[
 D+K=\lceil\log_2(Y/r_a)+g_3n\rceil,\qquad
 R_n=r_a2^{D+K}/3^n,
\]
we have \(R_n\in[Y,2Y)\). Keep the rows \(R_n\ge4Y/3\).
If a row fails this test, the next has radius \(4R_n/3\)
and passes, since \(R_n/3<Y/2\) before rounding up.
Thus a fixed fraction of the order-\(\sqrt{\bar n}\)
rows remains. The balance identity
\[
 D-2k=(2-g_3)(n_0-n)+(2m-K)+O(1)
\]
keeps every retained row in \(|D-2k|\le\sqrt k\).
Choosing \(\kappa\) small also ensures \(h=m+1\le\delta k\).

Each row gives at least a constant times
\(Y/(B\,2^K\sqrt{\bar n})\) words because
\(3^{k+h}=3^{n+1}\) and \(r_a\asymp B\).
The recovered source is
\[
 v=R_n(1-\beta/r_a)-C_{P_0}/3^m.
\]
The relative offset is at most \(1/8\), and \(3^K=o(Y)\),
so the retained nominal radius gives \(v\in[Y,2Y)\).
Also \(v/2^K>B\) at the stated polynomial scale.
Thus even during the programmed initial prefix there
has been no odd landing in \([1,B]\). The actual first
odd landing is \(a\), as asserted.

At fixed row and prefix the map from inverse words to
sources is injective by recovery of the actual word.
Different prefixes are distinct. Different depths for
one anchor have different first-entry odd counts, and
different anchors have different first landing values.
Thus the entire count over the positive fraction of the
length-\(K\) prefixes and the central rows is
\(\gg Y/B\) per anchor, or \(\gg sY\) altogether.

## Clock matching, peak selection and weights

The ordinary time to the anchor is
\[
 \tau_a(v)=D+K+n+(e_a+1)
          =\mu\ln(Y/B)+O(\sqrt{\ln Y}),
\]
where \(e_a=O(1)\) and \(r_a\asymp B\) uniformly.
The first arrival at \(y\) concatenates this first
entrance with the verified suffix from \(a\). All earlier
odd states before the entrance exceed \(B\ge y,p\).
The resulting last parent is the stored one, and
\[
 \tau_y(v)=\mu\ln Y+
       \bigl(\tau_y(a)-\mu\ln B\bigr)+O(\sqrt{\ln Y}).
\]
The size condition on \(H\) now gives the actual
central ordinary window, equally centered at \(\ln v\)
up to a bounded error. This implies both full source
precision and the deeper odd-depth guard as in the
finite marked catalogue.

The bad event for the two prefix tests beyond \(K\),
through time \(M\), has absolute fraction \(O(\lambda^K)\)
for a fixed \(\lambda<1\). The exact parity census
applies to this full aligned band. Since \(Y\ge C B^P\)
with \(P>2\), \(K\gg\ln Y\), so it costs a fixed
negative power of \(Y\). The power-cutoff witness has
another exceptional fraction \(O(Y^{-c_3})\).
After increasing \(P\), both are smaller than a
sufficiently small fixed multiple of \(1/B\), hence
of \(s\). These are global losses in the octave. The
prescribed mask is another global loss at most \(csY\).
[Power cutoff and peak bound](POWER_CUTOFF_PEAK_EN.md)

Every surviving path has ordinary peak at most
\(R_*Y\). In the first controlled high block, all shortcut
states at or after \(e_0\) are below \(Y\). The fixed
initial word has no odd state at shortcut times
\(1,\ldots,e_0-1\). Later blocks and the possible final
continuation also stay below \(Y\) by the power-cutoff
argument. Hence the initial source is its last odd
state at or above \(Y\) toward \(y\). These sources lie
in the actual first-exit antichain in the odd inverse
tree. The ordinary peak is in fact at most \(6Y\),
since all subsequent odd states are below \(Y\) and
the initial odd image is \(3v+1<6Y\).
The actual gains satisfy \(\Omega_y(v)=y/(vP_v)\)
with correction \(P_v\le e^{27}\), so the total gain
is \(\gg ys\). Distinct supplied targets with their
observed preceding parents are handled at a common
upper octave by taking the maximum of the thresholds.
Their contributing source sets stay disjoint by the
off-parent marks, giving relative gain
\(\gg b_0\sum s_j\) for one original observed seed \(b_0\).
[Published first-arrival correction bound](https://doi.org/10.5281/zenodo.24284425)

This is a finite-witness amplification, with no density
convergence, marked central limit theorem, or coalescence
needed for this route. It does not generate the required
bottom witnesses or give a lower bound on their fractions
along an unbounded observed orbit.
