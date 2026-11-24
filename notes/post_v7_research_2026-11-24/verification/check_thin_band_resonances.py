"""Find the first strict geometric resonance of a thin band with rational logs."""

from argparse import ArgumentParser
from fractions import Fraction
from math import comb
import json

from backward_charge_model import exact_log_interval, require


def interval_abs(low, high):
    if low >= 0:
        return low, high
    if high <= 0:
        return -high, -low
    return 0, max(-low, high)


def convergence_records(two, three):
    low, high = three[0] / two[1], three[1] / two[0]
    older_num, older_den = 0, 1
    old_num, old_den = 1, 0
    while True:
        term = low.numerator // low.denominator
        require(term == high.numerator // high.denominator, "insufficient rational-log precision")
        num = term * old_num + older_num
        den = term * old_den + older_den
        error = interval_abs(den * three[0] - num * two[1], den * three[1] - num * two[0])
        yield den, num, error
        require(low > term, "continued-fraction interval touches an integer")
        low, high = 1 / (high - term), 1 / (low - term)
        older_num, old_num = old_num, num
        older_den, old_den = old_den, den


def first_record(radius, two, three):
    delta_low, delta_high = exact_log_interval(radius)
    for m, d, (error_low, error_high) in convergence_records(two, three):
        if error_high < delta_low:
            return m, d
        if error_low < delta_high:
            require(m <= 100000, ("insufficient precision to decide strict overlap", radius, m, d))
            if strictly_inside(3**m, 1 << d, radius):
                return m, d


def strictly_inside(three_power, two_power, radius):
    left, right = sorted((three_power, two_power))
    return right * radius.denominator < left * radius.numerator


def first_direct(radius, maximum):
    three_power = 1
    for m in range(1, maximum + 1):
        three_power *= 3
        d = three_power.bit_length() - 1
        for exponent in (d, d + 1):
            if strictly_inside(three_power, 1 << exponent, radius):
                return m, exponent
    return None


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--width-exponents", nargs="+", type=int,
                        default=[3, 4, 5, 6, 8, 10, 12, 16, 20, 24, 30, 36, 40])
    args = parser.parse_args()
    require(all(3 <= k <= 64 for k in args.width_exponents), "use widths with exponent from 3 to 64")
    two = exact_log_interval(Fraction(2), terms=96)
    three = exact_log_interval(Fraction(3), terms=96)
    out = []
    for k in args.width_exponents:
        radius = 1 + Fraction(1, 1 << k)
        m, d = first_record(radius, two, three)
        audited = m <= 10000
        if audited:
            require(first_direct(radius, m) == (m, d), ("continued-fraction audit", radius, m, d))
        row = {"width_power_of_two": -k, "odd_depth": m, "total_gap": d,
               "direct_integer_audit": audited}
        if audited:
            row["binomial_probability_bit_exponent_upper"] = comb(d - 1, m - 1).bit_length() - d
        out.append(row)
    print(json.dumps(out, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
