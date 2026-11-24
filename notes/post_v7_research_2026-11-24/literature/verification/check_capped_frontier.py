"""Exact word counts for the expected unit frontier under an odd height cap."""

from fractions import Fraction
from math import comb, sqrt


def total_limit(depth, cap_ratio):
    numerator = cap_ratio.numerator * 3**depth
    denominator = cap_ratio.denominator
    return ((numerator - 1) // denominator).bit_length() - 1


def word_counts(cap_ratio, depth_limit):
    counts = [1]
    totals = [1]
    for depth in range(1, depth_limit + 1):
        limit = total_limit(depth, cap_ratio)
        next_counts = [0] * (limit + 1)
        running = 0
        for total in range(1, limit + 1):
            if total - 1 < len(counts):
                running += counts[total - 1]
            next_counts[total] = running
        counts = next_counts
        totals.append(sum(counts))
    return totals


def frontier_in_residue(root, cap_ratio, depth_limit):
    def visit(residue, depth, total):
        if depth == depth_limit:
            return 1
        depth += 1
        modulus_after_step = 3 ** (depth_limit + 1 - depth)
        count = 0
        for gap in range(1, 1 + total_limit(depth, cap_ratio) - total):
            numerator = (residue << gap) - 1
            if numerator % 3:
                continue
            child = numerator // 3 % modulus_after_step
            if child % 3:
                count += visit(child, depth, total + gap)
        return count

    return visit(root, 0, 0) if root % 3 else 0


def check_small():
    ratios = [Fraction(2), Fraction(3, 2), Fraction(9, 8), Fraction(1)]
    for ratio in ratios:
        expected = word_counts(ratio, 5)
        for depth in range(1, 6):
            count = sum(frontier_in_residue(root, ratio, depth)
                        for root in range(3 ** (depth + 1)))
            if count != 2 * expected[depth]:
                raise ArithmeticError((ratio, depth, count))


if __name__ == "__main__":
    check_small()
    print("20 exact finite ternary-frontier checks passed")
    cap = Fraction(2)
    counts = word_counts(cap, 400)
    rho = sqrt(3) / (2 * sqrt(2) - 1)
    print("depth guarded expectation endpoint-only expectation geometric bound")
    for depth in (1, 5, 10, 20, 40, 80, 120, 200, 300, 400):
        denominator = 3 ** (depth + 1)
        guarded = Fraction(2 * counts[depth], denominator)
        endpoint_only = Fraction(2 * comb(total_limit(depth, cap), depth), denominator)
        geometric = float(cap) ** 1.5 * rho**depth
        if guarded > endpoint_only:
            raise ArithmeticError(("guarded count exceeds endpoint-only count", depth))
        print(f"{depth:4} {float(guarded):.9g} {float(endpoint_only):.9g} {geometric:.9g}")
