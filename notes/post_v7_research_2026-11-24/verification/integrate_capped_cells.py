"""Integrate exact C++ charge cells against a finite workload enclosure."""

from argparse import ArgumentParser
from bisect import bisect_left
from fractions import Fraction
import json
from pathlib import Path

from capped_charge_model import adaptive_backward, finite_workload
from backward_charge_model import exact_log_interval, require


def integrate(path, cap, steps, audit_depth):
    lines = path.read_text().splitlines()
    require(lines[0] == "low high grid lower upper denominator tested", "invalid cell header")
    maxima, cumulative = finite_workload(steps)
    q_boundaries = sorted({cap / value for value in maxima if 1 < cap / value < 2})
    late = Fraction(19, 20)**steps
    lower = upper = Fraction(0)
    previous = Fraction(1)
    counts = []
    for row in lines[1:]:
        a, b, grid, lo, hi, denominator, tested = map(int, row.split())
        a, b = Fraction(a, grid), Fraction(b, grid)
        lo, hi = Fraction(lo, denominator), Fraction(hi, denominator)
        require(previous == a < b <= 2 and 0 <= lo <= hi <= Fraction(2, 3),
                ("inconsistent interval", row))
        previous = b
        counts.append(tested)
        if audit_depth is not None:
            exact, _ = adaptive_backward((a + b) / 2, Fraction(2), cap, audit_depth)
            require(exact == (lo, hi), ("independent charge cell", a, b))
        positions = [a, *(boundary for boundary in q_boundaries if a < boundary < b), b]
        for left, right in zip(positions, positions[1:]):
            probability = cumulative[bisect_left(maxima, 2 * cap / (left + right))]
            log_lo, log_hi = exact_log_interval(right / left)
            lower += lo * max(Fraction(0), probability - late) * log_lo / 2
            upper += hi * probability * log_hi / 2
    require(previous == 2, "the band is not fully covered")
    precision = 10**12
    return {
        "odd_height_cap": str(cap),
        "forward_depth": steps,
        "cells": len(counts),
        "ternary_cylinders": sum(counts),
        "independent_depth": audit_depth,
        "lower_numerator": (lower * precision).__floor__(),
        "upper_numerator": (upper * precision).__ceil__(),
        "denominator": precision,
    }


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("cells", type=Path)
    parser.add_argument("--cap", required=True, type=Fraction)
    parser.add_argument("--forward", type=int, default=256)
    parser.add_argument("--audit-depth", type=int)
    args = parser.parse_args()
    require(args.cap >= 2 and args.forward > 0, "invalid cap or forward depth")
    print(json.dumps(integrate(args.cells, args.cap, args.forward, args.audit_depth),
                     indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
