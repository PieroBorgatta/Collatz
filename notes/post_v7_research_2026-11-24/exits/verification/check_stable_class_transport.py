"""Finite integer replays for conditional periods and rare exact-clock labels."""

from functools import lru_cache
from itertools import product
import json


def require(condition, details):
    if not condition:
        raise ArithmeticError(details)


@lru_cache(maxsize=None)
def shortcut_clock(n, ticks):
    count = 0
    for _ in range(ticks):
        if n % 2:
            count += 1
            n = (3 * n + 1) // 2
        else:
            n //= 2
    return n, count


def cap_ordinary(n, deadline):
    for clock in range(deadline + 1):
        if n == 1:
            return clock
        n = 3 * n + 1 if n % 2 else n // 2
    return None


@lru_cache(maxsize=None)
def full_ordinary(n):
    clock = cap_ordinary(n, 2048)
    require(clock is not None, ("finite control did not reach one", n))
    return clock


def conditional_period_checks():
    checked = counted = 0
    X, horizon = 2**11, 8
    for p, Q in product((0, 1, 3, 5), (1, 3, 9, 27)):
        modulus = 2**p * Q
        for residue in sorted({0, 1 % modulus, (modulus - 1) % modulus}):
            initial = X + (residue - X) % modulus
            last = 2 * X - (2 * X - initial) % modulus
            glide = 2**horizon * Q
            for q in range(initial, last, modulus):
                require(q % modulus == residue, "prescribed anchor")
                left = shortcut_clock(q, horizon)
                next_left = shortcut_clock(q + glide, horizon)
                require(next_left == (left[0] + 3**left[1] * Q, left[1]),
                        "exact conditional lift")
                for d in range(modulus):
                    u = q + d
                    right = shortcut_clock(u, horizon)
                    next_right = shortcut_clock(u + glide, horizon)
                    require((left == right) == (next_left == next_right),
                            "counted absorption unchanged under mixed-modulus lift")
                    checked += 1
                    if left == right:
                        require(full_ordinary(q) == full_ordinary(u),
                                "raw clock label is preserved")
                        counted += 1
    return checked, counted


def clock_shift_checks():
    checks = 0
    for p, Q, lift in product((1, 2, 3, 6, 9, 12), (1, 3, 7), range(17)):
        source = 2**18 + 17 * lift + 1
        endpoint, odds = shortcut_clock(source, p)
        require(source // 2**p > 1, "the prefix cannot first reach one")
        require(full_ordinary(source) == p + odds + full_ordinary(endpoint),
                "exact raw clock decomposition")
        modulus = 2**p * Q
        next_endpoint, next_odds = shortcut_clock(source + modulus, p)
        require((next_endpoint, next_odds) == (endpoint + 3**odds * Q, odds),
                "image is exactly one odd-modulus progression")
        checks += 1
    return checks


def rare_bands():
    reports = []
    for A in (4, 8, 14, 20):
        X = (2**A - 1) // 3
        universe = range(X, 2 * X, 2)
        fast = [n for n in universe if cap_ordinary(n, A + 1) is not None]
        require(fast == [X], ("unique fast odd source", A))
        require(X % 4 == 1, "fixed support modulo four")
        require(sum(n % 4 == 1 for n in universe) == (X + 3) // 4
                and len(universe) == (X + 1) // 2, "exact class denominators")
        reports.append([A, X, len(universe), len(fast)])
    for A in (20, 38, 56, 74):
        X = (2**A - 1) // 3
        odd_parent = (4 * X - 1) // 3
        require(X % 9 == 1 and (X % 2, odd_parent % 6) == (1, 1), "high odd units")
        require(full_ordinary(X) == A + 1 and full_ordinary(odd_parent) == A + 4,
                "scheduled flag changes across an exact odd iteration")
    return reports


if __name__ == "__main__":
    pairs, matched = conditional_period_checks()
    print(json.dumps({
        "mixed_modulus_comparisons": pairs,
        "equal_raw_clock_absorptions": matched,
        "prescribed_prefix_clock_checks": clock_shift_checks(),
        "rare_bands_A_X_odd_population_fast": rare_bands(),
    }, indent=2, sort_keys=True))
