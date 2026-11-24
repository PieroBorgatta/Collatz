from fractions import Fraction


def require(condition, message):
    if not condition:
        raise ValueError(message)


def rotation_word(number):
    phase = Fraction(3, 4)
    word = []
    crossings = []
    while len(crossings) <= number:
        require(Fraction(3, 4) <= phase < Fraction(3, 2), 'phase outside interval')
        require(phase != 1, 'threshold tie')
        exponent = 1 if phase < 1 else 2
        if exponent == 1:
            crossings.append((len(word), phase))
        word.append(exponent)
        phase *= Fraction(3, (1 << exponent))
    require(crossings[-1][1] > crossings[0][1], 'nonpositive return gain')
    require(all(b[0] - a[0] <= 3 for a, b in zip(crossings, crossings[1:])), 'crossing gap')
    require(sum(crossings[-1][1] / a[1] for a in crossings[:-1]) > Fraction(3 * number, 4), 'row sum')
    return word, crossings


def valuation(value):
    return (value & -value).bit_length() - 1


def replay(number):
    word, crossings = rotation_word(number)
    final_target, excluded, last_parent = 5, 13, 53
    depth = len(word)
    total = sum(word)
    offset = 0
    subtotal = 0
    for exponent in word:
        offset = 3 * offset + (1 << subtotal)
        subtotal += exponent
    modulus = 3 ** (depth + 2)
    rhs = (1 + pow(2, -total, modulus) * (3 * offset + 3 ** (depth + 1))) % modulus
    trial = last_parent % modulus
    large_exponent = 0
    while trial != rhs:
        trial = 2 * trial % modulus
        large_exponent += 1
        require(large_exponent < modulus, 'primitive-root class unavailable')
    large_exponent += 2 * 3 ** (depth + 1)
    exit_root = ((last_parent << large_exponent) - 1) // 3
    state = ((exit_root << total) - offset) // 3 ** depth
    original = state
    require(state % 6 == 1, 'original unit guard')
    threshold = Fraction(4 * original, 3)
    actual_crossings = []
    states = [state]
    full_word = word + [large_exponent, 5]
    for index, exponent in enumerate(full_word):
        require(state % 2 == 1 and state > 0, 'state parity or sign')
        require(state not in (final_target, excluded), 'target encountered early')
        lifted = 3 * state + 1
        require(valuation(lifted) == exponent, 'wrong actual valuation')
        successor = lifted >> exponent
        if state <= threshold < successor:
            actual_crossings.append(index)
        state = successor
        states.append(state)
    require(actual_crossings == [index for index, _ in crossings], 'marked crossing indices')
    require(state == final_target and states[-2] == last_parent and states[-3] == exit_root, 'wrong mark')
    require(max(states) < 2 * threshold and len(states) == len(set(states)), 'height or distinctness')
    require(states[-3] > threshold > states[-2], 'wrong first inverse exit')
    return number, depth, large_exponent, original.bit_length()


if __name__ == '__main__':
    for number in range(1, 129):
        rotation_word(number)
    results = [replay(number) for number in (1, 2, 3)]
    print({'exact_rotations': 128, 'fixed_mark_replays': results})
