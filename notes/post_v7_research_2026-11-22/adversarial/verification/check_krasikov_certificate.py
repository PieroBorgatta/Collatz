"""Check the level-11 Krasikov–Lagarias vector with exact integers."""

import argparse
import gzip
from pathlib import Path


LEVEL = 11
DENOMINATOR = 10**9
PRINCIPAL = 312082636
BRANCH_CLASS_TWO = 785328684
BRANCH_CLASS_EIGHT = 1405777724


def require(condition, message):
    if not condition:
        raise ValueError(message)


def check_coefficients():
    # Lower bounds for 2^(-42/25), (3/4)^(21/25), and (3/2)^(21/25).
    bound = DENOMINATOR**25
    require(PRINCIPAL**25 * 2**42 < bound, "Principal coefficient is too large")
    require(
        BRANCH_CLASS_TWO**25 * 4**21 < bound * 3**21,
        "Class-two branch coefficient is too large",
    )
    require(
        BRANCH_CLASS_EIGHT**25 * 2**21 < bound * 3**21,
        "Class-eight branch coefficient is too large",
    )


def read_weights(path):
    if path.suffix == ".gz":
        with gzip.open(path, "rt", encoding="ascii") as source:
            return list(map(int, source.read().split()))
    return list(map(int, path.read_text(encoding="ascii").split()))


def check_weights(path):
    modulus = 3**LEVEL
    lower = 3 ** (LEVEL - 1)
    values = read_weights(path)
    require(len(values) == lower, f"Expected {lower} principal coefficients")
    require(min(values) > 0, "All principal coefficients must be positive")
    weights = dict(zip(range(2, modulus, 3), values, strict=True))
    minimum_slack = None
    for m, weight in weights.items():
        rhs = PRINCIPAL * weights[(4 * m) % modulus]
        residue = m % 9
        if residue != 5:
            if residue == 2:
                ancestor = (4 * m - 2) // 3
                coefficient = BRANCH_CLASS_TWO
            else:
                require(residue == 8, f"Unexpected residue class at {m}")
                ancestor = (2 * m - 1) // 3
                coefficient = BRANCH_CLASS_EIGHT
            low_residue = ancestor % lower
            folded = min(weights[low_residue + i * lower] for i in range(3))
            rhs += coefficient * folded
        slack = rhs - DENOMINATOR * weight
        require(slack > 0, f"Row {m} has nonpositive slack {slack}")
        if minimum_slack is None or slack < minimum_slack:
            minimum_slack = slack
    print(f"Level {LEVEL}, all {len(weights)} exact rows passed at exponent 21/25")
    print(f"Weight range {min(values)}..{max(values)}, minimum integer slack {minimum_slack}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("coefficients", type=Path)
    options = parser.parse_args()
    check_coefficients()
    check_weights(options.coefficients)
