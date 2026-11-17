# Recent interval-family result: relevance and boundary

17 November 2026. Primary source: Ralf Stephan, *The Evertse–Ferretti
interval result for a set of weights, and the exponent 1/2 in three
complexity bounds*, arXiv:2611.16536v1, submitted 12 November 2026
09:33:09 UTC; manuscript dated October 2026,
<https://arxiv.org/html/2611.16536v1>.

I read Sections 2–4 and 7–8, including the precise family hypotheses,
the reduction proof/sketch, steering-word application, and limitations.
Theorem 2.1 holds the forms, dimension and place support fixed while
varying normalized weights under one common envelope. The interval
family is uniform across those weights. Theorem 4.2 and the steering-word
application use bounded dimension. The displayed exceptional-subspace
count is at most `(n+1)*2^(2^n*|S_1|)`. The author reports Lean proofs at
commit `30cdebc`; I did not inspect or rebuild that formal package or
independently reprove the imported Roth/Subspace machinery.

## Comparison with this session

There is no matching inverse-catalogue mass theorem in the read text.
Its exponent one half concerns the subword complexity of algebraic
digit/continued-fraction expansions and the nearest-integer steering
word for `(3/2)^n`. Our square-root source-log piece budget comes from
counting sequential word descriptions against exact binary source
precision. The matching numeral is not an equivalent statement.

The new uniform-weight issue also does not automatically invalidate
Weaver 15 v2. That manuscript explicitly uses a finite exponent mesh,
applies the interval input once per mesh point, and pays for their union
through `P_d`. It does not simply treat fixed-weight interval centers as
uniform over a continuum. This observation checks one interface; it
does not validate the remainder of Weaver's Subspace-Theorem proof.

Nor can one automatically replace that mesh by Stephan's family theorem
to improve the dependency on the piece count. The explicit family count
above grows doubly exponentially with dimension, while the old ordered
mesh count is exponential in the compressed dimension. A separate
quantitative comparison would be required. The conditional literature
extension recorded in `C_STRUCTURED_CATALOGUE_REVIEW_EN.md` remains
conditional on Weaver's stated endpoint-height theorem; neither recent
paper is promoted to a locally verified analytic input.
