# Weighted label transport in selected Collatz exit trees

The finite experiments below compare the number of clocked unit-label pairs with the number of upper-band seed pairs they carry. All selected exit fibers are traversed through their physical cap. Admission uses the shared future peak with a strict comparison to \(4X\) and allows reentries. The capped target 5 is a convergent control. The previous finite peak audit excludes first labels at \(Y=X^{0.173}\) through \(X=2^{196}\). The nonzero measurements here use wider walls. [Finite peak audit](../../work/post_v7_research_2026-11-24_r4/LOW_LABEL_PEAK_SEARCH_EN.md)

The same finite envelope \(P(a)\le4a^{1000/467}\) through anchor \(2^{34}\) also excludes every first label at \(Y=X^{1/8}\) through \(X=2^{272}\), and at \(Y=X^{0.131}\) through \(X=2^{259}\). In each range \(a<Y\le2^{34}\) and the audited exponent gives \(P(a)<4X\) for \(X>1\).

For each seed in \((X/2,X]\), record its first vertex \(a<Y\) within \(L\) ticks and before its first exit. Write \(W_w(a)\) for the number of such seeds. Keep the complete prefix histogram of times and low odd departures. Two incomparable labels have the same first meeting as each pair of seeds entering through them. Adding the physical label-to-meeting statistics to the histograms gives an exact count of rich seed pairs with both labels strictly before their meeting.

The clocked count \(Q_w(Y,D;Z)\) counts ordered incomparable pairs of labels coprime to 3 with both label-to-meeting clocks at most \(D\) and merger cap \(H(a,b)>Z\). The merger cap is the greatest vertex in either prefix through the first meeting. The calculations report raw counts, products \(W_w(a)W_w(b)\), and the products surviving the two clocks and all richness tests. We use \(Q_m\) for the restriction to one first meeting.

## Lower-cap separation and weighted balance

For a lower integer cap \(Z\ge Y\), group labels by their first exit at \(Z\) and let \(S_e\) be the sum of their weights in group \(e\), with \(S=\sum_e S_e\). The code separately computes the weighted count of all label pairs with \(H(a,b)>Z\) and \(\Delta(Z)=S^2-\sum_e S_e^2\). They agree for every measured cut, including comparable labels. The capped target 5 uses an absorbing target group for labels that reach 5 under the lower cap.

For incomparable low labels with \(2m\ge Y\), the even input into \(m\) is \(2m> a\) for its label \(a\). An odd input requires \(m\equiv2\pmod3\), so \(2m\equiv1\pmod3\) and its only predecessor is \(4m\). Thus \(H\ge4m\). A high cutoff \(m\ge M\), with \(2M\ge Y\), can use \(Z=4M-1\) in the separation bound. At the quarter-cap boundary this tests the last vertex added to the cap.

| \(X\) | \(w\) | \(Y\) | Meeting cutoff \(M\) | \(\Delta(M-1)\) | \(\Delta(4M-1)\) | Rich two-low pairs with \(m\ge M\) |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 6,908,732 | 5,829,245 | 964,880 | 1,727,183 | 242,872 | 169,830 | 169,690 |
| \(2^{26}\) | 58,595,471 | 741,455 | 4,194,304 | 4,743,802 | 4,154,316 | 4,154,316 |
| 26,265,946,892,732 | 22,161,892,690,745 | \(2^{30}\) | 6,566,486,723,183 | 92,907,212 | 92,907,212 | 92,907,212 |
| 134,718,888,901,436 | 113,669,062,510,589 | \(2^{31}\) | 33,679,722,225,359 | 180,954 | 180,954 | 180,954 |
| 134,718,888,901,436 | 113,669,062,510,589 | \(2^{32}\) | 33,679,722,225,359 | 11,478,830,672 | 11,478,830,672 | 11,478,830,672 |

