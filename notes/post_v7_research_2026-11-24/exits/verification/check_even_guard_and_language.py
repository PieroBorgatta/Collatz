"""Exact finite replays of bounded-even guards, language witnesses and peak counts."""

from fractions import Fraction
from itertools import product
import json
from pathlib import Path
from runpy import run_path

support = run_path(str(Path(__file__).with_name("check_terminal_and_late_returns.py")))
require = support["require"]
advance = support["advance"]
shortcut = support["shortcut"]
exact_cylinder = support["exact_cylinder"]
exact_observed = support["exact_observed"]
choose_local_return = support["choose_local_return"]


def signed_until(value, wanted_evens):
    clock = evens = 0
    while evens < wanted_evens and value != -1:
        require(clock < 4096, "finite signed cutoff")
        odd = value.numerator % 2
        evens += 1 - odd
        value = (3 * value + 1) / 2 if odd else value / 2
        clock += 1
    return clock, evens


def fixed_budget_paths(k, budget):
    threshold = 2 ** (k + budget + 9)
    anchor = -5 + 4 * Fraction(8, 9)**k
    shifts = (-4, -2, *range(2, threshold, 2))
    n = max(signed_until(anchor - d, k + budget + 9)[0] for d in shifts) - 3 * k - 1
    n = max(13, n)
    while Fraction(9, 8)**k * Fraction(3, 2)**(n + 1) <= 2 ** (budget + 8):
        n += 1
    r = 11
    for m in range(2, budget + 9):
        t, count = signed_until(-1 - Fraction(255, 3**m), budget + 9 - m)
        require(count == budget + 9 - m, ("residual never reached -1", m, budget))
        r = max(r, t - 8)
    tails = ((1,) * 14, (1,) * 3 + (budget + 1,) + (1,) * 7,
             (2,) * budget, (1, 2, 1, 2) * (budget // 2))
    small_shifts = (-4, -2, *range(2, min(threshold, 65), 2))
    interior_comparisons = large_matches = 0
    for suffix in tails:
        word = (1, 2) * k + (1,) * n + (9,) + (1,) * r + suffix
        residue, precision = exact_cylinder(word)
        b = residue + 17 * 2**precision
        observed, clocks = exact_observed(b, word)
        require(min(observed[1:]) > b, ("exact non-descent", k, budget))
        for j in range(2 * k + n + 1 + r, len(word) + 1):
            t = clocks[j]
            for d in small_shifts:
                _, odds = advance(b - d, t)
                require(odds < j, ("strict small-shift deficit", k, budget, d, t))
                interior_comparisons += 1
            for d in (-2**precision, 2**precision, -3 * 2**precision, 3 * 2**precision):
                relative, odds = advance(b - d, t)
                require(odds == j and relative not in (observed[j], observed[j] - 2),
                        ("exact intercept guard with equal slopes", k, budget, d, t))
                large_matches += 1
    return [k, budget, n, r, len(shifts), interior_comparisons, large_matches]


def departure_word(exponents):
    return "".join("1" + "0" * (e - 1) for e in exponents)


def odd_exponents(bits):
    indices = [n for n, bit in enumerate(bits) if bit == "1"] + [len(bits)]
    require(indices[0] == 0, "the replay starts odd")
    return tuple(y - x for x, y in zip(indices[:-1], indices[1:], strict=True))


def language_witnesses():
    output = []
    for r, endpoint_shift in product((11, 18, 24, 33, 49, 62), (-2, 0)):
        local_word, _ = choose_local_return(r)
        if endpoint_shift == 0:
            local_word += (1, 1, 1, 8, 1)
        local_bits = departure_word(local_word)
        require(local_bits.startswith("1" * r), "long observed run")
        suffix = local_bits[r:]
        n = 13
        while Fraction(3, 2)**(n + 1) <= 2 ** (len(local_bits) + 8):
            n += 1
        opening = departure_word((1,) * n + (9,))
        original = opening + local_bits
        word = odd_exponents(original)
        residue, precision = exact_cylinder(word)
        for lift in (5, 11):
            b = residue + lift * 2**precision
            observed, times = exact_observed(b, word)
            second, count = advance(b - 2, times[-1])
            require(min(observed[1:]) > b, "witness is non-descending")
            require(second == observed[-1] + endpoint_shift and count == len(word),
                    "whole-cylinder counted acceptance")

        bigger = 3 * (len(suffix) + 4) + r
        stretched = odd_exponents(opening + "1" * bigger + suffix)
        residue, precision = exact_cylinder(stretched)
        b = residue + 7 * 2**precision
        total = len(opening) + bigger
        _, companion_count = advance(b - 2, total)
        deficit = n + 1 + bigger - companion_count
        require(deficit > len(suffix), "same suffix cannot pay the enlarged deficit")
        _, companion_finish = advance(b - 2, sum(stretched))
        require(companion_finish != len(stretched), "replay rejects the stretched word")
        output.append([r, endpoint_shift, len(suffix), bigger, deficit])
    return output


def peak_gain(source, clock):
    current = source
    gain = peak = Fraction(1)
    for _ in range(clock):
        odd = current % 2
        gain *= Fraction(3 if odd else 1, 2)
        peak = max(peak, gain)
        current = shortcut(current)
    return gain, peak


def peak_period_census():
    windows = conditional_words = 0
    for h in range(2, 10):
        radius = 2 ** (h - 1)
        modulus = 2**h
        for r in (1, 7, 31, modulus - 1):
            b = r + 100 * modulus
            pool = tuple(range(b - radius, b + radius + 1, 2))
            high = next(a for a in pool if a % modulus == modulus - 1)
            value, odd_count = advance(high, h)
            require(odd_count == h and value == Fraction(3, 2)**h * (high + 1) - 1,
                    "unavoidable ordinary all-odd peak")
            total_gain = sum(peak_gain(a, h)[0] for a in pool)
            require(total_gain <= 3 * len(pool), "odd-period sum of gains")
            bad_samples = 0
            for extension in range(2**5):
                lifted = tuple(a + extension * modulus for a in pool)
                bad_samples += any(peak_gain(a, h + 5)[1] >= 2 * len(pool) for a in lifted)
                conditional_words += 1
            require(Fraction(bad_samples, 2**5) <= total_gain / (2 * len(pool)),
                    "finite all-source maximal probability")
            windows += 1
    return windows, conditional_words


if __name__ == "__main__":
    windows, peak_words = peak_period_census()
    print(json.dumps({
        "fixed_budgets_K_H_n_r_signed_reserved_small_comparisons_large_matches":
            [fixed_budget_paths(*args) for args in product((0, 1), (0, 1, 3, 5))],
        "language_witnesses_r_shift_suffix_clock_enlarged_r_deficit": language_witnesses(),
        "peak_windows": windows,
        "peak_conditional_words": peak_words,
    }, sort_keys=True, indent=2))
