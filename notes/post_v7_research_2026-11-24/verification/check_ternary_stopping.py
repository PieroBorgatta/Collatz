"""Exact finite-band saturation with a finite-depth ternary stopping cylinder."""

from argparse import ArgumentParser
from fractions import Fraction
from itertools import product
import json

from backward_charge_model import exact_log_interval, require
from check_two_digit_stopping import advance as advance_two_digits
from check_two_digit_stopping import terminal_exponent, threshold
from stationary_ternary_floor import stationary_row


def unrestricted_extensions(current, cap):
    """One arbitrary positive exponent, with a bound on its endpoint."""
    result = [0] * (cap + 1)
    accumulator = 0
    for target in range(1, cap + 1):
        if target <= len(current):
            accumulator += current[target - 1]
        result[target] = accumulator
    return result


def first_gate_step(counts, eligible_minimum, cap, digits, residue):
    modulus = 3**digits
    next_modulus = modulus // 3
    accumulator = [0] * modulus
    control = pow(2, -eligible_minimum, modulus)
    inverse_two = pow(2, -1, modulus)
    result = [[0] * next_modulus for _ in range(cap + 1)]
    for target in range(eligible_minimum + 1, cap + 1):
        source = target - 1
        if source < len(counts):
            accumulator[residue * control % modulus] += counts[source]
        control = control * inverse_two % modulus
        base, rem = divmod(control, 3)
        row = result[target]
        for w in range(next_modulus):
            row[w] = accumulator[rem + 3 * ((w + base) % next_modulus)]
    return result


def subsequent_gate_step(current, min_degree, cap):
    modulus = len(current[0])
    next_modulus = modulus // 3
    accumulator = [0] * modulus
    inverse_two = pow(2, -1, modulus)
    control = pow(2, -min_degree, modulus)
    result = [[0] * next_modulus for _ in range(cap + 1)]
    for target in range(min_degree + 1, cap + 1):
        if target <= len(current):
            for w, count in enumerate(current[target - 1]):
                accumulator[w] += count
        control = control * inverse_two % modulus
        base, rem = divmod(control, 3)
        row = result[target]
        for w in range(next_modulus):
            row[w] = accumulator[rem + 3 * ((w + base) % next_modulus)]
    return result


def advance(n, cap_exponent, counts, digits, residue):
    minimum = threshold(n)
    caps = [terminal_exponent(n + j, cap_exponent) for j in range(1, digits + 1)]
    all_counts = counts
    possible = first_gate_step(counts, minimum, caps[0], digits, residue)
    for substep, cap in enumerate(caps, start=1):
        all_counts = unrestricted_extensions(all_counts, cap)
        if substep > 1:
            possible = subsequent_gate_step(possible, minimum + substep - 1, cap)
    result = [original - success[0] for original, success in zip(all_counts, possible)]
    require(all(c >= 0 for c in result), ("negative survivors", n, cap_exponent, digits, residue))
    return result


def direct_advance(n, cap_exponent, counts, digits, residue):
    modulus = 3**digits
    inv_two = pow(2, -1, modulus)
    caps = [terminal_exponent(n + j, cap_exponent) for j in range(1, digits + 1)]
    result = [0] * (caps[-1] + 1)

    def recurse(d, total, depth, ternary_sum, start, count):
        if depth == digits:
            if start < threshold(n) or ternary_sum != residue:
                result[d] += count
            return
        for exponent in range(d + 1, caps[depth] + 1):
            relative_total = total + exponent - d
            value = ternary_sum + 3**depth * pow(inv_two, relative_total, modulus)
            recurse(exponent, relative_total, depth + 1, value % modulus, start, count)

    for d, count in enumerate(counts):
        if count:
            recurse(d, 0, 0, 0, d, count)
    return result


def audit():
    probes = 0
    for digits, cap in product(range(1, 5), range(4)):
        for residue in (r for r in range(1, 3**digits) if r % 3):
            counts = [1]
            for n in range(0, 4 * digits, digits):
                next_counts = advance(n, cap, counts, digits, residue)
                require(next_counts == direct_advance(n, cap, counts, digits, residue),
                        ("independent finite word audit", n, cap, digits, residue))
                if digits == 2:
                    require(next_counts == advance_two_digits(n, cap, counts, residue),
                            ("independent two-digit audit", n, cap, digits, residue))
                counts = next_counts
                probes += 1
    return probes


def stopped_probability(digits, residue, atom, cap, horizon):
    counts = [1]
    exponent = terminal_exponent(horizon, cap)
    total = 0
    for n in range(0, horizon + 1, digits):
        total += sum(c << (exponent - d) for d, c in enumerate(counts) if d >= threshold(n))
        if n < horizon:
            counts = advance(n, cap, counts, digits, residue)
    result = atom * Fraction(total, 1 << exponent)
    require(atom <= result <= 1, ("invalid stopped probability", digits, residue, cap, horizon))
    return result


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--digits", type=int, default=3)
    parser.add_argument("--residue", type=int)
    parser.add_argument("--cases", nargs="+", default=["64,240", "128,360", "256,630", "512,1200"])
    parser.add_argument("--root-window", type=int, default=4,
                        help="source root interval ends at this power of two")
    parser.add_argument("--audit-only", action="store_true")
    args = parser.parse_args()
    probes = audit()
    if args.audit_only:
        print(json.dumps({"independent_prefix_probes": probes}))
        return
    require(1 <= args.digits <= 9, "choose between one and nine ternary digits")
    require(1 <= args.root_window <= 64, "choose a positive root window of at most 64 octaves")
    numerators, denominator = [1], 1
    for _ in range(args.digits):
        numerators, denominator = stationary_row(numerators, denominator)
    residue = args.residue
    if residue is None:
        _, residue = min((n, r) for r, n in enumerate(numerators) if r % 3)
    require(0 < residue < len(numerators) and residue % 3, "choose a unit in the modulus")
    atom = Fraction(numerators[residue], denominator)
    require(atom > 0, "the stopping cylinder must have positive mass")
    log_lower, _ = exact_log_interval(Fraction(4, 3))
    scale = 10**12
    for case in args.cases:
        radius, horizon = (int(field) for field in case.split(","))
        require(args.root_window <= radius and 0 <= horizon <= 8192 and horizon % args.digits == 0,
                ("case needs a sufficient radius and a compatible horizon of at most 8192", case))
        probability = stopped_probability(args.digits, residue, atom, radius - args.root_window, horizon)
        root_fraction = 1 - Fraction(1, 2**args.root_window)
        lower = probability * log_lower * root_fraction / (2 * len(numerators) * atom)
        result = {
            "residue": residue, "modulus": len(numerators), "horizon": horizon,
            "independent_prefix_probes": probes, "radius_power_of_two": radius,
            "root_window_power_of_two": args.root_window, "denominator": scale,
            "probability_lower_numerator": (scale * probability).__floor__(),
            "lower_numerator": (scale * lower).__floor__(),
        }
        print(json.dumps(result, sort_keys=True), flush=True)


if __name__ == "__main__":
    main()
