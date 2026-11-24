"""Check the complete finite homogeneous inverse shape for the octave kink."""

from collections import defaultdict
from fractions import Fraction


ROOT = 53
LOWER = Fraction(2**57, 3**36)
UPPER = 2 * LOWER
SEAM_BUFFER = Fraction(101, 100)


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def inverse_word(source):
    """Find the first actual 53 entry, with a verified terminating replay."""
    value = source
    forward_exponents = []
    for _ in range(256):
        if value == ROOT:
            return tuple(reversed(forward_exponents))
        if value == 1:
            return None
        numerator = 3 * value + 1
        exponent = (numerator & -numerator).bit_length() - 1
        value = numerator >> exponent
        forward_exponents.append(exponent)
    raise RuntimeError(f"unresolved path for {source}")


def is_ancestor(closer, farther):
    return closer != farther and farther[:len(closer)] == closer


def optimum(words):
    """Exact maximum antichain gain on the finite inverse prefix tree."""
    candidates = defaultdict(Fraction)
    for word, weight in words.items():
        candidates[word] = weight
        for depth in range(len(word)):
            candidates[word[:depth]]
    best = defaultdict(Fraction)
    for word in sorted(candidates, key=len, reverse=True):
        best[word] = max(best[word], candidates[word])
        if word:
            best[word[:-1]] += best[word]
    return best[()]


def main():
    require(ROOT not in (1,), "root should be nonperiodic")
    value = ROOT
    for _ in range(256):
        if value == 1:
            break
        numerator = 3 * value + 1
        value = numerator // (numerator & -numerator)
    require(value == 1, "root does not reach one in the replay")
    require(UPPER * SEAM_BUFFER < 2, "physical source census is too short")

    # A legal inverse word of homogeneous inverse slope <=2 into ROOT has
    # positive source <=2*ROOT, since its forward affine offset is nonnegative.
    rows = {}
    starts = range(1, 2 * ROOT + 1, 2)
    for source in starts:
        if source % 3 == 0:
            continue
        word = inverse_word(source)
        if word is None:
            continue
        ratio = Fraction(2**sum(word), 3**len(word))
        if LOWER / SEAM_BUFFER <= ratio <= UPPER * SEAM_BUFFER:
            rows[source] = (word, ratio)

    require(set(rows) == {47, 53, 55, 61, 71, 73, 83, 91, 95},
            "incomplete inverse candidate list")
    expected_depth_totals = {
        47: (36, 57), 53: (0, 0), 55: (39, 62), 61: (3, 5),
        71: (35, 56), 73: (40, 64), 83: (38, 61),
        91: (31, 50), 95: (36, 58),
    }
    for source, (word, ratio) in rows.items():
        require((len(word), sum(word)) == expected_depth_totals[source],
                f"incorrect depth or total for {source}")
        if source not in (47, 95):
            require(LOWER * SEAM_BUFFER < ratio < UPPER / SEAM_BUFFER,
                    f"insufficient height margin for {source}")
    require(rows[47][1] == LOWER and rows[95][1] == UPPER, "incorrect seam slopes")
    main_chain = (53, 61, 91, 71, 47, 83, 55, 73)
    for closer, farther in zip(main_chain[:-1], main_chain[1:]):
        require(is_ancestor(rows[closer][0], rows[farther][0]),
                f"incorrect main chain edge {closer}, {farther}")
    require([source for source in main_chain if is_ancestor(rows[source][0], rows[95][0])]
            == [53, 61, 91], "incorrect fork location")
    require(not any(is_ancestor(rows[95][0], rows[source][0]) for source in main_chain),
            "fork endpoint has an extra comparable main vertex")

    middle = {word: 1 / ratio for source, (word, ratio) in rows.items()
              if source not in (47, 95)}
    left = {rows[47][0]: 1 / LOWER}
    right = {rows[95][0]: 1 / UPPER}
    optima = tuple(optimum(candidates) for candidates in
                  (middle, middle | left, middle | right, middle | left | right))
    mixed_gain = optima[0] - optima[1] - optima[2] + optima[3]
    require(mixed_gain == 1 - Fraction(3**39, 2**62), "incorrect mixed optimum")
    require(mixed_gain > Fraction(1, 9), "insufficient positive mixed increment")
    print(f"root={ROOT}")
    print(f"source_count={sum(source % 3 != 0 for source in starts)}")
    print(f"candidate_count={len(rows)}")
    print("optima=" + ",".join(str(value) for value in optima))
    print(f"mixed_gain={mixed_gain}")
    print("exact finite witness: PASS")


if __name__ == "__main__":
    main()
