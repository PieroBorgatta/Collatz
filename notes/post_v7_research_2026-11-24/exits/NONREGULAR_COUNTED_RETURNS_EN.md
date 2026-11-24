# Nonregularity of the cylinder return languages

24 November 2026. Paper proof. No deterministic finite
automaton recognizes all supplied shortcut words on which
the original \(b-2\) returns at ordered gap two, or merges,
with the same odd count and shortcut clock. The obstruction
also applies when the required visit is allowed to use
arbitrary alternate clocks but must hold throughout the
exact cylinder. It survives restriction to observed words
with no drop on all sufficiently large members of the
cylinder.

## The language and its growing odd-count deficit

A word over \(\{0,1\}\) prescribes the observed shortcut
departure parities, with initial bit one. Its exact
cylinder also prescribes an odd terminal state at the
word's endpoint, by one extra bit that is not a departure
of the word. Restrict original sources to \(b\equiv1\bmod3\)
and sufficiently large positive integers, so \(b\) and
the original \(b-2\) are both positive odd units.
For \(c=0\) or \(c=-2\), let \(\mathcal L_c\) consist of
the words whose original companion reaches the observed
endpoint plus \(c\) at the observed shortcut clock with
the observed odd count. The conditions then hold on the
whole exact cylinder. Indeed all relevant parity words
are fixed by that cylinder, and matching odd counts
and shortcut clocks leave a constant endpoint difference.

Fix \(n\ge13\), and let \(u(n)\) be the raw shortcut
encoding of the actual odd word \(1^n9\), namely the
prefix of \(n+1\) odd departures followed by eight
even departures. The original companion after the
plus cancellation is \(w=8z+1\) when the observed
boundary is \(z\), with the observed shortcut clock
three ahead and equal accumulated odd counts. This
exact comparison holds for every such \(n\).
[Inherited plus cancellation](../../post_v7_research_2026-11-22/exits/SYNCHRONIZED_CANCELLATION_GATES_EN.md)

Append \(r\) observed one bits to \(u(n)\). The actual
\(r\)-step odd run from \(z\) forces \(z+1\) to be
divisible by \(2^r\). Thus \(w\equiv-7\bmod2^{r+3}\).
The next \(r+3\) companion shortcut departures follow
the signed cycle \(-7,-10,-5\), with repeated bits
\(101\). At the observed clock just after the \(r\)
ones, let \(J\) be the number of odd bits in those
\(r+3\) companion departures. Then
\[
 J\le \frac23(r+3)+1,\qquad
 r-J\ge r/3-3 .
\]
The terminal counted difference is fixed by this
prefix, regardless of any further source refinement.
It can decrease only on a tick where the observed
state departs even and the companion departs odd.
Therefore an accepting suffix for either
\(\mathcal L_c\) uses at least \(r/3-3\) observed
even departures, regardless of the number of
additional odd ticks. This also gives the raw
length lower bound used below.

