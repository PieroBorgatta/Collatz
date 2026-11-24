"""Exact finite-radius saturation witnesses from a two-digit ternary gate."""

from argparse import ArgumentParser
from fractions import Fraction
import json

from backward_charge_model import exact_log_interval, require
from stationary_ternary_floor import stationary_row


POWERS = {pow(2, e, 9): e for e in range(6)}


def threshold(n):
    return (3**n - 1).bit_length()


def terminal_exponent(n, cap_exponent):
    return (3**n).bit_length() - 1 + cap_exponent


def prefix_sums(values, index_weight=lambda i: i):
    result = [0]
    for i, value in enumerate(values):
        result.append(result[-1] + index_weight(i) * value)
    return result


def advance(n, cap_exponent, counts, residue):
    middle_cap = terminal_exponent(n + 1, cap_exponent)
    end_cap = terminal_exponent(n + 2, cap_exponent)
    minimum_on_trial = threshold(n)
    total = prefix_sums(counts, lambda _: 1)
    first_moment = prefix_sums(counts)
    eligible = [0] * minimum_on_trial + counts[minimum_on_trial:]
    masses_by_class = [prefix_sums(eligible[r::6], lambda _: 1) for r in range(6)]
    moments_by_class = [prefix_sums(eligible[r::6]) for r in range(6)]
    shifted_residue = [[POWERS.get((residue * pow(2, e - r, 9) - 3) % 9)
                        for r in range(6)] for e in range(6)]
    next_counts = [0] * (end_cap + 1)
    for end in range(n + 2, end_cap + 1):
        low = max(1, end - middle_cap)
        limit = end - low
        index = min(limit, len(counts))
        count = limit * total[index] - first_moment[index]
        for r, exponent_class in enumerate(shifted_residue[end % 6]):
            if exponent_class is not None:
                masses = masses_by_class[r]
                k = min(max(0, (limit - r + 5) // 6), len(masses) - 1)
                first = (low - 1 - exponent_class) // 6
                last = (end - r - 1 - exponent_class) // 6
                count -= (last - first) * masses[k] - moments_by_class[r][k]
        require(count >= 0, ("negative survivor count", n, cap_exponent, end, residue))
        next_counts[end] = count
    return next_counts


def advance_direct(n, cap_exponent, counts, residue):
    middle_cap = terminal_exponent(n + 1, cap_exponent)
    end_cap = terminal_exponent(n + 2, cap_exponent)
    result = [0] * (end_cap + 1)
    inverse_two = pow(2, -1, 9)
    for d, count in enumerate(counts):
        if not count:
            continue
        for first in range(1, middle_cap - d + 1):
            for second in range(1, end_cap - d - first + 1):
                image = pow(inverse_two, first, 9) * (1 + 3 * pow(inverse_two, second, 9)) % 9
                if d < threshold(n) or image != residue:
                    result[d + first + second] += count
    return result


def stopped_gains(cap_exponent, horizon, residue, atom):
    counts = [1]
    common_exponent = terminal_exponent(horizon, cap_exponent)
    total = 0
    for n in range(0, horizon + 1, 2):
        total += sum(c << (common_exponent - d)
                     for d, c in enumerate(counts) if d >= threshold(n))
        if n < horizon:
            counts = advance(n, cap_exponent, counts, residue)
    probability = atom * Fraction(total, 1 << common_exponent)
    require(atom <= probability <= 1, ("invalid stopping probability", cap_exponent, horizon))
    return probability


def audit():
    probes = 0
    for residue in POWERS:
        for cap_exponent in range(8):
            counts = [1]
            for n in range(0, 12, 2):
                direct = advance_direct(n, cap_exponent, counts, residue)
                actual = advance(n, cap_exponent, counts, residue)
                require(direct == actual, ("independent word enumeration", residue, cap_exponent, n))
                counts = actual
                probes += 1
    return probes


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--radius-exponents", type=int, nargs="+", default=[2, 4, 8, 16, 32, 64])
    parser.add_argument("--horizon", type=int, default=192)
    parser.add_argument("--root-cells", type=int, default=10)
    parser.add_argument("--residue", type=int, default=7)
    args = parser.parse_args()
    require(0 <= args.horizon <= 4096 and args.horizon % 2 == 0, "even horizon at most 4096")
    require(args.root_cells >= 1 and min(args.radius_exponents) >= 1, "positive cells and radii")
    require(args.residue in POWERS, "choose a unit residue modulo nine")
    first, first_denominator = stationary_row([1], 1)
    second, second_denominator = stationary_row(first, first_denominator)
    atom = Fraction(second[args.residue], second_denominator)
    log_lower, _ = exact_log_interval(Fraction(4, 3))
    previous = {c: stopped_gains(c, args.horizon, args.residue, atom)
                for c in sorted({r - j - 1 for r in args.radius_exponents
                                 for j in range(min(r, args.root_cells))})}
    require(all(previous[a] <= previous[b] for a, b in zip(sorted(previous), sorted(previous)[1:])),
            "stop probability monotonicity across caps")
    results = []
    scale = 10**12
    for r in sorted(set(args.radius_exponents)):
        gain = sum(previous[r - j - 1] / (1 << j) for j in range(min(r, args.root_cells)))
        lower = log_lower * gain / (36 * atom)
        results.append({"radius_power_of_two": r,
                        "lower_numerator": (scale * lower).__floor__(),
                        "denominator": scale})
    print(json.dumps({"residue": args.residue, "modulus": 9, "atom": str(atom),
                      "horizon": args.horizon, "root_cells": args.root_cells,
                      "independent_prefix_probes": audit(), "lower_bounds": results},
                     indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
