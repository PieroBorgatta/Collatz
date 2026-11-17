#!/usr/bin/env python3
"""Small exact replay of the critical f3/f4 families and guarded gates.

The universal paper statements are not inferred from these finite witnesses.
"""
import hashlib
import json
from fractions import Fraction


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def valuation(n):
    require(n > 0, 'positive valuation input required')
    return (n & -n).bit_length() - 1


def path(source, word):
    states = [source]
    for expected in word:
        numerator = 3 * states[-1] + 1
        require(valuation(numerator) == expected, 'wrong exact valuation')
        states.append(numerator >> expected)
    return states


def constant(word):
    A = C = 0
    for e in word:
        C = 3 * C + 2 ** A
        A += e
    return C


def prefix_gains(word):
    answer = []
    gain = Fraction(1)
    for e in word:
        gain *= Fraction(3, 2 ** e)
        answer.append(gain)
    return answer


def negative_case(kind, t):
    require(t >= 2 and t % 2 == 0, 'terminal exponent guard')
    if kind == 3:
        require(t % 54 in (34, 52), 'g3 ternary guard')
        b = (2 ** (t + 6) - 43) // 27
        require(27 * b == 2 ** (t + 6) - 43, 'g3 nonintegral source')
        observed_word = (1, 1, 1, 3) + (1,) * (t - 1)
        companion_word = (3, 3, t)
        expected_min_gain = Fraction(81, 64)
    elif kind == 4:
        require(t % 54 in (16, 52), 'g4 ternary guard')
        b = (2 ** (t + 5) - 35) // 27
        require(27 * b == 2 ** (t + 5) - 35, 'g4 nonintegral source')
        observed_word = (1, 1, 2) + (1,) * t
        companion_word = (4, 1, t)
        expected_min_gain = Fraction(3, 2)
    else:
        raise RuntimeError('unknown kind')
    observed = path(b, observed_word)
    companion = path(b - 2, companion_word)
    require(b % 2 == 1 and b % 3 != 0, 'source not odd unit')
    require(companion[-1] == 1, 'companion does not reach one')
    require(observed[-1] == 2 * 3 ** t - 1, 'wrong observed endpoint')
    require(all(n > b for n in observed[1:]), 'displayed observed drop')
    require(min(prefix_gains(observed_word)) == expected_min_gain, 'prefix gain')
    require(valuation(3 * (b - 2) + 1) == kind, 'initial critical class')
    require(companion[1] % 3 != 0 and companion[1] < b, 'unit repair guard')
    if b % 3 == 1:
        require((b - 2) % 3 != 0, 'unit companion guard')
    else:
        require((b - 2) % 3 == 0, 'leaf companion guard')
    release_exponent = 1 + valuation(t + 2)
    release = path(observed[-1], (2, release_exponent))
    v = valuation(t + 2) - 1
    q = (t + 2) // 2 ** (v + 1)
    numerator_Q = 9 ** (2 ** v * q) - 1
    require(numerator_Q % 2 ** (v + 3) == 0, 'nonintegral tower quotient')
    Q = numerator_Q // 2 ** (v + 3)
    require(release[-1] == Q and q % 2 == 1, 'tower bridge')
    require(Q % 3 == (1 if v % 2 == 0 else 2), 'tower unit residue')
    return {
        'kind': kind, 'terminal_exponent_t': t, 'b': str(b),
        'b_mod_3': b % 3, 'original_companion_is_unit': (b - 2) % 3 != 0,
        'observed_length': len(observed_word),
        'observed_endpoint': str(observed[-1]),
        'companion_word': list(companion_word),
        'companion_states': [str(x) for x in companion],
        'tower_v': v, 'tower_q': q, 'tower_value': str(Q),
        'existing_Lean_TowerParameter_v_guard': v >= 1,
    }


def merger_case(name, observed_word, companion_word, K):
    A, L, C = sum(observed_word), len(observed_word), constant(observed_word)
    C_alt = constant(companion_word)
    require(sum(companion_word) == A and len(companion_word) == L, 'gate profile')
    require(C_alt - C == 2 * 3 ** L, 'gate affine constant')
    modulus = 2 ** (A + 1)
    b0 = ((2 ** A - C) * pow(3 ** L, -1, modulus)) % modulus
    b = next(b0 + k * modulus for k in range(3) if (b0 + k * modulus) % 3 == 1)
    b += 6 * modulus
    observed = path(b, observed_word)
    companion = path(b - 2, companion_word)
    require(observed[-1] == companion[-1], 'no merger')
    require(observed[-2] != companion[-2], 'same last parent')
    require(observed[-1] < b, 'bare gate not locally descending')
    minimum = min(prefix_gains(observed_word))
    require(Fraction(9, 8) ** K * minimum > 1, 'preload insufficient')
    require(Fraction(9, 8) ** (K - 1) * minimum < 1, 'preload not minimal')
    return {'gate': name, 'b': str(b), 'endpoint': str(observed[-1]),
            'observed_constant': C, 'alternative_constant': C_alt,
            'total_exponent': A, 'min_prefix_gain': str(minimum),
            'minimal_12_preload': K}


def main():
    negative = [negative_case(3, t) for t in (34, 52, 142)]
    negative += [negative_case(4, t) for t in (16, 52, 70)]
    mergers = [merger_case('G3', (1, 1, 1, 8, 1), (3, 4, 1, 1, 3), 28),
               merger_case('G4', (1, 1, 2, 6, 1), (4, 2, 1, 1, 3), 22)]
    measure = (Fraction(1, 2 ** 12) + Fraction(1, 2 ** 11)) / (1 - Fraction(1, 8) - Fraction(1, 32))
    require(measure == Fraction(1, 1152), 'raw odd-cylinder measure')
    payload = {'negative_cases': negative, 'merger_cases': mergers}
    digest = hashlib.sha256(json.dumps(payload, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
    print(json.dumps({'status': 'passed', 'witness_sha256': digest,
                      'scope': 'Six finite negative-family witnesses, two guarded gates and exact tower landings; not a universal proof.',
                      'raw_odd_cylinder_measure': str(measure), **payload}, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
