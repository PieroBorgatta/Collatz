"""Certify the finite CRT loss at an isolated thin-band resonance."""

from argparse import ArgumentParser
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import comb
import json

from backward_charge_model import exact_log_interval, require
from check_antichain_optima import odd_edge
from check_thin_band_resonances import first_direct, strictly_inside


def inverse_residue_counts(depth, total):
    modulus = 3**(depth + 1)
    low_modulus = modulus // 3
    three = [3**(depth - 1 - i) for i in range(depth)]
    inverse = pow(2, -total, modulus)
    counts = Counter()
    for partials in combinations(range(1, total), depth - 1):
        offset = three[0] + sum(factor << gap for factor, gap in zip(three[1:], partials))
        excluded = offset * inverse % modulus
        counts[(excluded + low_modulus) % modulus] += 1
        counts[(excluded + 2 * low_modulus) % modulus] += 1
    require(sum(counts.values()) == 2 * comb(total - 1, depth - 1), "incorrect inverse lift mass")
    return counts


def forward_residue_counts(depth, total):
    modulus = 3**(depth + 1)
    period = 3 << (total + 1)
    counts = Counter()
    for source in range(1, period, 2):
        if source % 3 == 0:
            continue
        state, elapsed = source, 0
        for j in range(depth):
            state, exponent = odd_edge(state)
            elapsed += exponent
            if elapsed + depth - j - 1 > total:
                break
        else:
            if elapsed == total:
                counts[state % modulus] += 1
    return counts


def remaining_upper(radius, omitted_depth, through):
    bound = Fraction(0)
    numerator = 1
    for depth in range(1, through + 1):
        numerator *= 3
        if depth == omitted_depth:
            continue
        for exponent in (numerator.bit_length() - 1, numerator.bit_length()):
            two = 1 << exponent
            if strictly_inside(numerator, two, radius):
                overlap = radius * Fraction(min(numerator, two), max(numerator, two))
                _, log_upper = exact_log_interval(overlap)
                bound += log_upper * Fraction(comb(exponent - 1, depth - 1), 3 * two)
    _, log_radius_upper = exact_log_interval(radius)
    # sqrt(3)/(2*sqrt(2)-1) < 19/20 and sqrt(radius) < 2.
    require(Fraction(173206, 100000)**2 > 3 and Fraction(141421, 100000)**2 < 2,
            "square-root enclosures")
    rho = Fraction(19, 20)
    require(Fraction(173206, 100000) / (2 * Fraction(141421, 100000) - 1) < rho,
            "Chernoff enclosure")
    return bound + Fraction(2, 3) * log_radius_upper * rho**(through + 1) / (1 - rho)


def record(radius, through):
    pair = first_direct(radius, 15)
    require(pair is not None, ("width needs a first resonance through odd depth 15", radius))
    depth, total = pair
    gain = Fraction(3**depth, 2**total)
    ratio = max(gain, 1 / gain)
    require(radius < ratio**2 and total <= 20, ("outside the checked disjoint-star range", radius))
    inverse = inverse_residue_counts(depth, total)
    ordinary = forward_residue_counts(depth, total)
    require(inverse == ordinary, ("full dyadic ordinary-forward versus inverse-CRT disagreement", radius))
    loss_per_interval = sum((min(1, gain * n) for n in inverse.values()), Fraction(0)) / (2 * 3**(depth + 1))
    log_lower, log_upper = exact_log_interval(radius / ratio)
    lower = loss_per_interval * log_lower
    upper = loss_per_interval * log_upper + remaining_upper(radius, depth, through)
    precision = 10**12
    return {
        "radius": str(radius), "first_resonant_odd_depth": depth, "total_gap": total,
        "words": comb(total - 1, depth - 1), "maximum_in_degree": max(inverse.values()),
        "classes_with_edges": len(inverse), "CRT_loss_per_log_overlap": str(loss_per_interval),
        "independent_forward_period": 3 << (total + 1),
        "remaining_odd_horizon": through, "denominator": precision,
        "lower_deficit_numerator": (precision * lower).__floor__(),
        "upper_deficit_numerator": (precision * upper).__ceil__(),
    }


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--radii", nargs="+", type=Fraction, default=[Fraction(17, 16), Fraction(65, 64)])
    parser.add_argument("--through", type=int, default=512)
    args = parser.parse_args()
    require(20 <= args.through <= 4096 and all(1 < r <= Fraction(6, 5) for r in args.radii),
            "choose thin rational radii and a tail horizon within the checked range")
    print(json.dumps([record(radius, args.through) for radius in args.radii], indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
