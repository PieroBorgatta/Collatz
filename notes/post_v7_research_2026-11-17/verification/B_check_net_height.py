#!/usr/bin/env python3
"""Independent exact-cylinder replay of the bounded-net-height family."""

from fractions import Fraction as F
import json


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def affine(word):
    exponent_sum = 0
    constant = 0
    for exponent in word:
        constant = 3 * constant + 2**exponent_sum
        exponent_sum += exponent
    return exponent_sum, constant


def actual(source, word):
    states = [source]
    for expected in word:
        value = 3 * states[-1] + 1
        exponent = (value & -value).bit_length() - 1
        require(exponent == expected, "wrong actual valuation")
        states.append(value // 2**exponent)
    return states


def cylinder_source(word, lower_bound):
    exponent_sum, constant = affine(word)
    modulus = 2**(exponent_sum + 1)
    residue = ((2**exponent_sum - constant)
               * pow(3**len(word), -1, modulus)) % modulus
    require(residue % 2 == 1, "odd exact cylinder")
    lift_class = ((1 - residue) * pow(modulus, -1, 3)) % 3
    source = residue + modulus * lift_class
    period = 3 * modulus
    if source <= lower_bound:
        source += ((lower_bound - source) // period + 1) * period
    require(source > lower_bound and source % 3 == 1, "CRT source guard")
    return source


def check():
    rows = []
    for r in range(0, 16):
        k = 0
        gain = F(9, 16) * F(3, 4)**r
        while gain <= 1:
            gain *= F(9, 8)
            k += 1
        require(F(1) < gain < F(9, 8), "minimal expansion count")
        prefix = (1, 2) * k + (1, 3) + (2,) * r
        word = prefix + (1,)
        prefix_exponents, prefix_constant = affine(prefix)
        affine_offset = F(prefix_constant, 2**prefix_exponents)
        source = cylinder_source(word, max(2, int(8 * affine_offset) + 1))
        states = actual(source, word)
        inherited_word = (2, 1) * k + (2, 2 * r + 3)
        inherited_states = actual(source - 2, inherited_word)
        z = states[2 * k + 2]
        n = states[len(prefix)]
        t = ((z - 1) & -(z - 1)).bit_length() - 1
        u = (z - 1) // 2**t
        require(t == 2 * r + 1, "forced-run valuation")
        require(inherited_states[-1] == u, "inherited companion endpoint")
        require(n == 2 * 3**r * u + 1, "observed endpoint identity")
        require(all(value > source for value in states[1:]), "no descent")
        require(F(1) < F(n, source) < F(5, 4), "bounded net height")
        require(source > 2 and source % 3 == 1 and u % 3 != 0,
                "positive unit sources and endpoint")
        companion_a, _ = affine(inherited_word)
        companion_gain = F(3**len(inherited_word), 2**companion_a)
        require(companion_gain / gain == F(1, 2 * 3**r), "residual pair gain")
        rows.append({
            "r": r,
            "K": k,
            "source": str(source),
            "source_bits": source.bit_length(),
            "observed_endpoint": str(n),
            "exit_target": str(z),
            "companion_endpoint": str(u),
            "exit_valuation_t": t,
            "homogeneous_gain": str(gain),
            "actual_endpoint_over_source": str(F(n, source)),
            "inherited_gain_over_observed_gain": str(F(1, 2 * 3**r)),
            "actual_observed_word": list(word),
            "actual_companion_word": list(inherited_word),
        })
    return {
        "status": "passed",
        "arithmetic": "exact integers and fractions.Fraction",
        "parameter_range": {"r_min": 0, "r_max": 15},
        "scope": "independent finite replay; general proof is separate",
        "rows": rows,
    }


if __name__ == "__main__":
    print(json.dumps(check(), indent=2, sort_keys=True))
