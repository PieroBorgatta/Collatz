"""Finite checks of packet offsets and shortcut meetings."""

from fractions import Fraction
from itertools import combinations


def inverse(x, exponent):
    y, remainder = divmod(2**exponent * x - 1, 3)
    if remainder == 0 and y % 2 and y % 3:
        return y
    return None


def offset(word):
    total = 0
    result = Fraction(0)
    for i, exponent in enumerate(word):
        total += exponent
        result += Fraction(3**i, 2**total)
    return result


def residue(value, modulus):
    return value.numerator * pow(value.denominator, -1, modulus) % modulus


def shortcut_path(seed, root, steps):
    values = [seed]
    for _ in range(steps):
        x = values[-1]
        assert x != root
        values.append((3 * x + 1) // 2 if x % 2 else x // 2)
    assert values[-1] == root
    return values


def check_offsets(root):
    frontier = [(root, ())]
    checks = 0
    for length in range(1, 5):
        frontier = [
            (y, word + (e,))
            for x, word in frontier
            for e in range(1, 9)
            if (y := inverse(x, e)) is not None
        ]
        for y, word in frontier:
            total = sum(word)
            modulus = 3 ** (length + 4)
            whole = offset(word)
            assert Fraction(2**total, 3**length) * (root - whole) == y
            wanted = (root - 3**length * pow(2**total, -1, modulus) * (y % 81))
            assert residue(whole, modulus) == wanted % modulus
            for size in range(1, length + 1):
                prefix, suffix = word[:-size], word[-size:]
                shift = Fraction(3 ** len(prefix), 2 ** sum(prefix)) * offset(suffix)
                assert offset(prefix) == whole - shift
                assert residue(offset(prefix), modulus) == (
                    wanted - residue(shift, modulus)
                ) % modulus
                checks += 1
    return checks


def check_meetings(root):
    parent_branches = []
    for exponent in range(4, 16):
        parent = inverse(root, exponent)
        if parent is None or parent == root:
            continue
        for extension in range(3, 15):
            seed = inverse(parent, extension)
            if seed is not None:
                route = shortcut_path(seed, root, exponent + extension)
                parent_branches.append((exponent, route))
                break
        else:
            raise AssertionError("No legal extension in the chosen interval")

    checks = 0
    for (e, left), (f, right) in combinations(parent_branches, 2):
        expected = 2 ** (min(e, f) - 1) * root
        assert next(y for y in left if y in right) == expected
        assert next(y for y in right if y in left) == expected
        checks += 1
    return checks


if __name__ == "__main__":
    roots = (1, 5, 7, 23)
    print(f"{sum(map(check_offsets, roots))} exact offset and suffix checks")
    print(f"{sum(map(check_meetings, roots))} exact asynchronous meeting checks")
