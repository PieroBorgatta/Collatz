"""Check the exact three-candidate root-29 mixed payoff witness."""

from fractions import Fraction

ROOT = 29
DEPTH = 7
CUT = 50_000
LOWER = Fraction(9, 10)
UPPER = Fraction(11, 4)
EXPECTED = [(59, (1, 4, 1, 2, 1)), (67, (1, 4, 1)), (77, (3,))]


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def inverse_word(source, maximum, nonempty=False):
    value = source
    forward = []
    for depth in range(maximum + 1):
        if value == ROOT and (depth or not nonempty):
            return tuple(reversed(forward))
        if value == 1:
            return None
        numerator = 3 * value + 1
        exponent = (numerator & -numerator).bit_length() - 1
        forward.append(exponent)
        value = numerator >> exponent
    if maximum == 512:
        raise RuntimeError(f"unresolved bounded source {source}")
    return None


def multiplier(word):
    return Fraction(2**sum(word), 3**len(word))


def main():
    require(inverse_word(ROOT, 512, nonempty=True) is None, "root did not reach one")
    candidates = []
    for source in range(1, int(ROOT * UPPER) + 1, 2):
        if source % 3:
            word = inverse_word(source, 512, nonempty=True)
            if word is not None and LOWER <= multiplier(word) <= UPPER:
                candidates.append((source, word))
    require(candidates == EXPECTED, "wrong proper candidate shape")
    near, mid, side = (word for _, word in candidates)
    require(near[:len(mid)] == mid and near[0] != side[0], "wrong component paths")
    require(multiplier(near) < multiplier(mid), "wrong raw unary optimizer")
    proper = 1 / multiplier(near) + 1 / multiplier(side)
    require(proper == Fraction(435, 512), "wrong proper raw gain")
    for _, word in candidates:
        require(Fraction(33, 32) * max(multiplier(word[:j]) for j in range(len(word) + 1))
                < 4, "incorrect peak cap")

    total = Fraction(0)
    count = 0
    for source in range(1, CUT + 1, 2):
        word = inverse_word(source, DEPTH)
        if word is not None and len(word) == DEPTH:
            total += 1 / multiplier(word)**2
            count += 1
    tail = Fraction(ROOT**2, 2 * (CUT - 1))
    bad = Fraction(2, 3) * UPPER**2 * (total + tail)
    require(bad < Fraction(3, 4), "conditional guard too large")
    print(f"root={ROOT} precision={DEPTH} cutoff={CUT} prefixes={count}")
    print(f"candidates={candidates}")
    print(f"proper_gain={proper} conditional_bad_upper={bad}")
    print("exact mixed count and reciprocal tradeoff: PASS")


if __name__ == "__main__":
    main()
