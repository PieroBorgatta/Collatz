# An explicit unconditional prefix code for periodic-piece descriptions

17 November 2026. Paper construction supporting
`B_CODE_LENGTH_MASS_BARRIER_EN.md`. The coding ingredients are classical;
the point is to charge every input, especially the source band, before
applying that note's critical Kraft bound. No running-time restriction or
new Lean declaration is claimed for the encoder itself.

## Integer codes and dictionary data

For a positive integer `n`, let `gamma(n)` be its Elias gamma code:
`floor(log2(n))` zeros followed by the ordinary binary expansion of `n`.
It is prefix-free, nonempty, and has length

`g(n)=2*floor(log2(n))+1`.

Fix an ordered finite dictionary `D=(q_1,...,q_m)` of nonempty words of
positive exponents, with `m=|D|`. Its literal prefix description is:

`gamma(m+1)`;
for each dictionary word, `gamma(length(q_i))`, followed by the gamma code
of each exponent in that word.

The dictionary header length is exactly

`a_D=g(m+1)+sum_i [g(length(q_i))+sum_(a in q_i) g(a)]`.

This header is itself prefix-free: its first number determines the number
of words, and each subsequent word length determines the number of
exponent codes. Empty dictionaries are allowed by the first `m+1` code;
dictionary words themselves remain nonempty. If a set rather than a list
is given, fix a canonical ordering. Its description cost is not free.

Compute `c_D>=2` deterministically from the dictionary so that

`2^c_D >= |2^A(q)-3^length(q)|+C(q)` for every `q in D`.

For an empty dictionary use `c_D=2`. For example choose the least such
integer at least two. All these are finite integer computations from the
literal dictionary. No arbitrary source-dependent constant is supplied to
the decoder without being described.

## The full code and its exact length

For integers `M>=0`, `s>=1`, put

`b_M=ceil(log2(M+1+c_D))`,

`r_D=ceil(log2(m+1))`.

The code consists of the dictionary header, `gamma(M+1)`, `gamma(s)`,
then exactly `s` piece records. At position `i=0,...,s-1`, write:

- `r_D` bits selecting free-letter type zero or a dictionary word;
- exactly `b_M+i` bits for a positive parameter minus one.

A free-letter parameter is its exponent. A dictionary parameter is its
positive repetition count. Since subtraction by one is used, the field
represents all positive parameters through `2^(b_M+i)`, including that
upper endpoint. Unused type values are rejected. If `m=0`, `r_D=0` and
the type field is empty; the only type is the free letter.

The complete record length is exactly

`L_enc(D,M,s)=a_D+g(M+1)+g(s)`
`                 +s*(b_M+r_D)+s*(s-1)/2`.          (1)

The decoder reconstructs the full exponent word. The integer `M` is a
budget index inside the code, not a free side input and not an instruction
to inspect a source or target. There is no dependence on a target, observed
index, actual source, oracle or hidden lookup table.

## Prefix-freeness and one code per full word

All dictionary, `M` and `s` headers are prefix-free. Once those values are
read, the complete body length is determined. Two bodies with the same
headers have equal lengths, so neither complete code can be a strict
prefix of another. Invalid records may be discarded, preserving prefix
freedom. This proves prefix-freeness over all dictionaries, all `M`, all
`s` and all valid piece records simultaneously.

Several records can output the same full word. Choose a shortest record
for each output, breaking ties by a fixed binary ordering. These chosen
codes are a subset of the prefix-free record set and remain prefix-free.
No one code can describe two different words, since decoding is
unambiguous. Every nonempty exponent word has a code: use its letters as
free pieces and choose a budget index large enough to fit them.

Thus this defines one **unconditional** prefix code for all nonempty
positive-exponent words. Write `L(w)` for its chosen code length. Any
particular record for `w` proves `L(w)<=L_enc`.
A shortest-record search need not be efficient; efficiency is irrelevant
to the finite Kraft inequality. The decoder and valid-record test are
explicit, rather than an uncharged dictionary selected anew at each target.

## Why actual nonreturning pieces have a cheap record

Let an actual first-arrival word start from source band
`M=floor(log2(v))`, and suppose it has a description with `s` allowed
periodic/free-letter pieces. The semantic periodic-piece clock in
`A_PERIODIC_PIECE_CLOCK_EN.md`, followed by the shifted-height inequality,
proves that the positive parameter at position `i` is at most

`2^i*(M+1+c_D)`.

The global first-arrival assumption excludes the zero-residual cycle
case for every piece. It is not replaced by an assumption that all
positive cycles are absent. The parameter bound is at most
`2^(b_M+i)`, so the record with the **actual source band** `M` is valid.
Consequently

`L(w)<=a_D+g(M+1)+g(s)+s*(b_M+r_D)+s*(s-1)/2`.   (2)

The same bound applies to any actual description for which its individual
periodic pieces are known not to return; first arrival is a convenient
sufficient semantic guard. For arbitrary cyclic descriptions the clock
may fail, and this cheap-record conclusion must not be assumed. The
unconditional code itself still exists for all words by using a larger
budget index, but that larger index need not satisfy a source-band cap.

## Growing budgets and the critical mass theorem

For fixed finite `D`, (2) gives

