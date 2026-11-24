#!/usr/bin/env python3
"""Propose and exactly verify a sparse-odd upper row at s=1/2."""
from math import isqrt

import numpy as np


def check():
    modulus = 3**11
    count = modulus // 3
    stride = count // 3
    denominator = 10**9
    even = denominator // 2
    side2 = isqrt(3 * denominator**2 // 4) + 1
    side8 = isqrt(3 * denominator**2 // 2) + 1
    k_num, k_den = 1411, 1000

    roots = np.arange(2, modulus, 3)
    principal = ((4 * roots % modulus) - 2) // 3
    indices2 = (((4 * roots[::3] - 2) // 3) % count - 2) // 3
    indices8 = (((2 * roots[2::3] - 1) // 3) % count - 2) // 3
    values = np.ones(count)
    coefficient = k_den / (k_num * denominator)
    for iteration in range(1, 1001):
        largest_lift = np.maximum.reduce(
            (values[:stride], values[stride:2 * stride], values[2 * stride:])
        )
        proposal = (even / denominator) * values[principal]
        proposal[::3] += side2 * coefficient * largest_lift[indices2]
        proposal[2::3] += side8 * coefficient * largest_lift[indices8]
        if np.all(proposal < (1 - 1.e-7) * values):
            break
        values = proposal / proposal.max()
    else:
        raise ArithmeticError("upper row generation stopped without a margin")

    weights = [int(v) for v in np.rint(10**8 * values / values.max())]
    if min(weights) <= 0:
        raise ArithmeticError("nonpositive trial weight")

    def weight(residue):
        return weights[((residue % modulus) - 2) // 3]

    def lift(residue):
        return max(weight(residue + offset * count) for offset in range(3))

    margin = None
    for root in range(2, modulus, 3):
        left = denominator * k_num * weight(root)
        right = even * k_num * weight(4 * root)
        if root % 9 == 2:
            right += side2 * k_den * lift((4 * root - 2) // 3)
        if root % 9 == 8:
            right += side8 * k_den * lift((2 * root - 1) // 3)
        if left <= right:
            raise ArithmeticError(f"invalid upper row at residue {root}")
        if margin is None or left - right < margin:
            margin = left - right

    if not (4 * side2**2 >= 3 * denominator**2
            and 2 * side8**2 >= 3 * denominator**2
            and k_num**500 < 2**249 * k_den**500):
        raise ArithmeticError("coefficient or exponent comparison failed")
    print(f"iterations={iteration} rows={count} weights=[{min(weights)},{max(weights)}] "
          f"minimum_margin={margin} PASS")


if __name__ == "__main__":
    check()
