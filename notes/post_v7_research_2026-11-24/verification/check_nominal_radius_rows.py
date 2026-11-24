"""Replay the finite continued-fraction grid used in thin source bands."""

from argparse import ArgumentParser
from fractions import Fraction
import json

from backward_charge_model import exact_log_interval, require
from check_thin_band_resonances import convergence_records


def rounded_radius(numerator, anchor):
    exponent = numerator.bit_length() - anchor.bit_length()
    require(exponent >= 1, "ceiling exponent must be positive in this replay")
    if anchor << exponent < numerator:
        exponent += 1
    scaled = anchor << exponent
    require(numerator <= scaled < 2 * numerator, "invalid nominal radius")
    return scaled


def retain_rows(anchor, start, count, radius):
    numerator = (1 << 100) * 3**start
    successes = 0
    for _ in range(count):
        scaled = rounded_radius(numerator, anchor)
        center = scaled**3 * radius.denominator**2
        common = numerator**3
        if radius.numerator * radius.denominator * common <= center <= radius.numerator**2 * common:
            successes += 1
        numerator *= 3
    return successes


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--width-exponents", nargs="+", type=int, default=[2, 3, 4, 5, 6])
    args = parser.parse_args()
    require(all(2 <= d <= 8 for d in args.width_exponents), "checked widths are 2^-2 through 2^-8")
    ln_two = exact_log_interval(Fraction(2), terms=96)
    ln_three = exact_log_interval(Fraction(3), terms=96)
    rows = []
    for exponent in args.width_exponents:
        radius = 1 + Fraction(1, 1 << exponent)
        delta, _ = exact_log_interval(radius)
        minimum = (24 * ln_two[1] / delta).__ceil__()
        q = next(q for q, _, _ in convergence_records(ln_two, ln_three) if q >= minimum)
        expected = (q * delta / (3 * ln_two[1])).__floor__() - 4
        require(1 <= expected and q <= 50000, "grid bound outside the checked size")
        counts = [retain_rows(anchor, first, q, radius)
                  for anchor in (53, 71, 1001, 100003)
                  for first in (3, 7, 19, 43)]
        require(min(counts) >= expected, ("buffered phase count", radius, q, counts))
        rows.append({"radius": str(radius), "period": q, "phase_checks": len(counts),
                     "smallest_retained_count": min(counts), "proved_count_floor": expected})
    print(json.dumps(rows, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
