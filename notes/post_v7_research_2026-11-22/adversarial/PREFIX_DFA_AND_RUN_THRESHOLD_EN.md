# Review of the prefix automaton bound and its sharp probability threshold

22 November 2026. A paper argument and finite exact checks complement the
moving-target source-band theorem. The threshold below is for fair-bit
prefix counts. Its sharpness concerns this combinatorial test.

## Transient live states

In a complete binary DFA, a state is live if some suffix from it is
accepted. A dead state has only dead successors. Only states reachable
from the initial state count below. If there are \(m\) live states and
there is no closed live strongly connected component in the full graph,
each live state has a simple path to a dead state of length at most
\(m\). Otherwise the finite reachable subgraph from that live state
would have a closed live component.

At each live state choose one bit that decreases its shortest distance
to death by one. Label that bit \(0\) and the other bit \(1\) at that
state. Use any fixed permutation of the two labels at dead states.
Relabeling the input online this way is a bijection of the
length-\(L\) binary words. In reverse, the automaton state is known
from the already recovered original prefix, so the next relabeled bit
determines the next original bit. If a word terminates live, it has
remained live throughout and its relabeling cannot contain \(0^m\).
Thus its fair fraction is at most \(p_L(m)\), the probability of
avoiding \(m\) consecutive zeros in \(L\) fair bits. The transient
automaton counting the current trailing zeros of a \(0^m\)-avoiding
word has \(m\) live states and attains that bound. With an initially
dead state the survival fraction is zero.

If some reachable live component is closed, then following one fixed
entrance word makes every continuation live. This yields a positive
lower fraction for a fixed automaton from that length onward. The
lower fraction can depend on the automaton when the automata change
with the source band. A regular restriction on full words alone is
insufficient. For example, a parity constraint on total word length
can permit every prefix to extend to a full accepted word.

The local obstruction uses the union of source parity prefixes across
all selected targets in each band. Restriction to actual positive odd
unit sources can only reduce the unconditional fraction of surviving
words. For the extremizing no-run DFA, additionally requiring the
first bit to be odd changes the unconditional probability to
\(p_{L-1}(m)/2\) for \(L\ge1\), which has the same summability threshold.

## Exact run rate

For \(m\ge1\), \(p_L(m)=1\) for \(L<m\) and \(p_m(m)=1-2^{-m}\).
For \(L>m\) a word that first fails at its last position ends with
\(10^m\) just after a surviving prefix of length \(L-m-1\).
The preceding \(1\) is necessary, since otherwise the preceding
position would already complete a run. It is sufficient to separate
the terminal run from every earlier run. Hence
\[
 p_L(m)=p_{L-1}(m)-2^{-m-1}p_{L-m-1}(m).
\]
This counts each first failure once, including overlapping
occurrences of the forbidden factor in the unrestricted bit string.
With \(a_m=2^{-m-1}\), monotonicity gives the mature hazard bound
\[
 a_m\ \le\
 1-\frac{p_L(m)}{p_{L-1}(m)}
 \ \le\ a_m(1-2a_m)^{-m}\qquad(L>m).
\]
For the upper bound, first induct on \(L\) to prove all ratios are
at least \(1-2a_m\). This holds through \(L=m\).
In the mature recurrence the quotient
\(p_{L-m-1}/p_{L-1}\) is at most \((1-2a_m)^{-m}\), by the
\(m\) earlier ratio bounds. Bernoulli's inequality gives
\((1-2^{-m})^m\ge1-m2^{-m}\ge1/2\), which closes the induction.
The all-one word guarantees every denominator is positive.

In particular \(p_L(m)\le e^{1/4}\exp(-La_m)\) for all \(L\ge0\).
For \(L\ge m\), multiply the upper ratio bound \(1-a_m\) after
time \(m\) and use \(ma_m\le1/4\). For \(L<m\) the right side is at
least one. As \(m\to\infty\), the two hazard bounds and
\(-\log(1-z)=z+O(z^2)\) give the uniform estimate
\[
 -\log p_L(m)=La_m+O(ma_m+Lma_m^2)\qquad(L\ge m).
\]
The estimate is from the exact first-failure recurrence. It
does not replace overlapping zero windows by independent tests.

## A sharp summability threshold after dyadic rounding

