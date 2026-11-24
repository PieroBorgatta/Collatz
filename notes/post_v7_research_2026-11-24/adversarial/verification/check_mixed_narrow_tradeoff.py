"""Check the root-2011 strict mixed-width profile by exact inverse enumeration."""

from collections import Counter
from fractions import Fraction

ROOT = 2011
DEPTH = 23
LIMIT = 80_000_000
LOWER = Fraction(99, 100)
UPPER = Fraction(11, 5)
EXPECTED_SOURCES = [2681, 4235, 4399]


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def word_to_root(source):
    value = source
    word = []
    for _ in range(512):
        if word and value == ROOT:
            return tuple(reversed(word))
        if value == 1:
            return None
        numerator = 3 * value + 1
        exponent = (numerator & -numerator).bit_length() - 1
        word.append(exponent)
        value = numerator >> exponent
    raise RuntimeError(f"unresolved bounded source {source}")


def multiplier(word):
    return Fraction(2**sum(word), 3**len(word))


def prefix_histogram(root, horizon, cutoff):
    caps = [((cutoff + 1) * 3**(horizon - j) // 2**(horizon - j)) - 1
            for j in range(horizon + 1)]
    count = Counter()
    visited = 0

    def visit(value, depth, total):
        nonlocal visited
        visited += 1
        if depth == horizon:
            count[total] += 1
            return
        if value % 3 == 0:
            return
        maximum_numerator = 3 * caps[depth + 1] + 1
        power = 2 * value
        exponent = 1
        while power <= maximum_numerator:
            if power % 3 == 1:
                visit((power - 1) // 3, depth + 1, total + exponent)
            power *= 2
            exponent += 1

    visit(root, 0, 0)
    return count, visited


def main():
    require(word_to_root(ROOT) is None, "reference root did not reach 1")
    candidates = []
    for source in range(1, int(ROOT * UPPER) + 1, 2):
        if source % 3:
            word = word_to_root(source)
            if word is not None and LOWER <= multiplier(word) <= UPPER:
                candidates.append((source, word))
    require([source for source, _ in candidates] == EXPECTED_SOURCES,
            "wrong proper candidate set")
    middle, first, second = (word for _, word in candidates)
    require(first[:len(middle)] == middle and second[:len(middle)] == middle,
            "common stem is missing")
    require(first != second[:len(first)] and second != first[:len(second)],
            "proper candidates are comparable")
    expected_ratios = [Fraction(4, 3), Fraction(512, 243),
                       Fraction(68719476736, 31381059609)]
    require([multiplier(word) for _, word in candidates] == expected_ratios,
            "incorrect gain ratios")
    proper = Fraction(1) / multiplier(first) + Fraction(1) / multiplier(second)
    require(proper > 1 / multiplier(middle) and proper < 1,
            "incorrect strict tradeoff")

    exact_counts, visited = prefix_histogram(ROOT, DEPTH, LIMIT)
    squared = sum(Fraction(n * 3**(2 * DEPTH), 2**(2 * total))
                  for total, n in exact_counts.items())
    tail = Fraction(ROOT**2, 2 * (LIMIT - 1))
    bad = Fraction(2, 3) * UPPER**2 * (squared + tail)
    require(visited == 164055 and sum(exact_counts.values()) == 3162,
            "unexpected enumeration totals")
    require(bad < Fraction(2, 3), "conditional guard too large")
    print(f"root={ROOT} precision={DEPTH} cutoff={LIMIT} inverse_nodes={visited}")
    print(f"squared_prefixes={sum(exact_counts.values())} exact_bad_bound={bad}")
    print(f"active_sources={EXPECTED_SOURCES} ratios={expected_ratios}")
    print(f"proper_gain={proper}")
    print("exact narrow mixed count and reciprocal tradeoff: PASS")


if __name__ == "__main__":
    main()
