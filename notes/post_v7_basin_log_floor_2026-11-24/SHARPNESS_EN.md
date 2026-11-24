# Sharp order for the bounded-depth fork estimate

24 November 2026. The following paper deduction uses the
[routing packets](ROUTING_PACKETS_EN.md), which depend on the external
offset floor of Weaver and Wren. It supplies a matching lower order
in the chain length for the [bounded-depth upper bound](DEPTH_EXTENSION_EN.md).

Fix the source class \(b\bmod3^k\) and target class \(a\bmod3^\ell\)
with \(k,\ell\ge1\), both units. At a fixed observed mark \(x\),
exclude its specified earlier parent. For a large chain length \(L\),
put \(R=\max(\ell,k+L+1)=k+L+1\). Choose fixed exponents \(e\ge2\)
and \(f\ne1\) with \(2^ea\equiv-2\bmod3^\ell\) and
\(2^f\equiv-(3b+1)\bmod3^{k+1}\). Adding the order of two at the
respective precision gives the requested exponent restrictions.
Use the full route class \(\alpha=-2^{1-e}\bmod3^R\).

## Disjoint height windows with a common antichain

Let \(g=\ln(4/3)\) and take a fixed \(A>2g/\delta_*\), where
\(\delta_*\) is the precision constant in the packet argument.
Choose a fixed \(\varepsilon>0\) with

\[
 \varepsilon\bigl(1+\ln(12)/g\bigr)<\tfrac12\ln3.
\]

For each \(H\in[AR,(A+\varepsilon)R]\), the packet construction
gives \(\gg e^H3^{-R}\) distinct targets \(n\) of first-arrival
depth \(H/g+O_A(\sqrt R)\) at \(x\). Their raw gains to \(x\) are
comparable with \(e^{-H}\). In all packets use the same guarded
child \(x'\) of \(x\). The target heights lie in
\([x'e^H/(2\sqrt2),\sqrt2\,x'e^H]\), so the height ratio in one
window is at most four. This factor is independent of \(x\)
because the same \(x'\) multiplies both bounds. Choose
\(\gg R\) values of \(H\) separated by a fixed amount greater
than \(\ln4\), making their windows disjoint.

All targets in the union form one antichain. If \(S^t(n)=n'\)
for \(t>0\), the guard ensures that the segment precedes the first
arrival of \(n\) at \(x\). Otherwise \(n'\), which also reaches \(x\),
would lie on a cycle through \(x\), contrary to the guard.
Thus \(t\) is the gap of the two first-arrival depths. Across the
whole union we have

\[
 t\le \varepsilon R/g+O_A(\sqrt R),\qquad n/n'\le 4e^{\varepsilon R}.
\]

Write \(n'=(3^t n+C_w)/2^D\) for the actual forward affine identity.
Positive odd states give \(2^D\le4^t n/n'\), and the expansion
gives \(0<C_w\le2^D3^t\). Write \(\alpha=u/2^v\) in lowest terms,
with \(v\ge1\) and \(u\) odd. The common residue forces

\[
 3^R\mid (3^t-2^D)u+2^v C_w.
\]

The integer on the right is odd. Its absolute value is bounded
by \(C_\alpha 12^t\max(1,n/n')\), hence by

\[
 C'_\alpha
 \exp\!\left(\varepsilon R(1+\ln(12)/g)+O_A(\sqrt R)\right)
 <3^R
\]

for all sufficiently large \(R\). The contradiction excludes
comparability, including between targets in different windows.

## Transfer to the deepest side

For each such \(n\), retain the side source
\(z=I_f(I_1^{L-1}(I_e(n)))\). The fork congruences give actual
positive odd-unit edges and \(z\equiv b\bmod3^k\).
The identity \(S^{L+1}(z)=n\) implies that comparability of two
side sources would make their two targets comparable. It also
implies that distinct targets yield distinct sources. The sides
therefore form an antichain in the first-arrival tree at \(x\),
and every arrival uses the guarded child. An earlier visit to
\(x\) before reaching \(n\) would put the nonperiodic target
\(n\) on an orbit from \(x\) returning to \(x\). All connectors
have odd depth \(O(R)\).

The side-to-target gain equals \(9\,2^{-e-f}(3/2)^{L-1}\).
Thus each window contributes a raw gain \(\gg3^{-R}(3/2)^L
\asymp3^{-k}2^{-L}\). A window's side heights are comparable
with \(x'e^H(2/3)^L\) by the explicit affine side formula.
Summing over the disjoint windows gives total raw gain at the
mark at least

\[
  c\,R\,3^{-k}2^{-L}.
\]

Here \(c>0\) may depend on the two fixed classes, and the depth
bound is uniform over the supplied mark. The relative gain is
obtained by dividing by the observed gain to \(x\).
For one fixed observed segment and one fixed mark this gives
the same \(L2^{-L}\) order as the bounded-depth upper bound,
even for an inverse-prefix-free selection.
