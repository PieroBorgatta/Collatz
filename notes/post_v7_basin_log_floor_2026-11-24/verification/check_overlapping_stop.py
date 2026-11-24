"""Check a finite model of the overlapping coarse and fine stopping rules."""

from fractions import Fraction
from itertools import product


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def portal_class(exponent, precision):
    modulus = 3**precision
    return -2 * pow(2**exponent, -1, modulus) % modulus


def forward(word, endpoint, modulus):
    for exponent in reversed(word):
        endpoint = (3 * endpoint + 1) * pow(2**exponent, -1, modulus) % modulus
    return endpoint


def inverse_path(word, root, precision):
    path = [root]
    for exponent in word:
        numerator = (2**exponent * path[-1] - 1) % (3**precision)
        if numerator % 3:
            return None
        path.append(numerator // 3)
        precision -= 1
    return path


def guarded_words(trial_count, valuation_cap):
    for depth in range(trial_count):
        for word in product(range(1, valuation_cap + 1), repeat=depth):
            if sum(word) > valuation_cap:
                continue
            if all(2 ** (2 + sum(word[j:])) >= 3 ** (depth - j) for j in range(depth)):
                yield word


def check_case(exponent, length, fine_precision):
    trial_count, valuation_cap = 3, 7
    coarse_precision = length + 1
    precision = fine_precision + trial_count - 1
    modulus = 3**precision
    fine_modulus, coarse_modulus = 3**fine_precision, 3**coarse_precision
    fine = portal_class(exponent, fine_precision)
    coarse = portal_class(exponent, coarse_precision)

    words = list(guarded_words(trial_count, valuation_cap))
    affine_stops = []
    for word in words:
        if all(
            forward(word[j:], coarse, coarse_modulus) != coarse
            for j in range(len(word))
        ):
            word_modulus = 3 ** (fine_precision + len(word))
            affine_stops.append((word, forward(word, fine, word_modulus), word_modulus))

    total_gain = Fraction(0)
    for root in range(modulus):
        direct_stops = []
        for word in words:
            path = inverse_path(word, root, precision)
            if path is None or path[-1] % fine_modulus != fine:
                continue
            if all(state % coarse_modulus != coarse for state in path[:-1]):
                direct_stops.append(word)

        affine_words = [
            word
            for word, residue, word_modulus in affine_stops
            if root % word_modulus == residue
        ]
        require(affine_words == direct_stops, "affine stop disagrees with direct inversion")
        for first, second in product(direct_stops, repeat=2):
            if first != second:
                require(first != second[:len(first)], "stop family is not prefix-free")
        total_gain += sum(Fraction(3**len(word), 2**sum(word)) for word in direct_stops)

    integrated_gain = sum(
        Fraction(1, fine_modulus * 2**sum(word)) for word, _, _ in affine_stops
    )
    require(total_gain / modulus == integrated_gain, "Haar gain pairing disagrees")
    return modulus


def main():
    checked = sum(
        check_case(exponent, length, precision)
        for exponent, length, precision in product((1, 2, 3), (1, 2), (4, 5))
    )
    print(f"Exact overlapping-stop checks at {checked} ternary roots")


if __name__ == "__main__":
    main()
