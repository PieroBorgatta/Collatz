"""Exact numeric checks for separated pieces of the zero-frequency proof."""

from argparse import ArgumentParser
from fractions import Fraction as Q
import json
from math import gcd
from pathlib import Path


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def log_interval(value, count=64):
    z = (value - 1) / (value + 1)
    if not (0 <= z < 1):
        raise ValueError(value)
    low = sum((2 * z ** (2*i + 1) / (2*i + 1) for i in range(count)), Q(0))
    tail = 2*z ** (2*count + 1) / ((2*count + 1)*(1-z*z))
    return low, low + tail


log2_low, log2_high = log_interval(Q(2))
log3_low, log3_high = log_interval(Q(3))
d_low, d_high = 2*log2_low-log3_high, 2*log2_high-log3_low
beta_low, beta_high = d_low/log2_high, d_high/log2_low
require(Q(28,100) < d_low < d_high < Q(29,100), "d range")
require(Q(2,5) < beta_low < beta_high < Q(1,2), "beta range")
p, q = 6475, 15601
require(gcd(p,q) == 1, "primitive phase grid")
require(Q(p,q)-Q(1,q*q) < beta_low < beta_high < Q(p,q)+Q(1,q*q),
        "explicit rational approximation")
rotation = Q(9,q) + Q(q,10**9)
require(rotation < Q(1,1650), "Gaussian weighted rotation bound")
# For N>=10^18, sqrt(log N/N) < 6.5e-9 and (log N)^1.5/sqrt(N) < 273e-9.
log10_low, log10_high = log_interval(Q(10), count=512)
require(18*log10_high < 42 and 18*log10_low > 3, "monotonicity range")
sqrt_log_over_n = Q(13,2*10**9)
log_3_over_2_over_sqrt_n = 42*sqrt_log_over_n
require(Q(33)*sqrt_log_over_n < Q(1,1000), "W<N/1000")
k_ratio = Q(999,1000)
stirling = (Q(35)+Q(33,2)+17)/k_ratio*sqrt_log_over_n
stirling += (Q(2,3)*17**3/k_ratio**2 + Q(17**2*33,4)/k_ratio)*log_3_over_2_over_sqrt_n
require(stirling < Q(1,640), "central log ratio")
kernel = Q(3,639) + rotation + Q(1,10**9) + Q(3,10**90)
require(kernel < Q(1,180), "absolute untwisted kernel error")
# If 16<=L<=10^14, L^.2<631 and the shell's first k is below ell.
require(631**5 > 10**14, "geometric fifth root")
require((3-Q(631,280))*8 > 3 and 16**4 > 8**5, "lower shell obstruction")
print("phase convergent (numerator, denominator):", p, q)
print("rotation error upper bound:", float(rotation))
print("central log-ratio upper bound:", float(stirling))
print("total phase kernel absolute error upper bound:", float(kernel))


def check_bottom(path):
    bottom = json.loads(path.read_text())[-1]
    B, b = bottom["cutoff"], bottom["bottom_left"]
    mass, first, second = map(Q, bottom["mean_bottom_suffix_weights"])
    log_ratio_low, log_ratio_high = log_interval(Q(65,64))
    log_b_low, log_b_high = 17*log2_low+log_ratio_low, 17*log2_high+log_ratio_high
    mean_low, mean_high = log_b_low/d_high, log_b_high/d_low
    m2_low = second-2*mean_high*first+mean_low**2*mass
    m2_high = second-2*mean_low*first+mean_high**2*mass
    require(B == 2**17 and b == 65*B//64 and 2**34 < b*b < 2**35, "bottom square")
    require(Q(65,64)**1000 >= B and Q(65,64)**1000 <= B**2,
            "literal bottom beta window")
    require(Q(24_000_000)**2 < 3*10**20*(mass/40)**2 and Q(1,720)<mass/40,
            "five-percent finite pair spatial certificate")
    print("bottom cutoff, octave, first admissible dyadic top:", B, b, 35)
    print("lambda midpoint decimal:", float(mass))
    print("centered bottom second moment interval:", float(m2_low), float(m2_high))
    for bits, idx in ((19, 4), (20, 8)):
        bound = Q(bottom["bottom_peak_tail_mean"][str(idx*b)])
        require(2**bits <= idx*b and bound > mass/20, "nontrivial bottom peak lower bound")
        print(f"relative bad peak lower bound at X=2^{bits}:", float(bound/mass))


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--bottom-receipt", type=Path)
    args = parser.parse_args()
    if args.bottom_receipt is not None:
        check_bottom(args.bottom_receipt)
