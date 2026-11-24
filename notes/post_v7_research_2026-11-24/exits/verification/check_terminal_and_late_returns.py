"""Independent exact checks for formal large shifts, fast tail transfer and late returns."""

from fractions import Fraction
from functools import lru_cache
from itertools import product
import json
from pathlib import Path
from runpy import run_path

helpers = run_path(str(Path(__file__).with_name("check_parallel_neighbor_exclusion.py")))
require = helpers["require"]
advance = helpers["advance"]
shortcut = helpers["shortcut"]
exact_cylinder = helpers["exact_cylinder"]
affine_prefix = helpers["affine_prefix"]
exact_observed = helpers["exact_observed"]
cutoff = helpers["cutoff_from_signed_states"]
ordinary_to_one = helpers["ordinary_to_one"]


def reencoded_exponents(source, clock):
    ticks = []
    current = source
    for t in range(clock):
        if current % 2:
            ticks.append(t)
        current = shortcut(current)
    require(ticks[0] == 0 and current % 2 == 1, "positive odd-word endpoints")
    ticks.append(clock)
    return tuple(b - a for a, b in zip(ticks[:-1], ticks[1:], strict=True))


def signed_word_value(actual_source, formal_source, clock):
    current, signed = actual_source, formal_source
    even_count = 0
    for _ in range(clock):
        if current % 2:
            signed = (3 * signed + 1) / 2
        else:
            signed /= 2
            even_count += 1
        current = shortcut(current)
    return signed, even_count


def formal_shift_checks():
    comparisons = slope_matched = 0
    largest_fixed_run = 0
    for k in (0, 1, 3):
        threshold = 2 ** (k + 10)
        n = cutoff(k, (-4, -2) + tuple(range(2, threshold, 2)))
        largest_fixed_run = max(largest_fixed_run, n)
        anchor = -5 + 4 * Fraction(8, 9)**k
        for r in (11, 17, 31):
            exponents = (1, 2) * k + (1,) * n + (9,) + (1,) * r + (2,)
            residue, precision = exact_cylinder(exponents)
            period = 2**precision
            b = residue + 200 * period
            marks, times = exact_observed(b, exponents)
            indices = tuple(range(2 * k + n + 1 + 11, len(exponents) + 1))
            large_shifts = (
                threshold, threshold + 2, 5 * threshold, -6, -8, -threshold,
                *(factor * period for factor in (-9, -3, -1, 1, 3, 9)),
            )
            for j in indices:
                t = times[j]
                slope = Fraction(3**j, 2**t)
                z, even_count = signed_word_value(b, anchor, t)
                require(2 < z < slope and even_count <= k + 9, "formal marked anchor")
                for d in large_shifts:
                    actual, count = advance(b - d, t)
                    comparisons += 1
                    if j != count:
                        continue
                    slope_matched += 1
                    formal, evens = signed_word_value(b - d, anchor - d, t)
                    require(evens == even_count, ("equal budgets for matched clocks", k, r, d))
                    require(formal == actual - slope * (b - anchor), "direct formal affine replay")
                    require(formal < -2 if d >= threshold else formal > slope,
                            ("large signed shift separation", k, r, d))
                    require(actual not in (marks[j], marks[j] - 2), "matched-slope no visit")
    require(slope_matched > 0, "test must include actual equal-slope words")
    return comparisons, slope_matched, largest_fixed_run


def level_departure_census():
    examined = 0
    occupation = {}
    for h in range(1, 13):
        levels = boundary_departures = transitions = 0
        for x in range(2**h):
            u, v = x, x + 2
            i = j = 0
            for _ in range(h):
                start_level = abs(i - j)
                first, second = u % 2, v % 2
                boundary_departures += i == j and first != second
                i += first
                j += second
                u, v = shortcut(u), shortcut(v)
                require(abs(abs(i - j) - start_level) <= 1, "one-step level change")
                transitions += 1
            levels += abs(i - j)
        require(levels == boundary_departures, ("exact mean boundary occupation", h))
        occupation[h] = {"states": 2**h, "sum_of_levels": levels}
        examined += transitions
    return examined, occupation


@lru_cache(maxsize=None)
def time_to_one(u):
    return ordinary_to_one(u, 1024)[:2]


def fast_comparator_census():
    h = 10
    low, high = 4 * 2**h, 8 * 2**h
    compared = absorbed_fast = 0
    classes = []
    for Q in (3, 9, 27, 81):
        for residue in sorted({0, 1, 2, Q - 1}):
            first = low + (residue - low) % Q
            last = high - (high - first) % Q
            kept = set()
            for q in range(first, last, Q):
                for d in range(Q):
                    u = q + d
                    compared += 1
                    slots, peak = time_to_one(u)
                    if slots > 8 * (u.bit_length() - 1):
                        continue
                    if advance(q, h) != advance(u, h):
                        continue
                    absorbed_fast += 1
                    actual_slots, actual_peak = time_to_one(q)
                    require(actual_slots == slots, ("equal ordinary clock after absorption", q, u))
                    require(actual_peak <= max(2 ** (h + 1) * q, peak), "matched peak bound")
                    kept.add(q)
            require(kept, ("no positive finite residue witness", Q, residue))
            require(all(q % Q == residue for q in kept), "exact projected residue")
            classes.append([Q, residue, len(kept)])
    return compared, absorbed_fast, classes