The \(2^{31}\) wall in the fourth row has five first labels and no incomparable pair of units in the entire exit. One incoming branch at the boundary receives 90,477 eligible seed starts. The opposite branch receives only the single lift of 1,778,384,895, a multiple of 3. At \(Y=2^{32}\) the wall gives 54 ordered, clocked unit-label pairs in the entire exit, including 36 that support rich pairs at the boundary. The two incoming populations there are 110,776 and 51,811. The dominant last-low pair is \((3{,}556{,}769{,}791,4{,}001{,}366{,}015)\), receiving eleven and three different first labels. It carries 11,478,727,050 of the 11,478,830,672 ordered pairs at that meeting. The smaller incoming population is 1.65 times \(X/Y\). This population includes the weights of several labels.

For that same fixed cap and meeting the smallest unit on the bottleneck port eligible for the shell as \(Y\) rises above \(2^{31}\) is \(2{,}667{,}577{,}343\). At \(Y\) equal to that number the meeting has zero unit-label orders and 180,956 two-low rich orders. Raising this wall by one gives six unit-label orders with clocks at most 196 and 7,968,578,416 rich orders, fed by 90,478 and 44,036 seeds. This jump changes the eligible label populations at a fixed physical first exit and first meeting.

At \(X=2^{26}\), the 4,154,316 pairs in the table all meet at 6,096,809. The last low departures are 634,367 and 713,663, gathering 118 and eleven distinct first labels respectively. At the first row's quarter-cap meeting, 682,343 and 909,791 gather 152 and 67 first labels. Every listed high meeting has separate first-exit roots at cap \(Y\), as also follows from \(H\ge4m\).

### A low meeting with a larger weight

The exit \(w=4{,}392{,}344{,}151{,}352{,}511\) at \(X=2^{52}\) has 1,535,419 residents. The smallest resident is 20,361,326,439. At \(Y=2^{35}\), three labels carry 374,974 upper-band seeds but no two-low rich pair. At \(Y=2^{36}\), 15 labels carry 498,365 seeds. Exactly 36 unit-label orders contribute 84,311,779,312 rich seed orders. Including nonunit labels gives 84,312,003,088 orders at \(m=51{,}539{,}607{,}551\), with incoming populations 112,928 and 374,372. An independent arm census gives 91,477,044,406 rich orders through this meeting before the two-label requirement.

Every counted label pair at this wall has merger cap \(H=206{,}158{,}430{,}204=4m\). They have different cap-\(Y\) exits despite meeting below \(Y\). Here \(\Delta(Y)=202{,}825{,}637{,}506\) while \(\Delta(X/16)=0\). This distinguishes a low meeting fed by earlier excursions from the quarter-cap concentrations in the table. At \(Y=2^{39}\) the same physical exit has 236,848,041,860 two-low rich pairs across its meetings.

## Sweeping a fixed shared peak over real caps

Use each of the two large boundary meetings \(m\) with minimum cap \(H=4m\) and shared full peak \(P\). Enumerate both inverse branches under the greatest integer cap strictly below \(P/4\). A seed \(s\) with physical branch peak \(H_s\) and a first label before \(m\) is included exactly on the interval
\[
 [\max(H,H_s),\,\min(2s,P/4)).
\]
For these four sweeps the longest branch is shorter than the smallest allowed clock. The minimum low-odd counts in the two arms, evaluated at the initial cap, already pass every richness threshold in the interval. The cap event count therefore gives the exact two-low rich weight at \(m\) for every real \(H\le X<P/4\). The shared future determines the physical first-exit switches independently.

| \(m\) | \(Y\) | Constant \(Q_m(Y,L)\) | Constant \(Q_m(Y,32)\) | Rich weight at \(H\) | Rich weight just below \(P/4\) | First exits on the interval |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 6,566,486,723,183 | \(2^{30}\) | 2 | 2 | 92,907,212 | 158,343,610 | 2 |
| 6,566,486,723,183 | \(2^{31}\) | 20 | 20 | 902,107,346 | 1,502,773,000 | 2 |
| 33,679,722,225,359 | \(2^{31}\) | 0 | 0 | 180,954 | 363,916 | 3 |
| 33,679,722,225,359 | \(2^{32}\) | 36 | 8 | 11,478,830,672 | 46,747,908,204 | 3 |

