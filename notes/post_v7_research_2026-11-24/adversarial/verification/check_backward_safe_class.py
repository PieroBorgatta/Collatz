"""Exact finite bound for a class with no shrinking inverse word."""

from fractions import Fraction
from math import isqrt

LIMIT = 2**16
TRITS = 14
GRID = 2**40


def first_odd_witness(start):
    """Return actual odd depth and total valuation of the first arrival at one."""
    value = start
    odd_depth = shortcut_clock = 0
    while value != 1:
        triple = 3 * value + 1
        divisions = (triple & -triple).bit_length() - 1
        value = triple >> divisions
        shortcut_clock += divisions
        odd_depth += 1
        if odd_depth > 10_000:
            raise ArithmeticError(("finite witness clock limit", start))
    return odd_depth, shortcut_clock


def check():
    prefix_bound = Fraction(0)
    included = maximum_clock = 0
    for start in range(1, LIMIT + 1, 2):
        odd_depth, shortcut_clock = first_odd_witness(start)
        maximum_clock = max(odd_depth, maximum_clock)
        if odd_depth > TRITS:
            continue
        full_clock = shortcut_clock + 2 * (TRITS - odd_depth)
        gain = Fraction(3**TRITS, 2**full_clock)
        square_grid = gain.numerator * GRID**2 // gain.denominator
        sqrt_upper = Fraction(isqrt(square_grid) + 1, GRID)
        prefix_bound += gain * sqrt_upper
        included += 1

    # E F^(1/2) < 20/21 follows by these two radical comparisons.
    # sqrt(3)<1733/1000 and sqrt(2)>1414/1000 imply the bound.
    if Fraction(1733, 1000)**2 <= 3 or Fraction(1414, 1000)**2 >= 2:
        raise ArithmeticError("invalid radical enclosure")
    if Fraction(1733, 1828) >= Fraction(20, 21):
        raise ArithmeticError("invalid moment upper bound")

    # The odd tail is at most half the integral, by midpoint convexity.
    complete_bound = 20 * (prefix_bound + Fraction(1, isqrt(LIMIT)))
    if complete_bound >= Fraction(1, 2):
        raise ArithmeticError(("conditional failure exceeds half", complete_bound))

    print(f"odd positive starts={LIMIT//2}, maximum first odd clock={maximum_clock}")
    print(f"trits={TRITS}, included finite prefix rows={included}")
    print(f"finite sum < {float(prefix_bound):.12f} (decimal displayed only)")
    print(f"conditional failure <= {complete_bound} < 1/2")


if __name__ == "__main__":
    check()
