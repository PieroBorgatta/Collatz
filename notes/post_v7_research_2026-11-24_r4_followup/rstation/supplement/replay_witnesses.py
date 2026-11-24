#!/usr/bin/env python3
"""Replay two finite rich-pair witnesses with exact quarter-integer caps."""

from collections import Counter, defaultdict


def check(condition, message):
    if not condition:
        raise ArithmeticError(message)


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def to_one(start):
    route = [start]
    for _ in range(1_000):
        if route[-1] == 1:
            return route
        route.append(step(route[-1]))
    raise ArithmeticError(f"Fixed witness from {start} did not reach 1 in 1,000 steps")


def limits(cap4):
    floor_log = cap4.bit_length() - 3
    ceil_log = (cap4 - 1).bit_length() - 2
    return ceil_log**2, floor_log // 8, floor_log // 2


def low_odd(n, cap4):
    return bool(n % 2 and 4 * (3 * n + 1) <= cap4)


def first_exit(route, cap4):
    return next(i for i, n in enumerate(route) if 4 * n > cap4)


def future_gate(w, cap4):
    route = to_one(w)
    check(4 * w <= cap4 < 4 * route[1], "Wrong exit departure")
    first_over = next((i for i, n in enumerate(route[1:], 1) if n > cap4), None)
    reentered = any(4 * n <= cap4 for n in route[1:first_over])
    return first_over, reentered, max(route)


def verify_forward_witness():
    cap4 = 1 << 34
    seeds = (2_174_386_144, 2_899_181_440)
    prefixes = []
    for seed in seeds:
        check(cap4 < 8 * seed <= 2 * cap4, "Seed outside the upper half")
        route = to_one(seed)
        prefixes.append(route[:first_exit(route, cap4)])
    left, right = prefixes
    right_positions = {n: i for i, n in enumerate(right)}
    i, meeting = next((i, n) for i, n in enumerate(left) if n in right_positions)
    j = right_positions[meeting]
    k_left = sum(low_odd(n, cap4) for n in left[:i])
    k_right = sum(low_odd(n, cap4) for n in right[:j])
    w = left[-1]
    expected = (979_578_623, 17, 19, 8, 11, 3_306_077_855)
    check((meeting, i, j, k_left, k_right, w) == expected and w == right[-1],
          "Forward witness changed")
    clock, each, total = limits(cap4)
    check(max(i, j) <= clock and min(k_left, k_right) > each
          and k_left + k_right > total, "Rich filters did not pass")
    gate = future_gate(w, cap4)
    check(gate == (5, False, 1_030_646_028_968), "Wrong forward future")
    print(f"X={cap4 // 4}, seeds={seeds}, m={meeting}, d={(i, j)}, "
          f"k={(k_left, k_right)}, w={w}, peak_to_1={gate[2]}")


def arm_histogram(parent, meeting, cap4, wall):
    clock, each, _ = limits(cap4)
    histogram = defaultdict(Counter)
    stack = [(parent, 1, 0, meeting)]
    while stack:
        node, distance, count, minimum = stack.pop()
        minimum = min(node, minimum)
        count += low_odd(node, cap4)
        if 8 * node > cap4 and minimum < wall and count > each:
            histogram[minimum][count] += 1
        if distance < clock:
            if 8 * node <= cap4:
                stack.append((2 * node, distance + 1, count, minimum))
            if node % 3 == 2:
                stack.append(((2 * node - 1) // 3, distance + 1, count, minimum))
    return histogram


def verify_minima_concentration():
    cap4 = 1_092_455_154_978_505
    w = 215_793_610_859_951
    meeting = 33_679_722_225_359
    wall = 1 << 32
    route = to_one(meeting)
    check(route[first_exit(route, cap4) - 1] == w, "Wrong meeting exit")
    gate = future_gate(w, cap4)
    check(gate == (4, False, cap4 + 1), "Wrong strict witness peak")
    check(future_gate(w, cap4 + 1)[0] is None, "Equality must close the gate")
    check(meeting % 3 == 2 and 8 * meeting <= cap4, "Missing incoming branch")

    left = arm_histogram(2 * meeting, meeting, cap4, wall)
    right = arm_histogram((2 * meeting - 1) // 3, meeting, cap4, wall)
    _, _, total_threshold = limits(cap4)
    weights = Counter()
    for a, left_counts in left.items():
        for b, right_counts in right.items():
            # The key assigns minima to incoming branches. Its weight counts
            # both orderings of the two seeds.
            weight = 2 * sum(left_size * right_size
                             for j, left_size in left_counts.items()
                             for k, right_size in right_counts.items()
                             if j + k > total_threshold)
            if weight:
                weights[a, b] = weight

    largest = weights.most_common(1)[0]
    total = sum(weights.values())
    expected = ((1_873_524_827, 2_667_577_343), 24_772_302_702)
    check((len(weights), largest, total) == (21, expected, 46_747_908_204),
          "Minimum-pair weights changed")
    print(f"4X={cap4}, m={meeting}, w={w}, Y={wall}, keys={len(weights)}, "
          f"largest={largest}, ordered_pairs={total}, peak_to_1={gate[2]}")


def main():
    verify_forward_witness()
    verify_minima_concentration()

    # This exit reenters the cap before its strict overshoot.
    gate = future_gate(11_177, 4 * 16_384)
    check(gate == (8, True, 95_498), "A reentry must not end the future test")
    print("X=16384, w=11177, reentered before 95498 at future step 8")


if __name__ == "__main__":
    main()
