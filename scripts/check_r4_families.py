#!/usr/bin/env python3
"""Replay the arithmetic R4 family and explicit witnesses reaching 5."""

from math import isqrt


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def trajectory(start, stop, limit):
    path = [start]
    for _ in range(limit):
        if stop(path[-1]):
            return path
        path.append(step(path[-1]))
    if stop(path[-1]):
        return path
    raise ValueError(f"trajectory from {start} did not reach its stop")


def require(condition, details):
    if not condition:
        raise ValueError(details)


def branch_statistics(path_a, path_b, ceiling):
    positions_b = {vertex: i for i, vertex in enumerate(path_b)}
    distance_a, meeting = next(
        (i, vertex) for i, vertex in enumerate(path_a) if vertex in positions_b
    )
    distance_b = positions_b[meeting]
    require(path_a[distance_a:] == path_b[distance_b:], "different shared tails")

    def low_count(path, distance):
        return sum(n % 2 == 1 and 3 * n + 1 <= ceiling for n in path[:distance])

    distances = distance_a, distance_b
    low_counts = low_count(path_a, distance_a), low_count(path_b, distance_b)
    require(path_a[0] != path_b[0], "identical seeds")
    require(2 * min(path_a[0], path_b[0]) > ceiling, "seed below top shell")
    require(max(path_a[0], path_b[0]) <= ceiling, "seed above cap")
    h_floor = ceiling.bit_length() - 1
    clock = (ceiling - 1).bit_length() ** 2
    require(max(distances) <= clock, "branch clock exceeded")
    require(min(low_counts) > h_floor // 8, "individual low-odd threshold failed")
    require(sum(low_counts) > h_floor // 2, "combined low-odd threshold failed")
    return meeting, distances, low_counts


def check_exit_pair(ceiling, seeds, expected_meeting):
    clock = (ceiling - 1).bit_length() ** 2
    paths = [trajectory(n, lambda v: v > ceiling, clock + 8) for n in seeds]
    meeting, distances, low_counts = branch_statistics(*paths, ceiling)
    require(meeting == expected_meeting, "unexpected first meeting")
    require(paths[0][-2] == paths[1][-2], "different first exits")
    ascent = [meeting]
    for _ in range(8):
        ascent.append(step(ascent[-1]))
    require(ascent[-1] > 4 * ceiling, "strict threshold failed")
    return distances, low_counts, paths[0][-2], paths[0][-1], ascent[-1]


def family_length(ceiling):
    return ((ceiling - 1).bit_length() + 3) // 4 + 3


def family_progression(odd_steps):
    ternary_modulus = 3 ** (odd_steps + 2)
    dyadic_modulus = 2**8
    residue = -pow(4, -1, ternary_modulus) % ternary_modulus
    adjustment = (-1 - residue) * pow(ternary_modulus, -1, dyadic_modulus)
    residue += ternary_modulus * (adjustment % dyadic_modulus)
    return residue, ternary_modulus * dyadic_modulus


def inverse_odd_run(root, odd_steps):
    for _ in range(odd_steps):
        require(root % 3 == 2, "inverse odd edge is nonintegral")
        root = (2 * root - 1) // 3
    return root


def pad_to_band(root, ceiling):
    while 2 * root <= ceiling:
        root *= 2
    return root


def check_family(ceiling, odd_steps, meeting):
    require(5 * meeting > ceiling and 4 * meeting <= ceiling, "CRT window empty")
    require(meeting % 256 == 255, "CRT dyadic congruence")
    require((4 * meeting + 1) % 3 ** (odd_steps + 2) == 0, "CRT ternary congruence")
    u, v = 4 * meeting, (4 * meeting - 2) // 3
    seeds = [pad_to_band(inverse_odd_run(root, odd_steps), ceiling) for root in (u, v)]
    _, counts, exit_vertex, *_ = check_exit_pair(ceiling, seeds, meeting)
    require(counts == (odd_steps - 2, odd_steps + 1), "unexpected low counts")
    require(exit_vertex == 27 * (meeting + 1) // 8 - 1, "unexpected exit")


def check_logarithmic_merger():
    for depth in range(1, 5):
        modulus = 3 ** (depth - 1)
        offset = -86 * pow(256, -1, modulus) % modulus
        stem_length = 80 + 256 * (modulus + offset)
        meeting = (63 * 3 ** (stem_length + 1) - 1) // 4
        ceiling = 4 * meeting
        require(meeting % 256 == 255, "merger dyadic congruence")
        u = inverse_odd_run(ceiling, stem_length)
        v = inverse_odd_run((ceiling - 2) // 3, stem_length)
        a = 8 * inverse_odd_run(u, 3)
        b = 64 * v
        require(b + 1 == 9 * (a + 1), "second stem shift")
        low_a, low_b = (inverse_odd_run(x, depth) for x in (a, b))
        shell = low_b + 1
        labels = 8 * low_a, low_b
        require(all(shell <= 2 * n < 2 * shell for n in labels), "merger shell")
        seeds = tuple(pad_to_band(n, ceiling) for n in labels)
        _, counts, *_ = check_exit_pair(ceiling, seeds, meeting)
        require(counts == (stem_length + depth + 1, stem_length + depth + 1),
                "merger low counts")
        print(f"gated second inverse run t={depth}, r={stem_length}, "
              f"shell bits={shell.bit_length()}, meeting bits={meeting.bit_length()}")


def check_convergent_cover():
    """Certify adjacent real cap intervals by one CRT witness each."""
    left, last = 2**40, 2**512
    windows = checked = longest_tail = 0
    while left <= last:
        odd_steps = family_length(min(last, 5 * (left // 4)))
        residue, period = family_progression(odd_steps)
        meeting = residue + ((left // 4 - residue) // period) * period
        while 5 * meeting > left:
            checked += 1
            tail = trajectory(meeting, lambda n: n == 1, 64 * last.bit_length())
            if 5 in tail:
                break
            meeting -= period
        else:
            raise ValueError(f"no convergent CRT meeting for cap {left}")

        endpoint = min(last, 5 * meeting)
        require(family_length(endpoint) <= odd_steps, "CRT depth below endpoint requirement")
        last_integer = min(last, 5 * meeting - 1)
        for ceiling in (left, last_integer):
            check_family(ceiling, family_length(ceiling), meeting)
        windows += 1
        longest_tail = max(longest_tail, len(tail) - 1)
        left = last_integer + 1
    print(
        f"CRT witnesses through 5 cover every real cap in [2^40,2^512]: "
        f"{windows} intervals, {checked} candidate tails, longest retained tail={longest_tail}"
    )


def graft_counts(root, ceiling):
    """Count physical first crossings of X/2 in the retained KL arms."""
    pending = [(root, 0, 0)]
    visited = set()
    total = rich = 0
    h_floor = ceiling.bit_length() - 1
    clock = (ceiling - 1).bit_length() ** 2
    while pending:
        root, distance, low_odds = pending.pop()
        require(root not in visited and 0 < root <= ceiling, "invalid graft vertex")
        visited.add(root)
        if 2 * root > ceiling:
            total += 1
            rich += low_odds > h_floor // 4 and distance + 2 <= clock
            continue

        if 4 * root > ceiling:
            pending.append((2 * root, distance + 1, low_odds))
        else:
            pending.append((4 * root, distance + 2, low_odds))

        if root % 9 in (2, 8):
            odd_child = (2 * root - 1) // 3
            require(step(odd_child) == root, "invalid odd inverse")
            if root % 9 == 2:
                pending.append((2 * odd_child, distance + 2, low_odds + 1))
            else:
                pending.append((odd_child, distance + 1, low_odds + 1))
    return total, rich


def check_convergent_graft():
    ceiling = 2**52
    odd_steps = 0
    while 3**odd_steps < 2 * ceiling:
        odd_steps += 2
    meeting = 3 * 2**odd_steps - 1
    future = trajectory(meeting, lambda v: v == 1, 1000)
    first_exit = next(i for i, n in enumerate(future) if n > ceiling)
    overshoot = next(i for i, n in enumerate(future) if n > 4 * ceiling)
    require(first_exit == 29 and future[28] == 4392344151352511, "graft exit mismatch")
    require(overshoot == 32 and future[32] == 22236242266222091, "graft peak mismatch")
    require(future.index(5) == 333 and len(future) == 338, "graft tail mismatch")

    u, v = 4 * meeting, (4 * meeting - 2) // 3
    require((step(u), step(v)) == (2 * meeting, (2 * meeting - 1) // 3), "graft bridge")
    require(step(step(u)) == step(step(v)) == meeting, "graft meeting mismatch")
    counts = graft_counts(u, ceiling), graft_counts(v, ceiling)
    require(counts == ((41620, 38341), (125769, 120822)), "graft counts mismatch")
    pairs = 2 * counts[0][1] * counts[1][1]
    print(
        f"X=2^52 m={meeting}, w={future[first_exit - 1]}, "
        f"rich graft counts={counts[0][1]},{counts[1][1]}, ordered pairs={pairs}"
    )


def check_balanced_label_peaks():
    for depth in (64, 128, 512):
        height_factor = 1 + isqrt(depth - 1)
        ascent = 0
        while 3**ascent < (128 * height_factor) << ascent:
            ascent += 1
        ternary = 3**depth
        dyadic = 2**ascent
        totals = [(3**i - 1).bit_length() for i in range(depth + 1)]
        residue = sum(
            3 ** (i - 1) * pow(2, -totals[i], ternary)
            for i in range(1, depth + 1)
        ) % ternary
        lift = (residue - (dyadic - 1)) * pow(dyadic, -1, ternary) % ternary
        label = depth * ternary * dyadic + dyadic - 1 + dyadic * lift
        ceiling = 16 * height_factor * label
        wall = label + 1
        tail = trajectory(label, lambda v: v > 4 * ceiling, ascent)
        exit_root = tail[next(i for i, v in enumerate(tail) if v > ceiling) - 1]
        require(step(exit_root) > ceiling and max(tail) > 4 * ceiling, "balanced label gate")
        seeds = set()
        root = label
        for i in range(depth):
            departure = next(
                (2**exponent * root - 1) // 3
                for exponent in range(3, 7)
                if (2**exponent * root - 1) % 3 == 0
            )
            seed = departure
            while 2 * seed <= ceiling:
                seed *= 2
            path = trajectory(seed, lambda v: v < wall, (ceiling - 1).bit_length() ** 2)
            require(ceiling < 2 * seed <= 2 * ceiling, "balanced label seed outside shell")
            require(path[-1] == label and max(path) <= ceiling, "balanced label route")
            seeds.add(seed)
            numerator = 2 ** (totals[i + 1] - totals[i]) * root - 1
            require(numerator % 3 == 0, "balanced inverse not integral")
            root = numerator // 3
            require(label < root < 2 * label, "balanced inverse left its band")
        require(len(seeds) == depth, "balanced label seeds collided")
        if depth == 512:
            require(len(seeds) * wall > ceiling, "balanced weight does not exceed X/Y")
        print(f"balanced label depth={depth} seeds={len(seeds)} X/Y<{16 * height_factor}")


def main():
    ceiling = 2**32
    seeds = (2174386144, 2899181440)
    meeting = 979578623
    expected = (17, 19), (8, 11), 3306077855, 4959116783, 25105528718
    require(check_exit_pair(ceiling, seeds, meeting) == expected, "sample mismatch")
    require(4 * meeting + 1 == 3**12 * 7373 and 7373 % 3 != 0, "sample valuation")
    future = trajectory(meeting, lambda v: v == 1, 1000)
    require(len(future) == 253 and future.index(5) == 248, "sample tail mismatch")
    return_step = next(i for i, n in enumerate(future[4:], 4) if n <= ceiling)
    require(return_step == 38 and future[38] == 3019470788, "sample return mismatch")
    require(max(future) == 1030646028968, "sample peak mismatch")
    print(f"X=2^32 m={meeting}, d={expected[0]}, k={expected[1]}, w={expected[2]}")
    print(f"  first outside={expected[3]}, T^8(m)={expected[4]}, cap return at {return_step}")
    print(f"  hits 5 at {future.index(5)}, 1 at {len(future) - 1}, peak={max(future)}")

    ceiling = 2**14
    for starts, expected in (
        ((15234, 16044), (4070, (13, 21), (5, 9))),
        ((14898, 16044), (20, (70, 116), (32, 64))),
    ):
        paths = [trajectory(n, lambda v: v == 5, 1000) for n in starts]
        require(max(map(max, paths)) <= ceiling, "target 5 route exceeded cap")
        require(branch_statistics(*paths, ceiling) == expected, "target 5 mismatch")
        print(f"X=2^14 targets 5 from {starts} with m,d,k={expected}")
    require(trajectory(5, lambda v: v == 1, 4) == [5, 8, 4, 2, 1], "5 tail mismatch")

    selected_meetings = set()
    hits_five = 0
    longest_tail = 0
    largest_peak_bits = 0
    for h in range(40, 129):
        for ceiling in (2**h - 1, 2**h, 2**h + 1):
            odd_steps = family_length(ceiling)
            max_steps = 0
            while 2**17 * 3 ** (max_steps + 1) <= ceiling:
                max_steps += 1
            for steps in (odd_steps, max_steps):
                residue, period = family_progression(steps)
                meeting = residue + ((ceiling // 5 - residue) // period + 1) * period
                check_family(ceiling, steps, meeting)
                selected_meetings.add(meeting)
                tail = trajectory(meeting, lambda v: v == 1, 1000)
                hits_five += 5 in tail
                longest_tail = max(longest_tail, len(tail) - 1)
                largest_peak_bits = max(largest_peak_bits, max(tail).bit_length())
    print("CRT branches replayed at 267 caps, with both choices of inverse odd length")
    print(
        f"  534 tails from {len(selected_meetings)} distinct meetings reached 1,"
        f" with {hits_five} of the replays passing through 5"
    )
    print(f"  longest tail={longest_tail}, largest peak bit length={largest_peak_bits}")
    check_convergent_graft()
    check_convergent_cover()
    check_logarithmic_merger()
    check_balanced_label_peaks()


if __name__ == "__main__":
    main()
