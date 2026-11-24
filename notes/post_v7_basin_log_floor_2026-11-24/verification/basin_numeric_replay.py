"""Verify inverse-search witnesses and independently scan the e=1 progression."""

import argparse
import csv
import sys


def odd_step(n):
    numerator = 3 * n + 1
    exponent = (numerator & -numerator).bit_length() - 1
    return numerator >> exponent, exponent


def read_witnesses(path):
    with open(path, newline="") as source:
        for row in csv.DictReader(source):
            yield (
                int(row["root"]),
                int(row["e"]),
                int(row["k"]),
                int(row["cost"]),
                int(row["height"]),
                tuple(map(int, row["word"].split())),
            )


def small_exhaustive_minima(root, cap, max_portal, max_precision):
    minima = {}
    stack = [(root, 0)]
    while stack:
        n, cost = stack.pop()
        for portal in range(1, max_portal + 1):
            for precision in range(1, max_precision + 1):
                if ((n << (portal - 1)) + 1) % 3**precision:
                    break
                key = portal, precision
                minima[key] = min(minima.get(key, (cap + 1, 0)), (cost, n))
        for exponent in range(1, cap - cost + 1):
            ancestor, remainder = divmod((n << exponent) - 1, 3)
            if remainder == 0 and ancestor % 3 != 0:
                stack.append((ancestor, cost + exponent))
    return minima


def verify(path, brute_cap):
    rows = list(read_witnesses(path))
    if not rows:
        raise ValueError(f"{path} has no rows")
    root = rows[0][0]
    max_portal = max(row[1] for row in rows)
    max_precision = max(row[2] for row in rows)
    assert len(rows) == max_portal * max_precision
    assert len({(row[1], row[2]) for row in rows}) == len(rows)
    minima = small_exhaustive_minima(root, brute_cap, max_portal, max_precision)
    count = 0
    for source, portal, precision, cost, height, word in rows:
        assert source == root
        if cost < 0:
            assert cost == -1 and height == 0 and word == ()
        else:
            n = height
            assert n > 0 and n % 2 == 1 and n % 3 != 0
            assert sum(word) == cost
            assert ((n << (portal - 1)) + 1) % 3**precision == 0
            for expected_exponent in reversed(word):
                n, exponent = odd_step(n)
                assert exponent == expected_exponent and n % 3 != 0
            assert n == root
            count += 1
        affordable = 0 <= cost <= brute_cap
        key = portal, precision
        assert affordable == (key in minima), (key, cost, minima.get(key))
        if affordable:
            assert (cost, height) == minima[key], (key, cost, height, minima[key])
    print(f"{path}: {count} forward witnesses, brute cap {brute_cap}")


def scan(root, max_precision, max_multiplier, cap):
    writer = csv.writer(sys.stdout)
    writer.writerow(["root", "k", "multiplier", "cost", "odd_depth", "unresolved_before"])
    for precision in range(1, max_precision + 1):
        modulus = 3**precision
        unresolved = 0
        for multiplier in range(1, max_multiplier + 1):
            n = 2 * multiplier * modulus - 1
            cost = 0
            for depth in range(cap + 1):
                if n in (root, 1) or depth == cap:
                    break
                n, exponent = odd_step(n)
                cost += exponent
            if n == root:
                writer.writerow([root, precision, multiplier, cost, depth, unresolved])
                break
            unresolved += n != 1
        else:
            writer.writerow([root, precision, -1, -1, -1, unresolved])


def inverse_unit(n, exponent):
    parent, remainder = divmod((n << exponent) - 1, 3)
    assert remainder == 0 and parent > 0 and parent % 2 == 1 and parent % 3 != 0
    assert odd_step(parent) == (n, exponent)
    return parent


def chain(path):
    portal, precision = 4, 13
    source_depth, source_residue, side_exponent = 2, 7, 5
    root, _, _, cost, target, word = next(
        row for row in read_witnesses(path) if row[:3] == (5, portal, precision)
    )
    assert (cost, target, word) == (34, 3786517, (3, 2, 1, 1, 4, 2, 2, 13, 6))
    modulus = 3**precision
    least = -pow(1 << (portal - 1), -1, modulus) % modulus
    if least % 2 == 0:
        least += modulus
    assert (least, 2 * modulus, target) == (597871, 3188646, least + 2 * modulus)
    assert ((target << (portal - 1)) + 1) // modulus == 19
    assert ((target << (portal - 1)) + 1) % modulus == 0
    n, least_cost = least, 0
    for _ in range(41):
        assert n != root
        n, exponent = odd_step(n)
        least_cost += exponent
    assert n == root and least_cost == 82

    y = inverse_unit(target, portal)
    assert y == 20194757
    length = precision - source_depth - 1
    side_parents = []
    for i in range(length):
        assert (y + 1) % 3**(precision - 1 - i) == 0
        backbone = inverse_unit(y, 1)
        side = inverse_unit(y, side_exponent)
        assert backbone != side and side % 3**source_depth == source_residue
        assert 3 * (backbone + 1) == 2 * (y + 1)
        side_parents.append(side)

        # Follow the side, i backbone edges, the portal and then the root path.
        expected = (side_exponent,) + (1,) * i + (portal,) + tuple(reversed(word))
        n = side
        for exponent in expected:
            n, actual_exponent = odd_step(n)
            assert actual_exponent == exponent and n % 3 != 0
        assert n == root
        assert sum(expected) - len(expected) == 32
        y = backbone

    assert (len(set(side_parents)), side_parents[0], side_parents[-1], y) == (
        10, 215410741, 5603317, 350207
    )
    gaps = [left - right for left, right in zip(side_parents, side_parents[1:])]
    assert all(gap > 0 for gap in gaps)
    assert all(3 * right == 2 * left for left, right in zip(gaps, gaps[1:]))
    print(f"{path}: 10 exact sides to root 5, target/root gain 2^(-7)/2^(-32)")
    print(f"Least-height target {least} reaches root 5 at cost {least_cost}")


def main():
    if not __debug__:
        raise RuntimeError("run without Python optimization so the checks are enabled")
    parser = argparse.ArgumentParser()
    subparsers = parser.add_subparsers(dest="command", required=True)
    verify_parser = subparsers.add_parser("verify")
    verify_parser.add_argument("paths", nargs="+")
    verify_parser.add_argument("--brute-cap", type=int, default=24)
    chain_parser = subparsers.add_parser("chain")
    chain_parser.add_argument("path")
    scan_parser = subparsers.add_parser("scan")
    scan_parser.add_argument("root", type=int)
    scan_parser.add_argument("max_precision", type=int)
    scan_parser.add_argument("max_multiplier", type=int)
    scan_parser.add_argument("odd_step_cap", type=int)
    args = parser.parse_args()
    if args.command == "verify":
        for path in args.paths:
            verify(path, args.brute_cap)
    elif args.command == "chain":
        chain(args.path)
    else:
        if min(args.root, args.max_precision, args.max_multiplier, args.odd_step_cap) < 1:
            parser.error("all scan arguments must be positive")
        if args.root % 2 == 0 or args.root % 3 == 0:
            parser.error("root must be an odd unit")
        scan(args.root, args.max_precision, args.max_multiplier, args.odd_step_cap)


if __name__ == "__main__":
    main()
