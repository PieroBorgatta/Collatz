#!/usr/bin/env python3
"""Small exact witness replay for A_AFFINE_MENU_AFTER_REPAYMENT_EN.md.

This is finite validation of explicit witnesses, not the universal proof.
No third-party dependencies; assertions are deliberately not used.
"""
import hashlib
import json
from fractions import Fraction


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def valuation(n):
    require(n > 0, 'valuation requires positive n')
    return (n & -n).bit_length() - 1


def actual_path(source, word):
    states = [source]
    for expected in word:
        numerator = 3 * states[-1] + 1
        observed = valuation(numerator)
        require(observed == expected, f'exponent mismatch {observed} != {expected}')
        states.append(numerator >> observed)
    return states


def witness(r):
    t = 2 * r + 1
    K = 0
    G = Fraction(9, 16) * Fraction(3, 4) ** r
    while G <= 1:
        K += 1
        G *= Fraction(9, 8)
    modulus_two = 2 ** t
    modulus_three = 3 ** (2 * K + 3)
    target_three = -7 * pow(2 ** (t + 1), -1, modulus_three) % modulus_three
    # CRT u=1 mod2^t, u=target_three mod3^(2K+3).
    u = 1 + modulus_two * ((target_three - 1) * pow(modulus_two, -1, modulus_three) % modulus_three)
    period = modulus_two * modulus_three
    # Select an interior point, away from any small-source issue.
    u += 3 * period
    numerator_b = 8 ** (K + 1) * (2 ** (t + 1) * u + 7)
    denominator_b = 9 ** (K + 1)
    require(numerator_b % denominator_b == 0, 'nonintegral b')
    b = numerator_b // denominator_b - 5
    P = (1, 2) * K + (1, 3) + (2,) * r
    V = (2, 1) * K + (2, t + 2) + (2,) * r
    observed = actual_path(b, P + (1,))
    companion = actual_path(b - 2, V)
    n, m = observed[-2], companion[-1]
    require(b >= 16 and b % 6 == 1 and (b - 2) % 6 == 5, 'source/unit guard')
    require(len(P) == len(V) and sum(V) - sum(P) == t, 'clock/total mismatch')
    require(all(q > b for q in observed[1:]), 'drop below source')
    gain = Fraction(1)
    for exponent in P + (1,):
        gain *= Fraction(3, 2 ** exponent)
        require(gain > 1, 'nonexpansive observed prefix')
    require(1 < G <= Fraction(9, 8), 'minimal K gain guard')
    h = Fraction(3, 4) ** r
    require(n == G * (b + 5) + 1 - Fraction(7, 2) * h, 'height identity')
    require(m == Fraction(n, 2 ** t) + 1 - h - Fraction(1, 2 ** t), 'pair identity')
    require(1 < Fraction(n, b) < 2, 'unshifted height ratio')
    require(1 < Fraction(n - 1, b - 1) < 2, 'shifted height ratio')
    exit_z = observed[2 * K + 2]
    require(valuation(exit_z - 1) == t, 'hidden valuation')
    require(companion[2 * K + 2] == u, 'exit companion')
    require(n == 1 + 2 * 3 ** r * u, 'terminal n coordinate')
    require(m == 1 + h * (u - 1), 'terminal m coordinate')
    return {
        'r': r, 't': t, 'K': K,
        'b': str(b), 'u': str(u), 'n': str(n), 'm': str(m),
        'source_bits': b.bit_length(),
        'G_numerator': str(G.numerator), 'G_denominator': str(G.denominator),
        'observed_length': len(P), 'observed_total': sum(P),
        'alternative_total': sum(V),
        'pair_slope_denominator': str(2 ** t),
    }


def main():
    records = [witness(r) for r in range(13)]
    payload = json.dumps(records, sort_keys=True, separators=(',', ':')).encode()
    print(json.dumps({
        'status': 'passed',
        'scope': '13 finite witnesses r=0..12; not a general proof',
        'witness_sha256': hashlib.sha256(payload).hexdigest(),
        'witnesses': records,
    }, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
