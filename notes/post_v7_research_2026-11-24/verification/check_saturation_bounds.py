"""Turn certified cylinder masses into finite-dilation saturation lower bounds."""

from argparse import ArgumentParser
from fractions import Fraction
from math import factorial
from pathlib import Path
import json

from backward_charge_model import exact_log_interval, require


def record_for_row(row):
    depth, modulus, residue, lower, upper, scale, _ = row
    require(modulus == 3**depth and residue % 3, ("stationary cylinder", row))
    a_lower, a_upper = Fraction(lower, scale), Fraction(upper, scale)
    p_lower = a_lower / modulus
    q, _ = exact_log_interval(Fraction(4, 3))
    # Each power-of-two root band contributes half the remaining q integral.
    initial_ratio = 256
    burn_in = 256
    trials = (8 / p_lower).__ceil__()
    last_depth = burn_in + (trials - 1) * depth
    exponent = initial_ratio.bit_length() + 4 * last_depth
    hit_log = trials * p_lower
    miss = 1 / sum((hit_log**j / factorial(j) for j in range(25)), Fraction(0))
    rho = Fraction(19, 20)
    bad = miss + rho**burn_in / (1 - rho) + Fraction(16, 27)**burn_in
    finite = (1 - bad) * q * Fraction(initial_ratio - 1, initial_ratio) / (2 * a_upper)
    infinity = q / (2 * a_upper)
    precision = 10**12
    return {
        "depth": depth,
        "cylinder": residue,
        "modulus": modulus,
        "stationary_density_upper_numerator": (precision * a_upper).__ceil__(),
        "burn_in_depth": burn_in,
        "trial_count": trials,
        "finite_dilation_power_of_two": exponent,
        "finite_LB_numerator": (precision * finite).__floor__(),
        "infinite_LB_numerator": (precision * infinity).__floor__(),
        "denominator": precision,
    }


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("intervals", type=Path)
    parser.add_argument("--depths", type=int, nargs="+", default=[2, 5, 9, 12, 15])
    args = parser.parse_args()
    raw = args.intervals.read_text().splitlines()
    require(raw[0] == "depth modulus residue lower upper scale max_width", "invalid interval header")
    rows = [tuple(map(int, line.split())) for line in raw[1:]]
    data = [record_for_row(row) for row in rows if row[0] in args.depths]
    require(len(data) == len(set(args.depths)), "something is missing at selected depths")
    print(json.dumps(data, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
