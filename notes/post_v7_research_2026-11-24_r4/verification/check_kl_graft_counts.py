#!/usr/bin/env python3
"""Check a weighted upper bound on sparse-odd Krasikov graft branches."""

from fractions import Fraction


WEIGHTS = (
    793010, 497196, 636075, 682347, 445499, 752301, 927800, 375777, 800316,
    718053, 420966, 517201, 761283, 432107, 779353, 833048, 365490, 645581,
    831330, 496461, 597431, 703641, 384795, 872945, 781950, 377072, 729814,
    735288, 471087, 620744, 701225, 472059, 741323, 879079, 382048, 957136,
    704591, 448712, 543348, 704879, 424964, 856386, 785550, 407962, 683089,
    880894, 419037, 614042, 648875, 377581, 993723, 886270, 347724, 919498,
    806340, 535887, 582940, 712926, 427948, 777531, 1000000, 365661, 912004,
    676926, 446419, 578542, 682028, 394031, 927727, 837327, 377736, 688972,
    798578, 474940, 581924, 695054, 362756, 920792, 926429, 372470, 903928,
)


def check():
    modulus = 3**5
    lower_modulus = modulus // 3
    states = range(2, modulus, 3)
    if len(WEIGHTS) != len(states) or min(WEIGHTS) <= 0:
        raise ValueError("incomplete or nonpositive weight vector")
    coefficient = dict(zip(states, WEIGHTS))
    lifted = {
        r: max(coefficient[r + i * lower_modulus] for i in range(3))
        for r in range(2, lower_modulus, 3)
    }

    denominator = 10**8
    coast = Fraction(53588674, denominator)
    side_two = Fraction(87857243, denominator)
    side_eight = Fraction(120016531, denominator)
    for approx, base in (
        (coast, Fraction(1, 4)),
        (side_two, Fraction(3, 4)),
        (side_eight, Fraction(3, 2)),
    ):
        if approx**20 < base**9:
            raise ValueError("coefficient bound failed")

    coast_limit = 32
    tail = coast**coast_limit * side_eight * max(WEIGHTS) / (1 - coast)
    worst = Fraction(0)
    for y in states:
        residue = y
        coast_weight = Fraction(1)
        row = tail
        for _ in range(coast_limit):
            if residue % 9 == 2:
                target = ((4 * residue - 2) // 3) % lower_modulus
                row += coast_weight * side_two * lifted[target]
            elif residue % 9 == 8:
                target = ((2 * residue - 1) // 3) % lower_modulus
                row += coast_weight * side_eight * lifted[target]
            residue = (4 * residue) % modulus
            coast_weight *= coast
        ratio = row / coefficient[y]
        if ratio >= Fraction(157, 100):
            raise ValueError(f"row bound failed at {y} modulo {modulus}")
        worst = max(worst, ratio)

    if not (3**65 > 2**103 and Fraction(157, 100)**50 < 2**33):
        raise ValueError("exponent comparison failed")
    if Fraction(453, 1000) * Fraction(368, 1000) <= Fraction(33, 200):
        raise ValueError("low-count loss is not smaller than the graft bound")
    if 3**2137 <= 2**3387:
        raise ValueError("graft exponent is not above two thirds")
    if Fraction(157, 100)**345 >= 2**226:
        raise ValueError("fixed-root low-count margin failed")
    print(f"All {len(states)} upper rows checked exactly, max ratio ~{float(worst):.9f}")


if __name__ == "__main__":
    check()
