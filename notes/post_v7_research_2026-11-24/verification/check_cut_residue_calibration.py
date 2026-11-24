"""Measure the exact finite ternary distribution of a marked high cut."""

from argparse import ArgumentParser
from fractions import Fraction
import json

from check_antichain_optima import FIXTURES, independent_ordinary_graph, require, serialize
from stationary_ternary_floor import stationary_row


def residue_check(weights, first_exit, stationary, denominator):
    modulus = len(stationary)
    unit_count = 2 * modulus // 3
    bins = [Fraction(0) for _ in stationary]
    for v in first_exit:
        bins[v % modulus] += weights[v]
    mass = sum(bins, Fraction(0))
    require(mass > 0 and not any(bins[::3]), "empty cut or nonzero nonunit mass")
    normalized = [b / mass for b in bins]
    uniform = Fraction(1, unit_count)
    deviation = sum((abs(normalized[r] - uniform) for r in range(1, modulus) if r % 3), Fraction(0)) / 2
    density_mean = sum((normalized[r] * Fraction(stationary[r] * modulus, denominator)
                        for r in range(modulus)), Fraction(0))
    return {"ternary_modulus": modulus, "maximum_bin_mass": serialize(max(normalized)),
            "total_variation": serialize(deviation), "total_variation_decimal": float(deviation),
            "stationary_row_test_mean": serialize(density_mean),
            "stationary_row_test_mean_decimal": float(density_mean)}


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--bits", nargs="+", type=int, default=[11, 13, 15, 17, 19])
    parser.add_argument("--digits", nargs="+", type=int, default=[2, 3, 4])
    args = parser.parse_args()
    require(7 <= min(args.bits) <= max(args.bits) <= 20, "checked source scales")
    require(1 <= min(args.digits) <= max(args.digits) <= 7, "checked ternary precision")
    rows = []
    current, divisor = [1], 1
    for digits in range(1, max(args.digits) + 1):
        current, divisor = stationary_row(current, divisor)
        if digits in args.digits:
            rows.append((current, divisor))
    result = []
    for parent, target in FIXTURES:
        for bits in sorted(set(args.bits)):
            low = 2**bits
            _, weights, cut = independent_ordinary_graph(target, parent, low, 2 * low, None)
            _, capped_weights, capped_cut = independent_ordinary_graph(target, parent, low, 2 * low, 6 * low)
            require(capped_cut == cut and all(capped_weights[v] == weights[v] for v in cut),
                    ("first exit is unchanged by the octave peak guard", parent, target, bits))
            result.append({"parent": parent, "target": target, "cutoff_bits": bits,
                           "cut_size": len(cut),
                           "residue_checks": [residue_check(weights, cut, row, d) for row, d in rows]})
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
