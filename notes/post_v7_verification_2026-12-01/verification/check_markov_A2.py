#!/usr/bin/env python3
"""Independent exact checks for the ascending first-return renewal formula."""
from collections import Counter
from fractions import Fraction


HIT = 103
MODULUS = 256
WORD = (1, 1, 2, 1, 1, 1)


def step(n):
    value = 3 * n + 1
    exponent = (value & -value).bit_length() - 1
    return value >> exponent, exponent


def trajectory(n, length):
    exponents = []
    for _ in range(length):
        n, exponent = step(n)
        exponents.append(exponent)
    return n, tuple(exponents)


def first_return(t, cutoff):
    initial = n = HIT + MODULUS * t
    exponent_total = 0
    for clock in range(1, cutoff + 1):
        n, exponent = step(n)
        exponent_total += exponent
        if n < initial:
            break
        if n % MODULUS == HIT:
            return clock, exponent_total, (n - HIT) // MODULUS
    return None


def return_words(cutoff):
    """Enumerate short words by prefix growth with direct suffix comparison."""
    def extend(word, total):
        clock = len(word)
        if clock and 1 << total >= 3**clock:
            return
        if clock == cutoff:
            return
        next_clock = clock + 1
        for exponent in range(1, (3**next_clock).bit_length() - total):
            prefix = word + (exponent,)
            if prefix[:len(WORD)] != WORD[:len(prefix)]:
                continue
            # The next hit can overlap the initial word for clock < len(WORD).
            full = prefix + WORD
            if full[:len(WORD)] == WORD and all(
                full[j:j + len(WORD)] != WORD for j in range(1, next_clock)
            ):
                yield next_clock, total + exponent, full
            yield from extend(prefix, total + exponent)

    yield from extend((), 0)


def source_residue(word):
    """Lift one exact valuation at a time by trying every next binary block."""
    source = 1
    modulus = 2
    for length, exponent in enumerate(word, start=1):
        prefix = word[:length]
        roots = [
            source + modulus * digit
            for digit in range(1 << exponent)
            if trajectory(source + modulus * digit, length)[1] == prefix
        ]
        assert len(roots) == 1
        source, = roots
        modulus <<= exponent
    assert source % MODULUS == HIT
    return (source - HIT) // MODULUS, modulus // MODULUS


def check(limit):
    exact_counts = Counter()
    seen = set()
    for clock, beta, word in return_words(limit):
        # beta here counts exponents before the returning suffix.
        t0, modulus = source_residue(word)
        assert modulus == 1 << beta
        assert (t0, modulus) not in seen
        seen.add((t0, modulus))
        reference = first_return(t0, clock)
        assert reference is not None
        assert reference[:2] == (clock, beta)
        base = reference[2]
        arrivals = []
        for u in range(64):
            t = t0 + modulus * u
            n = HIT + MODULUS * t
            end, actual = trajectory(n, len(word))
            assert actual == word and end > 0
            returned = first_return(t, clock)
            assert returned == (clock, beta, base + 3**clock * u)
            arrivals.append(returned[2])
        for bits in range(1, 7):
            assert Counter(x % (1 << bits) for x in arrivals) == {
                residue: 64 >> bits for residue in range(1 << bits)
            }

        # Exact continuum integral of the two bitlength bands in one octave.
        slope = Fraction(3**clock, modulus)
        binary_scale = 1
        while 2 * binary_scale <= slope:
            binary_scale *= 2
        boundary = Fraction(2 * binary_scale) / slope
        integral = (boundary - 1) / binary_scale + (2 - boundary) / (2 * binary_scale)
        assert integral / modulus == Fraction(1, 3**clock)
        exact_counts[clock] += 1

    assert exact_counts and min(exact_counts) == 4
    assert first_return(12, 4) == (4, 5, 31)
    assert first_return(44, 4) == (4, 5, 112)
    # Compare against a literal orbit enumeration at a dyadic cutoff large
    # enough that no slope-decreasing word of these lengths can survive.
    # For a fixed starting value above 2*limit*3^(limit-1), the additive
    # term at the first slope decrease cannot keep the orbit above its start.
    bound = 2 * limit * 3 ** (limit - 1)
    start_t = bound // MODULUS + 1
    width = max(modulus for _, modulus in seen)
    for t in range(start_t, start_t + width):
        expected = any(t % modulus == t0 for t0, modulus in seen)
        assert (first_return(t, limit) is not None) == expected
    return exact_counts


def check_source_states():
    # For high source valuations the prefix and all pre-contraction hit flags are fixed.
    endpoint, prefix = trajectory(HIT, 26)
    prefix_total = sum(prefix)
    assert endpoint == 61 and prefix_total == 42 and 1 << prefix_total > 3**len(prefix)
    threshold = sum(prefix[:-1])
    assert threshold == 38 and threshold + sum(WORD) >= prefix_total
    assert all(trajectory(HIT, clock)[0] % MODULUS != HIT for clock in range(1, len(prefix)))
    for v in range(threshold):
        for odd in (1, 3):
            n = HIT + MODULUS * (1 << v) * odd
            total = clock = 0
            while total <= v + 1 and 1 << total <= 3**clock:
                n, exponent = step(n)
                total += exponent
                clock += 1
                assert not (
                    total <= v + 1 and 1 << total < 3**clock and n % MODULUS == HIT
                ), (v, odd, clock)
    return threshold


if __name__ == "__main__":
    for n in range(1, MODULUS, 2):
        assert (trajectory(n, len(WORD))[1] == WORD) == (n == HIT)
    counts = check(10)
    print("counts by clock:", sorted(counts.items()))
    print("exact partial weighted sum:", sum(Fraction(count, 3**clock) for clock, count in counts.items()))
    print("source classes checked directly for v <", check_source_states())
    print("RESULT: PASS")