At the wider wall in the last row, 242,337 caps have seed entry or expiration events, and 80,752 have strictly increasing pair weight. Each active label remains present throughout and both incoming populations are nondecreasing. The final populations are 223,747 and 104,466. Every eligible label pair at the fixed meeting has the same coalescence height \(H\) throughout. On the lower cut \(Z=H-1\), \(\Delta(Z)\) at both endpoints equals the two-low rich weight in this row. The peak \(P=1{,}092{,}455{,}154{,}978{,}506\) rejects that fiber at exact equality. The pair count increase before equality comes from label weights in this fixed-meeting population.

Each of these fixed meetings stays above \(X/16\) throughout its cap interval. The equality \(m=X/4\) occurs at the starting cap. The last-row meeting falls below \(X/8\) just before expiry.

## Short unit labels at finite power walls

The complete earlier \(0.52\) peak screen through anchor \(2^{34}\) has 19 possible anchors. Replaying them gives just four unordered incomparable unit-label pairs at any common admissible exit and any wall \(Y\le X^{0.52}\) within this anchor scope. All four meet at 639,609,662 and have full peak 707,118,223,359,971,240. Three have merger cap 2,558,438,648 and the fourth has 3,032,223,578. Their largest label clocks are 5, 5, 5 and 10. A co-band requires \(b<Y\le2a\) for the smaller and larger labels \(a<b\). Every pair satisfies \(H>2a\) and \(b^{25}>(10^8m)^{13}\), so every qualifying wall separates their cap-\(Y\) exits while every qualifying upper cap has \(m/X<10^{-8}\). The first possible wall exponent is strictly above the infimum \(\log(758055895)/\log(P/4)\), between 0.5148 and 0.5149. At the exact \(0.52\) expiry example, the two labels used by the earlier 266,276,058-pair graft have cap-\(Y\) exits 719,560,871 and 758,055,895. No post-label odd departure of any of the four pairs lies below the tested exposure threshold.

For high meetings we screen **both labels at most \(2^{31}\)**, \(X\ge2^{14}\), and \(Y\le X^\tau\) with \(\tau\le2/3\). A unit label that can occur must have full peak \(P>4a^{3/2}\). The exact peak program checks 2,147,480,893 anchors in the necessary peak-record blocks. Of 18,961 retained block candidates, 12,187 units pass the individual inequality and the initial cap floor. Their physical paths produce 219,357 visits to 35,028 potential high meetings with label clocks at most 196. At a meeting \(m\) and height ratio \(m\ge X/f\), the cap is at most \(C=\min(P/4,fm)\). Any pair must fit in \(C\), enter through opposite ports and satisfy \(b<2a\) and \(b<C^\tau\). The absence bounds use exact power comparisons on these necessary conditions. Positive cases use exact capped paths and strict future crossings.

| Height condition | No unit-label pair through exponent | Explicit pair at exponent | Maximum high \(Q\) in one exit at \(\tau=2/3\) |
| --- | ---: | ---: | ---: |
| \(m\ge X/4\) | 0.653 | 0.654 | 18 |
| \(m\ge X/5\) | 0.648 | 0.649 | 44 |
| \(m\ge X/8\) | 0.646 | 0.647 | 44 |
| \(m\ge X/16\) | 0.646 | 0.647 | 44 |

An independent forward replay groups the retained anchors by their exit at the last possible physical cap below \(P/4\). It directly compares 206,228 incomparable co-band unit pairs without a clock cutoff. The absence bounds and the \(\tau=2/3\) maxima in the table persist with arbitrary label clocks within the stated finite anchor scope. Each positive witness uses the labels 15,728,639 and 20,971,519, with clocks 22 and 24, merger \(m=39{,}226{,}324{,}511\), \(H=156{,}905{,}298{,}044\) and full peak 859,818,161,348. For the \(X/8\) row the witness cap is \(828580931573/4\) and its exit is 198,583,267,841. At this same cap the \(0.646\) wall gives two labels and no two-low rich pair. At \(0.647\) the effective integer wall is 20,971,520. Adding the label 20,971,519 gives two unit-label orders and 53,024,438 rich seed orders at that first meeting, including those supported by one nonunit label. All use different cap-\(Y\) exits and neither arm has a post-label odd departure below the exposure threshold. At the quarter cap \(X=H\), moving from \(0.653\) to \(0.654\) gives the analogous transition from zero to 29,882,520 rich orders.

