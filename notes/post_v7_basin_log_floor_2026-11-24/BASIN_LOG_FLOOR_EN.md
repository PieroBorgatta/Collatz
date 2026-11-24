# The critical Syracuse floor in every inverse-closed domain

24 November 2026. The proof uses the previous local Green-sum estimate for sufficiency and the linear modular routing theorem of Weaver and Wren for necessity. The routing theorem is an external analytic input.

## Statement

Let \(\mathcal U\) be the positive odd integers prime to three, \(S(x)=(3x+1)/2^{\nu_2(3x+1)}\), and \(I_e(y)=(2^ey-1)/3\). Let \(D\subseteq\mathcal U\) be nonempty and contain every unit predecessor of each of its elements. Define
\[
(K_D h)(y)=\sum_{e\ge1:\,I_e(y)\in D}\frac3{2^e}h(I_e(y)),\qquad q=\frac32.
\]
Let \(B_s,B_t\) be unit residue classes in \(\mathcal U\) modulo possibly different positive powers of three. Let \(\psi:[\ln2,\infty)\to(0,\infty)\) be finite and nonincreasing.

**Theorem.** There is a positive finite weight \(h\) on \(D\) with \(K_D h\le qh\) and \(h(x)\ge c\psi(\ln(x+1))\) for some \(c>0\) on \(D\cap B_s\), bounded on \(D\cap B_t\), if and only if \(\psi(t)=O(t^{-1})\). If the target condition is decay to zero as \(y\to\infty\) through \(D\cap B_t\), the criterion is \(\psi(t)=o(t^{-1})\). Both intersections are unbounded. In particular this applies with \(D=\{x\in\mathcal U:S^j(x)=5\text{ for some }j\ge0\}\).

For \(1\le\sigma\le17/16\) the weight with floor \(f_\sigma(x)=(1+\ln(x+1))^{-\sigma}\) can have the bound \(h_\sigma(y)\ll_\sigma (1+\ln(y+1))^{1-\sigma}\) throughout \(D\). For every weight with this floor up to a fixed positive constant on \(D\cap B_s\), there are arbitrarily large targets in \(D\cap B_t\) where the reverse lower bound holds, with constants depending on the floor and the two classes.

## Routing interface and height

