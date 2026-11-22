# A power cutoff with a power-small exceptional fraction

22 November 2026. This adapts the high-rank portion of Shaik's
descent proof to a fixed finite number of power-scale cutoffs.
The conclusion controls the physical peak through any supplied
arrival with the indicated ordinary time budget. It avoids a
polylogarithmic terminal cutoff and the later small-rank argument.
[Shaik, equations (3.8)–(3.9), Lemmas 4.1–4.2 and 5.1, and Section 6](https://shaikidris.github.io/polylog/paper/)

Write \(Y=2^M\), \(I_m=[2^m,2^{m+1})\cap\mathbb N\),
\(a_0=\log_2(3)/2\), \(g=1-a_0\), and \(d=\ln(4/3)\).
There are absolute \(c,C>0\) and sets \(B_M\subset I_M\)
with \(|B_M|/Y\le C Y^{-c}\) with the following property.
Fix an absolute constant \(L\). For all sufficiently large
\(M\), any \(v\in I_M\setminus B_M\) with an actual
ordinary trajectory segment of length
\[
 \tau\le (3/d)\ln v+L\sqrt{\ln v}
\]
admits the following peak control. If its first \(M\)
shortcut prefixes satisfy
\[
 F_j=3^{O_j}/2^j\le R/4\quad(0\le j\le M),
 \qquad
 F_j<1/16\quad(J_*\le j\le M),
\]
then the ordinary segment through time \(\tau\) stays below
\(2RY\) and all its states after \(2J_*+2\) ordinary
departures are below \(Y\). Here \(O_j\) counts odd shortcut
departures and \(R\ge16,J_*\ge1\) are arbitrary fixed
constants. The exceptional set is independent of the target,
the segment, and these two first-prefix tests.

## High-rank path

Fix \(r=9/10\), \(\varepsilon=1/10000\), and take fifty
blocks. For a value \(v_i\in I_{m_i}\) use the first
shortcut entry into \([1,2^{q_i}]\) where
\(q_i=\lfloor r m_i\rfloor\). Continue from the landing in
\(I_{q_i-1}\), declaring failure at the upper endpoint
\(2^{q_i}\) in a block that has a successor. Thus on
success \(m_0=M\), \(m_{i+1}=q_i-1\), and the thresholds
are strictly decreasing. The terminal rank \(q=q_{49}\)
satisfies \(q=r^{50}M+O(1)\). The exact inequalities
\(1/200<r^{50}<1/100\) give, for all sufficiently large
\(M\), \(M/250<q<M/100\).

At block start require Shaik's envelope
\[
  \rho^j v_i^{1-\varepsilon}\le T^j(v_i)
       \le \rho^j v_i^{1+\varepsilon}\quad(0\le j\le m_i),
 \qquad \rho=\sqrt{3}/2=2^{-g}.
\]
Its failure proportion in \(I_{m_i}\) is
\(O(e^{-c_\varepsilon m_i})\), by the exact parity band
count and the quadratic prefix-deviation estimate (3.9).
This estimate is elementary. A fair uniform bound on
\(\max_{j\le m_i}|O_j-j/2|\) of size
\(\varepsilon m_i/(4\log_2 3)\) leaves slack in both
homogeneous exponents. The additive affine term is
\(O(2^{\varepsilon m_i/2})\) by summing a geometric
series of suffix multipliers, and fits the upper slack.
A union of fair binomial tails already gives an
exponentially small failure fraction for this fixed
tolerance.

The envelope guarantees a crossing in \(h_i\le m_i\),
since \(a_0+\varepsilon<r\). The crossing is even, so
the landing lies in \((2^{q_i-1},2^{q_i}]\).
At this first crossing the bound on \(h_i\) sharpens to
\[
 |g h_i-(m_i-q_i)|\le\varepsilon(m_i+1)+2 .
\]
It follows by comparing both envelope inequalities with
the two endpoints of the landing band.

At any intermediate stage the cumulative path to its
threshold \(Z=2^{q_i}\) is the direct first passage from
the original start, because the thresholds decrease.
It lasts at most \(\sum m_i\le10M\). For a fixed
landing \(z\in(Z/2,Z]\) and clock \(h\le10M\), the
starting value with \(s\) odd departures is
\[
 v=\frac{2^h z}{3^s}
       \prod_{j<h:\ T^j(v)\ {\rm odd}}
       (1-1/(2T^{j+1}(v))).
\]
Every odd factor has following state above \(Z\), so the
product lies in \([1-5M/Z,1]\). For large \(M\) it is
greater than \(2/3\). Different possible \(s\) have ideal
starting scales separated by powers of three and cannot
both produce starts in \([Y,2Y)\). At the one possible
\(s\), the interval for \(v\) has integer count
\(O(1+MY/Z)\). Summing over \(h\) and a set \(B\) of
bad landings gives \(O(M^2Y|B|/Z)\), since \(Z<Y\).

The endpoint failure caps and the failed envelope at an
intermediate landing have fraction in \(Z\) bounded by
\(Z^{-1}+O(e^{-c_\varepsilon(q_i-1)})\). The starting
envelope also has exponential exceptional fraction.
All the \(q_i\) exceed \(M/250\) for large \(M\), and
there are fifty blocks. A union bound with the direct
passage count gives \(|B_M|/Y=O(Y^{-c})\).
This argument uses actual first-passage preimages.

## Clock and peak after entering the final power cutoff

Let \(h=\sum h_i\) on the successful chain, let \(s\)
be its total odd count, and let \(z\) be the final landing
in \((2^{q-1},2^q]\). The ranks telescope and the individual
clock inequalities give
\[
 |g h-(M-q)|\le10\varepsilon M+O(1).
\]
The forward affine identity and the reciprocal correction
estimate at the final first passage give
\((\log_2 3)s=h-(M-q)+O(1)\).
In particular \(s-h/2=(g h-(M-q))/\log_2 3+O(1)\).
Thus the ordinary clock \(h+s\) satisfies
\[
 h+s=\frac{3}{2g}(M-q)
 +\left(\frac{3}{2g}+\frac1{\log_2 3}\right)
                  (g h-(M-q))+O(1).
\]
Here \(g>1/5\), \(\log_2 3>1\), and
\((3/d)\ln v=(3/(2g))\log_2 v\).
With \(q<M/100\) the witness occurs at ordinary time at
least \((3/d)\ln v-0.09M\) for large \(M\).

The first block, through its high crossing, uses a
correction at most two. The tested \(F_j\) give shortcut
heights at most \(Rv/2\) there, and at most \(v/8<Y/4\)
for its times at or after \(J_*\). An intermediate
ordinary odd-step image is twice the next shortcut state.
This gives the first-block peak and the stated late bound.
All subsequent blocks start with rank at most \(rM\);
their envelope and \(r(1+\varepsilon)<1\) keep even
their ordinary states below \(Y\).

If \(\tau\) exceeds the witness clock, at most \(M/8\)
ordinary steps remain for large \(M\) by the time hypothesis.
Starting from \(z\le 2^{M/100}\), the factor-four elementary
growth bound keeps that interval below \(2^{(1/100+1/4)M}<Y\).
If \(\tau\) is earlier, the already controlled path contains
the whole segment. This proves the two peak conclusions.
