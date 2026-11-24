"""Exact matched-clock intervals and ordinary all-clock crossing replays."""

from bisect import bisect_right
from fractions import Fraction
from itertools import pairwise
import json
from pathlib import Path
from runpy import run_path


support = run_path(str(Path(__file__).with_name("check_parallel_neighbor_exclusion.py")))
advance = support["advance"]
affine_prefix = support["affine_prefix"]
exact_cylinder = support["exact_cylinder"]
exact_observed = support["exact_observed"]
ordinary_to_one = support["ordinary_to_one"]
require = support["require"]
select_parallel_refinement = support["select_parallel_refinement"]


def signed_cutoff(preload, budget):
    threshold = 2 ** (preload + budget + 9)
    anchor = -5 + 4 * Fraction(8, 9)**preload
    ready_times = []
    for shift in (-4, -2, *range(2, threshold, 2)):
        value, evens, clock = anchor - shift, 0, 0
        while evens < preload + budget + 9 and value != -1:
            odd = value.numerator % 2
            value = (3 * value + 1) / 2 if odd else value / 2
            evens += 1 - odd
            clock += 1
            require(clock <= 1000, "finite signed cutoff")
        require(evens >= preload + 2, "small shift time-to-fixed-point budget")
        ready_times.append(clock)
    n = max(13, max(ready_times) - 3 * preload - 1)
    while Fraction(9, 8)**preload * Fraction(3, 2)**(n + 1) <= 2**(budget + 9):
        n += 1
    return n, threshold, anchor


def refine_bits(source, time, bits):
    for offset, bit in enumerate(bits):
        clock = time + offset
        if advance(source, clock)[0] % 2 != bit:
            source += 2**clock
        require(advance(source, clock)[0] % 2 == bit, "actual free-bit refinement")
    return source