Weaver and Wren, [*Hierarchical Syracuse renewal and linear valuation budgets for modular routing*, paper 48 v2, Theorem 8](https://rstation.ai/problems/collatz/papers/48/v2) give the following interface. From any supplied \(x\in\mathcal U\) and for any unit residue modulo \(3^R\), there is a route of \(m\le C_*(R+1)\) actual inverse unit edges with total exponent \(2m\) ending in the prescribed residue. The constant is absolute. The proof also bounds individual exponents and gives the abundance statement in the [routing note](ROUTING_PACKETS_EN.md). The basin proof only needs the displayed existence and the linear total clock. See [the pinned manuscript, equations (80)–(83)](https://rstation.ai/api/v1/papers/collatz_48/versions/2/download).

The elementary inequality \(I_e(u)+1\le (2^e/3)(u+1)\) holds for every legal edge. Thus the terminal \(n\) satisfies
\[
  \ln(n+1)\le \ln(x+1)+m\ln(4/3).
\]
Every intermediate odd point satisfies \(\ln(u+1)\le\ln(x+1)+2m\ln2\). Even states on the corresponding shortcut path are at most \((3u+1)/2\le 2u\) for the previous odd departure \(u\). The two height bounds are uniform in the supplied root. All route points belong to \(D\) if \(x\in D\).

## Necessity and the moving-root inequality

Write \(B_s=b\bmod3^k\) and \(B_t=a\bmod3^\ell\), with \(k,\ell\ge1\). Choose positive exponents \(e,f\), with \(f\ne1\), satisfying
\[
  2^e a\equiv-2\pmod{3^\ell},\qquad
  2^f\equiv-(3b+1)\pmod{3^{k+1}}.
\]
The powers of two generate the unit group at every ternary precision. For example the order of four follows by cubing \(4^{3^j}\) and using \(\nu_3(4^{3^j}-1)=j+1\); the order of two has the additional factor two by reduction modulo three. Adding the period avoids \(f=1\) when necessary. These exponents are fixed for the two classes.

For an integer \(L\ge1\), set \(R=\max(\ell,k+L+1)\). Use the routing input at \(x\in D\) to choose \(n\in D\) with \(2^e n\equiv-2\pmod{3^R}\). Then \(n\in B_t\) and \(2^e n+2\ge3^R\), since it is a positive multiple of \(3^R\). Define
\[
  y_0=I_e(n),\quad y_{i+1}=I_1(y_i),\quad z_i=I_f(y_i)
  \quad(0\le i<L).
\]
The identity \(y_0+1=(2^e n+2)/3\) and the exponent-one identity \(I_1(y)+1=2(y+1)/3\) give \(y_i\equiv-1\pmod{3^{k+L-i}}\) for \(0\le i\le L\). Consequently \(3z_i\equiv-2^f-1\equiv3b\pmod{3^{k+1}}\). Each displayed inverse edge is integral, positive and odd, and its endpoint is a unit by these congruences. From a positive odd target the exact exponent is verified by \(3I_d(u)+1=2^d u\). Inverse closure supplies membership in \(D\). At each \(y_i\) the two predecessors are distinct because \(f\ne1\). The chain of exponent-one edges decreases, so the shifted heights of \(n,y_i,z_i\) are all bounded in logarithm by
\[
   \tau_x(L)=\ln(x+1)+A+CL,
\]
for finite \(A,C>0\) depending only on the two classes and the routing constants. This bound also holds for the largest shortcut intermediate state after increasing \(A,C\) by fixed amounts.

At \(q=3/2\) the normalized exponent-one coefficient is one. Iterate the inequalities retaining the portal edge and the two distinct terms at each subsequent row. Nonnegativity and the floor give the quantitative bound
\[
  h(n)\ge 2^{2-e-f}\sum_{i=0}^{L-1}h(z_i)
         \ge c\,2^{2-e-f} L\,\psi(\tau_x(L)).
  \tag{1}
\]
The constants in (1) are uniform as the supplied root moves. For instance for any \(t\ge\ln(x+1)+A+C\), choose \(L=\lfloor(t-\ln(x+1)-A)/C\rfloor\). There is then a target \(\ln(n+1)\le t\) with lower bound \(c2^{2-e-f}L\psi(t)\).

Now fix any \(x\in D\). The lower bound on \(2^e n+2\) forces the targets to infinity with \(L\). If \(h\) is bounded on \(D\cap B_t\), (1) gives bounded \(L\psi(\ln(x+1)+A+CL)\), and if \(h\) decays there these products tend to zero. Filling the intervals using the preceding choice of \(L\) and monotonicity proves the two necessary conditions. This also furnishes unbounded representatives of any target class. In the power-floor case \(\ln(n+1)\asymp L\) for fixed \(x\), by the upper and lower height bounds. Equation (1) therefore gives the matching lower order along the constructed sequence. At the critical floor, any admissible bounded \(h\) has positive limsup on the target class. It also has liminf zero there. A positive liminf, together with positivity on the finite exceptional part, would give a constant floor on that same class, contrary to the necessity just proved with \(B_s=B_t\).

## Abundance of large-weight targets

The constant-width [routing packets](ROUTING_PACKETS_EN.md) give a spatial version of the lower bound using Lemma 7 of the same external paper. Fix a small \(\theta>0\), choose \(L=\lfloor\theta\ln(X/x)\rfloor\), and prescribe the same portal residue at precision \(R=\max(\ell,k+L+1)\). Tune the packet parameter to \(e^H=2\sqrt2\,X/x'\), where \(x'\) is the bounded guard predecessor of \(x\) in that construction. All routed targets lie in \([X,4X]\). Since \(x'\asymp x\), the achieved precision includes \(R\) if \(\theta\) is small enough and \(X/x\) is sufficiently large. There are at least \(c_0(X/x)^{1-\theta\ln3}\) distinct targets, with constants uniform in \(x\) for the fixed classes and \(\theta\). Every target has all the actual sides in \(B_s\cap D\), and each of their heights is at most a fixed multiple of \(X\), by the decreasing backbone and fixed exponents \(e,f\). Equation (1) at these targets gives
\[
  h(n)\ge c_1 \ln(X/x)\,\psi(\ln(X+1)+C_1).
\]
Here \(c_1\) also depends on the floor constant. Thus for every \(\varepsilon>0\) and any fixed supplied root in \(D\), one may choose \(\theta\ln3<\varepsilon\) and obtain \(\gg_{\varepsilon,x}X^{1-\varepsilon}\) matching-order witnesses in every sufficiently large \([X,4X]\) for the power floor. This refinement uses abundance only. Comparability of different routed targets has no bearing on the pointwise inequalities for \(h\).

## Sufficiency and evidence

The [previous critical-floor audit](../post_v7_log_floor_v8_audit_2026-11-24/PROOF_EN.md), Section 3, applies directly to \(K_D\). Each actual inverse word is counted in the same ternary upper row, and restricting the domain lowers every nonnegative row sum. In particular \(h_1=\sum_{j\ge0}q^{-j}K_D^j f_1\) satisfies \(f_1\le h_1<307\) and \(K_Dh_1=q(h_1-f_1)\). The earlier proof gives the stated power-floor bounds. A constant multiple covers any \(O(t^{-1})\) floor. For \(o(t^{-1})\), use the corresponding Green sum with initial datum \(\psi(\ln(x+1))\). Outside a finite set it is bounded by \(\varepsilon f_1\), while each individual source's normalized Green coefficient tends to zero at large targets by the exponent-one run estimate of that audit. This proves sufficiency including global decay on \(D\). Neither this step nor the basin statement requires a uniform lower bound on observed v7 first-arrival mass.

The previous sufficiency is a local paper proof with exact finite arithmetic certificates. The current necessity is a local paper deduction from Theorem 8 and the displayed identities. The external routing theorem and the full asymptotic statement have no local Lean verification. The elementary one-exponent discrete-log route would allow a total exponent of order \(3^R\), giving only \(O(1/\ln t)\) and \(o(1/\ln t)\) necessary conditions by this argument. The linear clock is what supplies the sharp height scale in a prescribed basin.
