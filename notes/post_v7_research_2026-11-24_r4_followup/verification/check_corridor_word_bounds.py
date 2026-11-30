"""Check exact strip exponents and replay finite physical prefix corridors."""

from fractions import Fraction
from functools import cache
from math import floor


Q = Fraction


def check_exponents():
    sigma_lower = Q(15849, 10000)
    sigma_upper = Q(317, 200)
    phi_upper = Q(16181, 10000)
    double_upper = Q(24143, 10000)

    assert 3**10000 > 2**15849
    assert 3**200 < 2**317
    assert 2 / sigma_upper - 1 > Q(13, 50)
    assert phi_upper**2 - phi_upper - 1 > 0
    assert (double_upper - 1)**2 > 2
    assert double_upper < Q(8, 5)**2
    assert Q(8, 5)**2 - Q(8, 5) - 1 < 0
    assert phi_upper**72 * double_upper**39 < 2**100
    assert sigma_lower - Q(11, 10) > 2 - sigma_lower
    assert 2 * sigma_lower - Q(11, 5) > 2 - sigma_lower
    assert 5**1000 < 2**737 * 3**1000
    double_run_exponent = (
        (1 - Q(83, 200)) * Q(737, 1000) + Q(83, 200) * Q(117, 200)
    ) / sigma_lower
    assert double_run_exponent < Q(426, 1000)
    assert 1001**10 < 3 * 900**10
    assert 8 * Q(17, 16) < 9
    assert Q(21, 20)**10 < 2
    assert 1001**500 < 2 * 1000**500
    assert Q(1, 10) + Q(1, 500) / sigma_lower < Q(51, 500)
    assert 551**551 < 2**250 * 500**500 * 51**51
    ln3_lower = 2 * sum(Q(1, 2)**(2*j + 1) / (2*j + 1) for j in range(7))
    assert 2 / (3 * ln3_lower) < Q(607, 1000)
    assert Q(607, 1000) - Q(6000, 10001) < Q(2, 9) * Q(4, 125)
    assert 125**125 < 2**26 * 4**4 * 121**121

    comparison = Q(2287, 1250)
    assert 2 - Q(271, 1000) + Q(1, 10) == Q(1829, 1000) < comparison
    assert 2 - 2 * Q(1, 10) + Q(1, 10) * Q(1, 4) == Q(73, 40) < comparison
    assert 2 - 2 * Q(4, 25) + Q(2, 3) * Q(11, 50) == Q(137, 75) < comparison
    assert 2 - Q(5, 3) * Q(103, 1000) == Q(1097, 600) < comparison
    assert 2 - 2 * Q(136, 1000) + Q(1, 2)*Q(1, 5) == Q(1828, 1000) < comparison
    assert 2 - 2 * Q(1, 8) + Q(6, 25)*Q(33, 100) == Q(18292, 10000) < comparison


def squared_norm_bound(decay, scale, coefficients):
    width = len(coefficients) - 1
    overlaps = {
        k: sum(
            coefficients[j] * coefficients[j - k]
            for j in range(width + 1)
            if 0 <= j - k <= width
        )
        for k in range(-width, width + 1)
    }

    @cache
    def positive_vector(depth, index):
        if depth == 0:
            return Q(1)
        return sum(
            decay ** (scale * (2 * index + k))
            * overlap
            * positive_vector(depth - 1, index + k)
            for k, overlap in overlaps.items()
            if index + k >= 0
        )

    # Beyond index 21*width the ratio is geometric and decreasing.
    return max(
        positive_vector(21, i) / positive_vector(20, i)
        for i in range(21 * width + 1)
    )


def check_weighted_matrices():
    root = Q(23, 25)
    decay = root**2
    first = Q(1577, 1000)
    second = Q(2419, 1000)
    assert squared_norm_bound(decay, 1, (Q(1), root)) < first**2
    assert squared_norm_bound(
        decay, 2, (Q(1), root * (1 + decay), decay**2)
    ) < second**2
    assert second < first**2
    assert first**120 * second**65 * (1 / decay)**191 < 2**208
    assert (2 + Q(1, 500))/Q(15849, 10000) - Q(1, 2) < Q(191, 250)
    assert 2-Q(146, 1000)*(2-Q(832, 1000)) == Q(1829472, 1000000)
    assert Q(1829472, 1000000) < Q(2287, 1250)


def matrix_product(left, right):
    return [[sum(a * b for a, b in zip(row, column))
             for column in zip(*right)] for row in left]


