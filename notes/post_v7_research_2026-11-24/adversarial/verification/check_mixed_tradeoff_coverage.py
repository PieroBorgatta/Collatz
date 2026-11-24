"""Check four strict count-versus-gain shapes covering every ratio above the first."""

from fractions import Fraction

from check_mixed_narrow_tradeoff import multiplier, prefix_histogram, require


def reference_word(source, root):
    forward = []
    value = source
    for _ in range(512):
        if forward and value == root:
            return tuple(reversed(forward))
        if value == 1:
            return None
        numerator = 3 * value + 1
        exponent = (numerator & -numerator).bit_length() - 1
        forward.append(exponent)
        value = numerator >> exponent
    raise RuntimeError(f"unresolved reference source {source} for {root}")


def proper_optima(weights):
    root = {}
    for word, gain in weights.items():
        cursor = root
        for exponent in word:
            cursor = cursor.setdefault(exponent, {})
        cursor["weight"] = gain

    def optimize(node):
        branches = [optimize(value) for key, value in node.items() if key != "weight"]
        return (max(node.get("weight", 0), sum(value for value, _ in branches)),
                max("weight" in node, sum(count for _, count in branches)))

    return optimize(root)


def verify(root, ceiling, depth, limit, sources, expected_gain):
    require(reference_word(root, root) is None, f"periodic reference {root}")
    candidates = []
    for source in range(1, int(root * ceiling) + 1, 2):
        if source % 3:
            word = reference_word(source, root)
            if word is not None and multiplier(word) <= ceiling:
                candidates.append((source, word))
    require([source for source, _ in candidates] == sources, f"wrong shape at {root}")
    lower = max((multiplier(word) for _, word in candidates if multiplier(word) < 1),
                default=0)
    positive = {word: 1 / multiplier(word) for _, word in candidates if multiplier(word) > 1}
    start = min(level for level in {1 / value for value in positive.values()}
                if proper_optima({word: value for word, value in positive.items()
                                  if 1 / value <= level})[1] >= 2)
    gain, width = proper_optima(positive)
    require(gain == expected_gain and gain < 1 and width >= 2, "no strict tradeoff")

    histogram, nodes = prefix_histogram(root, depth, limit)
    squared = sum(Fraction(count * 3**(2 * depth), 2**(2 * D))
                  for D, count in histogram.items())
    tail = Fraction(root**2, 2 * (limit - 1))
    bad = Fraction(2, 3) * ceiling**2 * (squared + tail)
    require(bad < Fraction(3, 4), "conditional guard is too large")
    end = ceiling / lower if lower else None
    print(f"root={root} depth={depth} nodes={nodes} leaves={sum(histogram.values())}")
    print(f"strict_width_interval=({start},{end}) proper_gain={gain} proper_width={width}")
    print(f"conditional_bad={bad}")
    return start, end


def main():
    data = [
        (2011, Fraction(11, 5), 23, 80_000_000, [1787, 2681, 4235, 4399],
         Fraction(63995967513, 68719476736)),
        (1309, Fraction(17, 6), 16, 30_000_000, [775, 1033, 1163, 1745, 2755, 3101, 3673],
         Fraction(459, 512)),
        (65, Fraction(7, 2), 12, 200_000, [43, 115, 173, 203], Fraction(225, 256)),
        (5, Fraction(17, 4), 8, 10_000, [7, 11, 13, 17, 19], Fraction(891, 1024)),
    ]
    intervals = [verify(*case) for case in data]
    require(all(next_lower < upper for (_, upper), (next_lower, _) in
                zip(intervals, intervals[1:])), "strict intervals do not overlap")
    require(intervals[-1][1] is None, "last interval must be unbounded")
    print("exact mixed count tradeoff coverage: PASS")


if __name__ == "__main__":
    main()
