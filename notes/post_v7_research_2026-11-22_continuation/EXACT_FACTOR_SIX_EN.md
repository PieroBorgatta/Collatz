# The exact factor-six height band for synchronized arrivals

22 November 2026. The full central set of integer ordinary
arrival clocks is available in the half-open band \([X,6X)\).
The finite construction pays no extra factor in the count
at this boundary. Two admissible bridges to each verified
anchor give separated inward corrections. The analytic
input is the bounded-real fixed-total atom floor. A uniform
packing argument gives the complementary obstruction for
every fixed smaller dilation.
[Fixed-total atom input and programmed prefixes](FINITE_ENTRY_AMPLIFICATION_EN.md) ·
[Exact clock construction](adversarial/FINITE_SYNCHRONIZED_ANCHORS_EN.md) ·
[Sharp smaller-band obstruction](adversarial/SHARP_COMMON_CLOCK_HEIGHT_RATIO_EN.md)

## Statement and sufficient scales

Let \(y\) be nonperiodic and odd and let \(p\) be its
specified observed odd parent. Take a finite nonempty set
\(\mathcal A\) of unit anchors \(a\le B\), \(B\ge\max(y,2)\),
with verified off-parent paths to \(y\). Write \(h_a\) for
the suffix ordinary clock and \(s=|\mathcal A|/B\). The
anchor \(a=y\) is permitted with zero suffix clock. Set
\[
 d=\ln(4/3),\quad g=\log_2 3,\quad \mu=3/d,\quad
 H^\sharp=\max_{a\in\mathcal A}
   \left| h_a-\log_2 a-(\mu-1/\ln2)\ln B\right|.
\]
There are absolute constants \(c,C,P,w>0\) such that, for
each dyadic \(X=2^M\) with
\[
 X\ge C B^P,\qquad \ln X\ge C(1+H^\sharp)^2,
\]
and every integer \(t\) with \(|t-\mu\ln X|\le w\sqrt{\ln X}\),
at least \(c sX/\sqrt{\ln X}\) odd unit starts in \([X,6X)\)
have an actual first hit at \(y\) at ordinary clock \(t\),
off the specified parent. They are in the actual first odd
inverse exit layer at height \(X\). Their ordinary peak
through arrival is at most \(18X\). Distinct supplied \(t\)
give disjoint start sets.

If all anchors satisfy \(a\asymp B\), the measured clock
deviation can equivalently be taken to be
\(\max |h_a-\mu\ln B|\), up to an absolute additive constant.
Central lower-octave suffixes then cost only a fixed
polynomial power of \(B\).

## Two bridges and one exact height band

Let \(F\ge1\) be the absolute real-offset bound from the atom
input. For each anchor choose a short bridge and a long
bridge \(r_j=(2^{E_j}a-1)/3\), \(j=\mathrm{s},\mathrm{l}\),
both odd units and different from \(p\). Choose
\(r_{\mathrm{s}}>16FB+F\) and
\(r_{\mathrm{l}}>(64F+64)r_{\mathrm{s}}\).
Both bridges are of order \(B\) with uniform constants.
Indeed, every six consecutive positive exponents includes
two admissible unit predecessors, so one can take a bounded
overshoot after either threshold while avoiding \(p\).
In particular \(E_j=\log_2(B/a)+O(1)\).
Each bridge supplies one odd departure and \(E_j\) even
departures in the ordinary clock to the anchor.
Put \(q_j=E_j+1+h_a\) and \(\delta=(3r_{\mathrm{s}}+1)^{-1}\).

For a specified clock \(t\), set
\[
 H_n=\frac{a\,2^{t-h_a}}{6^{n+1}},\qquad
 R_{j,n}=\frac{r_j 2^{t-q_j}}{6^n}
        =H_n\left(1-\frac1{3r_j+1}\right).
\]
Here \(n\) counts the odd departures up to \(r_j\), before
its edge to \(a\). Let \(n_*\) be the unique integer with
\(H_{n_*}\in[X,6X)\). If \(H_{n_*}\ge X/(1-\delta)\),
choose the long bridge and \(n=n_*\). Otherwise choose the
short bridge and \(n=n_*-1\).
This choice depends only on \(a,t,X\).

Use the common prefix length
\(K=\lfloor\kappa \ln(X/B)/d\rfloor\) with small absolute
\(\kappa\). A programmed prefix with \(m\) odd departures
and affine numerator \(C_0\), followed by a fixed-total
inverse word of length \(k=n-m\), exponent total
\(D=t-q_j-K-n\), and real offset \(\beta\in[0,F]\), gives
\[
 v=H_n\left(1-\frac1{3r_j+1}\right)(1-\beta/r_j)
           -I,\qquad I=C_0/3^m\in[0,3^K].
\]
The ternary residue choice in the earlier construction
makes \(v\) an actual positive odd unit with the programmed
prefix. Positivity also follows from the following bounds.

In the long case the relative loss from \(H_n\) is at most
\[
 \frac1{3r_{\mathrm{l}}+1}+\frac F{r_{\mathrm{l}}}
           +\frac{3^K}{X}\le \frac{\delta}{2}.
\]
The elementary cutoff holds on increasing \(P,C\) and
taking \(\kappa\) small, since \(\delta\asymp B^{-1}\).
It follows that \(v\ge X\) and \(v\le H_n<6X\).
In the short case \(H_n=6H_{n_*}\ge6X\) and
\(H_n(1-\delta)<6X\), so \(v<6X\). The upper bound on
the relative loss is \(\delta+F/r_{\mathrm{s}}+3^K/X<1/4\),
so \(v>X\). Equality at the selection threshold goes to
the long case. This covers the seam without assumptions
on the phase of \(t\).

