"""Replay the finite backward-charge curvature representation exactly."""

from collections import Counter
from fractions import Fraction
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "verification"))
from backward_charge_model import eligible_charges, evaluate, inverse_words, require


def gain(word):
    length, _, odd_count, *_ = word
    return Fraction(3**odd_count, 2**length)


def local_charge(right_words, horizon):
    # Put every candidate in the sole integration cell to reuse the tree DP.
    first, last = Fraction(1), Fraction(2)
    unrestricted = [word[:3] + (first, last) + word[5:] for word in right_words]
    cells = list(eligible_charges(unrestricted, horizon, last))
    require(len(cells) == 1, "local charge must have one cell")
    return cells[0][2]


def atomic_curvature(horizon, width):
    words = list(inverse_words(horizon, width))
    modulus = max((word[-2] for word in words), default=3)
    atlas = [[] for _ in range(modulus)]
    for word in words:
        word_modulus, classes = word[-2:]
        for residue in classes:
            for root in range(residue, modulus, word_modulus):
                if root % 3:
                    atlas[root].append(word)

    curvature = Counter()
    base = 1 << horizon
    for residue, candidates in enumerate(atlas):
        if residue % 3 == 0:
            continue
        nearest_left = min((gain(word) for word in candidates if gain(word) > 1),
                           default=None)
        if nearest_left is not None:
            curvature[nearest_left] -= base
        by_multiplier = {}
        for word in candidates:
            if gain(word) < 1:
                by_multiplier.setdefault(1 / gain(word), []).append(word)
        active = []
        previous = base
        for multiplier, new_words in sorted(by_multiplier.items()):
            active.extend(new_words)
            current = local_charge(active, horizon)
            require(current <= previous, "right charge must decrease")
            drop = previous - current
            curvature[multiplier] -= drop
            if nearest_left is not None and multiplier * nearest_left < width:
                curvature[multiplier * nearest_left] += drop
            previous = current

    scale = 2 * modulus * base
    return {
        ratio: Fraction(value, scale)
        for ratio, value in curvature.items()
        if value and 1 < ratio < width
    }


def add_log(coefficients, ratio, weight):
    for integer, sign in ((ratio.numerator, 1), (ratio.denominator, -1)):
        prime = 2
        while prime * prime <= integer:
            while integer % prime == 0:
                coefficients[prime] += sign * weight
                integer //= prime
            prime += 1
        if integer > 1:
            coefficients[integer] += sign * weight


def compare(horizon, curvature, dilation):
    from_atoms = Counter()
    add_log(from_atoms, dilation, Fraction(1, 3))
    for threshold, weight in curvature.items():
        if threshold < dilation:
            add_log(from_atoms, dilation / threshold, weight)

    direct = Counter()
    for ratio, weight in evaluate(horizon, dilation)["log_coefficients"]:
        add_log(direct, Fraction(ratio), Fraction(weight))
    require(from_atoms == direct, ("atomic/direct exact mismatch", horizon, dilation))


def main():
    dilations = [Fraction(10, 9), Fraction(4, 3), Fraction(3, 2),
                 Fraction(7, 4), Fraction(2), Fraction(9, 4), Fraction(3),
                 Fraction(7, 2), Fraction(4)]
    report = []
    for horizon in (4, 6, 8, 10):
        curvature = atomic_curvature(horizon, Fraction(4))
        for dilation in dilations:
            compare(horizon, curvature, dilation)
        variation = sum(map(abs, curvature.values()))
        require(variation <= 1, "finite full-ring variation bound")
        require(curvature.get(Fraction(2), 0) >= 0, "nonnegative octave atom")
        report.append({
            "shortcut_horizon": horizon,
            "exact_comparisons": len(dilations),
            "atoms_on_log_width_0_to_log_4": len(curvature),
            "variation": str(variation),
            "atom_at_log_2": str(curvature.get(Fraction(2), Fraction(0))),
        })
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
