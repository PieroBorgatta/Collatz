"""Replay small symbolic coefficients by direct sink enumeration."""

import argparse
from collections import defaultdict
from fractions import Fraction
from pathlib import Path
import subprocess

from symbolic_band_coefficient import coefficient_terms


directory = Path(__file__).resolve().parent


def add_factors(totals, value, weight):
    factor = 2
    while factor * factor <= value:
        while value % factor == 0:
            totals[factor] += weight
            value //= factor
        factor += 1
    if value > 1:
        totals[value] += weight


def add_log(totals, ratio, weight):
    add_factors(totals, ratio.numerator, weight)
    add_factors(totals, ratio.denominator, -weight)


def verify(horizon, upper, solver):
    optimized = coefficient_terms(horizon, upper)
    boundaries = {Fraction(1), upper}
    for time in range(1, 3 * horizon + 1):
        for odd_count in range(time + 1):
            factor = Fraction(3**odd_count, 2**time)
            for boundary in (factor, upper * factor, 1 / factor, upper / factor):
                if 1 < boundary < upper:
                    boundaries.add(boundary)
    points = sorted(boundaries)
    difference = defaultdict(Fraction)
    for term in optimized:
        add_log(difference, term.right / term.left, -term.coefficient)
    for left, right in zip(points, points[1:]):
        centre = (left + right) / 2
        exact_value = subprocess.check_output(
            [str(solver), str(horizon), str(upper.numerator), str(upper.denominator),
             str(centre.numerator), str(centre.denominator)],
            text=True,
        )
        modulus = 2 ** (3 * horizon + 1) * 3 ** (horizon + 1)
        actual = Fraction(int(exact_value), modulus * 2**horizon)
        add_log(difference, right / left, actual)
    if any(difference.values()):
        raise ArithmeticError((horizon, upper, dict(difference)))
    print(f"J={horizon}, R={upper}, atomic intervals={len(points)-1}, exact PASS", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--solver", type=Path, default=directory / "raw_crt_forest")
    args = parser.parse_args()
    for upper in (Fraction(5, 4), Fraction(3, 2), Fraction(2), Fraction(5, 2)):
        for horizon in range(4):
            verify(horizon, upper, args.solver.resolve())
    verify(4, Fraction(2), args.solver.resolve())
