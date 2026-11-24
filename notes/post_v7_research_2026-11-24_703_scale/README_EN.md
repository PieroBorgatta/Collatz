# Follow-up on the 703 excursion at higher source scales

24 November 2026. This continuation starts at local
checkpoint `8feb4e7`. The fixed fixture is the 51 odd
edges of the first odd descent from 703 to 157. The
largest odd state on the supplied segment is 83,501.
Each edge marks first arrival at its child without
passing through its parent. The common-terminal mark
ends at 157 and excludes all paths through 703 before
that arrival.
[Earlier experiment at \(2^{17}\)](../post_v7_research_2026-11-24/SUPPLIED_SEGMENT_PILOT_EN.md#tighter-caps-on-the-excursion-from-703)

## Exact larger-scale certificates

The bands are \([X,2X)\) with odd unit sources. In
each of the four scale-cap combinations, the shared
prefix graph closes all 51 layer optima and the cut
weights after twelve odd steps per source. The
observed edge counts at that budget are 504,412
for \(2^{19}\) and 1,008,892 for \(2^{20}\).
Every bracket remains closed at sixteen steps.
At eight steps the certificates still have
unresolved candidates in every case.

| \(X\) | Ordinary cap | Positive layers | Layers with strict advantage | Common optimum | Common first-exit cut | Relative advantage |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| \(2^{19}\) | \(5X\) | 44 | 23 | 0.36795976 | 0.33648536 | 9.35% |
| \(2^{19}\) | \(6X\) | 47 | 29 | 0.47963519 | 0.41631973 | 15.21% |
| \(2^{20}\) | \(5X\) | 48 | 27 | 0.37289825 | 0.33643208 | 10.84% |
| \(2^{20}\) | \(6X\) | 49 | 35 | 0.48760529 | 0.41171981 | 18.43% |

The independently written ordinary-map scan checks
every source and records the entire strict
comparability relation in each eligible marked
forest. The exact weighted antichain certificate
uses a bipartite flow. Write \(W\) for the total
integer-scaled dyadic gain, with left and right
copies of each vertex and comparability-arc
capacity \(W+1\). Given an antichain \(A\), let
\(B\) be its strict forward upset. The right copies
of \(B\) and left copies of \(V\setminus(A\cup B)\)
cover every comparability arc at cost \(W-w(A)\).
Therefore \(W\) less any certified flow is an upper
bound on the antichain gain. The verifier checks
flow conservation, a cut of equal capacity and an
actual incomparable set of exactly that gain.
It checks all 204 layer optima and four common
optima, and all 624 optimum/cut pairs against the
prefix bounds across the three budgets.

## Absolute advantage is monotone in the cap

Fix the band and the first-arrival mark. Write
\(G(C)\) for the optimum and \(D(C)\) for its
first-exit cut weight at ordinary peak cap \(C\).
Then for \(C_1\le C_2\),
\[
 G(C_2)-D(C_2)\ \ge\ G(C_1)-D(C_1).
\]
Each new first-exit source at cap \(C_2\) is
incomparable with every source eligible at \(C_1\).
If it came later on an old source's path, its own
peak up to the target would already be at most
\(C_1\). If it came earlier, it would see a later
band source and fail the first-exit condition.
The new first-exit sources also form an antichain.
Their entire weight can therefore be added to an
old optimal choice. In particular, at a fixed
band scale, the marks with strict advantage are
nested as the cap increases.

The relative advantage can decrease. For the
edge \(14455\to21683\) at \(X=2^{19}\), the
absolute surplus is \(27/2048\) at both caps.
The cut weights \(63/1024\) and \(87/1024\) give
relative surpluses \(3/14\) and \(9/58\),
respectively. These are finite marked results.

## Calibrating from the bottom octave

The exact first-entrance laws at \(B=2^{17}\) give
sharp additive errors for a chosen relative allowance.
For the 51 fixed marks and their mixtures the
errors are much smaller than for arbitrary landing
labels. Nine marks absent from the bottom sample
have positive weight at both higher scales. Thus
these censuses alone cannot support a purely
relative comparison on all the marks.
[Finite transfer certificate and limits of extrapolation](FINITE_ENTRANCE_TRANSFER_EN.md)

The quantitative reading of the written scalar
proof supplies explicit bounds for the zero-frequency
phase, harmonic fibers and coarse-clock ratio.
The stopped Fourier constants that bound the
additive fine-mixing term remain unevaluated,
so there is no certified numerical onset for
the complete asymptotic comparison.
[Numerical audit of the scalar proof](SCALAR_PASSAGE_CONSTANTS_EN.md)

The fixed-mark trace work rules out uniform raw
return contraction. It also shows that the first
inverse exit trace has divergent high-cut mean
on a specified finite capped continuation.
The actual unclipped occupation tail remains open.
[Upward-crossing obstructions](FIXED_MARK_UPCROSSING_OBSTRUCTIONS_EN.md)

## Replay

From the main repository root:

~~~sh
prior=notes/post_v7_research_2026-11-24/verification
follow=notes/post_v7_research_2026-11-24_703_scale/verification
output=work/post_v7_research_2026-11-24_703_scale
mkdir -p "$output"
for bits in 19 20; do
  for cap in 5 6; do
    python3 "$prior/check_partial_optima.py" --segment 703 --bits "$bits" \
      --cap "$cap" --horizons 8 12 16 > "$output/partial_"$bits"_"$cap".json"
  done
  python3 "$follow/verify_excursion_flow.py" --bits "$bits" > "$output/flow_$bits.json"
done
python3 "$follow/compare_shared_brackets.py" "$output" "$output/flow_19.json" "$output/flow_20.json"
python3 "$follow/check_entrance_transfer.py"
python3 "$follow/check_scalar_pieces.py"
python3 "$follow/check_fixed_mark_upcrossings.py"
~~~

[Exact output hashes](verification/RECEIPTS.json)
