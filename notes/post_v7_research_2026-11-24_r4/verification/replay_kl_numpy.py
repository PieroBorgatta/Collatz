"""Independent exact, chunked replay of a level-18 through level-20 KL file."""

import argparse
from pathlib import Path

import numpy as np


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("path", type=Path)
    parser.add_argument("--gamma", choices=("0.903", "0.9032", "0.909", "0.914"),
                        default="0.9032")
    args = parser.parse_args()
    level = {"0.909": 19, "0.914": 20}.get(args.gamma, 18)
    modulus = 3**level
    denominator = 2**32
    if args.gamma == "0.914":
        even, side2, side8 = 1209698185, 3301914747, 6221674294
        numerator, root = 914, 1000
        slack_num, slack_den = 23, 1_000_000
    elif args.gamma == "0.909":
        even, side2, side8 = 1218112301, 3306667673, 6209073712
        numerator, root = 909, 1000
        slack_num, slack_den = 24, 1_000_000
    elif args.gamma == "0.9032":
        even, side2, side8 = 1227946022, 3312189638, 6194489004
        numerator, root = 1129, 1250
        slack_num, slack_den = 19, 1_000_000
    else:
        even, side2, side8 = 1228286528, 3312380215, 6193986694
        numerator, root = 903, 1000
        slack_num, slack_den = 3, 100_000
    q_power = denominator**root
    if not (even**root * 2**(2 * numerator) <= q_power
            and side2**root * 2**(2 * numerator) <= q_power * 3**numerator
            and side8**root * 2**numerator <= q_power * 3**numerator):
        raise ValueError("coefficient floor test failed")
    n = modulus // 3
    path = args.path
    if path.stat().st_size != 4 * n:
        raise ValueError("wrong certificate size")
    weights = np.memmap(path, dtype=">u4", mode="r")
    smallest, largest = int(weights.min()), int(weights.max())
    if smallest <= 0 or (even + max(side2, side8)) * largest >= 2**64:
        raise ValueError("out-of-range certificate")
    if denominator * largest * (slack_den + slack_num) > (2**64 - 1) * slack_den:
        raise ValueError("cannot verify slack in uint64")

    def at(residue):
        return weights[((residue % modulus) - 2) // 3].astype("uint64")

    def lift_minimum(residue):
        return np.minimum(np.minimum(at(residue), at(residue + n)), at(residue + 2 * n))

    min_margin = None
    min_residue = None
    for start in range(0, n, 500_000):
        end = min(n, start + 500_000)
        residues = 3 * np.arange(start, end, dtype="uint64") + 2
        left = denominator * weights[start:end].astype("uint64")
        right = even * at(4 * residues)
        is_two = residues % 9 == 2
        is_eight = residues % 9 == 8
        right[is_two] += side2 * lift_minimum((4 * residues[is_two] - 2) // 3)
        right[is_eight] += side8 * lift_minimum((2 * residues[is_eight] - 1) // 3)
        quotient, remainder = np.divmod(left, slack_den)
        required = slack_num * quotient + (slack_num * remainder + slack_den - 1) // slack_den
        failed = np.flatnonzero(right < left + required)
        if failed.size:
            raise ArithmeticError(f"Slack fails at residue {residues[failed[0]]}")
        margins = right - left
        offset = int(margins.argmin())
        margin = int(margins[offset])
        if min_margin is None or margin < min_margin:
            min_margin, min_residue = margin, int(residues[offset])
    print(f"rows={n} weights=[{smallest},{largest}] min_margin={min_margin} "
          f"residue={min_residue} normalized_slack>={slack_num}/{slack_den} PASS")


if __name__ == "__main__":
    main()