Allowing any \(Y\le X^{2/3}\) gives 12, 31, 40 and 53 possible unordered unit-label pairs across all caps in the respective height rows. Their greatest label clock is 41. The forward catalog also verifies the same maxima \(18,44,44,44\) over these arbitrary walls. At each cap event interval it selects compatible label bands by comparing their open lower and closed upper endpoints.

The maxima at \(\tau=2/3\) use a continuous interval sweep in the coordinate \(t=(4X)^2\). For each eligible pair the band is \(16b^3<t\le16(2a)^3\), intersected with the physical lower cap, the height ratio and the strict constraint \(t<P^2\). The pair's first exit is constant on each interval between consecutive records of its shared path. The sweep treats singleton endpoints and open intervals separately. At \(X=16{,}442{,}786{,}302\) and exit 12,259,795,823, the maximum 44 high unit-label orders support 29,542,342 high rich seed orders with two unit labels. Another exit, 198,583,267,841 at \(X=842113265309/4\), has twelve such label orders and carries 154,089,680 high rich seed orders with two unit labels. Including nonunit labels gives 29,573,120 and 154,124,960 rich orders respectively. Both full-fiber checks here use \(m\ge X/8\). The raw unit count and each weighted mass rank these two fibers differently at this common cutoff and power wall.

## Post-label odd exposure and parity

The exposure test asks whether the part of a branch strictly after its first label and strictly before its first meeting contains an odd departure below \(L X^{43/250}\). Its strict integer boundary is computed by exact powers. The richness filter still counts departures with \(3u+1\le X\). An independent C++ census grows the two incoming branches directly from the meeting, records first labels and odd exposure, and compares parity words backwards from the meeting on their common clock length. It also counts the strict running record minima among odd departure values in each whole branch and retains the smaller record count of the two branches.

| Measured meeting and wall | Rich two-low seed orders | Orders with either arm exposed | Whole mismatch count at most eight | Smaller whole odd record count at most two |
| --- | ---: | ---: | ---: | ---: |
| 6,566,486,723,183 at \(X=4m\), \(Y=2^{30}\) | 92,907,212 | 0 | 709,014 | 349,964 |
| 33,679,722,225,359 at \(X=4m\), \(Y=2^{32}\) | 11,478,830,672 | 0 | 7,978,762 | 17,131,136 |
| Same meeting just below peak expiry, \(Y=2^{32}\) | 46,747,908,204 | 0 | 12,444,704 | 37,620,690 |
| 51,539,607,551 at \(X=2^{52}\), \(Y=2^{36}\) | 84,312,003,088 | 0 | 2,036,012 | 11,420,406 |

At the first two large meetings, almost all seed weight has just one backward mismatch on the **label suffixes**. Including the actual seed prefixes strongly changes the cumulative mismatch counts. The three direct witnesses at cap \(2^{32}\) and at the two large quarter caps each have one label-suffix mismatch, at offset 1 from the meeting. The respective label walls are \(2^{27},2^{30},2^{31}\). The whole branch words have mismatches at offsets \(\{1\}\), \(\{1,26,27\}\) and \(\{1,28,30,31,32\}\). Each witness arm has one running odd minimum on the label suffix and on the whole seed branch. The measured weighted populations have a wider range of odd record counts. At the narrower \(2^{31}\) wall of the second large meeting every two-low pair has smaller odd record count one, owing to the single nonunit port.

Restricting to equal seed-to-meeting clocks leaves 258,428,972 pairs at the second large quarter cap with \(Y=2^{32}\). Only 57,068 also have at most eight mismatches. Immediately before peak expiry the corresponding counts are 1,012,932,068 and 84,716. At the low \(2^{52}\) meeting they are 1,599,701,494 and 2,296. Most measured pairs, including most of the few-mismatch pairs, have unequal seed clocks.

