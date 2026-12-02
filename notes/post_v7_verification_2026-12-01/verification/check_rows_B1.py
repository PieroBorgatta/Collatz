#!/usr/bin/env python3
"""Check the row recurrences at z=1/2 by summing exact exponent periods."""
from fractions import Fraction
from functools import cache


Z = Fraction(1, 2)


@cache
def rows(depth):
    if depth == 0:
        return (Fraction(1),)
    previous = rows(depth - 1)
    period = 2 * len(previous)
    values = []
    for y in range(3**depth):
        block = sum(
            Z**e * previous[((2 ** (e + 1) * y - 1) // 3) % len(previous)]
            for e in range(period)
            if (2 ** (e + 1) * y) % 3 == 1
        )
        values.append(block / (1 - Z**period))
    return tuple(values)


def check(depth):
    current, previous = rows(depth), rows(depth - 1)
    for y, value in enumerate(current):
        first = previous[((2 * y - 1) // 3) % len(previous)] if y % 3 == 2 else 0
        assert value == Z * current[2 * y % len(current)] + first, (depth, y, "step")
        if y % 3 == 2:
            assert value == first + Z**2 * current[4 * y % len(current)], (depth, y, "class")
    assert current[-1] == previous[-1] + Z**2 * current[-4 % len(current)], depth


if __name__ == "__main__":
    for depth in range(1, 5):
        check(depth)
        print(f"depth {depth}: {3**depth} residues checked")
    print("RESULT: PASS")
