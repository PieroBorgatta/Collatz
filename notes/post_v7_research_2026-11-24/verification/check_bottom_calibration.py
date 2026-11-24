"""Produce complete exact lower-entrance certificates on the replay targets."""

from argparse import ArgumentParser
from fractions import Fraction
import json

from check_antichain_optima import FIXTURES, extend_odd, odd_edge, ordinary_edge, power_gain, require, serialize


def ordinary_suffix(value, known):
    prefix = []
    while value not in known:
        prefix.append(value)
        require(len(prefix) < 16384, ("unresolved ordinary suffix", prefix[0]))
        value = ordinary_edge(value)
    result = known[value]
    for previous in reversed(prefix):
        if result is not None:
            elapsed, odds, peak = result
            result = elapsed + 1, odds + previous % 2, max(peak, previous if previous % 2 else 0)
        known[previous] = result
    return result


def census(parent, target, bits):
    cutoff = 2**bits
    left = 65 * cutoff // 64
    power = Fraction(65, 64) ** 1000
    require(cutoff <= power <= cutoff**2, ("bottom scale", bits))
    traces = {target: (0, 0, target), parent: None, 1: None}
    for v in range(1, cutoff, 2):
        extend_odd(v, traces)
    anchors = {
        v: (traces[v][0], v * power_gain(traces[v][0], traces[v][1]) / target)
        for v in range(1, cutoff, 2) if traces[v] is not None
    }
    sums = [Fraction(0), Fraction(0), Fraction(0)]
    actual_weight = Fraction(0)
    peak_cuts = [left * 2**j for j in range(1, 7)] + [left**2]
    peak_weights = [Fraction(0) for _ in peak_cuts]
    labelled = max_prefix = max_full = max_peak = 0
    ordinary = {1: None, parent: None, target: (0, 0, target)}
    for v in range(left + 1, 2 * left, 2):
        u, depth = v, 0
        while u > cutoff:
            u, _ = odd_edge(u)
            depth += 1
            require(depth < 4096, ("unresolved first landing", v))
        max_prefix = max(max_prefix, depth)
        extend_odd(v, traces)
        known = traces[v]
        require((u in anchors) == (known is not None), ("mark census", v, u))
        direct = ordinary_suffix(v, ordinary)
        require((direct is None) == (known is None), ("ordinary entrance mark", v, u))
        if known is None:
            continue
        require(direct == (known[0] + known[1], known[0], known[2]),
                ("ordinary clock and odd peak", v, known, direct))
        suffix_depth, weight = anchors[u]
        odd_depth = depth + suffix_depth
        require(odd_depth == known[0], ("inconsistent first clock", v, u))
        correction = v * power_gain(known[0], known[1]) / target
        require(0 < correction <= weight <= 1, ("bad calibrated weight", v, u))
        actual_weight += correction
        for j in range(3):
            sums[j] += weight * odd_depth**j
        for j, threshold in enumerate(peak_cuts):
            if known[2] >= threshold:
                peak_weights[j] += weight
        labelled += 1
        max_full = max(max_full, odd_depth)
        max_peak = max(max_peak, known[2])
    denominator = left // 2
    return {
        "excluded_parent": parent,
        "target": target,
        "cutoff": cutoff,
        "bottom_left": left,
        "bottom_samples": denominator,
        "eligible_entrances": len(anchors),
        "classified_sources": denominator,
        "marked_sources": labelled,
        "max_bottom_odd_passage": max_prefix,
        "max_bottom_first_arrival_odd": max_full,
        "max_bottom_marked_odd_peak": max_peak,
        "max_marked_suffix_odd_peak": max(traces[v][2] for v in anchors),
        "bottom_peak_tail_mean": {str(cut): serialize(weight / denominator)
                                  for cut, weight in zip(peak_cuts, peak_weights)},
        "mean_bottom_suffix_weights": [serialize(value / denominator) for value in sums],
        "mean_bottom_true_weights": serialize(actual_weight / denominator),
        "lambda_decimal": float(sums[0] / denominator),
        "weighted_mean_odd_clock": float(sums[1] / sums[0]) if sums[0] else None,
    }


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--bits", nargs="+", type=int, default=[12, 14, 16])
    parser.add_argument("--pair", nargs=2, action="append", type=int, metavar=("PARENT", "TARGET"))
    args = parser.parse_args()
    require(all(bits >= 1 for bits in args.bits), "positive cutoff exponents only")
    fixtures = args.pair or FIXTURES
    for parent, target in fixtures:
        require(1 < parent < 2**min(args.bits) and 1 < target < 2**min(args.bits)
                and parent % 2 and target % 2 and odd_edge(parent)[0] == target,
                ("need a positive odd parent and target below all cutoffs", parent, target))
    results = [census(parent, target, bits)
               for parent, target in fixtures for bits in sorted(set(args.bits))]
    print(json.dumps(results, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
