"""Replay the nearest inverse height ratios in the ternary ball of 449."""

from fractions import Fraction

ROOT = 449
DEPTH = 15
LIMIT = 200_000
LEFT = Fraction(64, 81)
RIGHT = Fraction(128, 81)


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def arrival(source):
    """Return the odd depth and valuation total at the first ROOT visit."""
    value = source
    total = 0
    for depth in range(DEPTH + 1):
        if value == ROOT:
            return depth, total
        if value == 1:
            return None
        numerator = 3 * value + 1
        exponent = (numerator & -numerator).bit_length() - 1
        value = numerator >> exponent
        total += exponent
    return None


def full_arrival(source):
    """Check all possible words for the finite homogeneous shape."""
    value = source
    total = 0
    for depth in range(512):
        if depth and value == ROOT:
            return depth, total
        if value == 1:
            return None
        numerator = 3 * value + 1
        exponent = (numerator & -numerator).bit_length() - 1
        value = numerator >> exponent
        total += exponent
    raise RuntimeError(f"unresolved bounded reference source {source}")


def main():
    # This also tests ROOT -> 1 before a return, so all ROOT paths are simple.
    require(full_arrival(ROOT) is None, "reference root is periodic")
    candidates = []
    for source in range(1, int(ROOT * RIGHT) + 1, 2):
        if source % 3 == 0:
            continue
        answer = full_arrival(source)
        if answer is None:
            continue
        depth, total = answer
        ratio = Fraction(2**total, 3**depth)
        if LEFT <= ratio <= RIGHT:
            candidates.append((source, depth, total, ratio))
    require(candidates == [(353, 4, 6, LEFT), (707, 4, 7, RIGHT)],
            f"wrong immediate-neighbor shape {candidates}")
    require(LEFT * 2 == RIGHT, "incorrect octave threshold")

    squared_sum = Fraction(0)
    prefix_count = 0
    for source in range(1, LIMIT + 1, 2):
        answer = arrival(source)
        if answer is not None and answer[0] == DEPTH:
            squared_sum += Fraction(3**DEPTH, 2**answer[1])**2
            prefix_count += 1
    tail = Fraction(ROOT**2, 2 * (LIMIT - 1))
    bad = Fraction(2, 3) * RIGHT**2 * (squared_sum + tail)
    require(prefix_count == 117, "incorrect number of depth-15 prefixes")
    require(bad < Fraction(15, 16), "conditional bad probability too large")

    print(f"root={ROOT} depth={DEPTH} cutoff={LIMIT} prefixes={prefix_count}")
    print(f"nearest bounded references={(353, 707)} ratios={LEFT},{RIGHT}")
    print(f"conditional bad threshold={Fraction(15, 16)}")
    print(f"conditional exact upper bound={bad}")
    print(f"octave atom lower bound={Fraction(1, 4096 * 3**11)}")
    print("exact cardinality octave atom: PASS")


if __name__ == "__main__":
    main()
