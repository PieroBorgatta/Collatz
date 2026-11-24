"""Exact root-71 shape and conditional cutoff for the octave atom."""

from collections import Counter
from fractions import Fraction
import json


ROOT = 71
DEPTH = 8
LIMIT = 200_000
CEILING = Fraction(128, 81)


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def step(value):
    numerator = 3 * value + 1
    exponent = (numerator & -numerator).bit_length() - 1
    return numerator >> exponent, exponent


def first_hit(start, cache):
    pending = []
    value = start
    while value not in cache:
        require(len(pending) < 2000, ("finite orbit guard", start, value))
        successor, exponent = step(value)
        pending.append((value, exponent))
        value = successor
    result = cache[value]
    for value, exponent in reversed(pending):
        if result is not None:
            depth, total = result
            result = depth + 1, total + exponent
        if value < 2 * LIMIT:
            cache[value] = result
    return result


def inverse_word(source):
    value = source
    forward = []
    while value not in (ROOT, 1):
        require(len(forward) < 2000, ("finite shape orbit guard", source))
        value, exponent = step(value)
        forward.append(exponent)
    return tuple(reversed(forward)) if value == ROOT else None


def finite_shape():
    # An eligible word of multiplier a has actual source <= a*ROOT.
    words = {}
    for source in range(1, (CEILING * ROOT).__floor__() + 1, 2):
        if source == ROOT or source % 3 == 0:
            continue
        word = inverse_word(source)
        if word is None:
            continue
        gain = Fraction(3**len(word), 2**sum(word))
        if CEILING * gain >= 1:
            words[source] = word, gain
    require(set(words) == {31, 41, 47, 55, 73, 83, 97, 109},
            "unexpected slope-limited shape")
    require(max(len(word) for word, _ in words.values()) == 6, "shallow depth")
    nearest_left = min(gain for _, gain in words.values() if gain > 1)
    right = {source: (word, gain) for source, (word, gain) in words.items() if gain < 1}
    require(nearest_left == Fraction(81, 64), "nearest left threshold")
    require(right[109][1] == Fraction(81, 128), "right threshold")
    require(nearest_left * CEILING == 2, "dyadic separation")

    middle = [right[source][0] for source in (83, 73, 97)]
    require(all(later[:len(earlier)] == earlier
                for earlier, later in zip(middle, middle[1:])), "middle chain")
    terminal = right[109][0]
    require(all(terminal[:len(word)] != word and word[:len(terminal)] != terminal
                for word in middle), "incomparable upper candidate")
    before = max(right[src][1] for src in (83, 73, 97))
    require(before == Fraction(243, 256) and before + right[109][1] > 1,
            "right charge drop")
    return words, 1 - before


def boundary_bound():
    value = ROOT
    for _ in range(2000):
        if value == 1:
            break
        value, _ = step(value)
    require(value == 1, "reference must be nonperiodic")

    counts = Counter()
    cache = {1: None, ROOT: (0, 0)}
    for source in range(1, LIMIT + 1, 2):
        hit = first_hit(source, cache)
        if hit is not None and hit[0] == DEPTH:
            counts[hit[1]] += 1

    common = Fraction(2, 3) * CEILING**2
    partial = common * sum(
        count * Fraction(3**(2 * DEPTH), 2**(2 * total))
        for total, count in counts.items()
    )
    tail = common * Fraction(ROOT**2, 2 * (LIMIT - 1))
    require(sum(counts.values()) == 324, "bounded depth count")
    require(partial == Fraction(5086120005, 8589934592), "exact partial sum")
    require(partial + tail < Fraction(5, 8), "conditional bad probability too large")
    return counts, partial, tail


def main():
    words, right_drop = finite_shape()
    counts, partial, tail = boundary_bound()
    minimum_atom = Fraction(1, 2) * Fraction(3, 8) * Fraction(1, 3**DEPTH) * right_drop
    print(json.dumps({
        "root": ROOT,
        "unit_shape": [[source, len(word), sum(word), str(gain)]
                       for source, (word, gain) in words.items()],
        "right_charge_drop": str(right_drop),
        "bounded_odd_source_limit": LIMIT,
        "depth_counts_by_total": counts,
        "exact_bad_probability_partial": str(partial),
        "bad_probability_tail_upper": str(tail),
        "certified_octave_atom_lower": str(minimum_atom),
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
