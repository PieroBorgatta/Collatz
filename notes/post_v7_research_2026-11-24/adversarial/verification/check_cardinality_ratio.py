"""Check the 16/3 finite candidate cutoff and its exact reference shape."""

from fractions import Fraction
from itertools import combinations


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def coverings():
    modulus = 81
    ceiling = Fraction(16, 3)
    best = {}
    for depth in range(1, 4):
        scale = 3**depth
        for total in range(depth, 8):
            ratio = Fraction(2**total, scale)
            if not 1 < ratio <= ceiling:
                continue
            for cuts in combinations(range(1, total), depth - 1):
                sums = (*cuts, total)
                if any(Fraction(2**power, 3**step) > ceiling
                       for step, power in enumerate(sums, 1)):
                    continue
                offset = sum(3**step * pow(2**power, -1, modulus)
                             for step, power in enumerate(sums)) % modulus
                for residue in range(1, modulus):
                    if (residue % 3 and (residue - offset) % scale == 0
                            and (residue - offset) % (3 * scale) != 0):
                        best[residue] = min(best.get(residue, ratio), ratio)
    require(len(best) == 54 and max(best.values()) == ceiling,
            "failed the complete ternary coverage")
    return best


def reference_shape():
    root = 7
    sources = []
    for source in range(1, 38, 2):
        if source % 3 == 0:
            continue
        value = source
        total = 0
        for depth in range(256):
            if value in (1, root):
                break
            numerator = 3 * value + 1
            exponent = (numerator & -numerator).bit_length() - 1
            value = numerator >> exponent
            total += exponent
        else:
            raise RuntimeError(f"unresolved reference source {source}")
        if value == root and depth:
            ratio = Fraction(2**total, 3**depth)
            if ratio <= Fraction(16, 3):
                sources.append((source, ratio))
    require(sources == [(37, Fraction(16, 3))], "wrong exact reference shape")
    value = root
    for _ in range(256):
        if value == 1:
            return sources
        numerator = 3 * value + 1
        value = numerator // (numerator & -numerator)
    raise RuntimeError("reference cycle status unresolved")


if __name__ == "__main__":
    best = coverings()
    shape = reference_shape()
    print(f"unit_classes={len(best)} worst_prefix_safe_expansion={max(best.values())}")
    print(f"reference_proper_sources={shape}")
    print("exact cardinality ratio: PASS")
