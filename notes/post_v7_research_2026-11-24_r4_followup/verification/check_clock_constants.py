"""Check the rational clock, deep-odd and last-crossing constants."""

from fractions import Fraction as Q


def require(condition, description):
    if not condition:
        raise AssertionError(description)


require(5**500 < 2**1161, "log2(5/4) < 161/500")
require(3**12 > 2**19, "log2(3) > 19/12")
require(129**88 < 2**617, "log2(129/128) < 1/88")
require(3**200 < 2**317, "log2(3) < 317/200")

p = Q(827, 1000)
A = Q(161, 500) + Q(24, 19)
B = Q(24, 19) * p
C = Q(1, 88) + Q(819, 317)
D = Q(1400, 317) * p - p
s = A * C / (A + C)
b = (C * B + A * D) / (A + C)
exponent = Q(5353, 1000) * s - 2 * b

require(1 < A, "dip bound increases with its clock")
require(A - B < Q(541, 1000), "short dip exponent")
require(p / (Q(317, 200) - 1) > 1 - p, "rebound word exceeds label bits")
require(exponent == Q(2024767707559, 1107781364000), "pair exponent")
require(exponent < Q(457, 250), "pair exponent below the prior lower exponent")
print(f"Joint clock exponent {exponent} = {float(exponent):.12f}")

require(16385**11000 < 2**154001, "log2(16385/16384) < 1/11000")
steeper_C = Q(1, 11000) + Q(1638, 317)
steeper_D = Q(2800, 317) * p - p
individual = (
    Q(519, 200) * A * steeper_C - steeper_C * B - A * steeper_D
) / (A + steeper_C)
require(individual == Q(5290213072351, 6390992700000), "individual exponent")
require(individual + 1 < Q(457, 250), "one short arm can be paired freely")
print(f"Individual clock exponent {individual} = {float(individual):.12f}")

require(3**10000 > 2**15849, "sharper lower bound on log2(3)")
require(1915297**20000 > 10**120000 * 2**18751, "external exponent > 1.8751")
external = Q(18751, 10000)
A = Q(161, 500) + Q(20000, 15849)
B = Q(17500, 15849)

def balanced_exponent(C, D, clock, arms, partners):
    return (A * C * clock - arms * (C * B + A * D)) / (A + C) + partners

total = balanced_exponent(Q(3, 512) + Q(936, 317), Q(1400, 317) - Q(7, 8),
                          Q(1121, 200), 2, 0)
individual = balanced_exponent(Q(3, 524288) + Q(2106, 317), Q(3150, 317) - Q(7, 8),
                               Q(549, 200), 1, 1)
require(1 + A - B < external, "external short dip")
require(total == Q(2189943204186127, 1168479902991200) < external,
        "external four-clock pair exponent")
require(individual == Q(4062716662304663019, 2167186054149288800) < external,
        "external individual-clock pair exponent")
print(f"Smaller-wall pair exponents {float(total):.12f}, {float(individual):.12f}")

require(19**6340 * 7**4000 < 2**6023 * 7**6340 * 12**4000,
        "the last-crossing entropy exponent is below 19/20")
require(1000023**50000 > 2 * 10**300000, "local exponent exceeds 1.82802")
require(2 - Q(1725, 10000) + 2 * Q(26, 100000) == Q(182802, 100000),
        "local deep-odd deletion exponent")
require(2 - Q(12495, 100000) + 2 * Q(2, 100000) == Q(187509, 100000) < external,
        "smaller-wall deep-odd deletion exponent")
require(Q(1725, 10000) * Q(317, 200) < Q(274, 1000),
        "local intermediate meeting floor")
require(Q(12495, 100000) * Q(317, 200) < Q(1, 5),
        "smaller-wall intermediate meeting floor")

entropy_upper = Q(19, 20)
for wall, support, meeting_floor, target in (
    (Q(164, 1000), Q(1558, 10000), Q(260, 1000), Q(457, 250)),
    (Q(1624, 10000), Q(15428, 100000), Q(258, 1000), Q(2287, 1250)),
    (Q(119, 1000), Q(11305, 100000), Q(189, 1000), external),
):
    require(wall * entropy_upper == support, "premeeting-minimum support exponent")
    require(2 - (2 - entropy_upper) * wall < target, "premeeting-minimum deletion")
    require(wall * Q(317, 200) < meeting_floor, "premeeting-minimum meeting floor")
