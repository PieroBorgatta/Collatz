"""Compare the sparse inverse-word solver to the dense ternary census."""

import argparse
from fractions import Fraction
from functools import cache
from pathlib import Path
import subprocess

from symbolic_band_coefficient import inverse_shapes, ternary_depth
from sparse_upper_bracket import inverse_points


folder = Path(__file__).resolve().parent


def comparison(horizon, upper, solver):
    odd_depth = ternary_depth(horizon, upper)
    trees = inverse_shapes(horizon, odd_depth)
    scale = 2**horizon
    divisor = scale * 3 ** (odd_depth + 1)
    points = inverse_points(horizon, upper)
    probes = [(left + right) / 2 for left, right in zip(points, points[1:])]
    solver_input = "".join(f"{z.numerator} {z.denominator}\n" for z in probes)
    base_command = [str(solver), str(horizon), str(upper.numerator), str(upper.denominator)]
    sparse_best = subprocess.check_output(base_command, text=True, input=solver_input)
    sparse_charge = subprocess.check_output(
        base_command + ["charge"], text=True, input=solver_input
    )

    for probe, best_line, charge_line in zip(
        probes, sparse_best.splitlines(), sparse_charge.splitlines(), strict=True
    ):
        @cache
        def best(tree):
            combined = sum(best(child) for child in tree.children)
            normalized = probe * Fraction(2**tree.depth, 3**tree.odd_count)
            if tree.odd and 1 <= normalized < upper:
                return max(combined, 3**tree.odd_count * 2 ** (horizon - tree.depth))
            return combined

        dense_best = sum(multiplicity * best(tree) for tree, multiplicity in trees.items())
        dense_charge = sum(
            multiplicity * max(0, scale - sum(best(child) for child in tree.children))
            for tree, multiplicity in trees.items()
        )
        actual = Fraction(dense_best, divisor), Fraction(dense_charge, divisor)
        expected = Fraction(best_line), Fraction(charge_line)
        if actual != expected:
            raise ArithmeticError((horizon, upper, probe, actual, expected))
    return len(probes)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--solver", type=Path, default=folder / "sparse_inverse_model")
    args = parser.parse_args()
    total_probes = 0
    for upper in (Fraction(5, 4), Fraction(3, 2), Fraction(2), Fraction(5, 2)):
        for horizon in range(11):
            total_probes += comparison(horizon, upper, args.solver.resolve())
        print(f"R={upper}, horizons=0..10 PASS", flush=True)
    for horizon in range(11, 15):
        total_probes += comparison(horizon, Fraction(2), args.solver.resolve())
    print(f"R=2, horizons=11..14 PASS, exact interval probes={total_probes}", flush=True)