The convergent target 5 at \(X=16384,Y=128\) has 4,556,740 two-low rich orders at meeting 20. Every order is exposed on at least one arm and 4,513,492 are exposed on both. The largest exit populations above give the opposite behavior at their tested wider walls. These finite comparisons isolate the branch properties affected by the proposed deletions. The observed masses are far below the asymptotic lower scale \(X^{2\gamma_*}\).

A small admitted control has both exposures. At \(X=768,Y=145\) the seeds 386 and 398 first meet at 182 in exit 593. Their clocks are \((17,17)\), their low counts are \((10,5)\), and their unit first labels are 109 and 95. The cap-\(Y\) exits are 109 and 143. Odd departures 41 and 143 occur strictly after the respective labels and below the exposure cutoff, whose greatest permitted integer is 313. The full peak is 4,616. At this one meeting there are 916 two-low rich orders, with 868 exposed on both arms.

The dip and first-rebound clocks from [the clock-budget proof](CLOCK_BUDGET_EN.md) can also be measured on these broader walls. For \(\eta=1/16\), at the second large quarter cap with \(Y=2^{32}\), 11,384,143,632 of the 11,478,830,672 rich orders have four-segment total at most \(5.353h\). An arm has dip-plus-rebound clock at most \(2.595h\) in 11,451,709,172 orders. Immediately before strict expiry the corresponding counts are 46,128,992,632 and 46,561,356,384 of 46,747,908,204. The numbers exceeding both tests are 25,258,976 and 175,341,132 at the two caps. These clock inequalities use exact integer powers. Their proof at the asymptotic exponent requires the specified power wall of the clock-budget note.

## Compatible last crossings at intermediate walls

At \(X=134{,}718{,}888{,}901{,}436\), \(Y=2^{32}\), and exit 113,669,062,510,589, we also audit the graph and weights. The measured high mass for \(m\ge X/8\) is 11,478,830,672 orders, all at 33,679,722,225,359. The maximum residence clock is 239, below \(L\). Thus two crossing departures are compatible precisely when their uninterrupted high segments have the same terminal high vertex. This partitions the complete crossing graph into cliques and counts every degree and edge product without a pairwise scan. The positive-load subgraph suffices for the two weight inequalities. [Compatible exit roots](PORT_WEIGHTS_EN.md)

| Intermediate wall \(Z\) | Physical crossings | Positive-load crossings | Maximum full degree | Maximum loaded degree | \(J_*\) | Compatible ordered product sum |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| \(2^{32}\) | 7 | 7 | 2 | 2 | 51,811 | 11,479,052,222 |
| \(2^{33}\) | 13 | 5 | 1 | 1 | 51,811 | 11,478,830,672 |
| \(2^{34}\) | 21 | 3 | 1 | 1 | 51,811 | 11,478,830,672 |
| \(2^{36}\) | 89 | 2 | 3 | 1 | 51,811 | 11,478,830,672 |
| \(2^{40}\) | 1,331 | 2 | 4 | 1 | 51,811 | 11,478,830,672 |
| \(2^{43}\) | 10,075 | 2 | 5 | 1 | 51,811 | 11,478,830,672 |
| \(\lfloor X/8\rfloor\) | 18,319 | 2 | 3 | 1 | 51,811 | 11,478,830,672 |

At each \(Z\ge2Y\) the same disjoint cohorts of twelve and three first labels feed the last departures of the two arms with loads 110,776 and 51,811. At the last wall the departures are 11,827,172,688,191 and 13,305,569,274,215. The sums of squared loads and the charge to the smaller endpoint give, for example at \(Z=2^{36}\), the respective upper bounds 14,955,701,897 and 16,847,590,114 using the empirical degree and \(\sum_p J(p)\). The compatible product is exact for the target mass at six cuts. The change in crossing heights preserves the two label cohorts in this example.

## Population-sized dip walls

