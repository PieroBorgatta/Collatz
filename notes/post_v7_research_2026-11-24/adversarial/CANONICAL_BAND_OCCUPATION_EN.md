# Canonical inverse rays have a limiting band occupation law

24 November 2026. Fix a positive nonperiodic odd unit root and a fixed off-parent mark of positive canonical mass, or use its full predecessor mark. Under the canonical inverse ray, the number of visits to the actual high band \([X,RX)\) converges in total variation as \(X\to\infty\). The limiting visits are those of a positive-drift inverse log walk started at the high-exit height law. Its mean is \(\ln R/\ln(4/3)\). The limit identifies every bounded test of the occupation count.
[Integer trace on the complete high cut](../INTEGER_TRACE_DISTRIBUTION_EN.md) ·
[Actual relative late-height estimate](../../post_v7_research_2026-11-22_continuation/COMPARABLE_BAND_OPTIMUM_EN.md)

## The first high vertex and its finite continuation

Let \(y\) be the target and \(C\) be its canonical mass \(h(y)\) in the full mark or its off-parent mass \(h(y)-\omega(p)h(p)>0\) excluding parent \(p\). A canonical reverse edge from \(u\) to a positive odd unit \(v\) with \(U(v)=u\) has probability \(\omega(v)h(v)/h(u)\). In the off-parent case condition the first edge to avoid \(p\). The probability of the inverse prefix ending at \(v\) is then \(\Omega_y(v)h(v)/C\).

Along this ray let \(u_X\) be the first odd vertex at least \(X\) in the inverse direction. All vertices of the ray are distinct because \(y\) is nonperiodic. The cut is reached on every ray because only finitely many vertices lie below \(X\). Its probability weight on \(u\) is \(\Omega_y(u)h(u)/C\). A band visit can occur only at this cut vertex or after it in the inverse direction.

Put \(d=\ln(4/3)\) and let \(q(z)\) be the conditional probability that every later odd state after a homogeneous odd start of scaled height \(z\ge1\) has height below one. The raw cut test on a bounded height function \(\psi\) and a fixed ternary cylinder function \(a\), zero off units, gives
\[
 \frac1C\sum_{u\ {\rm in\ cut}}\Omega_y(u)\psi(u/X)a(u)
 \ \longrightarrow\
 \left(\int_1^\infty\psi(z)\frac{q(z)}{d}\,\frac{dz}{z}\right)
 \int_{\mathbb Z_3}a\,d\lambda_3 .
\]
Here use bounded continuous \(\psi\), or bands with finitely many fixed interval endpoints. The first-exit estimate controls the high tail and \(\int_1^\infty q(z)dz/z=d\).
[Full high-exit height integral](../../post_v7_research_2026-11-22_continuation/FIRST_EXIT_TRACE_LIMIT_EN.md)

For an inverse word \(w\) of fixed odd depth \(j\) and exponent total \(D(w)\), let \(v_w\) be its unit residual when it is legal, and put \(\Omega_w=3^j2^{-D(w)}\). The contribution of that continuation under the harmonic cut law is
\[
 \frac1C\sum_{u\ {\rm in\ cut}}\Omega_y(u)\psi(u/X)
                     \Omega_w h(v_w)\mathbf 1_{\{w\ {\rm legal\ unit}\}} .
\]
Replace \(h(v_w)\) by the finite local lower model \(h_m(v_w)=\alpha_*g_m(v_w)\). To control the nonnegative replacement gap, choose an exponent threshold \(E\) containing every exponent of \(w\). Sum gaps over all legal unit words of that same depth with exponents at most \(E\). The sum times \(\Omega_y(u)\) is bounded by the root's harmonic contribution minus the finite transport \(L_{j,E}h_m(u)\) from those words. On the full cut, the limiting deficit is
\[
 C\left[1-(1-2^{-E})^j\int h_m\,d\lambda_3\right].
\]
This follows from the raw cut test and the affine Haar factor \(3^{-j}\) for each word. Let \(m\to\infty\) and then \(E\to\infty\); the upper bound on the gap tends to zero. The finite approximation of the tested word itself has Haar contribution \(2^{-D(w)}\int h_m\,d\lambda_3\), tending to \(2^{-D(w)}\). Thus \((u_X/X,w)\) converges on every fixed word to independent height and valuation laws. The height \(Z\) has density \(q(z)dz/(d z)\), and the first \(j\) inverse valuations \(A_i\) are independent with \(\Pr(A_i=e)=2^{-e}\). Finite sets of words approximate the limiting distribution because these weights sum to one.

