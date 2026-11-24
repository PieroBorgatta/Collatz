#!/usr/bin/env python3
"""Exact checks for the close synchronized last-label family."""

from fractions import Fraction
from math import log2
from sys import argv

from mixed_shadow_replay import inverse, require, step


FIRST = ("OEOOOOEEOEO", "EEOOOOOEEOO")
GAP_TWO = ("EEOOOOEOEEOOOOEOOEO", "EOOEOEOOEOOEOEOOEOO")
BRIDGE = ("EEOOOOOEOOEOEOEOOOEOEOOEOOEOO", "EEEEEOEOEOOEOOOEOOEOOOOOOOOOO")
GAP_FOUR = ("EOEOEOEOOOEEOOOEOOO", "EEEEOOOOEOOOOOEOEOO")
LAM = Fraction(2**19, 3**12)
MU = Fraction(2**29, 3**19)
START = Fraction(2**11, 3**7)


def offsets(word):
    numerator, modulus = 0, 1
    for letter in word:
        numerator *= 2
        if letter == "O":
            numerator += modulus
            modulus *= 3
    return numerator, modulus


def gains(word):
    profile = [Fraction(1)]
    for letter in word:
        profile.append(profile[-1] * (2 if letter == "E" else Fraction(2, 3)))
    return profile


def check_words():
    for words, before, after in ((FIRST, 0, 2), (GAP_TWO, 2, 2),
                                 (BRIDGE, 2, 4), (GAP_FOUR, 4, 4)):
        small, div = offsets(words[0])
        large, other_div = offsets(words[1])
        require(div == other_div and len(words[0]) == len(words[1]), "inconsistent clocks")
        require(2**len(words[0]) * before + small - large == div * after, "gap mismatch")
    require(3**11988 > 2**19000, "no CRT margin")
    for word in GAP_TWO:
        require(min(gains(word)) >= 3 * LAM / 4 and max(gains(word)) * START <= 4,
                "gap-two height profile")
    for word in BRIDGE:
        require(min(gains(word)[:-1]) >= MU / LAM and gains(word)[-1] == MU,
                "bridge endpoint must be a strict record")


def meeting(cap, wall, deep, height):
    rate = 12 * log2(3) - 19
    target = Fraction(199, 200) * wall / (START * MU)
    center = Fraction(9 * cap, 40)
    p = max(0, int((3 * height / 20000 + log2(9 / 40 * float(START * MU) * 200 / 199)) / rate))
    center_m = target / LAM**p
    while center_m > center:
        p -= 1
        center_m *= LAM
    while center_m <= center * LAM:
        p += 1
        center_m /= LAM
    q = int(17 * height / 20000 / rate)
    need = LAM**q * wall
    while need > deep:
        q += 1
        need *= LAM
    while need <= deep * LAM:
        q -= 1
        need /= LAM
    word = FIRST[0] + GAP_TWO[0] * p + BRIDGE[0] + GAP_FOUR[0] * (q + 1)
    offset, modulus = offsets(word)
    residue = offset * pow(2, -len(word), modulus) % modulus
    phase = (residue + 1) * pow(256, -1, modulus) % modulus
    center_index = (center_m + 1) // 256
    m = 256 * (phase + (center_index - phase) // modulus * modulus) - 1
    require(5 * m > cap >= 4 * m and abs(m - center_m) * 10000 < center_m, "CRT window")
    return m, p, q


def replay_arm(m, i, p, q, cap, wall, deep):
    word_to_label = FIRST[i] + GAP_TWO[i] * p + BRIDGE[i]
    word = word_to_label + GAP_FOUR[i] * q
    x, low_odds = m, 0
    for ix, letter in enumerate(word, 1):
        x = inverse(x, letter)
        require(0 < x <= 4 * m and (ix >= len(word_to_label) or x >= wall), "capped first dip")
        low_odds += letter == "O" and 3 * x + 1 <= cap
        if ix == len(word_to_label):
            label = x
            require(wall <= 2 * label < 2 * wall, "last label outside shell")
    require(2 * x >= deep > x and x % 3, "deep graft root")
    return label, low_odds, len(word_to_label), word_to_label.count("O"), x, len(word)


def graft_to_top(root, cap, wall):
    state, label, clock = root, root, 0
    for _ in range(2 if root % 3 == 2 else 3):
        state *= 2
        clock += 1
        if state < wall:
            label = state
    while 2 * state <= cap:
        coast = 0
        while state * 4**coast % 9 != 2:
            coast += 1
        for letter in "E" * (2 * coast) + "OE":
            state = inverse(state, letter)
            clock += 1
            if state < wall:
                label = state
            if 2 * state > cap:
                break
    require(state <= cap and wall <= 2 * label < 2 * wall, "first label and top band")
    return clock


def main():
    check_words()
    height = int(argv[1]) if len(argv) > 1 else 80000
    require(height >= 80000 and height % 20000 == 0, "height must be a multiple of 20000 at least 80000")
    cap, wall, deep = 2**height, 2**(19997 * height // 20000), 2**(999 * height // 1000)
    m, p, q = meeting(cap, wall, deep, height)
    future = m
    for _ in range(8):
        require(future % 2 == 1, "future gate left odd run")
        future = step(future)
    require(future > 4 * cap, "strict shared future")
    first, second = (replay_arm(m, i, p, q, cap, wall, deep) for i in (0, 1))
    require(second[0] - first[0] == 4 and first[2:4] == second[2:4], "last-label synchronization")
    require(min(first[1], second[1]) > height // 4, "rich stems")
    grafts = [graft_to_top(row[4], cap, wall) for row in (first, second)]
    require(all(row[5] + clock <= height**2 for row, clock in zip((first, second), grafts)), "arm clock")
    print(f"h={height} repeated blocks={(p, q)} last-label gap=4 "
          f"last-label clock, odds={first[2:4]} stem-low odds={(first[1], second[1])} "
          f"graft clocks={grafts}")


if __name__ == "__main__":
    main()
