#!/usr/bin/env python3
"""Exact finite forward and inverse checks for the Collatz R4 exit-pair count."""

import argparse
from collections import Counter
from itertools import accumulate, combinations
from typing import NamedTuple


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


class Limits(NamedTuple):
    clock: int
    each: int
    total: int

    @classmethod
    def for_cap(cls, x):
        floor_log = x.bit_length() - 1
        return cls((x - 1).bit_length() ** 2, floor_log // 8, floor_log // 2)


class Gate(NamedTuple):
    admitted: bool
    peak_seen: int
    reentered: bool


class TreeCounts(NamedTuple):
    residents: int
    upper_seeds: int
    by_meeting: Counter


def future_gate(w, x):
    """Test the strict gate, even if the tail returns below the original cap."""
    n = step(w)
    require(n > x, f"{w} does not exit cap {x}")
    seen = set()
    peak = n
    reentered = False
    while n not in seen and n <= 4 * x:
        seen.add(n)
        peak = max(peak, n)
        reentered |= n <= x
        n = step(n)
    return Gate(n > 4 * x, max(peak, n), reentered)


def exit_prefix(seed, x):
    path = []
    seen = set()
    n = seed
    while n <= x and n not in seen:
        path.append(n)
        seen.add(n)
        n = step(n)
    return path if n > x else None


def first_meeting_indices(path_a, path_b):
    """Both paths end at the same stopping vertex, with no repeated vertices."""
    a, b = len(path_a) - 1, len(path_b) - 1
    while a and b and path_a[a - 1] == path_b[b - 1]:
        a, b = a - 1, b - 1
    return a, b


def low_departures(path, x):
    return list(accumulate((n % 2 and 3 * n + 1 <= x for n in path), initial=0))


def first_meeting(path_a, path_b, x):
    a, b = first_meeting_indices(path_a, path_b)
    return path_a[a], (a, b), (low_departures(path_a, x)[a], low_departures(path_b, x)[b])


def forward_counts(x, target=None):
    groups = {}
    gates = {}
    residents = Counter()
    for seed in range(1, x + 1):
        if target is None:
            path = exit_prefix(seed, x)
            if path is None:
                continue
            w = path[-1]
            if w not in gates:
                gates[w] = future_gate(w, x)
            if not gates[w].admitted:
                continue
        else:
            path = path_to(seed, target, x)
            if path is None:
                continue
            w = target
        residents[w] += 1
        if seed > x // 2:
            groups.setdefault(w, []).append((path, low_departures(path, x)))

    limits = Limits.for_cap(x)
    counts = {}
    for w, n in residents.items():
        paths = groups.get(w, [])
        by_meeting = Counter()
        for (path_a, low_a), (path_b, low_b) in combinations(paths, 2):
            a, b = first_meeting_indices(path_a, path_b)
            if (max(a, b) <= limits.clock and min(low_a[a], low_b[b]) > limits.each
                    and low_a[a] + low_b[b] > limits.total):
                by_meeting[path_a[a]] += 2
        counts[w] = TreeCounts(n, len(paths), by_meeting)
    if target is not None and target not in counts:
        counts[target] = TreeCounts(0, 0, Counter())
    return counts, gates


def predecessors(n, x):
    if 2 * n <= x:
        yield 2 * n, 0
    if n % 3 == 2 and 0 < (2 * n - 1) // 3 <= x:
        yield (2 * n - 1) // 3, int(2 * n <= x)


def inverse_tree_counts(w, x):
    limits = Limits.for_cap(x)
    nodes = [w]
    source_count = 0
    for n in nodes:
        source_count += n > x // 2
        nodes.extend(child for child, _ in predecessors(n, x))

    branch_data = {}
    by_meeting = Counter()
    for m in reversed(nodes):
        children = [Counter({(d + 1, k + low): count
                             for (d, k), count in branch_data.pop(child).items()
                             if d < limits.clock})
                    for child, low in predecessors(m, x)]
        if len(children) == 2:
            cross = 2 * sum(a * b for (_, k), a in children[0].items()
                            for (_, j), b in children[1].items()
                            if k > limits.each and j > limits.each and k + j > limits.total)
            if cross:
                by_meeting[m] = cross
        histogram = Counter({(0, 0): 1}) if m > x // 2 else Counter()
        for child_counts in children:
            histogram.update(child_counts)
        branch_data[m] = histogram
    return TreeCounts(len(nodes), source_count, by_meeting)


def inverse_counts(x):
    # Only odd n with 3n+1 > 2X can be last in-cap vertices.
    gates = {w: future_gate(w, x) for w in range(1, x + 1, 2) if 3 * w + 1 > 2 * x}
    counts = {w: inverse_tree_counts(w, x) for w, gate in gates.items() if gate.admitted}
    return counts, gates


def inverse_admission(candidates, x):
    """Find the exit successors in the inverse forest at the higher cap."""
    upper = 4 * x
    by_successor = {step(w): w for w in candidates}
    admitted = set()
    for root in range(1, upper + 1, 2):
        if 3 * root + 1 <= 2 * upper:
            continue
        pending = [root]
        while pending:
            n = pending.pop()
            if n in by_successor:
                admitted.add(by_successor[n])
            pending.extend(child for child, _ in predecessors(n, upper))
    return admitted


def path_to(seed, target, cap=None):
    result = []
    seen = set()
    n = seed
    while n not in seen and (cap is None or n <= cap):
        result.append(n)
        if n == target:
            return result
        seen.add(n)
        n = step(n)
    return None


def maximum(scores):
    largest = max(scores.values(), default=0)
    return largest, sorted(w for w, score in scores.items() if score == largest) if largest else []


def scan(x):
    forward, forward_gates = forward_counts(x)
    inverse, inverse_gates = inverse_counts(x)
    require(forward == inverse and forward_gates == inverse_gates, f"forward/inverse mismatch at X={x}")
    require(inverse_admission(forward_gates, x) == set(forward),
            f"strict gate mismatch with the inverse forest at 4X={4 * x}")
    meetings = {m for counts in forward.values() for m in counts.by_meeting}
    require(all(4 * m <= x for m in meetings), "rich meeting above the quarter cap")
    if x >= 2**8:
        require(all(m % 9 in (2, 8) and (16 * m <= x or m % 9 == 2) for m in meetings),
                "rich meeting violates the capped two-child residue test")
    raw = maximum({w: counts.residents for w, counts in forward.items()})
    raw_pairs = maximum({w: counts.upper_seeds * (counts.upper_seeds - 1) for w, counts in forward.items()})
    filtered = maximum({w: sum(counts.by_meeting.values()) for w, counts in forward.items()})
    equality = sorted(w for w, gate in forward_gates.items() if not gate.admitted and gate.peak_seen == 4 * x)
    reentries = sum(gate.admitted and gate.reentered for gate in forward_gates.values())
    print(f"X={x} limits={Limits.for_cap(x)} exits={len(forward_gates)} admitted={len(forward)} "
          f"admitted_after_reentry={reentries} future_peak_equal_4X={len(equality)}")
    print(f"  full tree size max and roots={raw}; raw ordered upper-half pairs max and roots={raw_pairs}")
    print(f"  filtered ordered pairs max and roots={filtered}; forward=inverse")
    for w in filtered[1]:
        counts = forward[w]
        gate = forward_gates[w]
        print(f"  filtered w={w} residents={counts.residents} upper_seeds={counts.upper_seeds} "
              f"pair counts at meetings={dict(sorted(counts.by_meeting.items()))} "
              f"first_over_4X={gate.peak_seen} reentered_before_4X={gate.reentered}")
    if x in (31312, 31313):
        for w in (21991, 22841):
            to_one = path_to(w, 1)
            gate = forward_gates[w]
            print(f"  threshold witness w={w} successor={step(w)} peak_to_1={max(to_one)} "
                  f"admitted={gate.admitted}")
    return raw, raw_pairs, filtered, len(forward), len(equality)


def witness():
    x = 2 ** 32
    seeds = (2174386144, 2899181440)
    paths = [exit_prefix(seed, x) for seed in seeds]
    m, lengths, low = first_meeting(*paths, x)
    w = paths[0][-1]
    require((m, lengths, low, w, paths[1][-1]) == (979578623, (17, 19), (8, 11), 3306077855, 3306077855),
            "large-pair prefix mismatch")
    limits = Limits.for_cap(x)
    require(max(lengths) <= limits.clock and min(low) > limits.each and sum(low) > limits.total,
            "large pair did not pass the branch filters")
    require(future_gate(w, x).admitted, "large pair does not have an admissible exit")
    print(f"X={x} seeds={seeds} m={m} lengths={lengths} low_counts={low} w={w} successor={step(w)}")
    for seed, prefix in zip(seeds, paths):
        orbit = path_to(seed, 1)
        first_over = next((i, n) for i, n in enumerate(orbit) if n > 4 * x)
        print(f"  seed={seed} exit_departure_index={len(prefix) - 1} first_over_4X={first_over} "
              f"first_5_index={orbit.index(5)} first_1_index={len(orbit) - 1} peak_to_1={max(orbit)}")


def check_cross_cap_merger():
    labels = 3484, 2615
    paths = [exit_prefix(a, 16384) for a in labels]
    require(all(path is not None and path[-1] == 11177 for path in paths), "wrong upper exit")
    i, j = first_meeting_indices(*paths)
    require(paths[0][i] == 2207 and max(max(paths[0][:i + 1]), max(paths[1][:j + 1])) == 8828,
            "wrong merger height")
    lower_roots = [exit_prefix(a, 8192)[-1] for a in labels]
    require(lower_roots[0] != lower_roots[1], "expected distinct lower exits")
    print(f"labels={labels} lower_roots={tuple(lower_roots)} meeting=2207 merger_cap=8828")


def target_five(x):
    # The tail 5 -> 8 -> 4 -> 2 -> 1 -> 2 ... never returns to 5.
    # Hence the capped inverse tree of 5 contains no repeated vertex.
    require(x >= 5, "the cap must contain 5")
    forward, _ = forward_counts(x, target=5)
    inverse = inverse_tree_counts(5, x)
    require(forward[5] == inverse, f"forward/inverse mismatch at target 5 and X={x}")
    residents, n, counts = inverse
    largest = max(counts, default=None)
    print(f"X={x} target=5 residents={residents} upper_seeds={n} raw={n * (n - 1)} filtered={sum(counts.values())} "
          f"meetings={len(counts)} highest_meeting={largest}; forward=inverse")
    if x == 2 ** 14:
        require((n, sum(counts.values()), len(counts), largest) == (3043, 8481914, 239, 4070),
                "target-5 reference mismatch")
        seeds = (8568, 9026)
        paths = [path_to(seed, 5, x) for seed in seeds]
        m, lengths, low = first_meeting(*paths, x)
        require((m, lengths, low) == (4070, (9, 17), (5, 8)), "target-5 witness mismatch")
        print(f"  seeds={seeds} m={m} lengths={lengths} low_counts={low} "
              f"first_5_indices={tuple(len(path) - 1 for path in paths)} tail_to_1={path_to(5, 1)}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="mode", required=True)
    sub.add_parser("check", help="run the three reference scale checks and the two witness checks")
    scan_parser = sub.add_parser("scan", help="enumerate all exit roots for integer caps")
    scan_parser.add_argument("caps", type=int, nargs="+")
    sub.add_parser("witness", help="trace the two supplied seeds at cap 2^32")
    target_parser = sub.add_parser("target", help="apply the branch filters to first visits to 5 under a cap")
    target_parser.add_argument("caps", type=int, nargs="+")
    args = parser.parse_args()
    if args.mode == "check":
        require(scan(2 ** 14) == ((90, [15227]), (1260, [15227]), (34, [11177]), 729, 0),
                "2^14 reference mismatch")
        result_a = scan(31312)
        result_b = scan(31313)
        require(result_a == ((237, [22841]), (7310, [22841]), (2244, [22841]), 1385, 0),
                "strictly above threshold reference mismatch")
        require(result_b == ((128, [23327]), (2352, [23327]), (330, [23327]), 1313, 72),
                "threshold equality reference mismatch")
        check_cross_cap_merger()
        witness()
        target_five(2 ** 14)
    elif args.mode == "scan":
        for x in args.caps:
            require(x >= 1, "cap must be positive")
            scan(x)
    elif args.mode == "witness":
        witness()
    else:
        for x in args.caps:
            target_five(x)


if __name__ == "__main__":
    main()
