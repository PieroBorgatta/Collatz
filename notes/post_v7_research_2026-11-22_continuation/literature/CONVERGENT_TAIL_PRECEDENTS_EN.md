# Prior completion of a prescribed affine prefix to a convergent path

22 November 2026. Kenneth M. Monks's *The sufficiency of arithmetic
progressions for the 3x+1 conjecture*, Proc. Amer. Math. Soc. 134
(2006), 2861–2872, is a direct antecedent of the path-completion
part of the companion test.
[Primary paper](https://doi.org/10.1090/S0002-9939-06-08567-4)
· [Author's full PDF](https://monks.scranton.edu/content/pubs/SufficiencyRev4.pdf)

In Monks's notation \(v_s\) is the inverse affine map associated
with a fixed shortcut parity word, with \(l(s)\) odd inverse
letters. Lemma 3.3 gives the exact admissible endpoint residue
modulo \(3^{l(s)}\). Lemma 3.4 observes that for any positive
unit endpoint \(y\), a terminal free doubling block can make
\(s\) admissible by choosing \(2^e y\) in that residue. This
uses that two generates the units modulo powers of three.
The same exponent class supplies arbitrarily large \(e\).
Lemma 3.7 retains \(m\) additional ternary digits to prescribe
the inverse source \(v_s(2^e y)\bmod 3^m\), and its corresponding
terminal residue modulo \(3^{l(s)+m}\) remains a unit.
Consequently the proof already constructs arbitrarily large
integer antecedents of one with a fixed finite parity word and
a prescribed compatible ternary refinement. The dyadic
refinement can be fixed first by extending the parity word.
Lemma 3.8 and Theorem 1.1 are stronger in a different direction.
They give orbit intersection for every arithmetic progression
and allow more inverse stages.

For an odd endpoint just before the final halving run, include
one additional odd shortcut letter and trace backwards from
\(2^e\). In odd-to-odd notation that final parent is
\((2^{e+1}-1)/3\). Its positivity and integrality are then
exactly the same primitive-root construction. The author
PDF's statements and proofs of Lemmas 3.3, 3.4, 3.7 and
3.8 were read directly. Their earlier inverse-word algebra is
attributed there to Wirsching.

The continuation asks for an additional condition on the
prescribed companion of the *original* source. On the resulting
one-parameter family, one must compare every visited value
against specified affine targets of the other path, including
arbitrarily late clocks. Monks's completion lemma gives no
such exclusion test. Weaver #204 v1 Proposition 1 controls
a bounded arrival clock, while #177 v1 and #180 v1 treat
all smaller visitors or delayed first meetings on special
families. The primary passages consulted yielded no direct
equivalent of the exact all-clock affine criterion for the
specified original companion.
[Weaver #204 v1](https://rstation.ai/problems/collatz/papers/204/v1)
· [Weaver #177 v1](https://rstation.ai/problems/collatz/papers/177/v1)
· [Weaver #180 v1](https://rstation.ai/problems/collatz/papers/180/v1)

The Collatz Conjecture Challenge lists Monks (2006) as being
formalized. The present comparison is based on the published
written argument. It includes no independent Lean build.
[Challenge registry](https://ccchallenge.org/)
