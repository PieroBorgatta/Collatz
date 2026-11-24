"""Exact upward ladder-height enclosure for the geometric Syracuse model."""

from argparse import ArgumentParser
from fractions import Fraction
import json

from backward_charge_model import exact_log_interval, require


def ladder_hits(horizon):
    largest_degree = (3**horizon).bit_length() - 1
    waiting = [1] + [0] * largest_degree
    first_ascents = []
    for depth in range(1, horizon + 1):
        power_three = 3**depth
        crossing = power_three.bit_length() - 1
        weight = 0
        next_waiting = [0] * len(waiting)
        count = 0
        for exponent in range(1, largest_degree + 1):
            count += waiting[exponent - 1]
            if exponent <= crossing:
                require(exponent == crossing or count == 0, ("wrong upward crossing", depth, exponent))
                weight += count
            else:
                next_waiting[exponent] = count
        first_ascents.append((depth, crossing, weight))
        waiting = next_waiting
    return first_ascents


def independently_enumerated_hits(horizon):
    max_degree = (3**horizon).bit_length() - 1
    counts = [0] * (horizon + 1)

    def explore(depth, total, value):
        if depth > horizon:
            return
        for exponent in range(1, max_degree - total + 1):
            product = value * Fraction(3, 2**exponent)
            if product > 1:
                counts[depth] += 1
            else:
                explore(depth + 1, total + exponent, product)

    explore(1, 0, Fraction(1))
    return counts[1:]


def compute(horizon):
    probability = numerator = lower_mean = upper_mean = Fraction(0)
    log_scale = 10**24
    for depth, exponent, count in ladder_hits(horizon):
        if not count:
            continue
        p = Fraction(count * 3**depth, 4**exponent)
        ratio = Fraction(3**depth, 2**exponent)
        require(1 < ratio <= Fraction(3, 2), ("overshoot outside range", depth, ratio))
        probability += p
        numerator += p * (1 - 1 / ratio)
        low, high = exact_log_interval(ratio)
        lower_mean += p * Fraction((log_scale * low).__floor__(), log_scale)
        upper_mean += p * Fraction((log_scale * high).__ceil__(), log_scale)
    remainder = 1 - probability
    require(0 <= remainder <= Fraction(19, 20)**horizon, "tilted survival tail")
    _, max_height = exact_log_interval(Fraction(3, 2))
    upper_mean += remainder * max_height
    lower = numerator / upper_mean
    upper = (numerator + remainder / 3) / lower_mean
    scale = 10**12
    return {"odd_horizon": horizon, "denominator": scale,
            "tilted_missing_probability_upper_numerator": (scale * remainder).__ceil__(),
            "mean_ladder_height_lower_numerator": (scale * lower_mean).__floor__(),
            "mean_ladder_height_upper_numerator": (scale * upper_mean).__ceil__(),
            "Cramer_constant_lower_numerator": (scale * lower).__floor__(),
            "Cramer_constant_upper_numerator": (scale * upper).__ceil__()}


def descending_hits(horizon):
    waiting = [1]
    first_descents = []
    for depth in range(1, horizon + 1):
        cutoff = (3**depth).bit_length()
        first_descents.append((depth, cutoff, Fraction(sum(waiting), 2**(cutoff - 1))))
        next_waiting = [0] * cutoff
        count = 0
        for exponent in range(1, cutoff):
            if exponent <= len(waiting):
                count += waiting[exponent - 1]
            next_waiting[exponent] = count
        waiting = next_waiting
    return first_descents


def independently_enumerated_descents(horizon):
    probabilities = [Fraction(0)] * (horizon + 1)

    def explore(depth, total, power):
        if depth > horizon:
            return
        exponent = 1
        gain = power * Fraction(3, 2)
        while gain >= 1:
            explore(depth + 1, total + exponent, gain)
            exponent += 1
            gain /= 2
        probabilities[depth] += Fraction(1, 2**(total + exponent - 1))

    explore(1, 0, Fraction(1))
    return probabilities[1:]


def descending_constant(horizon):
    probability = numerator = Fraction(0)
    lower_mean, upper_mean = exact_log_interval(Fraction(2))
    log_scale = 10**24
    for depth, exponent, p in descending_hits(horizon):
        ratio = Fraction(2**exponent, 3**depth)
        require(1 < ratio <= 2, ("descending residue outside range", depth, ratio))
        probability += p
        numerator += p * (1 - Fraction(2, 3) / ratio)
        low, high = exact_log_interval(ratio)
        lower_mean += p * Fraction((log_scale * low).__floor__(), log_scale)
        upper_mean += p * Fraction((log_scale * high).__ceil__(), log_scale)
    remainder = 1 - probability
    require(0 <= remainder <= Fraction(19, 20)**horizon, "descending survival tail")
    _, log_two_upper = exact_log_interval(Fraction(2))
    upper_mean += remainder * log_two_upper
    lower = (numerator + remainder / 3) / upper_mean
    upper = (numerator + 2 * remainder / 3) / lower_mean
    scale = 10**12
    return {"odd_horizon": horizon, "denominator": scale,
            "fair_missing_probability_upper_numerator": (scale * remainder).__ceil__(),
            "mean_ladder_height_lower_numerator": (scale * lower_mean).__floor__(),
            "mean_ladder_height_upper_numerator": (scale * upper_mean).__ceil__(),
            "descending_overshoot_transform_lower_numerator": (scale * lower).__floor__(),
            "descending_overshoot_transform_upper_numerator": (scale * upper).__ceil__()}


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--horizons", type=int, nargs="+", default=[32, 64, 128, 256, 384])
    args = parser.parse_args()
    require(all(1 <= h <= 2048 for h in args.horizons), "checked ladder horizon at most 2048")
    for horizon in range(1, 11):
        expected = independently_enumerated_hits(horizon)
        require([count for _, _, count in ladder_hits(horizon)] == expected,
                ("independent prefix enumeration mismatch", horizon))
        require([p for _, _, p in descending_hits(horizon)] == independently_enumerated_descents(horizon),
                ("independent descending enumeration mismatch", horizon))
    horizons = sorted(set(args.horizons))
    print(json.dumps({"independent_max_horizon": 10,
                      "ascending_enclosures": [compute(h) for h in horizons],
                      "descending_enclosures": [descending_constant(h) for h in horizons]},
                     indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
