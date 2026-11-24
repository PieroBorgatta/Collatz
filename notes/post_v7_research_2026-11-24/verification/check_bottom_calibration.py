"""Produce complete exact lower-entrance certificates on the replay targets."""

from fractions import Fraction
import json

from check_antichain_optima import FIXTURES, extend_odd, odd_edge, power_gain, require, serialize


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
    labelled = max_prefix = max_full = 0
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
        if known is None:
            continue
        suffix_depth, weight = anchors[u]
        odd_depth = depth + suffix_depth
        require(odd_depth == known[0], ("inconsistent first clock", v, u))
        correction = v * power_gain(known[0], known[1]) / target
        require(0 < correction <= weight <= 1, ("bad calibrated weight", v, u))
        actual_weight += correction
        for j in range(3):
            sums[j] += weight * odd_depth**j
        labelled += 1
        max_full = max(max_full, odd_depth)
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
        "mean_bottom_suffix_weights": [serialize(value / denominator) for value in sums],
        "mean_bottom_true_weights": serialize(actual_weight / denominator),
        "lambda_decimal": float(sums[0] / denominator),
        "weighted_mean_odd_clock": float(sums[1] / sums[0]),
    }


def main():
    results = [census(parent, target, bits)
               for parent, target in FIXTURES for bits in (12, 14, 16)]
    print(json.dumps(results, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
