"""Replay actual programmed-prefix arrivals with exact integer arithmetic."""

from itertools import product

from check_prefix_arithmetic import numerator, odd_step, require, shortcut_prefix


def prefix_word(prefix):
    offsets = [index for index, bit in enumerate(prefix) if bit]
    require(offsets and offsets[0] == 0, ("odd departure at time zero", prefix))
    return tuple(right - left for left, right in zip(offsets, offsets[1:] + [len(prefix)]))


def unit_parents(y):
    parents = []
    for exponent in range(3, 9):
        source, remainder = divmod((y << exponent) - 1, 3)
        if remainder == 0 and source % 3:
            require(source >= 2 * y and odd_step(source) == (y, exponent),
                    ("unit parent", y, source, exponent))
            parents.append((source, exponent))
    require(len(parents) == 2, ("number of unit parents", y))
    return parents


def bridge(y, word, floor):
    depth, total, constant = len(word), sum(word), numerator(word)
    modulus = 3 ** (depth + 1)
    x_residue = (constant + 3 ** depth) * pow(2 ** total, -1, modulus) % modulus
    power_modulus = 3 * modulus
    value = pow(2, floor, power_modulus) * y % power_modulus
    wanted = 3 * x_residue + 1
    for extra in range(2 * modulus):
        if value == wanted:
            exponent = floor + extra
            break
        value = 2 * value % power_modulus
    else:
        raise ArithmeticError(("unit exponent lift", depth, y))
    x, remainder = divmod((y << exponent) - 1, 3)
    require(remainder == 0 and x % modulus == x_residue, ("bridge residue", depth, y))
    source, remainder = divmod((x << total) - constant, 3 ** depth)
    require(remainder == 0 and source % 6 == 1 and source > y,
            ("bridge source", depth, y))
    return source, exponent


def guarded_arrival(parent, choices, prefix):
    target, _ = odd_step(parent)
    leaf, exponent = next(p for p in unit_parents(target) if p[0] != parent)
    tail_reverse = [exponent]
    for choice in choices:
        leaf, exponent = unit_parents(leaf)[choice]
        tail_reverse.append(exponent)
    depth = len(tail_reverse)
    word = prefix_word(prefix)
    floor = max(len(word) + 4, 9 + 2 * (depth + 1).bit_length())
    source, exponent = bridge(leaf, word, floor)
    arrival_word = (*word, exponent, *reversed(tail_reverse))
    current = source
    for index, expected in enumerate(arrival_word):
        require(current != target and current % 6 in (1, 5), ("first arrival", depth, index))
        if index <= len(word):
            require(current > leaf, ("bridge above leaf", depth, index))
        if index == len(word) + 1:
            require(current == leaf, ("bridge endpoint", depth))
        last_parent = current
        current, actual = odd_step(current)
        require(actual == expected, ("exact exponent", depth, index))
    require(current == target and last_parent != parent, ("guarded terminal visit", parent, depth))
    bridge_bits = (*prefix, 1, *((0,) * (exponent - 1)), 1)
    require(shortcut_prefix(source, len(bridge_bits))[0] == bridge_bits,
            ("prefix ending bit", parent, depth))
    band = source.bit_length() - 1
    require(band >= target.bit_length() - 1 + depth and band <= sum(arrival_word)
            + target.bit_length() - 1, ("source band", parent, depth))
    if depth >= 1800:
        require(len(prefix) + exponent <= band and exponent - 1 > band.bit_length(),
                ("long run in full source prefix", parent, depth))
        require(3 ** len(arrival_word) > 1 << (target.bit_length() - 1),
                ("deep split", parent, depth))
    return source


def main():
    short = 0
    long = 0
    longest = 0
    for parent in (7, 31, 97, 871):
        for width in (1, 2):
            prefix = (1, *(bit for block in product((0, 1), repeat=width) for bit in block))
            sources = {guarded_arrival(parent, choices, prefix)
                       for choices in product((0, 1), repeat=6)}
            require(len(sources) == 64, ("distinct guarded arrivals", parent, width))
            short += len(sources)
            witnesses = [guarded_arrival(parent, (bit,) * 1799, prefix) for bit in (0, 1)]
            require(witnesses[0] != witnesses[1], ("distinct deep sources", parent, width))
            long += len(witnesses)
            longest = max(longest, *(source.bit_length() for source in witnesses))
    print(f"Exact guarded programmed-prefix leaves at depth 7: {short}")
    print(f"Exact guarded programmed-prefix leaves at depth 1800: {long}")
    print(f"Largest source: {longest} bits")


if __name__ == "__main__":
    main()
