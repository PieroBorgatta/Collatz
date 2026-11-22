"""Replay finite entrance certificates by independent odd and ordinary maps."""

from fractions import Fraction


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def odd_step(n):
    a = 3 * n + 1
    exponent = (a & -a).bit_length() - 1
    return a >> exponent, exponent + 1


def ordinary_step(n):
    return 3 * n + 1 if n % 2 else n // 2


def route_odd(source, target, cutoff, deadline):
    n = source
    clock = depth = 0
    entrance = source if source <= cutoff else None
    entry_depth = 0
    previous = None
    while n != target:
        following, cost = odd_step(n)
        clock += cost
        if clock > deadline:
            return None
        previous, n = n, following
        depth += 1
        if entrance is None and n <= cutoff:
            entrance, entry_depth = n, depth
    return previous, entrance, depth - entry_depth, clock


def route_ordinary(source, target, cutoff, deadline):
    n = source
    previous_odd = None
    entry = None
    suffix_depth = 0
    for clock in range(deadline + 1):
        if n % 2:
            if entry is None and n <= cutoff:
                entry = n
            if n == target:
                return previous_odd, entry, suffix_depth, clock
            previous_odd = n
            if entry is not None:
                suffix_depth += 1
        n = ordinary_step(n)
    return None


def supplied_pairs(seed, length):
    pairs = []
    for _ in range(length):
        target, _ = odd_step(seed)
        require(target > 1, ("target may be periodic", target))
        require(route_odd(target, 1, 1, 2500) is not None, ("unverified target", target))
        pairs.append((seed, target))
        seed = target
    return pairs


def certificate(parent, target, bits):
    cutoff = 1 << bits
    left = 65 * cutoff // 64
    require(cutoff >= max(parent, target), "cutoff lies below the label threshold")
    power = Fraction(65, 64) ** 1000
    require(cutoff <= power <= cutoff**2, "octave falls outside timed passage range")
    deadline = 16 * (2 * left).bit_length()
    sample = range(left + 1, 2 * left, 2)
    accepted = 0
    anchors = {}
    bound = 0
    for source in sample:
        odd_result = route_odd(source, target, cutoff, deadline)
        ordinary_result = route_ordinary(source, target, cutoff, deadline)
        require(odd_result == ordinary_result, ("clock or guard mismatch", source, target))
        if odd_result is None:
            continue
        last_parent, entry, suffix, _ = odd_result
        if last_parent == parent:
            continue
        require(entry is not None and 0 < entry <= cutoff and entry % 2 == 1,
                ("invalid entrance", source, target, entry))
        if entry not in anchors:
            check = route_ordinary(entry, target, cutoff, deadline)
            require(check is not None and check[0] != parent and check[1] == entry
                    and check[2] == suffix, ("invalid labeled suffix", entry, target))
            anchors[entry] = suffix
        require(anchors[entry] == suffix, ("nondeterministic suffix", entry, target))
        bound = max(bound, suffix)
        accepted += 1
    require(accepted > 0, ("empty certificate", parent, target))
    return cutoff, left, len(sample), accepted, len(anchors), bound


def main():
    total = 0
    print("parent target cutoff bottom_octave odd_starts witnesses anchors max_odd_suffix")
    pairs = list(dict.fromkeys(supplied_pairs(27, 6) + supplied_pairs(47, 6)))
    for parent, target in pairs:
        for bits in (12, 14):
            row = certificate(parent, target, bits)
            total += row[2]
            print(parent, target, *row)
    print("Independently replayed bottom starts:", total)


if __name__ == "__main__":
    main()