def finite_norm_upper(matrix):
    gram = matrix_product(matrix, list(zip(*matrix)))
    vector = [Q(1)] * len(gram)
    for _ in range(20):
        vector = [row[0] for row in matrix_product(gram, [[v] for v in vector])]
    image = matrix_product(gram, [[v] for v in vector])
    return max(row[0] / v for row, v in zip(image, vector))


def check_fixed_width_matrices():
    q = Q(3, 2)
    for levels, first, second, third, exponent, minimum in (
        (3, 5103, 11495, 25155, 806, 143),
        (4, 5540, 13017, 30159, 866, 151),
        (5, 5770, 13843, 32957, 896, 155),
        (6, 5905, 14335, 34642, 912, 157),
    ):
        indices = range(levels)
        even_wrap = [[1 if i == j else q if j == i + 1 else 0
                      for j in indices] for i in indices]
        odd_wrap = [[q if i == j else 1 if j == i - 1 else 0
                     for j in indices] for i in indices]
        block_10 = matrix_product(odd_wrap, even_wrap)
        block_110 = matrix_product(odd_wrap, block_10)
        block_1110 = matrix_product(odd_wrap, block_110)
        first, second, third = Q(first, 1000), Q(second, 1000), Q(third, 1000)
        assert finite_norm_upper(block_10) < first**2
        assert finite_norm_upper(block_110) < second**2
        assert finite_norm_upper(block_1110) < third**2
        assert second**2 < q * first**3
        assert third**3 < q * second**4
        assert first**34000 * second**83000 < q**200000 * 2**(317 * exponent)
        assert 2 - Q(minimum, 1000) * (2 - Q(exponent, 1000)) < Q(2287, 1250)


def physical_survives(seed, bounds):
    value = seed
    for bottom, top in bounds:
        if value < bottom or value > top:
            return False
        value = (3 * value + 1) // 2 if value % 2 else value // 2
    return True


def grade_intervals(base, width, rise, clock):
    correction = (1 + Q(1, 3 * base)) ** clock
    bands = [(base * rise**t, width * base * rise**t) for t in range(clock + 1)]
    intervals = []
    for t, (bottom, top) in enumerate(bands):
        step_intervals = []
        for j in range(t + 1):
            factor = Q(2**t, 3**j)
            step_intervals.append((bottom * factor / correction, top * factor))
        intervals.append(step_intervals)
    return bands, intervals


def phase_cells(base, width, intervals):
    upper = width * base
    boundaries = {Q(base), upper}
    for step_intervals in intervals:
        for interval in step_intervals:
            boundaries.update(x for x in interval if base <= x <= upper)
    boundaries = sorted(boundaries)
    return boundaries + [(x + y) / 2 for x, y in zip(boundaries, boundaries[1:])]


def compatible_words(allowed_counts):
    paths = {0: 1}
    for grades in allowed_counts[1:]:
        paths = {j: paths.get(j, 0) + paths.get(j - 1, 0) for j in grades}
    return sum(paths.values())


def check_case(bits, width, rise):
    base = 1 << bits
    bounds, intervals = grade_intervals(base, width, rise, bits)
    word_bound = 0
    for start in phase_cells(base, width, intervals):
        options = [
            [j for j, (bottom, top) in enumerate(step) if bottom <= start <= top]
            for step in intervals
        ]
        ambiguous = [len(step) > 1 for step in options]
        if rise > 1:
            assert width * (1 + Q(1, 3 * base)) ** bits < 4
            assert all(sum(ambiguous[t : t + 3]) <= 1 for t in range(bits - 1))
        if width == 3 and rise == 1:
            assert sum(ambiguous) <= 2
        word_bound += compatible_words(options)

    last = floor(width * base)
    physical = sum(physical_survives(z, bounds) for z in range(base, last + 1))
    max_lifts = (last - base) // base + 1
    assert physical <= max_lifts * word_bound
    return last - base + 1, physical


def main():
    check_exponents()
    check_weighted_matrices()
    check_fixed_width_matrices()
    examined = survivors = 0
    for bits in (8, 10, 12, 14):
        for width, rise in (
            (Q(3), Q(1)),
            (Q(10, 3), Q(1)),
            (Q(5), Q(1)),
            (Q(8), Q(1)),
            (Q(7, 2), Q(21, 20)),
        ):
            checked, passed = check_case(bits, width, rise)
            examined += checked
            survivors += passed
    print("Exact strip exponent comparisons passed.")
    print(f"Checked {examined:,} finite starts in the physical corridors.")
    print(f"{survivors:,} survived and all fit the exact word bounds.")


if __name__ == "__main__":
    main()
