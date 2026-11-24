"""Exact ternary residue sums for the monotone backward charge model."""

from argparse import ArgumentParser
from collections import Counter, defaultdict
from fractions import Fraction
from math import log
import json


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def inverse_words(horizon, dilation):
    """Yield band-capable words ending at odd unit candidates."""
    stack = [(0, 0, 0, 0)]
    while stack:
        length, word, odds, offset = stack.pop()
        if length:
            first_departure_odd = word >> (length - 1)
            gain = Fraction(3**odds, 2**length)
            lower, upper = max(Fraction(1), gain), min(dilation, dilation * gain)
            if first_departure_odd and lower < upper:
                unit_modulus = 3 ** (odds + 1)
                inverse = pow(2**length, -1, unit_modulus)
                bad = inverse * offset % unit_modulus
                step = unit_modulus // 3
                classes = ((bad + step) % unit_modulus, (bad + 2 * step) % unit_modulus)
                yield length, word, odds, lower, upper, unit_modulus, classes
        if length < horizon:
            stack.append((length + 1, word, odds, 2 * offset))
            stack.append((length + 1, word | (1 << length), odds + 1, 2 * offset + 3**odds))


def eligible_charges(words, horizon, dilation):
    """Integrate the charge by returning integer coefficients of log ratios."""
    bounds = sorted({Fraction(1), dilation, *(x for row in words for x in row[3:5])})
    base = 1 << horizon
    weight = {(d, mask): 3**m << (horizon - d) for d, mask, m, *_ in words}
    for lower, upper in zip(bounds, bounds[1:]):
        present = {(d, mask) for d, mask, _, a, b, *_ in words if a <= lower and upper <= b}
        subtotal = defaultdict(int)
        for length, word in sorted(present, reverse=True):
            value = max(weight[length, word], subtotal[length, word])
            parent = length - 1
            while parent and (parent, word & ((1 << parent) - 1)) not in present:
                parent -= 1
            subtotal[parent, word & ((1 << parent) - 1)] += value
        yield lower, upper, max(0, base - subtotal[0, 0])


def exact_log_interval(ratio, terms=24):
    """Rational enclosure using the atanh expansion."""
    t = (ratio - 1) / (ratio + 1)
    value = 2 * sum((t ** (2 * j + 1) / (2 * j + 1) for j in range(terms)), Fraction(0))
    error = 2 * t ** (2 * terms + 1) / ((2 * terms + 1) * (1 - t * t))
    return value, value + error


def direct_inverse_charge(root, low, high, horizon):
    """Independent exact integral ordinary inverse construction."""
    def visit(v, left):
        if left:
            reverse = (2 * v,)
            if (2 * v - 1) % 3 == 0 and (2 * v - 1) // 3 > 0:
                reverse += ((2 * v - 1) // 3,)
            proper = sum(
                (Fraction(3 if child % 2 else 1, 2) * visit(child, left - 1)
                 for child in reverse), Fraction(0)
            )
        else:
            proper = Fraction(0)
        return max(proper, Fraction(int(v % 2 == 1 and v % 3 != 0 and low <= v < high)))

    proper = Fraction(1, 2) * visit(2 * root, horizon - 1)
    if (2 * root - 1) % 3 == 0:
        proper += Fraction(3, 2) * visit((2 * root - 1) // 3, horizon - 1)
    return max(Fraction(0), 1 - proper)


def evaluate(horizon, dilation, audit=False):
    words = list(inverse_words(horizon, dilation))
    modulus = max((word[-2] for word in words), default=3)
    atlas = [[] for _ in range(modulus)]
    for row in words:
        word_modulus, classes = row[-2:]
        for residue in classes:
            for root in range(residue, modulus, word_modulus):
                if root % 3:
                    atlas[root].append(row)

    expressions = Counter()
    checks = 0
    for residue, back in enumerate(atlas):
        if residue % 3 == 0:
            continue
        for lower, upper, charge in eligible_charges(back, horizon, dilation):
            if charge:
                expressions[upper / lower] += charge
            if audit:
                z = (lower + upper) / 2
                root = residue + modulus * (10**12 + (residue % 2 == 0))
                low = Fraction(root, z)
                checked = direct_inverse_charge(root, low, dilation * low, horizon)
                require(checked == Fraction(charge, 1 << horizon),
                        ("word/direct charge mismatch", horizon, residue, z, checked, charge))
                checks += 1

    scale = 2 * modulus * (1 << horizon)
    lo = hi = Fraction(0)
    approximate = 0.0
    for ratio, numerator in expressions.items():
        lower, upper = exact_log_interval(ratio)
        lo += numerator * lower / scale
        hi += numerator * upper / scale
        approximate += numerator * log(float(ratio)) / scale
    precision = 10**12
    return {
        "horizon": horizon,
        "dilation": str(dilation),
        "ternary_modulus": modulus,
        "band_capable_words": len(words),
        "word_residue_incidences": sum(map(len, atlas)),
        "direct_checks": checks,
        "log_coefficients": [[str(ratio), str(Fraction(n, scale))]
                             for ratio, n in sorted(expressions.items())],
        "lower_numerator": (lo * precision).__floor__(),
        "upper_numerator": (hi * precision).__ceil__(),
        "denominator": precision,
        "decimal": approximate,
    }


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("horizons", type=int, nargs="+")
    parser.add_argument("--dilation", type=Fraction, default=Fraction(2))
    parser.add_argument("--audit-through", type=int, default=5)
    args = parser.parse_args()
    require(args.dilation > 1, "dilation must exceed one")
    require(all(j > 0 for j in args.horizons), "positive horizons only")
    results = [evaluate(j, args.dilation, audit=j <= args.audit_through)
               for j in sorted(set(args.horizons))]
    for previous, current in zip(results, results[1:]):
        require(current["upper_numerator"] <= previous["lower_numerator"] + 1, "monotone upper")
    print(json.dumps(results, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