## Count, exact clock, and actual high exits

In either case both \(H_n/X\) and \(R_{j,n}/X\) belong
to a fixed compact subinterval of \((0,\infty)\). Thus
\[
 D+K=\log_2(X/r_j)+gn+O(1),\qquad
 n=\frac{\ln(X/r_j)}d+
  \frac{t-q_j-\mu\ln(X/r_j)+O(1)}{1+g}.
\]
The centered clock shift satisfies
\[
 t-q_j-\mu\ln(X/r_j)
 = t-\mu\ln X-
    \bigl[h_a-\log_2 a-(\mu-1/\ln2)\ln B\bigr]+O(1).
\]
This equality uses \(r_j\asymp B\) and the displayed
formula for \(E_j\). Choose \(w\) small and \(C\) large to
make the central row deviation a small fixed multiple of
\(\sqrt{\ln X}\). As in the earlier construction, retain a
fixed positive fraction of length-\(K\) prefixes with
\(|2m-K|\le a_0\sqrt{\ln(X/B)/d}\), with first bits
\(1\,0^{e_0-1}\) and with \(F_i<1/128\) for
\(e_0\le i\le K\), where \(e_0=16\) suffices.
Here \(F_i=3^{O_i}/2^i\) and \(O_i\) counts the ones in
the first \(i\) bits. The fixed prefix is paid once.
Starting after those bits, the multiplicative parity
martingale starts at \(3/2^{e_0}\), so the fair failure
probability of this prefix bound is at most
\(128\cdot 3/2^{e_0}\). The fixed balance shift and the
remaining fair variance are absorbed by a small \(\kappa\).

With central \(n\), the identity
\[
 D-2k=(2-g)\bigl(\ln(X/r_j)/d-n\bigr)+(2m-K)+O(1)
\]
gives \(|D-2k|\le\sqrt{k}\), and \(m+1\le\delta_0 k\)
for the atom input's ternary precision constant \(\delta_0\).
Its lower count per prefix is
\[
 c_1\frac{2^D}{3^{k+m+1}\sqrt{k}}
   =c_1\frac{R_{j,n}}{3r_j2^K\sqrt{k}}
   \gg \frac{X}{B2^K\sqrt{\ln X}}.
\]
The bounded offsets and \(r_j>3FB+F\) ensure all prior
base odd states exceed \(B\); the prefix stays above \(B\)
since \(v2^{-K}>B\). Therefore the first odd entry is at
the named anchor. The ordinary clock is precisely
\(D+K+n+q_j=t\). If \(a=y\), the last odd parent is the
chosen bridge \(r_j\ne p\). Otherwise the verified suffix
supplies the guard. A visit to \(p>B\) before the first
entry could only occur one odd step before \(y\), so it
would require \(a=y\) and \(r_j=p\). Sum the disjoint
prefixes and anchors.

The true path screen is applied over the three covering
aligned dyadic octaves \([X,2X),[2X,4X),[4X,8X)\).
The parity exceptions beyond \(K\) and the power-cutoff
exceptions have total count \(O(X^{1-c_2})\) for a fixed
\(c_2>0\). This is as small a multiple of
\(s X/\sqrt{\ln X}\) as needed after increasing \(P,C\),
since \(s\ge 1/B\). In the first high block the correction
is at most two, so its shortcut states after \(e_0\)
are below \(2\cdot6X/128<X\). The first \(e_0-1\)
noninitial shortcut states are even by the fixed word.
Subsequent blocks start at rank at most \(0.9(M+2)\)
and the power-cutoff envelope bounds their states by
\(o(X)\). The post-witness interval has the same \(o(X)\)
bound because \(t\le\mu\ln v+O(\sqrt{\ln v})\).
All subsequent odd states through the target are below
\(X\). The ordinary image of the initial source is at
most \(18X\), and all later odd images are below \(3X+1\).
Thus the retained starts are first odd inverse exits with
the stated peak.
[Power-cutoff proof](POWER_CUTOFF_PEAK_EN.md)

## Common clocks with complete-band masks

For a finite collection of targets take a common \(X\)
above all finite bounds. For each target \(j\) and each of
the \(\gg\sqrt{\ln X}\) central integer clocks, choose the
same-size floor of at least \(c s_j X/\sqrt{\ln X}\) starts.
These selected sets at different clocks for the same
target are disjoint by the first-hit clock. If a mask
forbids at most \(\eta_j X\) starts in \([X,6X)\) at
target \(j\), its total losses summed over clocks are at
most \(\eta_j X\). The number of clocks losing half the
floor for some target is accordingly at most
\(C\sqrt{\ln X}\sum_j\eta_j/s_j\).
If the sum is sufficiently small, a common exact clock
keeps a fixed fraction of every floor. In particular
arbitrarily slowly vanishing mask fractions are allowed
for a fixed finite segment as \(X\) increases.
[Lean formalization of the finite selection inequality](verification/FiniteClockSelection.lean)