Fix an integer \(d\ge1\), \(L_M=\lfloor M/d\rfloor\), a positive real
\(\alpha\), and any real \(\beta\). For sufficiently large source-band
indices \(M\), set
\[
 B(M)=\alpha\log M+\beta\log\log M,\qquad
 m_M=\left\lfloor\log_2\frac{M}{2d\,B(M)}\right\rfloor .
\]
All unbased logarithms denote natural logarithms. The quantities
\(B(M)\) and \(m_M\) are eventually positive. Then
\[
 \sum_M p_{L_M}(m_M)<\infty
 \quad\Longleftrightarrow\quad
 \alpha>1\ \ \text{or}\ \ (\alpha=1\ \text{and}\ \beta>0).
\]
In the convergent cases this is a sufficient prefix-envelope
criterion for any band-dependent transient DFA with at most \(m_M\)
reachable live states. In the divergent cases the supremal fair
prefix test for that size fails. This does not construct a
nonsummable family of actual arrivals.

To prove the equivalence, let \(x_k\) be the unique large real
solution of \(x_k=2d\,2^k B(x_k)\), and let \(M_k=\lceil x_k\rceil\).
Existence and uniqueness for large \(k\) follow because \(x/B(x)\)
is continuous, eventually strictly increasing and tends to infinity.
Indeed \(B(x)-xB'(x)>0\) eventually. Taking logarithms in the defining
equation gives
\[
 \log x_k=k\log2+\log(2dB(x_k))=k\log2+O(\log\log x_k).
\]
Consequently \(\log x_k\sim k\log2\), and the defining equation now
gives \(x_k\sim 2d\alpha(\log2)\,k2^k\).
The band \(M_k\le M<M_{k+1}\) is exactly the one with \(m_M=k\),
and \(M_{k+1}-M_k\sim x_k\).

Throughout this band, \(L_M=\Theta(k2^k)\). All the preceding
run-rate errors are \(O(k^2 2^{-k})=o(1)\), uniformly in \(M\).
Replacing \(L_M\) by \(M/d\) adds only \(O(2^{-k})\).
Set \(\lambda_k=1/(d\,2^{k+1})\). The sum over the band is therefore
\[
 \begin{aligned}
 \sum_{M=M_k}^{M_{k+1}-1}p_{L_M}(k)
 &\sim \sum_{M=M_k}^{M_{k+1}-1} e^{-\lambda_k M}\\
 &=e^{-\lambda_k M_k}
   \frac{1-e^{-\lambda_k(M_{k+1}-M_k)}}{1-e^{-\lambda_k}}\\
 &\sim d\,2^{k+1}x_k^{-\alpha}(\log x_k)^{-\beta}.
 \end{aligned}
\]
The last step uses \(\lambda_k(M_{k+1}-M_k)\to\infty\)
and \(\lambda_k M_k=B(x_k)+O(2^{-k})\).
By the estimate on \(x_k\), this band mass is asymptotic to a
positive constant times \(2^{(1-\alpha)k}k^{-\alpha-\beta}\).
The resulting geometric or power series gives the equivalence.
For the simple cap \(\lfloor\log_2(M/(A\log M))\rfloor\) this
means \(A>2d\), with divergence of the worst prefix test at
\(A=2d\). At the leading threshold \(2d\), any positive
\(\beta\log\log M\) in the denominator's logarithmic argument
restores summability.

The finite second-moment shallow estimate in the main research note
permits using the full \(L_M=M\) bits on the deep complement. In
that application \(d=1\), and the sharp leading denominator
coefficient for the worst fair prefix test is \(2\).

## Checks and scope

An independent integer dynamic programme exhausted the reachable
transient binary transition tables with one, two, three and four
live states and one aggregated dead sink. The respective passing
table counts were 3, 31, 1096 and 81258. Every survival count through
length 16 was at most the corresponding run-avoidance count.
A separate exact rational recurrence replay checked 15856 mature
ratios using run lengths 1 through 32 and word lengths through 512.
The all-length proof is the relabeling and first-failure argument
above. The finite checks do not test the Collatz arrival conditions.

Classical finite-state absorption and run probabilities underlie this
argument. The follow-up search found general spectral and regular-language
density results, including the treatment of densities of fixed finite
automata by Bodirsky, Gärtner, von Oertzen and Schwinghammer, with no exact
adaptive relabeling comparison or growing-state summability threshold
in the consulted portions. This search supplies no worldwide priority
claim. The Collatz deduction uses only the earlier dyadic source-band
bound and actual first-arrival and last-parent premises.
[Regular-language densities](https://www.lix.polytechnique.fr/~bodirsky/publications/Pregdens.pdf)