For every large \(r\) some accepting suffix exists,
of length \(O(r)\) independent of \(n\).
The aligned local pair after the \(r\) ones is
\(T^r(z),T^{r+3}(8z+1)\). Its canonical state has
level at most \(r+3\) and an offset with
\(\log(1+|C|)=O(r)\), by subtracting the two
affine expressions with local denominator \(2^r\).
There is no counted absorption yet, since the
count difference is positive. Weaver's linear
absorbing word gives the suffix for \(c=0\).
Diverting its last label and imposing the required
ordering gives the suffix for \(c=-2\).
Choose an odd common terminal parity by one additional
dyadic digit, without spending an extra tick.
The free local digits of \(z\) are available from
the original source because the fixed prefix has
odd coefficient on its dyadic lifts.
[Linear absorbing word](https://rstation.ai/problems/collatz/papers/81/v2),
[ordered gap-two diversion](../../post_v7_research_2026-11-22_continuation/exits/ORDERED_RETURN_REFINEMENT_EN.md)

## Finite-state contradiction

Suppose a deterministic automaton with \(N\) states
recognizes one of the languages. After any fixed
prefix \(u(n)\), repeating symbol one puts its
state on a cycle within at most \(N\) repetitions.
Choose \(r>N+10\) and one accepting suffix \(v_r\).
The same automaton state occurs at arbitrarily
large \(r'\) in the same residue class of the
cycle length. Thus the same suffix \(v_r\) would
also accept \(u(n)1^{r'}v_r\). The necessary
length \(r'/3-3\) tends to infinity, contradicting
the fixed length of \(v_r\). This proves
nonregularity for both values of \(c\).

For the non-descending sublanguage, choose \(r\)
above the number of proposed automaton states first,
then choose its local suffix \(v_r\). The suffix
selection depends on the local pair \((z,8z+1)\)
and \(r\), but not on \(n\). Choose \(n\) large
enough that the homogeneous gain through \(1^n9\)
exceeds \(2^{r+|v_r|}\). All its preceding nonempty
prefixes have gain greater than one. Each later
observed shortcut tick has homogeneous factor at
least \(1/2\), so the entire word has every
nonempty prefix gain greater than one. The actual
affine additions are nonnegative. Consequently
the chosen accepting word belongs to the
non-descending sublanguage. Now keep this \(n\)
fixed and repeat the same automaton contradiction.
The rejection for large \(r'\) uses the odd-count
deficit and does not require a height comparison.

## Unrestricted alternate arrival clocks

One may instead define the whole-cylinder language
by asking whether the original \(b-2\) visits the
observed endpoint plus \(c\) at *some* shortcut
time for every sufficiently large lift in the
cylinder, with the clock allowed to vary with the
source. The all-clock affine classification makes
this language exactly \(\mathcal L_c\). When its
fixed-clock identity fails, every fixed deeper
dyadic and ternary refinement contains arbitrarily
large actual sources whose companion reaches one
and never visits that named mark. Thus the
nonregularity holds also for this unrestricted
whole-cylinder criterion. It concerns the complete
language; regular families of sufficient return
blocks can still give exact certificates.
[All-clock classification with arbitrary time](../../post_v7_research_2026-11-22_continuation/exits/ALL_CLOCK_COMPANION_OBSTRUCTION_EN.md)

The obstruction also applies when the grammar may
accept at any of the last \(J\) observed odd endpoints,
for a fixed positive \(J\), with the chosen mark and
alternate clock allowed to vary with the numerical
source. Their list is finite. The all-clock program
rules out universal success unless at least one has
its matching identity. In the stretched words above,
every one of the last \(J\) named endpoints lies at
or after the \((r'-J)\)-th one in the long observed
run. Its counted deficit still exceeds the length
of the fixed suffix for large \(r'\), so none can
have the identity.

## Exact recognition with an integer state

The languages still have a direct concurrent arithmetic
test. Retain the counted state \((s,C)\) and which
original orbit supplies its base. At the next observed
bit, the canonical base parity is that bit when the
observed orbit supplies the base. Otherwise the observed
state is \(3^s x+C\), so the canonical label is determined
by subtracting \(C\) modulo two. Apply the counted
transition table and keep the orientation changes. At
the end test \(s=0\) and the required signed displacement
zero or two. Since these displacements are even, an
additional dyadic digit can make both endpoints odd
without changing the test result.

After \(A\) bits the count difference is at most \(A\)
and the integer offset has \(O(A+1)\) bits. This follows
from the two affine numerator bounds, or directly by
the transition table, in which an update uses an
integer linear combination of \(C,3^s,1\) divided by
two. Retaining \(3^s\) alongside \(s\) allows a streaming
test in \(O(A)\) bits of storage and \(O(A^2)\) elementary
bit operations. Thus the needed arithmetic state is
unbounded, even though each finite word has an exact
decision procedure.
[Counted transitions and exact parity cylinders](https://rstation.ai/problems/collatz/papers/81/v2)

For the finite-horizon version, the same proof gives a
state lower bound. Choose run lengths \(r\) in geometric
progression with a ratio larger than a fixed multiple
of the linear upper constant for \(|v_r|\). The short
accepting suffix for one run rejects all the subsequent
longer runs by the deficit bound. Up to a word length
budget \(A\), this gives \(\Omega(\ln A)\) distinguishable
prefixes by taking the largest run below a fixed fraction
of \(A\). The same choice works for the non-descending
sublanguage with its upstream run \(n=O(r)\) chosen
separately for each prefix. This lower bound is for
automata required to give the correct answer through
the full stated word-length budget.

The finite replay checked 12 small accepting words
for both marks, including no observed descent on
two lifts of each word. It then stretched each
initial odd run while keeping the same suffix and
directly verified the strict count deficit at the
original companion. Both Python modes agreed.
[Exact finite replay](../../../work/post_v7_research_2026-11-24/exits/check_even_guard_and_language.py)
