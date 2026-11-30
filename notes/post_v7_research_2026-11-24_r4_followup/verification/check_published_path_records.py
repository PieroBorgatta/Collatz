"""Recompute shortcut peaks of the published record holders below 2^71."""

from argparse import ArgumentParser
from fractions import Fraction
import json
from pathlib import Path


def first_arrival_peak(seed):
    value = peak = seed
    for ticks in range(10001):
        if value == 1:
            return peak, ticks
        value = (3 * value + 1) // 2 if value % 2 else value // 2
        peak = max(peak, value)
    raise ArithmeticError(f"record anchor {seed} did not reach 1")


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("catalogue", type=Path, help="OEIS A006884 b-file")
    args = parser.parse_args()
    records = []
    for line in args.catalogue.read_text().splitlines():
        if not line.strip() or line.lstrip().startswith("#"):
            continue
        index, seed = map(int, line.split())
        if seed >= 2**71:
            break
        assert index == len(records) + 1
        peak, ticks = first_arrival_peak(seed)
        if records:
            assert seed > records[-1][0] and peak > records[-1][1]
        gate_peak = max(2, peak)
        assert gate_peak <= 9 * seed**2
        assert gate_peak**467 <= 4**467 * seed**1000
        records.append((seed, peak, ticks))

    assert len(records) == 98 and records[0] == (1, 1, 0)
    assert records[-1][:2] == (
        2358909599867980429759, 494114680693632162318569565806744468898092
    )
    largest = max(records, key=lambda row: Fraction(max(2, row[1]), row[0]**2))
    assert largest[0] == 1980976057694848447
    print(json.dumps({
        "record_anchors_replayed": len(records),
        "last_anchor_peak_steps": records[-1],
        "largest_quadratic_ratio_anchor_peak_steps": largest,
        "record_anchors_above_seven_times_square": [
            seed for seed, peak, _ in records if peak > 7 * seed**2
        ],
    }, indent=2))


if __name__ == "__main__":
    main()
