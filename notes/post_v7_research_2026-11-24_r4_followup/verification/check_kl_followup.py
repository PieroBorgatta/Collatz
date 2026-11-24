"""Independently replay the level-20 rows at exponent 2287/2500."""

import argparse
from pathlib import Path

import numpy as np


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("certificate", type=Path)
    parser.add_argument("--slack", type=int, default=0,
                        help="required relative margin in millionths")
    args = parser.parse_args()
    if not 0 <= args.slack <= 1000:
        raise ValueError("relative margin must be between 0 and 1000 millionths")

    rows = 3**19
    weights = np.memmap(args.certificate, dtype=">u4", mode="r")
    if weights.size != rows:
        raise ValueError("wrong certificate size")
    smallest = int(weights.min())
    largest = int(weights.max())
    denominator = 2**32
    coefficients = (1208357330, 3301154913, 6223692759)
    numerator, power = 2287, 2500
    for coefficient, (top, bottom) in zip(coefficients, ((1, 4), (3, 4), (3, 2))):
        threshold = denominator**power * top**numerator
        lower = coefficient**power * bottom**numerator
        upper = (coefficient + 1)**power * bottom**numerator
        if not lower <= threshold < upper:
            raise ArithmeticError("coefficient floor is incorrect")
    if smallest <= 0 or sum(coefficients) * largest >= 2**64:
        raise ValueError("certificate integer products exceed the verified range")

    stride = rows // 3

    def at(indices):
        return weights[indices].astype(np.uint64)

    def lift(indices):
        base = indices % stride
        return np.minimum(np.minimum(at(base), at(base + stride)), at(base + 2 * stride))

    global_margin = None
    for first in range(0, rows, 500_000):
        last = min(first + 500_000, rows)
        indices = np.arange(first, last, dtype=np.uint64)
        left = denominator * at(indices)
        principal, low_side, high_side = coefficients
        right = principal * at((4 * indices + 2) % rows)
        two = indices % 3 == 0
        eight = indices % 3 == 2
        right[two] += low_side * lift(4 * (indices[two] // 3))
        right[eight] += high_side * lift(2 * (indices[eight] // 3) + 1)
        quotient, remainder = np.divmod(left, 1_000_000)
        extra = (args.slack * quotient
                 + (args.slack * remainder + 999_999) // 1_000_000)
        failures = np.flatnonzero(right < left + extra)
        if failures.size:
            raise ArithmeticError(f"margin fails at residue {3 * int(indices[failures[0]]) + 2}")
        difference = right - left
        offset = int(difference.argmin())
        receipt = (int(difference[offset]), 3 * int(indices[offset]) + 2)
        if global_margin is None or receipt < global_margin:
            global_margin = receipt

    print(f"rows={rows} weights=[{smallest},{largest}] minimum={global_margin} "
          f"normalized_slack>={args.slack}/1000000 PASS")


if __name__ == "__main__":
    main()