Write \(S_j=\sum_{i=1}^j(\ln3-A_i\ln2)\), with \(S_0=0\). For any fixed finite word the actual node heights following the cut, divided by \(X\), differ from \((u_X/X)\exp(-S_j)\) by bounded affine errors divided by \(X\). The limiting distribution of the starting height has no atoms, so finite-height band membership converges at every fixed set of clocks. These finite-dimensional limits also retain the fixed ternary observables by the same cut test.

## No late visits with appreciable probability

For each cut root \(u\), stop its continuation at the first band visit at inverse odd depth at least \(J\), omitting rays where no such visit occurs. These stopped words are prefix-free. Their sources \(v\) were in \([X,RX)\) and see \(u\ge X\) at a later actual forward shortcut clock of at least \(J\) before they reach \(y\). The union of stopped families therefore has raw gain with limiting upper bound \(O_R(y\Lambda\rho^J)\), where \(y\Lambda=2C/d\) in the fixed mark. Use the earlier relative late-height estimate.

For \(h(u)\le M\), every band vertex \(v\) in its group has
\[
 h(v)\le \frac{h(u)}{\Omega_u(v)}\le R e^{27} M,
\]
because \(\Omega_u(v)=u/[vP_u(v)]\ge e^{-27}/R\). Its harmonic contribution is bounded by this constant times its raw gain. Cut roots with \(h(u)>M\) cost at most their whole cut probability. The raw cut trace law with first moments gives a uniformly vanishing tail of that probability as \(M\to\infty\). In particular
\[
 \limsup_{X\to\infty}\Pr(\text{band visit at inverse depth at least }J
                           \text{ after }u_X)
 \ \le\ \tau(M)+O_R(M\rho^J),\qquad \tau(M)\longrightarrow0 .
\]
First choose \(M\) large and then \(J\) large. This proves tightness of the last visit clock under the canonical cut law.
[Actual finite correction bound](https://doi.org/10.5281/zenodo.24284425) ·
[Raw-cut uniform integrability](../INTEGER_TRACE_DISTRIBUTION_EN.md)

The limiting inverse log walk has positive drift, so its number of band visits
\[
 N_R=\#\{j\ge0:1\le Z\exp(-S_j)<R\}
\]
is finite almost surely. The finite-prefix law and the tightness just proved imply total-variation convergence of the actual number \(N_{X,R}\) to \(N_R\). Indeed the finite-prefix counts have finite state spaces with convergent atom probabilities, and the probability of changing them by adding the remaining suffix tends to zero for both laws. For the limiting distribution \(\Pr(N_R\ge k)\ll_R\rho_{\rm g}^{k-1}\), where \(\rho_{\rm g}=\sqrt3/(2\sqrt2-1)<1\), by the union bound over \(j\ge k-1\) and \(\mathbb E e^{S_j/2}=\rho_{\rm g}^j\).

## Exact model mean and the remaining moment issue

A forward log walk starting at any \(t\ge0\) has one last nonnegative visit, by negative drift. Its probability of that visit occurring at time \(j\), conditionally on the log path through that time, is \(\mathbf1_{\{t+S_j\ge0\}}q(e^{t+S_j})\). Hence
\[
 \sum_{j\ge0}\mathbb E[
       \mathbf1_{\{t+S_j\ge0\}}q(e^{t+S_j})]=1 .
\]
Integrate over \(0\le t<\ln R\) and substitute \(s=t+S_j\) in each term. Tonelli gives exactly \(d\,\mathbb E N_R=\ln R\).

There is an exact finite-scale occupation identity
\[
 C\,\mathbb E N_{X,R}
   =\sum_{\substack{v\ {\rm in\ mark}\\X\le v<RX\\v\ {\rm odd\ unit}}}
                  \Omega_y(v)h(v),
\]
obtained by summing the actual canonical visit probabilities. Bounded truncations of the occupation count converge, giving the corresponding lower limit \(C\ln R/d\) for this reciprocal trace moment. Equality of the untruncated means would require uniform integrability of \(N_{X,R}\).

A deterministic bound isolates the only roots where large occupation is possible. At each visited band vertex \(v\), among allowable exponents from 1 through 6 there are two giving unit parents. Legality uses the parity of the exponent modulo three, and exactly one of the three exponents of that parity produces a nonunit modulo nine. Choose a unit parent other than the actual ray continuation. These chosen side parents at different positions along the ray are prefix-free from \(u_X\). Each consumes trace at least
\[
 \Omega_{u_X}(v)\,(3/64)\,\alpha_*
     \ \ge\ (3/64)\,\alpha_* e^{-27}/R.
\]
Expanding the harmonic budget at \(u_X\) consequently proves
\[
 N_{X,R}\le \frac{64R e^{27}}{3\alpha_*}\,h(u_X).
\]
Thus the bounded-root portion of the occupation is uniformly bounded. The limiting trace law at the harmonic cut is size-biased; its first moment need not be finite, since the stationary density fails to be square-integrable. The displayed deterministic bound and tightness in probability do not settle the contribution of rare high-trace roots to the untruncated occupation mean.
[El Jaouhari, stationary density regularity](https://doi.org/10.5281/zenodo.23377671)

## Finite-band meaning under natural source sampling

At any fixed \(X,R\), the law of \(N_{X,R}\) has an equivalent direct description on large actual sources. Sample odd marked starts in \([Y,2Y)\) with weight proportional to \(1/P_y(v)\), and count their band visits before the first \(y\). As \(Y\to\infty\), the count law converges to the canonical-ray law at this fixed band.

For a fixed marked unit vertex \(u\) in the band, the set of sources whose first-arrival path visits \(u\) is its predecessor set. Its correction weight factors into \(1/P_u(v)\) times \(1/P_y(u)\). Thus its limiting conditional mass is
\[
 \frac{\beta_u/P_y(u)}{\Lambda}
  =\frac{\Omega_y(u)h(u)}{C},
\]
using the nonperiodic canonical formula for \(u\). Intersections of multiple visit events are empty for incomparable vertices. For a chain they reduce to the event of its furthest inverse vertex. This is the same intersection law as for the canonical ray. The finite number of possible band vertices then gives convergence of the full count law by inclusion and exclusion. Odd nonunit starts are harmless here: any source large enough to reach a fixed band vertex at positive odd depth has only unit odd states after its first departure.

In the limiting model the same last-high reversal also gives the usual Green moments. The expected occupation from the law of \(Z\), restricted to log heights in \([0,t)\), is Lebesgue measure divided by \(d\), by integrating the last-high identity over measurable subsets. From an occupied state \(s\) the future inverse increments are independent of that past. In particular
\[
 \mathbb E[N_R(N_R-1)]=\frac2d
              \sum_{j\ge1}\mathbb E\bigl[(\ln R-|S_j|)_+\bigr],
\]
by integrating the length of overlap between \([0,\ln R)\) and its translate. This is the same model moment formula as the microscopic occupation analysis of Weaver. His actual-source results concern natural typical trajectories before a moving low passage and establish truncated moment limits. The proof above uses a fixed marked terminal target and its canonical harmonic extension, and identifies the exact law at each finite band from the large-source density. The untruncated moment issue remains the one stated above.
[Weaver, Paper 18 v1, Parts A–C](https://rstation.ai/problems/collatz/papers/18)
