"""Exact decreasing upper coefficients using the sparse inverse event trie."""

import argparse
from fractions import Fraction
from pathlib import Path
import subprocess

from symbolic_band_coefficient import Term, ternary_depth
from true_sink_band_model import outward, sum_terms


def inverse_points(horizon, upper):
    boundaries = {Fraction(1), upper}
    odd_depth = ternary_depth(horizon, upper)
    for clock in range(1, horizon + 1):
        for odd_count in range(1, min(clock, odd_depth) + 1):
            gain = Fraction(3**odd_count, 2**clock)
            for boundary in (gain, upper * gain):
                if 1 < boundary < upper:
                    boundaries.add(boundary)
    return sorted(boundaries)


def upper_terms(horizon, upper, executable):
    points = inverse_points(horizon, upper)
    intervals = list(zip(points, points[1:]))
    probes = [(left + right) / 2 for left, right in intervals]
    source = "".join(f"{probe.numerator} {probe.denominator}\n" for probe in probes)
    output = subprocess.check_output(
        [str(executable.resolve()), str(horizon), str(upper.numerator),
         str(upper.denominator), "charge"],
        input=source, text=True,
    )
    return [
        Term(left, right, Fraction(value) / 2)
        for (left, right), value in zip(intervals, output.splitlines(), strict=True)
    ]


def run():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--first", type=int, default=0)
    parser.add_argument("--last", type=int, default=14)
    parser.add_argument("--upper", type=Fraction, default=Fraction(2))
    parser.add_argument("--inverse", type=Path, default=Path(__file__).with_name("sparse_inverse_model"))
    args = parser.parse_args()
    for horizon in range(args.first, args.last + 1):
        terms = upper_terms(horizon, args.upper, args.inverse)
        low, high = sum_terms(terms)
        print(
            f"J={horizon:02d} R={args.upper} terms={len(terms):02d}"
            f" U_J=[{outward(low, upper=False)},{outward(high, upper=True)}]",
            flush=True,
        )


if __name__ == "__main__":
    run()
