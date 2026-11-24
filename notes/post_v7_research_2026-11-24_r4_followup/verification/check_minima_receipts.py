"""Group exact fixed-meeting rich weights by their actual premeeting minima."""
from collections import Counter, defaultdict

from check_numerics import path_to, step


def rich_minima(cap4, root, meeting, wall):
    cap = cap4 // 4
    h_floor = cap4.bit_length() - 3
    deadline = ((cap4 - 1).bit_length() - 2) ** 2
    if max(path_to(meeting, root) + [root]) > cap:
        raise ArithmeticError("meeting-to-root path exceeds the cap")
    if root != 5 and (step(root) <= cap or max(path_to(root, 1)) <= cap4):
        raise ArithmeticError("strict exit gate fails")
    if meeting % 3 != 2 or 2 * meeting > cap:
        raise ArithmeticError("two incoming capped branches are required")
    by_min = (defaultdict(Counter), defaultdict(Counter))
    stack = [(2 * meeting, 0, 1, 0, cap + 1),
             ((2 * meeting - 1) // 3, 1, 1, 0, cap + 1)]
    while stack:
        n, port, d, k, lowest = stack.pop()
        if d > deadline:
            continue
        lowest = min(n, lowest)
        k += bool(n % 2 and 3 * n + 1 <= cap)
        if 2 * n > cap and lowest < wall and k > h_floor // 8:
            by_min[port][min(lowest, meeting)][k] += 1
        if 2 * n <= cap:
            stack.append((2 * n, port, d + 1, k, lowest))
        if n % 3 == 2:
            stack.append(((2 * n - 1) // 3, port, d + 1, k, lowest))
    weights = Counter()
    for a, left_counts in by_min[0].items():
        for b, right_counts in by_min[1].items():
            weight = 2 * sum(left * right for k, left in left_counts.items()
                             for j, right in right_counts.items() if k + j > h_floor // 2)
            if weight:
                weights[a, b] += weight
    return weights


cases = (
    (65536, 5, 20, 128, 4556740, 6, ((20, 11), 2475404)),
    (105063787570928, 22161892690745, 6566486723183, 1073741824,
     92907212, 2, ((1040187391, 780140543), 92899576)),
    (538875555605744, 113669062510589, 33679722225359, 4294967296,
     11478830672, 21, ((1873524827, 2667577343), 6152922480)),
    (1092455154978505, 215793610859951, 33679722225359, 4294967296,
     46747908204, 21, ((1873524827, 2667577343), 24772302702)),
    (18014398509481984, 4392344151352511, 51539607551, 68719476736,
     84312003088, 4, ((51539607551, 30541989659), 50544456014)),
)


def main():
    for cap4, root, meeting, wall, total, support, largest in cases:
        counts = rich_minima(cap4, root, meeting, wall)
        actual = counts.total(), len(counts), counts.most_common(1)[0]
        if actual != (total, support, largest):
            raise ArithmeticError(f"minimum bins at {meeting} do not agree")
        print(f"4X={cap4}, w={root}, m={meeting}, Y={wall}, compatible minima={support}, "
              f"largest={largest}, total={total}")


if __name__ == "__main__":
    main()
