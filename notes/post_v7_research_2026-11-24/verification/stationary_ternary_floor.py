"""Exact low stationary Syracuse density cylinders with a cyclic recurrence."""

from argparse import ArgumentParser
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
import json

from backward_charge_model import exact_log_interval, require


def stationary_row(previous, denominator):
    previous_modulus = len(previous)
    modulus = 3 * previous_modulus
    period = 2 * previous_modulus
    cycle = [1]
    for _ in range(1, period):
        cycle.append(2 * cycle[-1] % modulus)
    require((2 * cycle[-1]) % modulus == 1, ("wrong order", modulus))
    require(len(set(cycle)) == period, ("nonprimitive cycle", modulus))
    a = [previous[(v - 1) // 3] if v % 3 == 1 else 0 for v in cycle]
    current = 0
    for e in range(1, period + 1):
        current = 2 * current + a[e % period]
    initial = current
    result = [0] * modulus
    dyadic_factor = (1 << period) - 1
    next_denominator = denominator * dyadic_factor
    for j, unit in enumerate(cycle):
        result[unit] = current
        following = a[(j + 1) % period]
        current = 2 * current - ((following << period) - following)
    require(current == initial and min(result) >= 0, ("cyclic recurrence", modulus))
    require(sum(result) == next_denominator, ("normalization", modulus))
    for r, weight in enumerate(previous):
        children = result[r] + result[r + previous_modulus] + result[r + 2 * previous_modulus]
        require(children == weight * dyadic_factor, ("inconsistent ternary parent", modulus, r))
    return result, next_denominator


def direct_row(previous, denominator):
    """Independent summation over source residues and geometric exponent classes."""
    modulus = 3 * len(previous)
    period = 2 * len(previous)
    e_denominator = (1 << period) - 1
    inverse_two = pow(2, -1, modulus)
    result = [Fraction(0) for _ in range(modulus)]
    for source, weight in enumerate(previous):
        if weight:
            state = 1 + 3 * source
            for exponent in range(1, period + 1):
                state = state * inverse_two % modulus
                result[state] += Fraction(weight << (period - exponent),
                                          denominator * e_denominator)
    return result


def big_int_digest(value):
    return sha256(value.to_bytes((value.bit_length() + 7) // 8, "big")).hexdigest()


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("depth", type=int, default=8, nargs="?")
    parser.add_argument("--intervals", type=Path)
    args = parser.parse_args()
    require(1 <= args.depth <= 10, "verified memory range is depths 1 through 10")
    intervals = {}
    if args.intervals:
        header, *lines = args.intervals.read_text().splitlines()
        require(header == "depth modulus residue lower upper scale max_width", "invalid interval header")
        for line in lines:
            depth, modulus, residue, lower, upper, scale, _ = map(int, line.split())
            require(depth not in intervals, ("duplicate interval", depth))
            require(modulus == 3**depth and 0 < residue < modulus and residue % 3,
                    ("invalid minimizing cylinder", line))
            intervals[depth] = residue, Fraction(lower, scale), Fraction(upper, scale)
    weights, denominator = [1], 1
    rows = []
    previous_minimum = Fraction(3, 2)
    precision = 10**12
    log_lower, _ = exact_log_interval(Fraction(4, 3))
    for depth in range(1, args.depth + 1):
        result, next_denominator = stationary_row(weights, denominator)
        if depth <= 4:
            require(direct_row(weights, denominator) ==
                    [Fraction(w, next_denominator) for w in result],
                    ("direct recurrence mismatch", depth))
        weights, denominator = result, next_denominator
        best_weight, best_residue = min((w, r) for r, w in enumerate(weights) if r % 3)
        density = Fraction(best_weight * len(weights), denominator)
        require(0 < density <= previous_minimum, ("monotonicity", depth))
        if args.intervals:
            reported_residue, lower, upper = intervals[depth]
            reported_density = Fraction(weights[reported_residue] * len(weights), denominator)
            require(lower <= density <= reported_density <= upper,
                    ("minimum and reported cylinder must lie within interval", depth))
        previous_minimum = density
        k_infinity_lower = log_lower / (2 * density)
        rows.append(dict(
            depth=depth,
            modulus=len(weights),
            minimizing_residue=best_residue,
            alpha_lower_numerator=(precision * density).__floor__(),
            alpha_upper_numerator=(precision * density).__ceil__(),
            limit_lower_numerator=(precision * k_infinity_lower).__floor__(),
            denominator=precision,
            exact_mass_numerator_sha256=big_int_digest(best_weight),
            exact_mass_denominator_sha256=big_int_digest(denominator),
        ))
    print(json.dumps(rows, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
