"""Exact finite enclosures for the true-sink comparable-band model."""

from __future__ import annotations

import argparse
from bisect import bisect_left, bisect_right
from fractions import Fraction
from functools import cache
from math import comb
from pathlib import Path
import subprocess

from symbolic_band_coefficient import Term, Tree, inverse_shapes, ternary_depth


def powers(height: int) -> list[int]:
    return [3**exponent for exponent in range(height + 1)]


def forward_band_tests(
    horizon: int, upper: Fraction
) -> tuple[dict[int, dict[int, tuple[Fraction, Fraction]]], set[Fraction]]:
    """A fair odd departure at time j fails on its exact open scale interval."""
    result = {}
    breakpoints = {Fraction(1), upper}
    three_powers = powers(horizon)
    for clock in range(1, horizon + 1):
        tests = {}
        two_power = 2**clock
        left_power = (two_power * upper.denominator + upper.numerator - 1) // upper.numerator
        right_power = (two_power * upper.numerator) // upper.denominator
        lower_index = bisect_left(three_powers, left_power, 1, clock + 1)
        upper_index = bisect_right(three_powers, right_power, lower_index, clock + 1)
        for odd_count in range(lower_index, upper_index):
            inverse_factor = Fraction(two_power, three_powers[odd_count])
            left = max(Fraction(1), inverse_factor)
            right = min(upper, upper * inverse_factor)
            if left < right:
                tests[odd_count] = left, right
                breakpoints.update((left, right))
        if tests:
            result[clock] = tests
    return result, breakpoints


def survival_count(
    forward: int, first_test: int, failures: dict[int, set[int]]
) -> int:
    """Count fair suffixes which have no odd band state in the test range."""
    if first_test > forward:
        return 2**forward
    counts = [0] + [comb(first_test - 1, m) for m in range(first_test)]
    for clock in range(first_test, forward + 1):
        blocked = failures.get(clock, ())
        next_counts = counts + [0]
        for odd_count, count in enumerate(counts):
            if odd_count not in blocked:
                next_counts[odd_count + 1] += count
        counts = next_counts
    return sum(counts)


def late_upper_terms(clock: int, upper: Fraction) -> tuple[Fraction, list[Term]]:
    """Martingale bound on a future high state from a fixed fair-clock marginal."""
    constant = Fraction()
    terms = []
    for odd_count in range(1, clock + 1):
        probability = Fraction(comb(clock - 1, odd_count - 1), 3 * 2 ** (clock - 1))
        factor = Fraction(3**odd_count, 2**clock)
        split = min(upper, max(Fraction(1), 1 / factor))
        constant += probability * factor * (split - 1)
        if split < upper:
            terms.append(Term(split, upper, probability))
    return constant, terms


def band_terms(
    backward: int, forward: int, upper: Fraction, inverse_solver: Path | None = None
) -> tuple[list[Term], list[Term]]:
    """Return the provisional optimum and a tested late-return loss."""
    if backward < 0 or forward < backward or upper <= 1:
        raise ValueError("need 0<=backward<=forward and a ratio above one")

    odd_depth = ternary_depth(backward, upper)
    inverse_modulus = 3 ** (odd_depth + 1)
    inverse_census = None if inverse_solver else inverse_shapes(backward, odd_depth)
    inverse_factors = {
        (depth, count): Fraction(2**depth, 3**count)
        for depth in range(backward + 1)
        for count in range(min(depth, odd_depth) + 1)
    }
    tests, breakpoints = forward_band_tests(forward, upper)
    inverse_breakpoints = {Fraction(1), upper}
    for factor in inverse_factors.values():
        for boundary in (1 / factor, upper / factor):
            if 1 < boundary < upper:
                inverse_breakpoints.add(boundary)

    inverse_points = sorted(inverse_breakpoints)
    breakpoints.update(inverse_points)
    inverse_table = None
    if inverse_solver is not None:
        probes = [(left + right) / 2 for left, right in zip(inverse_points, inverse_points[1:])]
        solver_input = "".join(f"{z.numerator} {z.denominator}\n" for z in probes)
        result = subprocess.check_output(
            [str(inverse_solver.resolve()), str(backward),
             str(upper.numerator), str(upper.denominator)],
            input=solver_input, text=True,
        )
        inverse_table = [Fraction(line) for line in result.splitlines()]
        if len(inverse_table) != len(probes):
            raise ArithmeticError("incomplete independent inverse calculation")

    points = sorted(breakpoints)
    exact_terms = []
    late_terms = []
    time_denominator = 2**forward
    tree_denominator = 2**backward
    cached_backward = {}
    for left, right in zip(points, points[1:]):
        probe = (left + right) / 2
        failures = {
            clock: {
                odd_count for odd_count, (low, high) in candidates.items()
                if low < probe < high
            }
            for clock, candidates in tests.items()
        }
        survived = survival_count(forward, 1, failures)
        survived_late = survival_count(forward, backward + 1, failures)
        late = Fraction(time_denominator - survived_late, 3 * time_denominator)
        append_term(late_terms, left, right, late)
        enabled = frozenset(
            state for state, inverse_factor in inverse_factors.items()
            if 1 <= probe * inverse_factor < upper
        )
        if inverse_table is not None:
            inverse_mean = inverse_table[bisect_right(inverse_points, probe) - 1]
        else:
            if enabled not in cached_backward:
                @cache
                def best(tree: Tree) -> int:
                    combined = sum(best(child) for child in tree.children)
                    if tree.odd and (tree.depth, tree.odd_count) in enabled:
                        chosen = 3**tree.odd_count * 2 ** (backward - tree.depth)
                        return max(chosen, combined)
                    return combined

                cached_backward[enabled] = sum(
                    multiplicity * best(tree)
                    for tree, multiplicity in inverse_census.items()
                )
            inverse_mean = Fraction(
                cached_backward[enabled], inverse_modulus * tree_denominator
            )
        provisional = inverse_mean * Fraction(survived, 2 * time_denominator)
        append_term(exact_terms, left, right, provisional)
    return exact_terms, late_terms


