"""Independent finite checks of parallel counted synchronization and actual no-visits."""

from fractions import Fraction
from functools import lru_cache
from itertools import product
import json
from random import Random


def require(condition, details):
    if not condition:
        raise ArithmeticError(details)


def shortcut(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


@lru_cache(maxsize=None)
def advance(value, ticks):
    count = 0
    for _ in range(ticks):
        count += value % 2
        value = shortcut(value)
    return value, count


def exact_cylinder(exponents):
    bits = [bit for e in exponents for bit in (1, *([0] * (e - 1)))] + [1]
    residue = 0
    for clock, bit in enumerate(bits):
        if advance(residue, clock)[0] % 2 != bit:
            residue += 2**clock
    return residue, len(bits)


def affine_prefix(source, ticks):
    value = source
    odd_count = constant = 0
    for t in range(ticks):
        if value % 2:
            constant = 3 * constant + 2**t
            odd_count += 1
        value = shortcut(value)
    require(2**ticks * value == 3**odd_count * source + constant,
            "exact affine prefix")
    return value, odd_count, constant


def exact_observed(source, exponents):
    marks = [source]
    clocks = [0]
    for expected in exponents:
        new = 3 * marks[-1] + 1
        elapsed = 0
        while new % 2 == 0:
            new //= 2
            elapsed += 1
        require(elapsed == expected, ("observed exponent", elapsed, expected))
        marks.append(new)
        clocks.append(clocks[-1] + elapsed)
    return marks, clocks


def cutoff_from_signed_states(preload, gaps):
    max_clock = 0
    for gap in gaps:
        value = -5 + 4 * Fraction(8, 9)**preload - gap
        evens = clock = 0
        while value != -1 and evens < preload + 10:
            require(clock < 4096, "signed finite cutoff")
            odd = value.numerator % 2
            evens += 1 - odd
            value = (3 * value + 1) / 2 if odd else value / 2
            clock += 1
        if gap < 0:
            require(evens == preload + 10, ("larger signed anchor", preload, gap))
        else:
            require(evens >= preload + 2, ("smaller signed anchor", preload, gap))
        max_clock = max(max_clock, clock)
    return max(13, max_clock - 3 * preload - 1)


def neighboring_edge_checks():
    checks = 0
    defect_counts = {}
    for h in range(1, 11):
        modulus = 2**h
        odd_period = modulus // 2
        bad = []
        for x in range(1, modulus, 2):
            absorbed = advance(x, h) == advance(x + 2, h)
            for lift in (1, 7, 11):
                require(absorbed == (
                    advance(x + lift * modulus, h) == advance(x + 2 + lift * modulus, h)
                ), ("periodic counted absorption", h, x, lift))
                checks += 1
            if not absorbed:
                bad.append(x)
        defect_counts[h] = len(bad)
        for start in (1, 3, 71, modulus + 19):
            for width in (odd_period, odd_period + 1, 2 * odd_period - 1):
                failures = 0
                prior = advance(start, h)
                runs = [[prior]]
                for i in range(1, width + 1):
                    state = advance(start + 2 * i, h)
                    if state == prior:
                        runs[-1].append(state)
                    else:
                        failures += 1
                        runs.append([state])
                    prior = state
                require(failures <= ((width + odd_period - 1) // odd_period) * len(bad),
                        ("padded adjacent period", h, start, width))
                require(len(runs) == failures + 1 and all(len(set(run)) == 1 for run in runs),
                        "counted runs")
                checks += 1
    return checks, defect_counts


def conditional_census_checks():
    certificates = checks = 0
    for word in ((1,), (1, 2), (1, 1, 2), (2, 1, 1), (1, 1, 1, 3)):
        residue, precision = exact_cylinder(word)
        extra = 9
        clock = precision + extra
        modulus = 2**clock
        gaps = (0, -4, -2, 2, 4)
        for free in range(2**extra):
            b = residue + 2**precision * free + 3 * modulus
            first = [advance(b - d, clock) for d in gaps]
            second = [advance(b + modulus - d, clock) for d in gaps]
            first_eq = tuple(x == first[0] for x in first)
            second_eq = tuple(x == second[0] for x in second)
            require(first_eq == second_eq, ("conditioned exact census", word, free))
            for left, right in zip(first, second, strict=True):
                value, count = left
                require(right == (value + 3**count, count), "odd slope on current-state lifts")
                checks += 1
            certificates += all(first_eq)
    return checks, certificates


def select_parallel_refinement(residue, precision, gaps, seed):
    chooser = Random(seed)
    for extension in (24, 48, 96, 256, 512, 1024, 2048):
        clock = precision + extension
        modulus = 2**clock
        for _ in range(80):
            b = residue + 2**precision * chooser.getrandbits(extension) + 5 * modulus
            observed = advance(b, clock)
            if not all(advance(b - gap, clock) == observed for gap in gaps):
                continue
            if observed[0] % 2 == 0:
                b += modulus
            require(all(advance(b - gap, clock) == advance(b, clock) for gap in gaps),
                    "synchronized terminal lifts")
            require(all(advance(b + 2 * modulus - gap, clock) ==
                        advance(b + 2 * modulus, clock) for gap in gaps),
                    "synchronization is a residue identity")
            return b, clock
    raise ArithmeticError(("finite search did not select a synchronized lift", precision, gaps))


def mod_log_two(required, ternary_power):
    modulus, place, digit = 3, 2, int(required % 3 == 2)
    require(required % 3 != 0, "unit right-hand side for ternary exponent")
    for _ in range(1, ternary_power):
        modulus *= 3
        choices = [digit + k * place for k in range(3)
                   if pow(2, digit + k * place, modulus) == required % modulus]
        require(len(choices) == 1, "unique lifted generator exponent")
        digit = choices[0]
        place *= 3
    return digit, place, modulus


def ordinary_to_one(source, cap, targets=None):
    current = peak = source
    clock = 0
    visits = set()
    while current != 1 and clock < cap:
        if targets is not None and current in targets:
            visits.add(current)
        current = 3 * current + 1 if current % 2 else current // 2
        peak = max(peak, current)
        clock += 1
    require(current == 1, ("finite ordinary path exceeded cap", source.bit_length(), cap))
    return clock, peak, visits


def actual_case(preload, window, run):
    gaps = tuple(d for d in range(-window, window + 1, 2) if d)
    initial = cutoff_from_signed_states(preload, gaps)
    exponents = (1, 2) * preload + (1,) * initial + (9,) + (1,) * run + (2,)
    residue, precision = exact_cylinder(exponents)
    witness, clock = select_parallel_refinement(residue, precision, gaps,
                                                101 + preload + 13 * window + 97 * run)
    endpoint, k, constant = affine_prefix(witness, clock)
    require(endpoint % 2 == 1, "odd terminal state")
    tail_constant = 3 * constant + 2**clock
    precision3 = 2
    beta = 1
    ternary_power = k + precision3 + 1
    desired = tail_constant + beta * 3 ** (k + 1)
    exponent_class, period, ternary_modulus = mod_log_two(desired, ternary_power)

    # Certify the prescribed one-step terminal-to-one exponent symbolically.
    threshold = 100 * clock + 1024
    direct = threshold + (exponent_class - clock - threshold) % period
    require(threshold <= direct < threshold + period, "least eligible terminal exponent")
    require(pow(2, clock + direct, ternary_modulus) == desired % ternary_modulus,
            "exact congruence for terminal one")

    # For a direct forward replay, use a fixed large exponent and a verified
    # finite terminal target. This avoids constructing an integer with
    # exponentially many bits just to exercise the same affine prefix.
    e = threshold
    q = desired * pow(pow(2, clock + e, ternary_modulus), -1, ternary_modulus) % ternary_modulus
    if q % 2 == 0:
        q += ternary_modulus
    numerator = 2 ** (clock + e) * q - tail_constant
    denominator = 3 ** (k + 1)
    b, remainder = divmod(numerator, denominator)
    require(remainder == 0 and b % 3**precision3 == beta, "actual terminal-root CRT")
    require(b % 2 ** (clock + 1) == witness % 2 ** (clock + 1), "actual terminal-root cylinder")
    require(b > (window + 4) * 3**clock, "isolated coincidence height threshold")

    marks, observed_clocks = exact_observed(b, exponents)
    require(min(marks[1:]) > b, "strictly pre-descending observed prefix")
    boundary = 2 * preload + initial + 1
    named_indices = tuple(range(boundary + 11, len(exponents) + 1))
    targets = {marks[j] + shift for j, shift in product(named_indices, (0, -2))}
    require(len(targets) == 2 * len(named_indices), "distinct named states")
    tail_clock, tail_peak, _ = ordinary_to_one(q, 20000)
    require(tail_peak < min(targets), "complete terminal tail below marks")
    actual_time = clock + e + k + 1 + tail_clock
    for d in (0,) + gaps:
        start = b - d
        actual, _, visits = ordinary_to_one(start, actual_time, targets if d else None)
        require(actual == actual_time, "ordinary clock through programmed tail")
        require(10 * actual_time <= 11 * (start.bit_length() - 1),
                ("within 10% of halving floor", actual_time, start.bit_length()))
        if d:
            require(not visits, ("all-clock ordinary no-visit", d))
            for index in named_indices:
                require(advance(start, observed_clocks[index])[1] < index,
                        ("aligned count mismatch", d, index))
    return {
        "K": preload,
        "r": run,
        "window": window,
        "source_bits": b.bit_length(),
        "refinement_clock": clock,
        "first_ordinary_one_clock": actual_time,
        "symbolic_direct_exponent_bits": direct.bit_length(),
        "neighbors": len(gaps),
        "marks": len(targets),
        "no_visits": len(gaps) * len(targets),
    }


if __name__ == "__main__":
    adjacent_checks, defect_counts = neighboring_edge_checks()
    census_checks, census_successes = conditional_census_checks()
    cases = [actual_case(*args) for args in ((0, 4, 11), (0, 8, 13), (1, 4, 11),
                                            (2, 8, 13), (3, 12, 17))]
    print(json.dumps({
        "adjacent_checks": adjacent_checks,
        "odd_edge_defects_by_precision": defect_counts,
        "conditional_census_checks": census_checks,
        "conditional_simultaneous_absorptions": census_successes,
        "ordinary_no_visit_checks": sum(case["no_visits"] for case in cases),
        "actual_cases": cases,
    }, sort_keys=True, indent=2))
