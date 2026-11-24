"""Exact finite transfer bounds for stable labels at one entrance cutoff."""

from argparse import ArgumentParser
from collections import Counter
from fractions import Fraction
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2]
                       / "post_v7_research_2026-11-24" / "verification"))
from check_antichain_optima import odd_edge, power_gain, require, serialize
from check_partial_optima import first_descent_segment, verify_fixture


SLOPES = (Fraction(0), Fraction(1, 10), Fraction(1, 2))


def first_entrance(value, cutoff):
    a = peak = value
    for _ in range(4096):
        if a <= cutoff:
            break
        a = odd_edge(a)[0]
        peak = max(a, peak)
    require(a <= cutoff, ("unresolved entrance", value))
    return a, peak


def entrance_counts(left, cutoff, modulus):
    require(cutoff < left and left % 2 == 0, "need an even octave start above the cutoff")
    counts = Counter()
    by_class = {r: Counter() for r in range(1, modulus, 2)}
    for v in range(left + 1, 2 * left, 2):
        a, _ = first_entrance(v, cutoff)
        counts[a] += 1
        by_class[v % modulus][a] += 1
    require(counts.total() == left // 2, "incomplete entrance histogram")
    return counts, by_class


def anchor_weights(cutoff, vertices):
    known = {v: (v, 0, 0, v) for v in vertices[1:]}
    known.update({1: None, vertices[0]: None})
    weights = {}
    for a in range(1, cutoff, 2):
        v, prefix = a, []
        while v not in known:
            following, exponent = odd_edge(v)
            prefix.append((v, exponent))
            require(len(prefix) < 4096, ("unresolved anchor", a))
            v = following
        tail = known[v]
        for previous, exponent in reversed(prefix):
            if tail is not None:
                target, depth, total, peak = tail
                tail = (target, depth + 1, total + exponent, max(previous, peak))
            known[previous] = tail
        if tail is not None:
            target, depth, total, peak = tail
            weight = Fraction(a, target) * power_gain(depth, total)
            require(0 < weight <= 1, ("invalid anchor correction", a))
            weights[a] = (target, weight, peak)
    return weights


def majorants(sample, reference, relative):
    """Sharp one-sided additive terms, using integers with a common denominator."""
    n, m = sample.total(), reference.total()
    a, b = relative.numerator, relative.denominator
    require(n > 0 and m > 0 and 0 <= a <= b, "need nonempty laws and relative error in [0,1]")
    plus = minus = absent = 0
    for key in sample.keys() | reference.keys():
        x, y = sample[key], reference[key]
        plus += max(0, b * m * x - (b + a) * n * y)
        minus += max(0, (b - a) * n * y - b * m * x)
        if y == 0:
            absent += x
    return Fraction(plus, b * m * n), Fraction(minus, b * m * n), Fraction(absent, n)


def target_transports(vertices):
    result = {}
    transport = Fraction(1)
    for parent, target in reversed(list(zip(vertices, vertices[1:]))):
        correction = transport * Fraction(target, vertices[-1])
        require(0 < correction <= 1, ("invalid terminal correction", target))
        result[target] = correction
        transport *= power_gain(1, odd_edge(parent)[1])
    return result


def weighted_means(counts, weights, transports):
    total = counts.total()
    means = dict.fromkeys(transports, Fraction(0))
    for a, count in counts.items():
        if a in weights:
            target, weight, _ = weights[a]
            means[target] += count * weight
    aggregate = sum(factor * means[y] for y, factor in transports.items())
    return {y: mass / total for y, mass in means.items()}, aggregate / total


def summaries(sample, reference):
    output = []
    for relative in SLOPES:
        plus, minus, support_loss = majorants(sample, reference, relative)
        output.append({
            "relative_allowance": serialize(relative),
            "above": serialize(plus),
            "below": serialize(minus),
            "unseen_reference_support": serialize(support_loss),
        })
    return output


def mark_mixture_bounds(sample, reference, relative):
    plus = sum(max(0, sample[y] - (1 + relative) * mass) for y, mass in reference.items())
    minus = sum(max(0, (1 - relative) * mass - sample[y]) for y, mass in reference.items())
    return plus, minus


def residue_extrema(by_class, overall, means, weights, transports, modulus):
    merged = {r: Counter() for r in range(1, modulus, 2)}
    for residue, counts in by_class.items():
        merged[residue % modulus].update(counts)
    maximum = absolute = mark_maximum = Fraction(0)
    worst_residue = None
    for residue, counts in merged.items():
        plus, minus, support = majorants(counts, overall, Fraction(1, 10))
        require(support == 0, "a class introduced support absent from its own octave")
        if max(plus, minus) > maximum:
            maximum = max(plus, minus)
            worst_residue = residue
        plus, minus, _ = majorants(counts, overall, Fraction(0))
        require(plus == minus, "different total variation distances")
        absolute = max(absolute, plus)
        class_means, _ = weighted_means(counts, weights, transports)
        mark_maximum = max(mark_maximum, *mark_mixture_bounds(class_means, means, Fraction(1, 10)))
    return {"modulus": modulus, "maximum_total_variation": serialize(absolute),
            "maximum_additive_at_relative_1_10": serialize(maximum), "worst_residue": worst_residue,
            "maximum_mark_mixture_additive_at_relative_1_10": serialize(mark_maximum)}


def bottom_peak_tails(left, cutoff, weights, transports, thresholds):
    result = dict.fromkeys(thresholds, Fraction(0))
    for v in range(left + 1, 2 * left, 2):
        a, arrival_peak = first_entrance(v, cutoff)
        if a not in weights:
            continue
        target, weight, suffix_peak = weights[a]
        peak = max(arrival_peak, suffix_peak)
        for height in thresholds:
            if peak >= height:
                result[height] += transports[target] * weight
    return {height: serialize(weight / (left // 2)) for height, weight in result.items()}


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--source-bits", type=int, nargs="+", default=[19, 20])
    args = parser.parse_args()
    require(all(bits > 17 for bits in args.source_bits), "source octaves must start above the cutoff")
    cutoff = 2**17
    base_left = cutoff * 65 // 64
    vertices = first_descent_segment(703)
    verify_fixture(*vertices[-2:])
    require(len(vertices) == 52 and vertices[-1] == 157 and max(vertices) < cutoff,
            "unexpected supplied 703 segment")
    weights = anchor_weights(cutoff, vertices)
    transports = target_transports(vertices)
    modulus = 144
    bottom, _ = entrance_counts(base_left, cutoff, 2)
    base_marks, base_aggregate = weighted_means(bottom, weights, transports)
    output = []
    for bits in args.source_bits:
        counts, classes = entrance_counts(2**bits, cutoff, modulus)
        means, aggregate = weighted_means(counts, weights, transports)
        mixture = []
        for relative in SLOPES:
            above, below = mark_mixture_bounds(means, base_marks, relative)
            mixture.append({"relative_allowance": serialize(relative), "above": serialize(above),
                            "below": serialize(below)})
        output.append({
            "scale_bits": bits,
            "sample_count": counts.total(),
            "support_size": len(counts),
            "finite_transfer": summaries(counts, bottom),
            "mark_mixture_transfer": mixture,
            "residue_transfer_within_octave": [
                residue_extrema(classes, counts, means, weights, transports, m) for m in (12, 36, 144)
            ],
            "weighted_segment_mean": serialize(aggregate),
            "weighted_mark_means": [{
                "parent": parent, "target": target,
                "bottom_mean": serialize(base_marks[target]),
                "top_mean": serialize(means[target]),
            } for parent, target in zip(vertices, vertices[1:])],
        })
    print(json.dumps({
        "cutoff": cutoff, "bottom_left": base_left, "bottom_count": bottom.total(),
        "bottom_support_size": len(bottom), "bottom_segment_mean": serialize(base_aggregate),
        "weighted_bottom_odd_peak_tails": bottom_peak_tails(
            base_left, cutoff, weights, transports, [2**bits for bits in args.source_bits]
        ),
        "scale_comparisons": output,
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
