"""Check two additional strictly positive dyadic mixed increments."""

from fractions import Fraction
from check_band_kink import optimum, require


def first_inverse_word(source, root):
    value = source
    exponents = []
    for _ in range(512):
        if value == root:
            return tuple(reversed(exponents))
        if value == 1:
            return None
        numerator = 3 * value + 1
        exponent = (numerator & -numerator).bit_length() - 1
        exponents.append(exponent)
        value = numerator >> exponent
    raise RuntimeError(f"unresolved source {source} for root {root}")


def verify(root, lower, dyadic_exponent, middle_count, expected_gain):
    upper = lower * 2**dyadic_exponent
    require(first_inverse_word(root, 1) is not None, "reference is not verified nonperiodic")
    left, middle, right = {}, {}, {}
    left_sources, right_sources = [], []
    for source in range(1, (root * upper).__floor__() + 1, 2):
        if source % 3 == 0:
            continue
        word = first_inverse_word(source, root)
        if word is None:
            continue
        ratio = Fraction(2**sum(word), 3**len(word))
        if ratio == lower:
            left[word] = 1 / ratio
            left_sources.append(source)
        elif ratio == upper:
            right[word] = 1 / ratio
            right_sources.append(source)
        elif lower < ratio < upper:
            middle[word] = 1 / ratio
    require(len(middle) == middle_count, f"wrong middle count at {root}")
    values = [optimum(candidates) for candidates in
              (middle, middle | left, middle | right, middle | left | right)]
    gain = values[0] - values[1] - values[2] + values[3]
    require(gain == expected_gain and gain > 0, f"wrong mixed gain at {root}")
    print(f"dyadic_exponent={dyadic_exponent} root={root} middle={len(middle)}")
    print(f"endpoint_sources={left_sources} and {right_sources}")
    print(f"mixed_gain={gain}")


def main():
    verify(1399, Fraction(8, 9), 2, 9, Fraction(113012407, 1073741824))
    verify(283, Fraction(524288, 531441), 4, 468, Fraction(885735, 536870912))
    print("additional exact dyadic kink witnesses: PASS")


if __name__ == "__main__":
    main()
