#!/usr/bin/env python3
"""Finite exact regression checks for the thin-band bridge arithmetic."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations
from math import comb
import json


def require(condition, context):
    if not condition:
        raise AssertionError(context)


def compositions(total, depth):
    for cuts in combinations(range(1, total), depth - 1):
        bounds = (0, *cuts, total)
        yield tuple(right - left for left, right in zip(bounds, bounds[1:]))


def products(word):
    gain = Fraction(1)
    yields = [gain]
    for exponent in word:
        gain *= Fraction(3, 2**exponent)
        yields.append(gain)
    return yields


def rotate(word, index):
    return word[index:] + word[:index]


def numerator(word):
    constant, power = 0, 1
    for exponent in word:
        constant = 3 * constant + power
        power <<= exponent
    return constant


def actual_odd_path(source, word):
    states = [source]
    for claimed_exponent in word:
        image = 3 * states[-1] + 1
        exponent = (image & -image).bit_length() - 1
        require(exponent == claimed_exponent, (source, word, states, exponent))
        states.append(image >> exponent)
    return states


def nearby_totals(depth):
    power = 3**depth
    floor = power.bit_length() - 1
    return (floor, floor + 1)


def check_bridge(depth, total, ratio):
    q, dyadic = 3**depth, 2**total
    gain = Fraction(q, dyadic)
    lower = max(Fraction(1), 1 / gain)
    upper = min(ratio, ratio / gain)
    require(lower < upper, (depth, total, ratio))
    overlap_mid = (lower + upper) / 2
    max_rotations, min_rotations = Counter(), Counter()
    all_constants = set()
    offset_sum = 0
    near_min_count = 0

    for word in compositions(total, depth):
        prefix = products(word)
        maximum = max(range(depth), key=prefix.__getitem__)
        minimum = min(range(depth), key=prefix.__getitem__)
        max_word = rotate(word, maximum)
        min_word = rotate(word, minimum)
        max_rotations[max_word] += 1
        min_rotations[min_word] += 1
        max_products = products(max_word)
        min_products = products(min_word)
        require(max(max_products) <= max(1, gain), (word, max_products))
        require(min(min_products) >= min(1, gain), (word, min_products))
        require(max(min_products) / min(min_products)
                <= ratio * max(prefix) / min(prefix), (word, min_products))
        constant = numerator(word)
        require(constant not in all_constants, (word, constant))
        all_constants.add(constant)
        exact_offset = Fraction(numerator(min_word), q)
        require(exact_offset == sum(1 / item for item in min_products[:-1]) / 3,
                (word, exact_offset, min_products))
        offset_sum += numerator(min_word)
        near_min_count += sum(item <= 2 * prefix[minimum] for item in prefix[:-1])

    total_words = comb(total - 1, depth - 1)
    require(len(all_constants) == total_words, (depth, total, total_words))
    require(max(max_rotations.values()) <= depth, (depth, max_rotations))
    require(max(min_rotations.values()) <= depth, (depth, min_rotations))
    classes = defaultdict(list)
    for word in max_rotations:
        constant = numerator(word)
        classes[constant % q].append((constant, word))
        residue = (dyadic - constant) * pow(q, -1, 2 * dyadic) % (2 * dyadic)
        source = residue + (2 * dyadic) * 10**6
        if source % 3 == 0:
            source += 2 * dyadic
        states = actual_odd_path(source, word)
        require(states[-1] == (q * source + constant) // dyadic,
                (source, states, constant))
        scale = source / overlap_mid
        require(scale <= states[-1] < ratio * scale, (source, states, scale))
        require(max(3 * v + 1 for v in states[:-1]) < 3 * ratio * scale,
                (source, states, scale, ratio))

    compatible, shared_residue = max((len(values), residue) for residue, values in classes.items())
    endpoint = shared_residue * pow(dyadic, -1, q) % q + q * 10**6
    if endpoint % 2 == 0:
        endpoint += q
    predecessors = set()
    chosen = classes[shared_residue]
    for constant, word in chosen:
        source, rem = divmod(dyadic * endpoint - constant, q)
        require(rem == 0 and source > 0 and source % 2 == 1, (word, source, rem))
        require(actual_odd_path(source, word)[-1] == endpoint, (word, endpoint))
        predecessors.add(source)
    require(len(predecessors) == compatible, (depth, total, endpoint))
    spread = max(c for c, _ in chosen) - min(c for c, _ in chosen)
    require(compatible <= 1 + spread // q, (depth, total, chosen))
    return {
        "depth": depth,
        "total": total,
        "words": total_words,
        "cap_safe_replayed": len(max_rotations),
        "largest_inverse_class": compatible,
        "mean_min_rotated_offset": str(Fraction(offset_sum, total_words * q)),
        "mean_indices_within_log_two_of_min": str(Fraction(near_min_count, total_words)),
    }


def check_governing_terms(ratios, horizon):
    matched, largest_early_count, largest_first_half = 0, 0, 0
    for ratio in ratios:
        full, half, wider = {}, {}, {}
        for depth in range(1, horizon + 1):
            for total in nearby_totals(depth):
                if total < depth:
                    continue
                gain = Fraction(3**depth, 2**total)
                error = max(gain, 1 / gain)
                if error < ratio:
                    require(depth not in full, (ratio, depth, full))
                    full[depth] = (total, gain)
                if error**2 < ratio:
                    half[depth] = total
                if error**2 < ratio**3:
                    wider[depth] = total
        first_half = min(half)
        first_wider = min(wider)
        early = [gain > 1 for depth, (_, gain) in full.items() if depth < first_half]
        require(len(early) == len(set(early)), (ratio, first_half, early))
        for depth, (total, _) in full.items():
            if depth > first_half:
                gap = depth - first_half
                require(gap >= first_wider and total - half[first_half] >= gap,
                        (ratio, depth, total, first_half, first_wider))
                matched += 1
        largest_first_half = max(largest_first_half, first_half)
        largest_early_count = max(largest_early_count, len(early))
    return {
        "rational_band_ratios": len(ratios),
        "largest_first_half_clock": largest_first_half,
        "largest_number_of_earlier_resonances": largest_early_count,
        "post_first_half_resonances_checked": matched,
    }


def main():
    ratio = Fraction(7, 5)
    results = []
    for depth in range(1, 13):
        for total in nearby_totals(depth):
            gain = Fraction(3**depth, 2**total)
            if total >= depth and 1 / ratio < gain < ratio:
                results.append(check_bridge(depth, total, ratio))
    ratios = sorted({Fraction(q + i, q) for q in (10, 25, 100, 300)
                     for i in range(1, 16) if (q + i)**2 < 2 * q**2})
    print(json.dumps({
        "bridge_families": results,
        "total_words": sum(row["words"] for row in results),
        "cap_safe_replays": sum(row["cap_safe_replayed"] for row in results),
        "resonance_spacing": check_governing_terms(ratios, 840),
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
