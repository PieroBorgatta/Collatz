"""Generate or replay an exact no-truncation Krasikov–Lagarias certificate."""

import argparse
import hashlib
import struct
from collections.abc import Sequence
from decimal import Decimal, localcontext
from fractions import Fraction
from pathlib import Path


LEVEL = 11
EXPONENT_NUMERATOR = 841
EXPONENT_DENOMINATOR = 1000
COEFFICIENT_DENOMINATOR = 2**32
WEIGHT_SCALE = 2**24


def rational_lower_coefficients(numerator: int, denominator: int) -> tuple[int, int, int]:
    with localcontext() as context:
        context.prec = 50
        exponent = Decimal(numerator) / denominator
        lambda_value = Decimal(2)**exponent
        three_power = Decimal(3)**exponent
        even = int(COEFFICIENT_DENOMINATOR / lambda_value**2) - 1
        odd_two = int(COEFFICIENT_DENOMINATOR * three_power / lambda_value**2) - 1
        odd_eight = int(COEFFICIENT_DENOMINATOR * three_power / lambda_value) - 1
    q_power = COEFFICIENT_DENOMINATOR**denominator
    two_power = 2**numerator
    three_power = 3**numerator
    inequalities = (
        even**denominator * two_power**2 <= q_power,
        odd_two**denominator * two_power**2 <= q_power * three_power,
        odd_eight**denominator * two_power <= q_power * three_power,
    )
    if not all(inequalities):
        raise ArithmeticError('a proposed rational coefficient is not a lower bound')
    return even, odd_two, odd_eight


def approximate_vector(level: int, coefficients: tuple[int, int, int]) -> tuple[list[int], int]:
    modulus = 3**level
    live = modulus // 3
    auxiliary_modulus = modulus // 3
    stride = live // 3
    even, odd_two, odd_eight = (value / COEFFICIENT_DENOMINATOR for value in coefficients)
    even_index = [(4 * m % modulus - 2) // 3 for m in range(2, modulus, 3)]
    two_index = [(((4 * m - 2) // 3) % auxiliary_modulus - 2) // 3
                 for m in range(2, modulus, 9)]
    eight_index = [(((2 * m - 1) // 3) % auxiliary_modulus - 2) // 3
                   for m in range(8, modulus, 9)]
    vector = [1.] * live
    for iteration in range(1, 5001):
        minima = [min(vector[i], vector[i + stride], vector[i + 2 * stride])
                  for i in range(stride)]
        updated = [even * vector[i] for i in even_index]
        for i, auxiliary in enumerate(two_index):
            updated[3 * i] += odd_two * minima[auxiliary]
        for i, auxiliary in enumerate(eight_index):
            updated[3 * i + 2] += odd_eight * minima[auxiliary]
        if min(current / previous for current, previous in zip(updated, vector)) > 1.00002:
            scale = WEIGHT_SCALE / min(vector)
            return [round(scale * v) for v in vector], iteration
        minimum = min(updated)
        vector = [w / minimum for w in updated]
    raise RuntimeError('power iteration did not find a usable vector')


def verify_rows(
    level: int, weights: Sequence[int], coefficients: tuple[int, int, int]
) -> tuple[int, int, Fraction, int]:
    modulus = 3**level
    if len(weights) != modulus // 3 or min(weights) <= 0:
        raise ValueError('wrong number of weights or a nonpositive weight')
    auxiliary_modulus = modulus // 3
    even, odd_two, odd_eight = coefficients

    def weight(residue: int) -> int:
        reduced = residue % modulus
        assert reduced % 3 == 2
        return weights[(reduced - 2) // 3]

    minimum = None
    minimizer = None
    relative_numerator = 1
    relative_denominator = 1
    relative_minimizer = None
    for m in range(2, modulus, 3):
        left = COEFFICIENT_DENOMINATOR * weight(m)
        right = even * weight(4 * m)
        match m % 9:
            case 2:
                coefficient, target = odd_two, (4 * m - 2) // 3
            case 5:
                coefficient, target = 0, 0
            case 8:
                coefficient, target = odd_eight, (2 * m - 1) // 3
        if coefficient:
            right += coefficient * min(weight(target + j * auxiliary_modulus) for j in range(3))
        margin = right - left
        if margin <= 0:
            raise ArithmeticError(f'nonpositive exact slack {margin} at residue {m}')
        if minimum is None or margin < minimum:
            minimum, minimizer = margin, m
        if relative_minimizer is None or margin * relative_denominator < left * relative_numerator:
            relative_numerator, relative_denominator, relative_minimizer = margin, left, m
    if minimum is None or minimizer is None or relative_minimizer is None:
        raise ArithmeticError('no principal row was checked')
    return minimum, minimizer, Fraction(relative_numerator, relative_denominator), relative_minimizer


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--level', type=int, default=LEVEL)
    parser.add_argument('--numerator', type=int, default=EXPONENT_NUMERATOR)
    parser.add_argument('--denominator', type=int, default=EXPONENT_DENOMINATOR)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--output', type=Path, help='store generated integer weights here')
    mode.add_argument('--certificate', type=Path, help='replay existing integer weights without a search')
    args = parser.parse_args()
    level, numerator, denominator = args.level, args.numerator, args.denominator
    if level < 2 or not 0 < numerator < denominator:
        parser.error('require level >= 2 and 0 < numerator < denominator')
    coefficients = rational_lower_coefficients(numerator, denominator)
    if args.certificate is None:
        weights, iterations = approximate_vector(level, coefficients)
        integer_code = 'I' if max(weights) < 2**32 else 'Q'
        payload = struct.pack(f'>{len(weights)}{integer_code}', *weights)
        search = f'{iterations} approximate iterations'
    else:
        payload = args.certificate.read_bytes()
        rows = 3**(level - 1)
        if len(payload) == 4 * rows:
            integer_code = 'I'
        elif len(payload) == 8 * rows:
            integer_code = 'Q'
        else:
            parser.error('certificate size does not match the requested level')
        weights = [value for value, in struct.iter_unpack(f'>{integer_code}', payload)]
        search = 'exact replay only'
    minimum, minimizer, relative_minimum, relative_minimizer = verify_rows(level, weights, coefficients)
    if args.output is not None:
        args.output.write_bytes(payload)
    print(f'k={level}, gamma={numerator}/{denominator}, {search}')
    print(f'coefficients={coefficients}, denominator={COEFFICIENT_DENOMINATOR}')
    print(f'rows={len(weights)}, min_weight={min(weights)}, max_weight={max(weights)}')
    print(f'min_integer_margin={minimum}, residue={minimizer} PASS')
    print(f'min_relative_margin={relative_minimum}, residue={relative_minimizer} PASS')
    print(f'big-endian {integer_code} weights SHA256={hashlib.sha256(payload).hexdigest()}')


if __name__ == '__main__':
    main()
