"""Exact peak and descending residual constants from binomial sums."""

from argparse import ArgumentParser
from fractions import Fraction
import json


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def truncated_compositions(depth, cutoff, base):
    """Return the numerator of the sum of base**(-total) over words."""
    numerator = 0
    compositions = 1
    for total in range(depth, cutoff + 1):
        numerator = base * numerator + compositions
        compositions = compositions * total // (total - depth + 1)
    return Fraction(numerator, base**cutoff)


def independently_enumerated_compositions(depth, cutoff, base):
    if depth == 0:
        return Fraction(1)
    return sum(
        Fraction(1, base**first)
        * independently_enumerated_compositions(depth - 1, cutoff - first, base)
        for first in range(1, cutoff - depth + 2)
    )


def log_interval(value, terms=100):
    ratio = Fraction(value - 1, value + 1)
    series = sum(
        2 * ratio**(2 * k + 1) / (2 * k + 1)
        for k in range(terms)
    )
    first_omitted = 2 * ratio**(2 * terms + 1) / (2 * terms + 1)
    return series, series + first_omitted / (1 - ratio**2)


def exp_interval(value, degree=80):
    require(0 <= value < 10, ("unexpected exponent", value))
    term = total = Fraction(1)
    for index in range(1, degree + 1):
        term *= value / index
        total += term
    tail = term * value / (degree + 1) / (1 - value / (degree + 2))
    return total, total + tail


def outward(interval, scale):
    lower, upper = interval
    return [(scale * lower).__floor__(), (scale * upper).__ceil__()]


def compute(horizon, digits):
    partial = Fraction(0)
    power_three = 1
    for depth in range(1, horizon + 1):
        power_three *= 3
        cutoff = power_three.bit_length() - 1
        fair_positive = truncated_compositions(depth, cutoff, 2)
        tilted_negative = 1 - power_three * truncated_compositions(depth, cutoff, 4)
        require(0 <= fair_positive <= 1 and 0 <= tilted_negative <= 1,
                ("invalid term", depth))
        partial += (fair_positive + tilted_negative) / depth

    tail_bound = 40 * Fraction(19, 20)**(horizon + 1) / (horizon + 1)
    rational_scale = 10**45
    left, right = outward((partial, partial + tail_bound), rational_scale)
    lower_exp, _ = exp_interval(Fraction(left, rational_scale))
    _, upper_exp = exp_interval(Fraction(right, rational_scale))
    numerator_low, numerator_high = 1 / upper_exp, 1 / lower_exp

    lower_ln2, upper_ln2 = log_interval(2)
    lower_ln3, upper_ln3 = log_interval(3)
    lower_positive_drift = lower_ln3 - Fraction(4, 3) * upper_ln2
    upper_positive_drift = upper_ln3 - Fraction(4, 3) * lower_ln2
    lower_negative_drift = 2 * lower_ln2 - upper_ln3
    upper_negative_drift = 2 * upper_ln2 - lower_ln3
    require(min(lower_positive_drift, lower_negative_drift) > 0, "drift signs")

    scale = 10**digits
    return {
        "denominator": scale,
        "ascending_peak_constant_numerators": outward(
            (numerator_low / upper_positive_drift, numerator_high / lower_positive_drift),
            scale,
        ),
        "descending_residual_transform_numerators": outward(
            (numerator_low / upper_negative_drift, numerator_high / lower_negative_drift),
            scale,
        ),
        "common_exponent_tail_upper_numerator": (scale * tail_bound).__ceil__(),
    }


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--horizon", type=int, default=1024)
    parser.add_argument("--digits", type=int, default=23)
    args = parser.parse_args()
    require(1 <= args.horizon <= 2048, "horizon outside the resource bound")
    require(1 <= args.digits <= 40, "digits outside the rounding bound")
    checks = 0
    for depth in range(1, 9):
        max_degree = (3**depth).bit_length() - 1
        for cutoff in range(depth, max_degree + 3):
            for base in (2, 4):
                require(
                    truncated_compositions(depth, cutoff, base)
                    == independently_enumerated_compositions(depth, cutoff, base),
                    ("direct word enumeration mismatch", depth, cutoff, base),
                )
                checks += 1
    print(json.dumps({
        "horizon": args.horizon,
        "independent_finite_word_checks": checks,
        **compute(args.horizon, args.digits),
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