def append_term(
    terms: list[Term], left: Fraction, right: Fraction, coefficient: Fraction
) -> None:
    if terms and terms[-1].coefficient == coefficient:
        terms[-1] = Term(terms[-1].left, right, coefficient)
    else:
        terms.append(Term(left, right, coefficient))


@cache
def log_interval(ratio: Fraction) -> tuple[Fraction, Fraction]:
    """Rational enclosure from the atanh series with an exact geometric tail."""
    if ratio < 1:
        raise ValueError("log interval here expects a ratio of at least one")
    scale = 0
    while ratio > 2:
        ratio /= 2
        scale += 1
    argument = (ratio - 1) / (ratio + 1)
    square = argument * argument
    power = argument
    partial = Fraction()
    for index in range(32):
        partial += 2 * power / (2 * index + 1)
        power *= square
    error = 2 * power / (65 * (1 - square))
    lower, upper = partial, partial + error
    if scale:
        log_two_lower, log_two_upper = log_interval(Fraction(2))
        lower += scale * log_two_lower
        upper += scale * log_two_upper
    precision = 2**96
    low_grid = lower.numerator * precision // lower.denominator
    high_grid = -(-upper.numerator * precision // upper.denominator)
    return Fraction(low_grid, precision), Fraction(high_grid, precision)


def sum_terms(terms: list[Term], constant: Fraction = Fraction()) -> tuple[Fraction, Fraction]:
    low = high = constant
    for term in terms:
        if term.coefficient < 0:
            raise ValueError("expected nonnegative coefficients for enclosure")
        if term.coefficient:
            start, end = log_interval(term.right / term.left)
            low += term.coefficient * start
            high += term.coefficient * end
    return low, high


def outward(value: Fraction, *, upper: bool) -> str:
    digits = 12
    scale = 10**digits
    scaled = value * scale
    integer = -(-scaled.numerator // scaled.denominator) if upper else (
        scaled.numerator // scaled.denominator
    )
    sign = "-" if integer < 0 else ""
    whole, part = divmod(abs(integer), scale)
    return f"{sign}{whole}.{part:0{digits}d}"


def run() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--first", type=int, default=0)
    parser.add_argument("--last", type=int, default=8)
    parser.add_argument("--forward", type=int, default=64)
    parser.add_argument("--upper", type=Fraction, default=Fraction(2))
    parser.add_argument("--inverse", type=Path)
    args = parser.parse_args()

    tail_constant, tail_terms = late_upper_terms(args.forward + 1, args.upper)
    _, forward_tail = sum_terms(tail_terms, tail_constant)
    print(f"R={args.upper} H={args.forward} late mass <= {outward(forward_tail, upper=True)}")
    for depth in range(args.first, args.last + 1):
        provisional_terms, late_terms = band_terms(depth, args.forward, args.upper, args.inverse)
        estimate_low, estimate_high = sum_terms(provisional_terms)
        _, backward_late_test = sum_terms(late_terms)
        direct_constant, direct_terms = late_upper_terms(depth + 1, args.upper)
        _, backward_tail = sum_terms(direct_terms, direct_constant)
        omission = min(backward_tail, backward_late_test + forward_tail)
        lower = max(Fraction(), estimate_low - forward_tail)
        start = outward(estimate_low, upper=False)
        end = outward(estimate_high, upper=True)
        print(
            f"J={depth:02d} terms={len(provisional_terms):03d} BJH=[{start},{end}]"
            f" L_J>={outward(lower, upper=False)}"
            f" K<={outward(estimate_high + omission, upper=True)}",
            flush=True,
        )


if __name__ == "__main__":
    run()
