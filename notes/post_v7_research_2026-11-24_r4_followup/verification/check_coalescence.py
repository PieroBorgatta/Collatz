#!/usr/bin/env python3
"""Check the rational merger exponents and replay the parity witnesses."""

from fractions import Fraction


def require(condition, message):
    if not condition:
        raise ValueError(message)


def check_floor_potentials(s, alpha):
    kappa = (2 - s) / s
    cases = (
        (4, False, Fraction(31855013, 8000000), 3982, 173),
        (5, False, Fraction(2158959097157, 320000000000), 6747, 131),
        (5, True, Fraction(6810596521, 1600000000), 4257, 173),
        (6, True, Fraction(487582075207369, 64000000000000), 7619, 131),
    )
    for runs, balance, expected, ceiling, wall in cases:
        a = Fraction(1) if balance else s
        b, d = -a * kappa, a
        for _ in range(runs - 2):
            coefficient = a * alpha + b
            threshold = a * s * kappa
            require(coefficient >= -threshold, "floor potential on the left")
            d += alpha * a
            if coefficient <= threshold:
                a, b = a * s, coefficient
            else:
                a = (a * s + coefficient) / (1 + kappa)
                b = kappa * a
        require(d == expected < Fraction(ceiling, 1000)
                and Fraction(ceiling * wall, 10**6) < 1,
                f"shifted floor potential for {runs} runs, balance={balance}")


def check_exponents():
    s = Fraction(317, 200)
    c = s - 1
    require(3**200 < 2**317, "upper comparison for log2(3)")
    require(3**12 > 2**19, "lower comparison for log2(3)")
    low_s = Fraction(19, 12)
    require(low_s**2 > 2 and s**2 - s - 1 < 0
            and low_s**3 - low_s**2 - 1 > 0,
            "opposite-run potential monotonicity")
    ungated_three = ((s**3 - 1) * (s + (1 + c*s) * Fraction(11, 60))
                     * Fraction(173, 1000))
    gated_three = (s**3 + (s**4 - s) * Fraction(19, 50)) * Fraction(173, 1000)
    gated_four = (
        (s**4 - s) * (s + (1 + c*s) * Fraction(1, 18)) / 8,
        (s**4 - s) * (s + (1 + c*s) * Fraction(1, 64)) * Fraction(131, 1000),
    )
    balanced_four = (s**4 - s) * (1 + c/3) * Fraction(173, 1000)
    balanced_five = (s**3 - 1) * (s + c**2) * (1 + c/2) * Fraction(131, 1000)
    ternary_four = ((s**3 - 1) * (s + (1 + c*s) / 200) * Fraction(173, 1000)
                    / (1 - c * Fraction(12, 25) / s))
    require(ternary_four == Fraction(16689241853237627037, 16693760000000000000)
            and ternary_four < Fraction(999730, 10**6), "terminal ternary comparison")
    larger = (s**4 - s) * (c + 1/s)
    smaller = (s**4 - s) * c/s
    eps = Fraction(1, 25)
    local_target = Fraction(581, 100)
    external_target = Fraction(29, 4)
    require(Fraction(20, 7) * (Fraction(200, 317) - Fraction(1, 2))**2 > eps,
            "entropy loss supporting asymmetric wall")
    require(larger + eps * max(0, smaller - local_target*eps) < local_target,
            "very unequal four-run comparison")
    require(larger + max(0, smaller - external_target*eps) < external_target,
            "external four-run comparison at all label ratios")
    require(max(ungated_three, gated_three, *gated_four, balanced_four, balanced_five) < 1,
            "opposite-run upper power does not clear the respective wall")
    check_floor_potentials(s, c)

    exponents = {
        1: s,
        2: Fraction(241, 125),
        3: Fraction(247, 100),
        4: Fraction(333, 100),
        5: Fraction(219, 50),
        6: Fraction(23, 4),
        7: Fraction(763, 100),
        8: Fraction(1007, 100),
    }
    for budget in (2, 3, 4):
        require(1 + c * s**(budget - 1) < exponents[budget],
                f"coarse exponent for budget {budget}")

    expected = {
        5: Fraction(39198340965983, 8960000000000),
        6: Fraction(433437021190014607, 75551680000000000),
        7: Fraction(9645889435358128020587, 1265753586080000000000),
        8: Fraction(73863525255596111398099817, 7340913707895027200000000),
    }
    for budget in expected:
        triples = [Fraction(0)] * budget
        for i in range(budget - 3, 1, -1):
            triples[i] = s**(budget - 3 - i) - triples[i + 1] - triples[i + 2]
        rows = [
            ((0, 1), s**(budget - 2) - s**(budget - 3) + triples[2], False),
            ((0, 1, 2), s**(budget - 3) - s**(budget - 4) + triples[3], False),
            ((0, 1, 2, 3), s**(budget - 4) - triples[2] - triples[3], False),
        ]
        rows.extend(((i, i + 1, i + 2), triples[i], True)
                    for i in range(2, budget - 2))
        left = [s**(budget - 1) - s**(budget - 2)] + [0] * (budget - 1)
        constant = rate = Fraction(0)
        for indices, weight, relative in rows:
            require(weight >= 0, "negative certificate weight")
            for index in indices:
                left[index] += weight
            if relative:
                rate += weight * (len(indices) - 1) / exponents[budget - indices[0]]
            else:
                constant += weight * (len(indices) - 1)
        require(left == [s**(budget - 1 - index) for index in range(budget)],
                f"incorrect dual coefficients for budget {budget}")
        bound = (s**budget - c * constant) / (1 + c * rate)
        require(bound == expected[budget] and bound < exponents[budget],
                f"wrong exact bound for budget {budget}")
        print(f"{budget} edits: r <= {bound} ({float(bound):.12f})")

    require(1915297**20000 > 10**120000 * 2**18751,
            "Muller coefficient does not clear gamma = .93755")
    require(exponents[6] * Fraction(173, 1000) < 1,
            "six edits at the level-20 cutoff")
    require(max(expected[6], exponents[5]) < Fraction(287, 50) < exponents[6],
            "six-edit margin for the balanced seven-edit bound")
    require(exponents[7] < Fraction(954, 125)
            and Fraction(954, 125) * Fraction(131, 1000) < 1,
            "external comparison at the wider cutoff")
    require(Fraction(59, 100) * (exponents[8] - local_target*eps) < local_target,
            "shorter-clock smaller label comparison")
    require((exponents[8] - local_target*eps) / 2
            + exponents[8] * Fraction(2, 25) < local_target,
            "larger-clock smaller label comparison with gain guard")


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def path(start, clock):
    values = [start]
    for _ in range(clock):
        values.append(step(values[-1]))
    return values


