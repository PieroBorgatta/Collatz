"""Actual forward checks of iterated published expansion and unit attachments."""

from fractions import Fraction
import json
from pathlib import Path
from runpy import run_path


support = run_path(str(Path(__file__).with_name("check_sequential_off_parent_gains.py")))
affine_prefix = support["affine_prefix"]
exact_cylinder = support["exact_cylinder"]
require = support["require"]
witness = support["witness"]
odd_path_to_one = support["odd_path_to_one"]


AMPLIFIER = (1, 1, 1, 2, 1, 1, 4)
OBSERVED_GATE = (1, 6, 3, 1)
ALTERNATE_GATE = (2, 1, 2, 5)


def stages(initial, rounds, balance):
    residue, precision = exact_cylinder(initial)
    length = precision - 1
    exponents = initial
    gains = []
    for rounds_i in rounds:
        count = len(exponents)
        seed = witness(residue, length + 1, 1, 9)
        _, actual, correction = affine_prefix(seed, length)
        require(actual == count, "actual observed prefix")
        multiplier = Fraction(3**count, 2**length)
        require(multiplier > 1, "expanding observed prefix")
        j = (3 if balance else 1)*length + 57 if rounds_i is None else rounds_i
        height_bound = multiplier + Fraction(correction, 2**length) + 17
        require(2 ** (4*j + 1) > Fraction(256, 3) * height_bound, "published entry margin")
        m = 884 * pow(2187, -j, 4096) % 4096
        padded = 2**(11*j) * m - 17
        modulus = 2 ** (length + 11*j + 12)
        refined = (padded * 2**length - correction) * pow(3**count, -1, modulus) % modulus
        require((refined - residue) % 2 ** (length + 1) == 0, "preserved earlier exact word")
        final_clock = length + 11*j + 11
        gains.append((length, count, j, final_clock))
        residue, length = refined, final_clock
        exponents += AMPLIFIER*j + OBSERVED_GATE
    return residue, length, exponents, gains


def program_tail(residue, length):
    seed = witness(residue, length + 1, 1, 9)
    terminal, count, constant = affine_prefix(seed, length)
    require(terminal % 2 == 1, "terminal reference is odd")
    term = 3 * constant + 2**length
    modulus = 3 ** (count + 3)
    exponent = 140*(length + 1) + 1024
    q = (term + 3**(count + 1)) * pow(2, -(length+exponent), modulus) % modulus
    if q % 2 == 0:
        q += modulus
    tail = odd_path_to_one(q, 60*q.bit_length() + 1000)
    b, remainder = divmod(2 ** (length+exponent)*q - term, 3 ** (count+1))
    require(remainder == 0 and b % 9 == 1
            and b % 2 ** (length+1) == residue, "exact terminal program")
    return b, length + exponent + count + 1 + tail[-1][2]


def replay(initial, rounds, balance=False):
    residue, length, exponents, outgoing = stages(initial, rounds, balance)
    b, ordinary = program_tail(residue, length)
    observed = odd_path_to_one(b, ordinary)
    require(observed[-1][2] == ordinary and 10*ordinary <= 11*(b.bit_length()-1),
            "ordinary near-halving observed completion")
    require(tuple(observed[i+1][1] - observed[i][1] for i in range(len(exponents)))
            == exponents, "every supplied observed exponent is actual")
    require(min(value for value, _, _ in observed[1:len(exponents)+1]) > b,
            "observed path before all marks stays strictly above original")
    by_value = {value: (i, raw) for i, (value, raw, _) in enumerate(observed)}
    sources, prepended = [], []
    for prefix, count, j, _ in outgoing:
        x, raw, _ = observed[count]
        require(raw == prefix, "exact calibration point")
        a, remainder = divmod(x + 17, 2**(4*j+1))
        a -= 1
        require(remainder == 0 and 1 < a < b and a % 2 == 1 and a % 3 != 0,
                "exact smaller unit original")
        inverse_word = []
        if balance:
            for _ in range(count):
                first = next(e for e in range(1, 7) if (2**e*a - 1) % 9 in (3, 6))
                a = (2**first*a - 1) // 3
                inverse_word.append(first)
            saving = prefix + 4*j + 1 - sum(inverse_word)
            require(saving > 0 and a*2**saving < b and a > 1,
                    "balanced alternate remains below the original")
        sources.append(a)
        prepended.append(tuple(reversed(inverse_word)))
    require(len(set(sources)) == len(sources), "distinct scaled unit originals")

    marks = []
    for a, (prefix, count, j, at), prepend in zip(sources, outgoing, prepended, strict=True):
        raw_saving = prefix + 4*j + 1 - sum(prepend)
        odd_surplus = count - len(prepend)
        ordinary_saving = raw_saving + odd_surplus
        ordinary_a = ordinary - ordinary_saving
        alternate = odd_path_to_one(a, ordinary_a)
        require(alternate[-1][2] == ordinary_a
                and 10*ordinary_a <= 11*(a.bit_length()-1), "actual near-halving smaller source")
        pos, target, raw = next((pos, value, raw)
                               for pos, (value, raw, _) in enumerate(alternate)
                               if value in by_value)
        obs_pos, obs_raw = by_value[target]
        require(obs_raw == at and obs_raw-raw == raw_saving and obs_pos-pos == odd_surplus,
                "first common odd target has the claimed shortcut and count offsets")
        require(tuple(alternate[i+1][1] - alternate[i][1] for i in range(pos))
                == prepend + (1,)*(7*j) + ALTERNATE_GATE, "exact alternate word")
        require(alternate[pos-1][0] != observed[obs_pos-1][0],
                "different last odd parents")
        endpoint_set = {value for value, _, _ in alternate}
        require(all(other not in endpoint_set for other in sources if other != a),
                "actual antichain of original sources")
        marks.append({"source_bits": a.bit_length(), "mark_raw_clock": at,
                      "clock_saving": raw_saving, "observed_odd_surplus": odd_surplus,
                      "gain_numerator_bits": raw_saving+1,
                      "gain_denominator_bits": (3**odd_surplus).bit_length(),
                      "ordinary_to_one": ordinary_a})
    return {"initial_exponents": initial, "source_bits": b.bit_length(), "balanced": balance,
            "ordinary_to_one": ordinary, "marked_attachments": marks}


if __name__ == "__main__":
    cases = [((1, 1), (None,)), ((1, 2), (57, 57, 57)),
             ((1, 1, 2), (57, 57)), ((1, 1), (None,), True),
             ((1, 2), (57, 250), True)]
    print(json.dumps([replay(*case) for case in cases], sort_keys=True, indent=2))
