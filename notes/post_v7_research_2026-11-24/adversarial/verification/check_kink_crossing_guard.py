"""Certify the depth-43 embedding guard with exact prefix weights."""

from fractions import Fraction

ROOT = 53
DEPTH = 43
SOURCE_LIMIT = 100000


def first_hit(source):
    value = source
    total = 0
    for depth in range(256):
        if value in (1, ROOT):
            return value, depth, total
        numerator = 3 * value + 1
        exponent = (numerator & -numerator).bit_length() - 1
        total += exponent
        value = numerator >> exponent
    raise RuntimeError(f"unresolved source {source}")


def main():
    prefix_weight = Fraction(0)
    count = 0
    for source in range(1, SOURCE_LIMIT + 1, 2):
        endpoint, depth, total = first_hit(source)
        if endpoint == ROOT and depth == DEPTH:
            prefix_weight += Fraction(4 * 3**(2 * depth), 2**(2 * total))
            count += 1
    integer_tail = Fraction((2 * ROOT)**2, 2 * (SOURCE_LIMIT - 1))
    total_upper = prefix_weight + integer_tail
    if total_upper >= Fraction(7, 8):
        raise RuntimeError("crossing guard is not strong enough")
    if 24 * 6144 * 3**43 * 19**1300 >= 20**1300:
        raise RuntimeError("bad exact spectral suppression")
    print(f"reference={ROOT} depth={DEPTH} odd_sources={SOURCE_LIMIT // 2}")
    print(f"legal_depth_prefixes={count}")
    print(f"prefix_weight={prefix_weight}")
    print(f"integer_tail={integer_tail}")
    print(f"total_upper={total_upper}")
    print("sharper exact crossing guard: PASS")


if __name__ == "__main__":
    main()