def edit_distance(left, right):
    row = list(range(len(right) + 1))
    for i, first in enumerate(left, 1):
        diagonal, row[0] = row[0], i
        for j, second in enumerate(right, 1):
            above = row[j]
            row[j] = min(above + 1, row[j - 1] + 1, diagonal + (first != second))
            diagonal = above
    return row[-1]


def pair_words(y, m, a, b, d, e):
    left, right = path(a, d), path(b, e)
    require(y <= 2*min(a, b) and max(a, b) < y, "labels outside shell")
    require(left[-1] == right[-1] == m, "incorrect meeting")
    require(len(set(left)) == len(left) and len(set(right)) == len(right),
            "repeated prefix vertex")
    require(not (set(left[:-1]) & set(right[:-1])), "earlier intersection")
    require(max(max(left), max(right)) == 4*m, "unexpected merger cap")
    return [n % 2 for n in left[:-1]], [n % 2 for n in right[:-1]]


def mismatches(left, right):
    size = min(len(left), len(right))
    return sum(a != b for a, b in zip(left[-size:], right[-size:]))


def replay_long_opposite_runs():
    for depth in range(1, 5):
        r, ell = 3**(2*depth), 3**(depth - 1) - 1
        modulus = 3**depth
        first = -pow(2, -r, modulus) % modulus
        second = -3 * pow(3, -(r + 1), 1024) % 1024
        q = first + modulus * ((second - first)*pow(modulus, -1, 1024) % 1024)
        m = (q*3**(r + 1) - 1) // 4
        require(m % 256 == 255 and path(m, 8)[-1] > 16*m, "opposite CRT gate")
        b = q*2**r - 1
        u, v = 2**ell * (3*b + 2), 2**ell * b
        require((u - 2) % modulus == (v - 1) % modulus == 0, "CRT word integrality")
        u = 2 + 4**depth * ((u - 2) // modulus)
        v = 1 + 4**depth * ((v - 1) // modulus)
        d = r + ell + 2*depth + 2
        left, right = pair_words(u + 1, m, u, 2*v, d, d + 1)
        mask = [a != b for a, b in zip(left, right[1:])]
        runs = [i for i, bit in enumerate(mask) if bit and (i == 0 or not mask[i - 1])]
        require(sum(mask) == 2*depth + 1 and len(runs) == 2,
                "opposite-run count")
        require(abs(sum(left) - sum(right[1:])) == 1, "opposite-run odd imbalance")
        print(f"opposite CRT depth={depth}: two runs, {sum(mask)} differing bits")


def replay_balanced_opposite_run():
    states = {(1, 1)}
    for length in range(2, 47):
        if length == 46:
            balanced = {(2*gap - 1) // 3 for excess, gap in states
                        if excess == 1 and gap % 3 == 2}
            require(len(states) == 237662 and 28159 in balanced, "first balance registry")
            break
        following = set()
        for excess, gap in states:
            following.add((excess + 1, 2*gap + 3**excess))
            if gap % 3 == 2:
                require(excess != 1, "earlier balanced opposite run")
                following.add((excess - 1, (2*gap - 1) // 3))
        states = following

    odd_second = "UUUUUUDDUUUDUUUDUDUDDDUDDUDUDUUUDUUDDDDDUDDDDD"
    require(len(odd_second) == 46 and odd_second.count("U") == 23,
            "balanced opposite word length")
    offset_x, offset_y, odd_x, odd_y = 0, 0, 0, 0
    highest_gain = Fraction(1)
    for length, choice in enumerate(odd_second, 1):
        offset_x, offset_y = 2*offset_x, 2*offset_y
        if choice == "U":
            offset_y += 3**odd_y
            odd_y += 1
        else:
            offset_x += 3**odd_x
            odd_x += 1
        highest_gain = max(highest_gain, Fraction(2**length, 3**min(odd_x, odd_y)))
    require(highest_gain == Fraction(2**35, 3**13), "terminal word cap factor")
    modulus = 3**23
    require(offset_y - offset_x == 28159*modulus, "balanced terminal offsets")
    first = offset_x * pow(2, -46, modulus) % modulus
    dyadic = 2**100
    m = first + modulus * ((-1 - first)*pow(modulus, -1, dyadic) % dyadic + dyadic)
    x = ((2**46)*m - offset_x) // modulus
    y = ((2**46)*m - offset_y) // modulus
    left, right = path(x, 46), path(y, 46)
    require(left[-1] == right[-1] == m and not (set(left[:-1]) & set(right[:-1])),
            "balanced terminal first meeting")
    require(len(set(left)) == len(set(right)) == 47, "balanced terminal repetition")
    require(all(a % 2 != b % 2 for a, b in zip(left[:-1], right[:-1]))
            and sum(n % 2 for n in left[:-1]) == 23, "terminal parity balance")
    merger_cap = max(max(left), max(right))
    require(max(x, y) + 1 <= 2*min(x, y), "balanced terminal starts outside shell")
    require(merger_cap <= 2**46*m and path(m, 100)[-1] > 4*merger_cap,
            "balanced terminal strict future gate")
    check_balanced_cap_factor(merger_cap, m)
    print("first possible terminal balance: length 46, optimal homogeneous cap factor")


def check_balanced_cap_factor(merger_cap, meeting):
    limit = Fraction(2**35, 3**13)
    require(merger_cap <= limit*meeting, "terminal witness exceeds recorded cap factor")
    states = {(1, 1): Fraction(2)}
    found = False
    length = 2
    while states and Fraction(4, 3)**(length//2) <= limit:
        gains = {g: Fraction(2**length, 3**((length - g)//2))
                 for g in range(length % 2, length + 1, 2)}
        following = {}
        for (excess, gap), peak in states.items():
            steps = [(excess + 1, 2*gap + 3**excess)]
            if gap % 3 == 2:
                steps.append((excess - 1, (2*gap - 1) // 3))
            for g, d in steps:
                cap = max(peak, gains[g])
                if cap > limit:
                    continue
                if g == 0:
                    require(cap == limit, "smaller balanced terminal cap factor")
                    found = True
                else:
                    state = (g, d)
                    following[state] = min(cap, following.get(state, limit))
        states = following
        length += 1
    require(found, "no balanced terminal attaining the cap factor")


def replay_pairs():
    for r in (80, 336, 592):
        m = (63 * 3**(r + 1) - 1) // 4
        a, b = 189*2**r - 1, 63*2**r - 1
        require(m % 256 == 255 and path(m, 8)[-1] > 16*m, "CRT future gate")
        words = pair_words(a + 1, m, a, 2*b, r + 2, r + 3)
        require(mismatches(*words) == 1, "unequal CRT clock mismatch")
        words = pair_words(2*b + 2, m, 2*b + 1, 2*b, r + 3, r + 3)
        require(mismatches(*words) == 2, "equal CRT clock mismatch")
        print(f"CRT r={r}: budgets 1 and 2, strict future gate")

    records = (
        (24, 3632532095, 69823368404, 13810175, 16367615, 30, 35, 6, 9),
        (25, 39226324511, 859818161348, 31457279, 23592959, 23, 21, 1, 3),
        (26, 39226324511, 859818161348, 47185919, 53084159, 22, 19, 1, 4),
        (27, 258893741774, 6298221543434, 92274687, 103809023, 25, 22, 1, 4),
        (28, 290274801383, 7061642336546, 232783871, 261881855, 23, 20, 1, 4),
        (29, 1388611887698, 54111222949904, 494927871, 371195903, 25, 23, 1, 3),
        (30, 6566486723183, 134785519563266, 1040187391, 780140543, 27, 25, 1, 3),
        (31, 33679722225359, 1092455154978506, 2107715431, 1778384895, 32, 27, 1, 6),
    )
    for h, meeting, peak, a, b, d, e, hamming, edit in records:
        words = pair_words(2**h, meeting, a, b, d, e)
        require(mismatches(*words) == hamming, "record Hamming count")
        require(edit_distance(*words) == edit, "record edit distance")
        n, seen_peak = meeting, meeting
        for _ in range(10_000):
            if n == 1:
                break
            n = step(n)
            seen_peak = max(seen_peak, n)
        require(n == 1 and seen_peak == peak and peak > 16*meeting, "record gate")
        print(f"record h={h}: Hamming {hamming}, edit {edit}, strict future gate")


if __name__ == "__main__":
    check_exponents()
    replay_pairs()
    replay_long_opposite_runs()
    replay_balanced_opposite_run()
