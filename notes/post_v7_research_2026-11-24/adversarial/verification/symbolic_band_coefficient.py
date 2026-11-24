"""Exact finite-horizon comparable-band coefficients in logarithmic form."""

from __future__ import annotations

import argparse
from collections import Counter
from dataclasses import dataclass
from fractions import Fraction
from functools import cache
from math import log
from typing import NamedTuple


class Tree(NamedTuple):
    depth: int
    odd_count: int
    odd: bool
    children: tuple[Tree, ...]


@dataclass(frozen=True)
class Term:
    left: Fraction
    right: Fraction
    coefficient: Fraction


def ternary_depth(horizon: int, upper: Fraction) -> int:
    """Only feasible comparable candidates need an extra ternary digit."""
    depth = 0
    while depth < horizon and 3 ** (depth + 1) <= upper * 2**horizon:
        depth += 1
    return depth


def inverse_shapes(horizon: int, odd_depth: int) -> Counter[Tree]:
    """Compress independent ternary classes by their short inverse tree."""
    modulus = 3 ** (odd_depth + 1)

    @cache
    def build(depth: int, count: int, odd: bool, residue: int) -> Tree:
        if depth == horizon:
            return Tree(depth, count, odd, ())
        precision = 3 ** (odd_depth + 1 - count)
        doubled = build(depth + 1, count, False, 2 * residue % precision)
        children = [doubled]
        numerator = 2 * residue - 1
        if count < odd_depth and numerator % 3 == 0:
            parent = (numerator // 3) % (precision // 3)
            if parent % 3:
                children.append(build(depth + 1, count + 1, True, parent))
        return Tree(depth, count, odd, tuple(children))

    return Counter(build(0, 0, True, r) for r in range(modulus) if r % 3)


def forward_summaries(horizon: int, upper: Fraction) -> Counter[tuple[Fraction, ...]]:
    """Each profile bounds the root height for each inverse depth's late test."""
    all_factors = {
        (clock, odd_count): Fraction(2**clock, 3**odd_count)
        for clock in range(1, 2 * horizon + 1)
        for odd_count in range(1, clock + 1)
    }
    relevant_depths = {
        clock: tuple(
            depth for depth in range(horizon + 1)
            if horizon < clock + depth <= 2 * horizon
        )
        for clock in range(1, 2 * horizon + 1)
    }
    summaries = Counter()

    def walk(clock: int, odd_count: int, limits: list[Fraction]) -> None:
        if clock == 2 * horizon + 1:
            summaries[tuple(limits)] += 1
            return
        walk(clock + 1, odd_count, limits)
        threshold = max(Fraction(1), all_factors[clock, odd_count])
        revised = limits.copy()
        for depth in relevant_depths[clock]:
            revised[depth] = min(revised[depth], threshold)
        walk(clock + 1, odd_count + 1, revised)

    walk(1, 1, [upper] * (horizon + 1))
    if sum(summaries.values()) != 2 ** (2 * horizon):
        raise ArithmeticError("the parity prefix census is incomplete")
    return summaries


def coefficient_terms(horizon: int, upper: Fraction) -> list[Term]:
    if horizon < 0 or upper <= 1:
        raise ValueError("need a nonnegative horizon and an upper ratio above one")
    odd_depth = ternary_depth(horizon, upper)
    trees = inverse_shapes(horizon, odd_depth)
    summaries = forward_summaries(horizon, upper)
    factors = {
        (depth, count): Fraction(2**depth, 3**count)
        for depth in range(horizon + 1)
        for count in range(min(depth, odd_depth) + 1)
    }
    boundaries = {Fraction(1), upper}
    boundaries.update(
        limit for signature in summaries for limit in signature if 1 < limit < upper
    )
    for factor in factors.values():
        for boundary in (1 / factor, upper / factor):
            if 1 < boundary < upper:
                boundaries.add(boundary)

    scale = 2**horizon
    denominator = scale * 2 ** (2 * horizon + 1) * 3 ** (odd_depth + 1)
    points = sorted(boundaries)
    terms = []
    for left, right in zip(points, points[1:]):
        probe = (left + right) / 2
        usable = {
            state for state, factor in factors.items()
            if 1 <= probe * factor < upper
        }
        masks: Counter[int] = Counter()
        for signature, multiplicity in summaries.items():
            mask = sum(
                1 << depth for depth, limit in enumerate(signature) if probe < limit
            )
            if mask & 1:
                masks[mask] += multiplicity

        @cache
        def best(tree: Tree, mask: int) -> int:
            combined = sum(best(child, mask) for child in tree.children)
            if tree.odd and mask & (1 << tree.depth) and (tree.depth, tree.odd_count) in usable:
                chosen = 3**tree.odd_count * 2 ** (horizon - tree.depth)
                return max(chosen, combined)
            return combined

        numerator = 0
        for tree, count in trees.items():
            for mask, multiplicity in masks.items():
                combined = sum(best(child, mask) for child in tree.children)
                if combined < scale:
                    numerator += (scale - combined) * count * multiplicity
        coefficient = Fraction(numerator, denominator)
        if terms and terms[-1].coefficient == coefficient:
            terms[-1] = Term(terms[-1].left, right, coefficient)
        else:
            terms.append(Term(left, right, coefficient))

    return terms


def run() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--first", type=int, default=0)
    parser.add_argument("--last", type=int, default=4)
    parser.add_argument("--upper", type=Fraction, default=Fraction(2))
    args = parser.parse_args()
    for horizon in range(args.first, args.last + 1):
        terms = coefficient_terms(horizon, args.upper)
        numeric = sum(float(term.coefficient) * log(term.right / term.left) for term in terms)
        terms_text = " + ".join(
            f"({term.coefficient})log({term.right}/{term.left})"
            for term in terms if term.coefficient
        )
        print(f"J={horizon} R={args.upper} terms={len(terms)} K={numeric:.12f}", flush=True)
        print(terms_text or "0", flush=True)


if __name__ == "__main__":
    run()
