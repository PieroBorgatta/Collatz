"""Exact finite Lindley workload law and a rational infinite-tail bracket."""

from collections import defaultdict
from fractions import Fraction
from functools import cache


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def floor_log2_three_power(exponent):
    return (3**exponent).bit_length() - 1


def workload_rows(steps):
    """Row j stores masses at 3**j/2**a in units of 2**(-2(t-j)-a)."""
    limits = [floor_log2_three_power(j) for j in range(steps + 1)]
    rows = [[1]]
    for time in range(1, steps + 1):
        next_rows = [None]
        reset = 0
        for j, row in enumerate(rows):
            cap = limits[j + 1]
            # Reset at any a has conditional probability 2**(a-cap).
            reset += sum(row) << (2 * (j + 1) - cap)
            positive = [0] * (cap + 1)
            prefix = 0
            for a in range(1, cap + 1):
                if a - 1 < len(row):
                    prefix += row[a - 1]
                positive[a] = prefix
            next_rows.append(positive)
        next_rows[0] = [reset]
        rows = next_rows
        census = sum(
            numerator << (2 * j - a)
            for j, row in enumerate(rows)
            for a, numerator in enumerate(row)
            if numerator
        )
        require(census == 1 << (2 * time), ("probability mass", time))
    return rows


def distribution(rows):
    steps = len(rows) - 1
    return {
        Fraction(3**j, 1 << a): Fraction(numerator, 1 << (2 * (steps - j) + a))
        for j, row in enumerate(rows)
        for a, numerator in enumerate(row)
        if numerator
    }


@cache
def independent_distribution(steps):
    if steps == 0:
        return {Fraction(1): Fraction(1)}
    result = defaultdict(Fraction)
    for current, probability in independent_distribution(steps - 1).items():
        e = 1
        while current * Fraction(3, 1 << e) > 1:
            result[current * Fraction(3, 1 << e)] += probability / (1 << e)
            e += 1
        result[Fraction(1)] += probability / (1 << (e - 1))
    return result


def negative_workload_moment(rows):
    steps = len(rows) - 1
    return sum(
        Fraction(sum(row), 3**j * (1 << (2 * (steps - j))))
        for j, row in enumerate(rows)
    )


def main():
    for steps in range(9):
        require(distribution(workload_rows(steps)) == independent_distribution(steps),
                ("independent recurrence", steps))
    # sqrt(3)/(2*sqrt(2)-1) < 19/20 follows already from
    # sqrt(3)<1733/1000 and sqrt(2)>1414/1000.
    require(1733**2 > 3 * 10**6 and 1414**2 < 2 * 10**6, "root bounds")
    require(Fraction(1733, 2 * 1414 - 1000) < Fraction(19, 20), "moment")
    steps = 320
    upper = negative_workload_moment(workload_rows(steps))
    lower = upper - 20 * Fraction(19, 20) ** (steps + 1)
    denominator = 10**8
    floor = (lower * denominator).__floor__()
    ceiling = (upper * denominator).__ceil__()
    print("Independent exact finite distributions: lengths 0 through 8")
    print("Workload steps:", steps)
    print(f"{floor}/{denominator} < E exp(-M) < {ceiling}/{denominator}")
    print(f"{floor}/{denominator * 9} < unit width coefficient / Delta"
          f" < {ceiling}/{denominator * 9}")


if __name__ == "__main__":
    main()