def canonical_local(residue, clock):
    witness = residue + 4 * 2**clock
    a, i = advance(witness, clock)
    b, j = advance(8 * witness + 1, clock + 3)
    lo, hi = sorted(((i, a, 1), (j, b, 0)))
    lead = hi[0] - lo[0]
    return lead, hi[1] - 3**lead * lo[1], lo[2], lo[1] % 2


def apply_bits(residue, clock, desired):
    for bit in desired:
        if canonical_local(residue, clock)[3] != int(bit):
            residue += 2**clock
        clock += 1
    return residue, clock


def choose_local_return(r):
    initial = (1,) * r + (2,)
    residue, clock = exact_cylinder(initial)
    start = clock
    while True:
        require(clock < start + 1024, "finite local return")
        lead, gap, orientation, _ = canonical_local(residue, clock)
        require(lead or gap, "critical pair stays live in the diverted steering")
        if lead == 0 and gap == 2:
            break
        if lead == 1 and gap == 1:
            labels = "0011"
        elif lead == 0 and gap == 1:
            labels = "1011110"
        elif lead > 0:
            labels = "1" if gap == 0 or gap % 2 else "0"
        else:
            labels = str(gap % 2)
        residue, clock = apply_bits(residue, clock, labels)
    if orientation == 1:
        residue, clock = apply_bits(residue, clock, "0000111110")
    lead, gap, orientation, parity = canonical_local(residue, clock)
    require((lead, gap, orientation) == (0, 2, 0), "observed is larger by two")
    if parity == 0:
        residue += 2**clock
    witness = residue + 5 * 2 ** (clock + 1)
    word = reencoded_exponents(witness, clock)
    require(word[:len(initial)] == initial, "return follows entire fixed critical run and release")
    return word, clock - start


def later_return_cases():
    examples = []
    for k, r in ((0, 11), (0, 20), (1, 13), (2, 22)):
        return_word, extra = choose_local_return(r)
        local_word = return_word + (1, 1, 1, 8, 1)
        local_clock = sum(local_word)
        n = cutoff(k, (2, -2))
        while Fraction(9, 8)**k * Fraction(3, 2)**(n + 1) <= 2 ** (local_clock + 8):
            n += 1
        word = (1, 2) * k + (1,) * n + (9,) + local_word
        residue, clock = exact_cylinder(word)
        witnessed_b = residue + 7 * 2**clock
        if advance(witnessed_b, clock)[0] % 2 == 0:
            witnessed_b += 2**clock
        require(advance(witnessed_b, clock) == advance(witnessed_b - 2, clock),
                "counted merger persists into shared terminal prefix")
        _, j, constant = affine_prefix(witnessed_b, clock)
        C = 3 * constant + 2**clock
        modulus = 3 ** (j + 2)  # original class one modulo three
        exponent = 110 * clock + 240
        desired = C + 3 ** (j + 1)
        q = desired * pow(pow(2, clock + exponent, modulus), -1, modulus) % modulus
        q += modulus * (q % 2)  # test a genuinely even raw terminal
        source, remainder = divmod(2 ** (clock + exponent) * q - C, 3 ** (j + 1))
        require(remainder == 0 and source % 3 == 1, "even terminal CRT")
        values, clocks = exact_observed(source, word)
        require(min(values[1:]) > source, "whole late ordered return and reunion before descent")
        renew_index = 2 * k + n + 1 + len(return_word)
        renew_time = clocks[renew_index]
        z, odds = advance(source - 2, renew_time)
        require(z == values[renew_index] - 2 and odds == renew_index, "genuine original gap-two return")
        target = values[-1]
        observed_parent = values[-2]
        rival_parent, before_count = advance(source - 2, clocks[-1] - 3)
        require(before_count + 1 == len(word), "different-parent counted final odd")
        require(rival_parent == 4 * observed_parent + 1, "different final odd parents")
        require(advance(source - 2, clocks[-1]) == (target, len(word)), "equal physical counted merger")
        require(advance(source, clock + exponent) == (q, j + 1),
                "raw finite word realizes an even terminal")
        blocked = {values[index] + shift
                   for index, shift in product(range(2 * k + n + 12, 2 * k + n + r + 3),
                                               (0, -2))}
        suffix_clock, peak, _ = ordinary_to_one(q, 30000)
        require(peak < min(blocked), "even raw terminal tail stays below earlier marks")
        first_one, _, hits = ordinary_to_one(source - 2, clock + exponent + j + 1 + suffix_clock, blocked)
        require(not hits, "actual original neighbor missed every earlier mark at all clocks")
        require(10 * first_one <= 11 * (source.bit_length() - 1), "near-optimal ordinary clock")
        examples.append([k, r, n, extra, source.bit_length(), len(blocked)])
    return examples


if __name__ == "__main__":
    comparisons, equal_slopes, fixed_n = formal_shift_checks()
    moves, levels = level_departure_census()
    comparator_pairs, fast_absorptions, classes = fast_comparator_census()
    print(json.dumps({
        "formal_large_shift_comparisons": comparisons,
        "equal_slope_large_shift_comparisons": equal_slopes,
        "largest_fixed_n": fixed_n,
        "level_transitions": moves,
        "level_census": levels,
        "comparator_pairs": comparator_pairs,
        "fast_counted_absorptions": fast_absorptions,
        "projected_classes_Q_r_count": classes,
        "later_returns_K_r_n_append_sourcebits_earliermarks": later_return_cases(),
    }, sort_keys=True, indent=2))