def inclusive_integer_bounds(lower, upper):
    return (-((-lower.numerator) // lower.denominator), upper.numerator // upper.denominator)


def odd_count_between(low, high):
    return (high + 1) // 2 - low // 2


def ordinary_replay(source, expected_time, windows, allowed):
    lows = [low for low, _, _, _ in windows]
    current = source
    seen = set()
    time = 0
    while time <= expected_time:
        if current >= lows[0] and current % 2:
            previous = bisect_right(lows, current) - 1
            low, high, y, clock = windows[previous]
            if low <= current <= high:
                require(current == y and time == clock and current in allowed,
                        ("unexpected ordinary visit", time, current.bit_length()))
                seen.add(current)
        if current == 1:
            require(time == expected_time, "exact first ordinary clock")
            break
        if current % 2:
            current = 3 * current + 1
            time += 1
        else:
            # Only the odd endpoints can enter the target sets.
            halvings = (current & -current).bit_length() - 1
            current >>= halvings
            time += halvings
    else:
        raise ArithmeticError("ordinary replay did not reach one")
    require(seen == allowed, "all allowed centers visited exactly once")


def check_case(k, radius, run):
    n, threshold, anchor = signed_cutoff(k, 1)
    word = (1, 2) * k + (1,) * n + (9,) + (1,) * run + (2,)
    residue, precision = exact_cylinder(word)
    gaps = tuple(d for d in range(-radius, radius + 1, 2) if d)
    witness, joined = select_parallel_refinement(
        residue, precision, gaps, 215 + 19 * k + 13 * radius + 97 * run
    )
    _, common_count = advance(witness, joined)
    indices = list(range(2 * k + n + 12, len(word) + 1))
    slopes = {j: Fraction(3**j, 2**sum(word[:j])) for j in indices}
    minimum, maximum = min(slopes.values()), max(slopes.values())
    slope = Fraction(3**common_count, 2**joined)
    boost = 0
    if k == 0:
        # Exercise both sides of the shared bracketing program at least once.
        while slope <= 2 * maximum:
            boost += 1
            slope *= Fraction(3, 2)
    descent = 0
    while slope > minimum / 4:
        descent += 1
        slope /= 2
    ascent = 0
    while slope < 4 * maximum:
        ascent += 1
        slope *= Fraction(3, 2)
    extended = joined + boost + descent + ascent
    witness = refine_bits(witness, joined, [1] * boost + [0] * descent + [1] * (ascent + 1))
    endpoint, count, constant = affine_prefix(witness, extended)
    require(endpoint % 2 == 1 and count == common_count + boost + ascent,
            "odd last shared state")
    correction = 3 * constant + 2**extended
    modulus = 3 ** (count + 3)
    desired = correction + 3 ** (count + 1)
    tail_exponent = 120 * extended + 1024
    q = desired * pow(2, -(extended + tail_exponent), modulus) % modulus
    if q % 2 == 0:
        q += modulus
    tail_clock, tail_peak, _ = ordinary_to_one(q, 100000)
    source, remainder = divmod(2 ** (extended + tail_exponent) * q - correction,
                               3 ** (count + 1))
    require(remainder == 0 and source % 9 == 1, "exact programmed source")
    require((source - witness) % 2 ** (extended + 1) == 0, "exact extended cylinder")
    marks, clocks = exact_observed(source, word)

    windows = []
    comparisons = matched_comparisons = 0
    initial_gain = Fraction(3 ** (2 * k + n + 1), 2 ** (3 * k + n + 9))
    guard_source = residue + 20 * 2**precision
    for j in indices:
        gain, y, clock = slopes[j], marks[j], clocks[j]
        low_exact, high_exact = (source - anchor) * gain - 2, (source + 6) * gain
        low, high = inclusive_integer_bounds(low_exact, high_exact)
        require(source < low < y < high, "strict interval margins")
        require(2 * (high_exact - y) > gain and 4 * (y - low_exact) > gain / initial_gain,
                "finite left and right margins")
        windows.append((low, high, y, clock + j))
        for d in (-4, -2, *range(2, threshold, 2)):
            _, their_count = advance(guard_source - d, clock)
            require(their_count < j, "every tested small shift loses a count")
            comparisons += 1
        guard_low, guard_high = inclusive_integer_bounds((guard_source - anchor) * gain - 2,
                                                         (guard_source + 6) * gain)
        for d in (-2**clock, 2**clock, -3 * 2**clock, 3 * 2**clock):
            answer, their_count = advance(guard_source - d, clock)
            require(their_count == j and not guard_low <= answer <= guard_high,
                    "wide matched-slope gap")
            matched_comparisons += 1

    windows.sort()
    require(all(left[1] < right[0] for left, right in pairwise(windows)), "disjoint windows")
    require(tail_peak < windows[0][0], "actual terminal tail below the windows")
    allowed = {y for _, _, y, _ in windows}
    low_point = advance(source, joined + boost + descent)[0]
    shared_states, _ = exact_observed(low_point, (1,) * ascent)
    require(shared_states[0] < windows[0][0] and shared_states[-1] > windows[-1][1],
            "complete ascending crossing")
    for lower, upper, _, _ in windows:
        require(any(left < lower and right > upper for left, right in pairwise(shared_states)),
                "actual consecutive odd crossing skips every target")

    expected = extended + tail_exponent + count + 1 + tail_clock
    for d in (0,) + gaps:
        original = source - d
        require(advance(original, extended) == advance(source, extended),
                "exact shared high phase")
        require(10 * expected <= 11 * (original.bit_length() - 1),
                "near-optimal convergence clock")
        ordinary_replay(original, expected, windows, allowed if d == 0 else set())
    odd_targets = sum(odd_count_between(low, high) for low, high, _, _ in windows)
    return {
        "K": k,
        "r": run,
        "input_pool": 1 + len(gaps),
        "named_intervals": len(windows),
        "odd_target_candidates": odd_targets,
        "neighbor_target_exclusions": odd_targets * len(gaps),
        "source_bits": source.bit_length(),
        "first_one_clock": expected,
        "coalescence_shortcut_clock": joined,
        "shared_initial_lift_bits": boost,
        "shared_descent_bits": descent,
        "shared_ascent_bits": ascent,
        "actual_small_shift_count_comparisons": comparisons,
        "actual_matched_slope_large_shift_comparisons": matched_comparisons,
    }


if __name__ == "__main__":
    print(json.dumps([check_case(*args) for args in ((0, 4, 11), (1, 8, 14), (2, 8, 16))],
                     sort_keys=True, indent=2))
