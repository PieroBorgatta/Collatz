# A finite onset test for marked off-parent catalogues

22 November 2026. The density-marked construction uses an
arithmetic-progression limit for the joint target label and
clock. Its finite comparison can also be expressed through
one scalar marked clock count and a coalescence fraction.
This uses the shift mechanism in Leen's proof of
arithmetic-progression invariance and Weaver's orbit-label
variation estimate. The bound below applies simultaneously
to all unions of residue classes.
[Density-marked construction](literature/OFF_PARENT_DENSITY_CATALOGUES_EN.md) ·
[Leen, Section 9](https://doi.org/10.5281/zenodo.23252395) ·
[Weaver, paper 12, Lemma 2](https://rstation.ai/problems/collatz/papers/12/v1)

## A finite bound for the joint tests

Keep the fixed nonperiodic target \(y\), observed odd parent
\(p\), \(B=\max(y,p)\), and the mark \(A=P(y)\setminus P(p)\).
Write \(d=\ln(4/3)\), \(c_0=3/d\), and
\(\sigma_6^2=2(\ln6)^2/d^3\).
Choose a smooth function \(0\le\phi\le1\) supported on
\([-1,1]\) with \(a_\phi=\mathbb E\phi(Z)>0\) for a standard
normal \(Z\). Set
\[
 H(v)=\mathbf 1_A(v)\,
       \phi\left(\frac{\tau_y(v)-c_0\ln v}{\sigma_6\sqrt{\ln v}}\right)
\]
on \(A\), and zero otherwise. Here \(\tau_y(v)\) is the actual
first ordinary hit. For the aligned band
\(S=[T/2,T)\cap\mathbb N\), \(T=2^{M+1}\), put
\(F_T=|S|^{-1}\sum_{v\in S}H(v)\).

For an integer \(t\ge1\), let \(\varepsilon_t\) be the exact
fraction of residues \(r\bmod2^t\) for which \(r,r+1\) fail
to merge at shortcut clock \(t\) with equal odd counts.
If \(M\ge t\) and \(T/2>2^{2t}(B+1)\), then for every set
\(E\) of residues modulo \(Q\ge1\),
\[
 \left|\frac1{|S|}\sum_{v\in S}H(v)\mathbf1_{v\bmod Q\in E}
       -\frac{|E|}{Q}F_T\right|
 \le Q\,\varepsilon_t+\frac{C_\phi Q}{T}.
\]

The merger property is periodic modulo \(2^t\):
adding \(k2^t\) changes the shortcut endpoint by \(k3^j\)
when the first \(t\) departures contain \(j\) odd steps.
For each successful adjacent pair the ordinary clocks at
merger equal \(t+j\). Every ordinary state through merger
exceeds \(B\), by the height bound and the lower factor
\(1/2\) per ordinary step. Consequently membership in \(A\)
agrees and first hit clocks at \(y\), if present, agree
exactly. For a common hit clock \(\tau\), differentiating
\(\phi((\tau-c_0\ln v)/(\sigma_6\sqrt{\ln v}))\) gives
a bound \(C_\phi/(v\sqrt{\ln v})\). The derivative of \(\phi\)
is supported where the normalized clock is bounded.
Failed adjacent pairs contribute at most one each.
Thus the total variation of \(H\) along \(S\) is at most
\(|S|\varepsilon_t+C_\phi/\sqrt{\ln T}\). The centered
residue indicator has partial sums bounded by \(Q\), so
discrete summation by parts gives the inequality. The
endpoint term costs at most \(Q/|S|\) since \(H\le1\).

## A sufficient scale condition

Take the absolute \(R,J\) from the marked catalogue proof,
so the fair bad probability for the initial-peak and
late-return prefix tests is at most \(1/8\).
Truncate those tests at \(J\le K\le M\), and take \(Q=3\cdot2^K\).
The residue set for odd units avoiding these bad prefixes
has fraction at least \((2/3)(1/2-1/8)=1/4\).
The parity bijection gives the lower count in the binary
component and CRT keeps two of its three ternary lifts.
The portion of the bad events at \(K<j\le M\) has relative
size at most \(C\lambda^K\) on every aligned band, for
some absolute \(0<\lambda<1\), by the fair fractional
moment bound. Let \(\eta_M\) be the fair proportion of the
prescribed band mask. Let \(e_M\) be the Shaik timeout
and high-prefix failure fraction, omitting the separate
initial maximum event. Let \(u_{M,y}\) bound the fraction
of shallow actual first arrivals retained in this band
with peaks at most \(RT\). A target-dependent polylogarithm
times \(T^{-1}\) suffices.

Use \(T\) large enough for Shaik's construction and the
height estimates in the catalogue proof. The first block
has correction at most two. Later high blocks and the
low blocks stay below \(T/2\). The final continuation,
when needed, starts at a polylogarithmic height and has
at most \(C\sqrt{\ln T\,\ln\ln T}\) ordinary departures
because \(H>0\) supplies the Gaussian window. Its fourfold
per-step height envelope is also below \(T/2\) for all
sufficiently large \(T\). These geometric size conditions
use no residue or marked-count convergence. The retained
actual unit starts have fraction at least
\[
 \frac14 F_T-Q\varepsilon_t-\frac{C_\phi Q}{T}
             -C\lambda^K-e_M-\eta_M-u_{M,y}.
\]
This is a finite inference because the weighted count
with \(H\in[0,1]\) is a lower bound on the actual marked
count. When the displayed errors sum to at most \(F_T/8\),
the rank argument retains an absolute multiple of \(TF_T\)
starts in an antichain.

For a fixed \(y,p\), Leen's terminal-label result gives
\(F_T\to a_\phi[d(P(y))-d(P(p))]\). Duran's coalescence limit
then permits choosing \(t\) after \(K\) and the positive
increment. The finite inequality identifies two inputs
for a quantitative cutoff: a bound for the scalar marked
clock count and a sufficiently small
\(\varepsilon_t\) at the needed \(Q\). It also makes the
hierarchy of \(T,t,K\) and the target height explicit.
The scalar limit alone gives a target-specific onset.
[Coalescence input, Duran Corollary C](https://doi.org/10.5281/zenodo.23003524)

A finite diagnostic counted all \(2^t\) residue pairs for
\(t=6,8,10,12,14,16\) and spot-checked the exact endpoint
shift. The failure fraction is still
\(40295/65536\) at \(t=16\), too large for a useful cutoff
from \(Q\varepsilon_t\).

| Work artifact | SHA-256 |
|---|---|
| check_marked_coalescence.py | 85d9685e023f1a754346343ce8c7da5e2b4d8be8a6c73b18db7142b42d81cf70 |
| marked_coalescence_exact.log | 58e49f182e0fca81e10c5a40e48c340fc3199173040c6f6e6ab4bf136aa23bba |