For the adaptive-cut criterion, count all upper-band starts on each port that reach the selected meeting within its full clock. For each port record the smallest integer wall that places at least half of that population strictly below it on a premeeting departure. At the second large quarter cap the clocked port counts are 137,986 and 61,027 and the half-population walls are 1,873,524,828 and 2,667,577,344. The wall values stay the same just before peak expiry while the counts grow to 278,775 and 122,729. At the first large quarter cap, the heavier port has a larger empirical half-population wall, 1,560,281,088 against 780,140,544. The proof's walls concern sufficient upper thresholds for finding a dip on each side. [Adaptive-cut criterion](ADAPTIVE_CUT_EN.md)

In eight selected high meetings, the half-population wall multiplied by its port count and divided by \(X\) ranges from about 0.59 to 3.73. The proof walls \(X(L+1)^2/U\) with illustrative constant one already exceed \(X\) on these finite instances. The deepest observed departures on each pair of ports give actual incomparable mergers with effective exponents \(\log m/\log(\max(a,b)\min(a,b)^{1-\delta})\) between approximately 1.16 and 1.40. This calculation measures finite merger geometry and leaves the required uniform pointwise estimate open.

## Reproduction

From the repository root, run the self-contained Python 3.10+ replay. It checks twelve physical meeting receipts, including fractional activation walls, the strict expiry peak and last-crossing cohorts at seven intermediate walls. It also replays three parity witnesses and the small dual-exposure witness. It uses only the standard library.

```sh
python3 -OB notes/post_v7_research_2026-11-24_r4_followup/verification/check_numerics.py
```

For the broader scans, enter `work/post_v7_research_2026-11-24_r4_followup/` from the repository root. The input manifests specify every selected fiber, wall and meeting. The sixteen independent arm scans may take several minutes in total. The event and profile cross-check compares exact masses, unit restrictions, odd exposure, the two port populations and the cap-sweep endpoints.

```sh
xargs python3 -OB weighted_gates.py \
  --lower-cap 26265946892731 --lower-cap 134718888901435 --lower-cap 206158430203 \
  < profile_cases.txt > weighted_gates_complete.jsonl
c++ -O3 -march=native -std=c++20 -Wall -Wextra -Wconversion -Wpedantic \
  meeting_parity.cpp -o meeting_parity
./meeting_parity < meeting_cases.tsv > meeting_parity_all.log
python3 -OB sweep_shared_peak.py \
  6566486723183:26265946892732:1073741824 \
  6566486723183:26265946892732:2147483648 \
  33679722225359:134718888901436:2147483648 \
  33679722225359:134718888901436:4294967296 > sweep_shared_peak.jsonl
python3 -OB verify_receipts.py --arms meeting_parity_all.log
python3 -OB parity_witnesses.py
python3 -OB narrow_wall.py
python3 -OB clock_exposure.py
python3 -OB last_crossings.py
python3 -OB dual_exposure_search.py 768 16384 31312 31313 65536 262144
python3 -OB adaptive_population.py
```

To reproduce the equal-clock diagnostics, run `./meeting_parity --equal-clock < meeting_cases.tsv`. To reproduce the short unit-label screen, use the earlier exact peak record file and compile the earlier peak traversal under the new work directory. The full peak pass took about 131 seconds with a peak resident set of about 69 MB. The continuous high-label interval calculation takes about one second after the peak pass.

```sh
c++ -O3 -std=c++17 -Wall -Wextra -Wconversion -Wpedantic \
  ../post_v7_research_2026-11-24_r4/low_label_peak_search.cpp -o peak_probe
python3 -OB high_unit_gate.py blocks 2147483648 > high_unit_2p31_blocks.tsv
./peak_probe probes 8388608 2147483648 \
  < high_unit_2p31_blocks.tsv > high_unit_2p31_candidates.tsv
python3 -OB high_unit_gate.py report 2147483648 high_unit_2p31_candidates.tsv > high_unit_2p31.jsonl
python3 -OB high_unit_intervals.py 2147483648 high_unit_2p31_candidates.tsv > high_unit_intervals_2p31.jsonl
python3 -OB verify_high_catalog.py
```
