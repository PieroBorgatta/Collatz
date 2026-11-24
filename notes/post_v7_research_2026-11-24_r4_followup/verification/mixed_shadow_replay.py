#!/usr/bin/env python3
"""Exact dyadic instances of the mixed shadow construction."""

from fractions import Fraction
import sys


def require(condition, context):
    if not condition:
        raise ValueError(context)


def step(value):
    return value + (value + 1) // 2 if value % 2 else value // 2


def inverse(value, symbol):
    if symbol == "E":
        return 2 * value
    require(value % 3 == 2, ("nonintegral inverse", value))
    return (2 * value - 1) // 3


def parity(value):
    return "O" if value.numerator % 2 else "E"


def cycle(word):
    odd_count = word.count("O")
    offset = 0
    for index, symbol in enumerate(word):
        offset = 3 * offset if symbol == "O" else offset + 2**index
    shifted = Fraction(-offset, 3**odd_count - 2**len(word))
    start = shifted - 1
    value = start
    for symbol in word:
        require(value.denominator % 2 and parity(value) == symbol, "cycle parity")
        value = (3 * value + 1) / 2 if symbol == "O" else value / 2
    require(value == start and start < 0, "cycle did not close")
    return start


def meeting_at_cap(cap, shadow):
    odd_depth = 0
    while 2**17 * 3 ** (odd_depth + 1) <= cap:
        odd_depth += 1
    modulus = 3**odd_depth
    residue = shadow.numerator * pow(shadow.denominator, -1, modulus) % modulus
    phase = (residue + 1) * pow(256, -1, modulus) % modulus
    m = 256 * (phase + ((cap // 4 + 1) // 256 - phase) // modulus * modulus) - 1
    require(4 * m <= cap < 5 * m, "empty high-band CRT window")
    return m, odd_depth


def branch(m, head, cycle_word, limit, bath, max_odds):
    reverse_path = [m, inverse(m, head)]
    odd_steps = head == "O"
    while reverse_path[-1] >= bath:
        for symbol in reversed(cycle_word):
            reverse_path.append(inverse(reverse_path[-1], symbol))
            odd_steps += symbol == "O"
            if reverse_path[-1] < bath:
                break
        require(odd_steps < max_odds, "ran out of ternary precision")

    base = reverse_path[-1]
    require(2 * base >= bath and base % 2 and base % 3, "unexpected dip endpoint")
    for _ in range(2 if base % 3 == 2 else 3):
        reverse_path.append(2 * reverse_path[-1])

    while 2 * reverse_path[-1] <= limit:
        number_of_doublings = 0
        x = reverse_path[-1]
        while x % 9 != 2:
            x *= 4
            number_of_doublings += 2
        for symbol in "E" * number_of_doublings + "OE":
            x = inverse(reverse_path[-1], symbol)
            reverse_path.append(x)
            if 2 * x > limit:
                break

    path = reverse_path[::-1]
    require(max(path) <= limit and 2 * path[0] > limit, "capped band path")
    require(all(step(x) == y for x, y in zip(path, path[1:])), "wrong forward order")
    return path[:-1], base, odd_steps


def statistics(path, cap, wall):
    previous_record = cap + 1
    odd_records = low_odds = 0
    for value in path:
        if value % 2:
            low_odds += 3 * value + 1 <= cap
            if value < previous_record:
                odd_records += 1
                previous_record = value
    label_idx = next(i for i, value in enumerate(path) if value < wall)
    label = path[label_idx]
    require(wall <= 2 * label < 2 * wall, "first label outside shell")
    smallest_later_odd = min(value for value in path[label_idx + 1 :] if value % 2)
    return (len(path), low_odds, odd_records, label, smallest_later_odd)


def main():
    heights = tuple(map(int, sys.argv[1:])) or (500, 1000, 2000, 5000)
    odd_depth = 64
    words = (
        "O" + "E" * 7 + "O" * (odd_depth - 1) + "E",
        "EEOOOEOEEEE" + "O" * (odd_depth - 4) + "E",
    )
    q1, q2 = map(cycle, words)
    require(q1 == 3 * q2 + 1, "cycle anchors do not share one lift")
    shadow = q1 / 2
    for h in heights:
        require(h % 20 == 0 and h >= 500, "use heights divisible by 20 and at least 500")
        cap, wall, bath = 2**h, 2 ** (4 * h // 5), 2 ** (3 * h // 4)
        m, limit = meeting_at_cap(cap, shadow)
        first, second = (branch(m, head, word, cap, bath, limit)
                         for head, word in zip("EO", words))
        p, q = first[0], second[0]
        require(set(p).isdisjoint(q), "early branch coalescence")
        future = m
        for _ in range(8):
            require(future % 2, "gate left odd run")
            future = step(future)
        require(future > 4 * cap, "strict gate")
        for path in (p, q):
            dip_start = next(i for i, value in enumerate(path) if value < wall)
            require(max(path[dip_start:]) <= 4 * m, "label merger cap")
        details = tuple(statistics(path, cap, wall) for path in (p, q))
        require(all(length <= h * h and k > h // 8 and low <= bath
                    for length, k, _, _, low in details), "branch filter")
        require(sum(item[1] for item in details) > h // 2, "sum filter")
        words_forward = ["".join(parity(value) for value in path) for path in (p, q)]
        mismatch = [a != b for a, b in zip(words_forward[0][::-1], words_forward[1][::-1])]
        runs = sum(value and (i == 0 or not mismatch[i - 1])
                   for i, value in enumerate(mismatch))
        six_even = [
            sum(word[i:i + 6] == "EEEEEE" for i in range(len(word) - 5))
            for word in words_forward
        ]
        print(f"h={h} d,k,records={[item[:3] for item in details]} "
              f"shadow odds={[first[2], second[2]]} Hamming={sum(mismatch)} "
              f"runs={runs} E^6={six_even}")


if __name__ == "__main__":
    main()
