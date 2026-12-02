#!/usr/bin/env python3
"""Check that each common residue prescribes the same inverse prefixes."""
from itertools import product


def endpoint(word, y):
    for exponent in word:
        y, remainder = divmod(2**exponent * y - 1, 3)
        if remainder:
            return None
    return y


if __name__ == "__main__":
    for length in range(5):
        modulus = 3**length
        for word in product(range(1, 5), repeat=length):
            for y in range(modulus):
                base = endpoint(word, y)
                for lift in (-3, -1, 1, 3):
                    other = endpoint(word, y + modulus * lift)
                    assert (base is None) == (other is None)
                    if base is not None and lift % 3 == 0:
                        assert (base - other) % 3 == 0
        print(f"length {length}: PASS")
