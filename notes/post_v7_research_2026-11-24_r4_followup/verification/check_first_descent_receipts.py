"""Replay or read exact first-descent chunks and check the finite peak envelope."""

from argparse import ArgumentParser
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import subprocess
import sys


def step(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def independent_peaks(seed):
    value = seed
    peak = seed
    for _ in range(10000):
        value = step(value)
        peak = max(peak, value)
        if value < seed:
            break
    else:
        raise ArithmeticError(f"first descent unresolved at {seed}")
    first_peak = peak

    for _ in range(10000):
        if value == 1:
            return first_peak, max(peak, 2)
        value = step(value)
        peak = max(peak, value)
    raise ArithmeticError(f"full peak unresolved at {seed}")


def read_range(output, first, last):
    lines = output.splitlines()
    kind, actual_first, actual_last, count, n_exceptions, longest = lines[-1].split()
    expected_count = (last + 1) // 2 - first // 2 - (first == 1)
    assert kind == "range"
    assert (int(actual_first), int(actual_last), int(count)) == (
        first, last, expected_count
    )
    assert int(n_exceptions) == len(lines) - 1
    assert 0 <= int(longest) <= 10000

    exceptions = []
    for line in lines[:-1]:
        label, seed, recorded, full = line.split()
        seed, recorded, full = map(int, (seed, recorded, full))
        assert label == "exception" and first <= seed <= last and seed % 2 == 1
        assert (recorded, full) == independent_peaks(seed)
        assert recorded > 4 * seed**2
        assert full <= 7 * seed**2
        assert full**467 <= 4**467 * seed**1000
        exceptions.append([seed, recorded, full])
    assert len({row[0] for row in exceptions}) == len(exceptions)
    return {
        "first": first,
        "last": last,
        "checked_odd_ge_3": expected_count,
        "max_first_descent_ticks": int(longest),
        "exceptions": exceptions,
    }


def check_lift_receipt(path, exponent, summary):
    expected_shard_size = 1 << 18
    classes_end = 1 << 21
    seeds_per_class = 1 << (exponent - 22)
    total = certified = lifted = fallback = longest = next_class = 0
    exceptions = []
    for line in path.read_text().splitlines():
        label, *fields = line.split()
        if label == "exception":
            seed, peak = map(int, fields)
            exceptions.append((seed, peak))
            continue
        assert label == "summary"
        first, last, count, short, resumed, replayed, ticks = map(int, fields)
        assert first == next_class and last - first == expected_shard_size
        assert count == (last - first) * seeds_per_class - (first == 0)
        assert short + resumed + replayed == (last - first) * (seeds_per_class - 1)
        assert min(short, resumed, replayed, ticks) >= 0 and ticks <= 10000
        next_class = last
        total += count
        certified += short
        lifted += resumed
        fallback += replayed
        longest = max(longest, ticks)
    assert next_class == classes_end and total == summary["total_odd_anchors_ge_3"]
    expected_exceptions = [
        (seed, peak) for result in summary["ranges"]
        for seed, peak, _ in result["exceptions"]
    ]
    assert sorted(exceptions) == sorted(expected_exceptions)
    assert longest == summary["maximum_first_descent_ticks"] and longest >= 22
    print(f"Independent lift replay matches: {certified:,} certificates, "
          f"{lifted:,} resumed paths, {fallback:,} fallback paths.", file=sys.stderr)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("exponent", type=int, choices=range(34, 41))
    parser.add_argument("--verifier", type=Path)
    parser.add_argument("--lift-receipt", type=Path)
    parser.add_argument("--jobs", type=int, default=4)
    args = parser.parse_args()

    endpoint = 1 << args.exponent
    chunk_size = 1 << 34

    def check_one(index):
        first = index * chunk_size + 1
        last = (index + 1) * chunk_size
        receipt = args.directory / f"range_{index:02}.txt"
        if receipt.is_file():
            return read_range(receipt.read_text(), first, last)
        if args.verifier is None:
            raise FileNotFoundError(receipt)
        stdout = subprocess.check_output(
            [str(args.verifier.resolve()), str(first), str(last)], text=True
        )
        result = read_range(stdout, first, last)
        with receipt.open("x") as out:
            out.write(stdout)
        print(f"Checked through {last} in range {index:02}", file=sys.stderr, flush=True)
        return result

    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        results = list(pool.map(check_one, range(endpoint // chunk_size)))
    count = sum(item["checked_odd_ge_3"] for item in results)
    assert count == endpoint // 2 - 1
    summary = {
        "maximum_anchor": endpoint,
        "total_odd_anchors_ge_3": count,
        "maximum_first_descent_ticks": max(
            item["max_first_descent_ticks"] for item in results
        ),
        "ranges": results,
    }
    if args.lift_receipt:
        check_lift_receipt(args.lift_receipt, args.exponent, summary)
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
