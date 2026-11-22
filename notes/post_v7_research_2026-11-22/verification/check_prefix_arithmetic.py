"""Finite exact checks for the source prefix and quadratic row notes."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import comb


def require(condition, witness):
    if not condition:
        raise ArithmeticError(witness)


def shortcut_prefix(source, length):
    prefix = []
    for _ in range(length):
        odd = source % 2
        prefix.append(odd)
        source = (3 * source + 1) // 2 if odd else source // 2
    return tuple(prefix), source


def odd_step(source):
    even = 3 * source + 1
    exponent = (even & -even).bit_length() - 1
    return even >> exponent, exponent


def check_bands():
    starts = 0
    for length in range(13):
        bound = 1 << length
        histogram = Counter()
        for source in range(bound, 2 * bound):
            prefix, target = shortcut_prefix(source, length)
            shifted_prefix, shifted_target = shortcut_prefix(source + bound, length)
            multiplier = 3 ** sum(prefix)
            require(prefix == shifted_prefix and shifted_target - target == multiplier,
                    ("affine lift", source, length))
            histogram[prefix] += 1
            starts += 1
        require(len(histogram) == bound and set(histogram.values()) == {1},
                ("aligned band", length))
        for short in range(length):
            short_histogram = Counter()
            for prefix in histogram:
                short_histogram[prefix[:short]] += 1
            require(len(short_histogram) == 1 << short
                    and set(short_histogram.values()) == {1 << (length - short)},
                    ("shorter prefix", length, short))
    return starts


def compositions(total):
    if total == 0:
        yield ()
        return
    for first in range(1, total + 1):
        for rest in compositions(total - first):
            yield (first, *rest)


def numerator(word):
    constant = 0
    prefix_total = 0
    for exponent in word:
        constant = 3 * constant + (1 << prefix_total)
        prefix_total += exponent
    return constant


def check_numerators():
    words = 0
    for total in range(1, 17):
        profiles = defaultdict(set)
        residues = defaultdict(lambda: defaultdict(list))
        for word in compositions(total):
            depth = len(word)
            constant = numerator(word)
            require(constant not in profiles[depth], ("profile injectivity", word))
            profiles[depth].add(constant)
            modulus = 3 ** depth
            target = constant * pow(2 ** total, -1, modulus) % modulus
            residues[depth][target].append(constant)
            words += 1
        for depth, row in residues.items():
            modulus = 3 ** depth
            energy = 0
            for constants in row.values():
                multiplicity = len(constants)
                energy += multiplicity ** 2
                require(multiplicity ** 2 <= multiplicity + 2 * sum(
                    constant // modulus for constant in constants),
                    ("residue spacing", depth, total, constants))
            require(Fraction(modulus * energy, 4 ** total) <= Fraction(5, 2),
                    ("fixed-total energy", depth, total))
    return words


def convolve(left, right):
    limit = len(left) - 1
    return [sum(left[i] * right[total - i] for i in range(total + 1))
            for total in range(limit + 1)]


def check_mixed_coefficients():
    limit = 36
    p = [Fraction(0)] + [Fraction(1, 2 ** e) for e in range(1, limit + 1)]
    g = [Fraction(0)] + [Fraction(3, 4 ** e) for e in range(1, limit + 1)]
    p_laws = [[Fraction(1)] + [Fraction(0)] * limit]
    g_laws = [p_laws[0]]
    for _ in range(12):
        p_laws.append(convolve(p_laws[-1], p))
        g_laws.append(convolve(g_laws[-1], g))
    checked = 0
    for depth in range(1, 13):
        terms = [convolve(g_laws[i], p_laws[depth - i])
                 for i in range(1, depth + 1)]
        difference_cdf = Fraction(0)
        for total in range(limit + 1):
            difference = g_laws[depth][total] - p_laws[depth][total]
            difference_cdf += difference
            direct = sum(term[total] for term in terms)
            require(direct == Fraction(3, 2) * (difference + difference_cdf),
                    ("mixed coefficient", depth, total))
            require(g_laws[depth][total] + Fraction(2, 3) * direct <= Fraction(5, 2),
                    ("mixed bound", depth, total))
            checked += 1
    return checked


def check_tagged_codes():
    for alphabet in range(1, 5):
        for length in range(7):
            counts = Counter(sum(tag != 0 for tag in word)
                             for word in product(range(alphabet + 1), repeat=length))
            weight = Fraction(1, 4 * alphabet)
            require(sum(count * weight ** starts for starts, count in counts.items())
                    == Fraction(5, 4) ** length, ("tag weight", alphabet, length))
            for starts, count in counts.items():
                require(count == comb(length, starts) * alphabet ** starts,
                        ("tag count", alphabet, length, starts))
    ratio = Fraction(5, 8)
    for length in range(501):
        margin = length // 2
        require(Fraction(2 ** margin) * ratio ** length <= 1,
                ("fraction cap", length))
    require((1 + ratio) / (1 - 2 * ratio ** 2) == Fraction(52, 7),
            "exact paired-band sum")


def check_guarded_arrivals():
    arrivals = 0
    max_depth = 8
    for seed in (7, 31, 97, 871):
        seen = {seed}
        parent = seed
        for _ in range(12):
            target, _ = odd_step(parent)
            if target in seen:
                break
            seen.add(target)
            frontier = {target: ()}
            for depth in range(1, max_depth + 1):
                following = {}
                for y, word in frontier.items():
                    for exponent in range(3, 9):
                        source, remainder = divmod((y << exponent) - 1, 3)
                        if remainder or source % 3 == 0 or depth == 1 and source == parent:
                            continue
                        require(source not in following and source > y and source % 2 == 1,
                                ("growing branch", target, word, source))
                        following[source] = (exponent, *word)
                require(len(following) >= 2 ** (depth - 1), ("branch count", target, depth))
                for source, word in following.items():
                    current = source
                    for exponent in word:
                        require(current != target and current % 3 != 0,
                                ("first visit or unit", target, source, word))
                        next_state, actual = odd_step(current)
                        require(actual == exponent, ("exact odd exponent", current, word))
                        last_parent, current = current, next_state
                    require(current == target and last_parent != parent,
                            ("terminal guard", target, source, word))
                    bits = tuple(bit for exponent in word for bit in (1,) + (0,) * (exponent - 1))
                    require(shortcut_prefix(source, len(bits) + 1)[0] == (*bits, 1),
                            ("terminal bit", target, source, word))
                    size, target_size = source.bit_length() - 1, target.bit_length() - 1
                    if 3 ** depth > 1 << target_size:
                        require(size <= len(bits), ("deep full clock", target, source, word))
                    arrivals += 1
                frontier = following
            parent = target
    return arrivals


def main():
    print(f"Aligned positive source-band lifts: {check_bands()}")
    print(f"Positive compositions through total 16: {check_numerators()}")
    print(f"Mixed probability generating function coefficients: {check_mixed_coefficients()}")
    check_tagged_codes()
    print("Tagged-code weights and 52/7 paired-band sum: passed")
    print(f"Realized guarded inverse-tree arrivals across supplied segments: {check_guarded_arrivals()}")


if __name__ == "__main__":
    main()