`L(w)<=s*(s-1)/2+s*log2(M+1)+O_D(s+log(M+1)+log(s+1))`.

In particular, for `s<=kappa*sqrt(M)`,

`L(w)<=(kappa^2/2+o(1))*M`.

Fix a shallow denominator `d` and put `p=d+1`. If
`kappa^2/2<1/p`, there is a source-band threshold `M0`, depending on the
fixed data, after which `L(w)<=M/p`. The source band and dictionary
headers have been included before this comparison; neither was free.
The critical prefix-code theorem then pays the deep mass of these
large-source words with

`((p+4)/2)*b*exp(27)`.

For `d=23` this is `14*b*exp(27)`; for the stronger paper `/13` interface
it is `9*b*exp(27)`. The shallow part has its separate occupation bound.
The earlier `/14` interface gives coefficient `19/2`; no integer-rounding
improvement of that constant is implied.

This recovers the square-root periodic-piece restriction through an
explicit unconditional code, rather than only a per-band counting bound.
For the stronger `/13` interface it allows, for example,
`s<=sqrt(M)/3`, since `1/18<1/14`. These are sufficient thresholds,
not optimality assertions. At equality of the leading rates the headers
and other lower-order terms cannot be suppressed; no conclusion at that
critical equality follows from this calculation alone.

### Two different treatments of small-source exceptions

If no complexity condition at all is imposed below `M0`, retain the
original first-arrival/different-last-parent guards and use global source
multiplicity at most two to pay that finite source pool. The threshold is
fixed before selecting catalogues. One cannot discard these guards merely
because the large-source coded estimate has none: unrestricted observed
prefix words from the fixed source `b` would each have relative gain one.

If instead a finite piece cap `s(M)` is specified for **every** source
band, including the finitely many small bands, take the maximum finite
head excess of (1) above `M/p`, and call its nonnegative integer ceiling
`c_head`. For the large bands the excess is nonpositive. Then all selected
words satisfy

`L(w)<=M/p+c_head`.

The unconditional coded mass theorem applies directly, with deep constant
`((p+4)/2)*2^c_head`, and no different-parent guard or source-injectivity
argument. First arrival is still used to obtain the cheap parameter
records; the coded theorem itself only needs the code-length condition.
A finite initial cap, rather than no initial cap, is the difference
between these two versions.

## An explicit additive allowance for a fixed piece count

For completeness, fix `s>=1` as an upper bound at every source. Put
`nu_D=ceil(log2(c_D+1))`. Then

`b_M<=ceil(log2(M+1))+nu_D`.

Write `n=ceil(log2(M+1))`. The gamma header gives `g(M+1)<=2n+1`.
Thus (2), also for descriptions with fewer pieces, is at most

`a_D+g(s)+s*(r_D+nu_D)+s*(s-1)/2+1+(s+2)*n`.

For all `M>=0`, `p>=1`, and `t>=1`, the elementary bound

`t*ceil(log2(M+1))<=M/p+p*(t+1)^2`

holds. For `n>=1`, minimality gives `M>=2^(n-1)`, while the binomial
term bound gives `2^(n-1)>=n*(n-1)/4`. Completing a square bounds
`t*n-n*(n-1)/(4p)` by `p*(t+1)^2`; `n=0` is immediate.
Therefore one completely explicit integer allowance is

`c_(D,p,s)=a_D+g(s)+s*(r_D+nu_D)+s*(s-1)/2+1+p*(s+3)^2`.

All fixed-piece first-arrival words have

`L(w)<=M(v)/p+c_(D,p,s)`.

The general code theorem yields a full relative-mass bound

`[C_sh+((p+4)/2)*2^c_(D,p,s)]*b*exp(27)`.

This safe constant is not optimized and is not claimed better than the
earlier direct fixed-piece constant. Its purpose is to make all dictionary
and source-band overhead explicit in one unconditional coding statement.
It is a mass bound, not a predecessor hitting-time cutoff.

## Scope and attribution

A growing source-dependent dictionary is allowed by the unconditional
code theorem only if its full literal header and the resulting parameter
widths are paid. For fixed `D` those are fixed-data constants; for varying
`D` they cannot be suppressed. The same is true for source, target and
index data used by any alternative decoder.

This lower-description restriction is not algorithmic randomness or a
no-go theorem for all computable constructions. It is one specific small
fraction of the source bit length and concerns a nonsummable relative-mass
strategy. The code construction supplies no new actual predecessor,
lower mass allocation, global cost composition or Collatz solution.
Elias coding, prefix/Kraft arguments and fixed-dictionary descriptions are
classical ingredients; the precise orbit-mass application has a separate
literature comparison.

The integer-code precedent is Peter Elias, “Universal codeword sets and
representations of the integers,” *IEEE Transactions on Information Theory*
21(2), 194–203, March 1975,
[doi:10.1109/TIT.1975.1055349](https://doi.org/10.1109/TIT.1975.1055349).
The literature agent verified the official publisher metadata and abstract;
the full publisher proof was not accessed. The prefix parsing and length
calculation used here are proved directly above. Both the adversarial and
literature agents read this full construction and passed its stated guards;
these are collaborating-agent reviews, not independent human review.
