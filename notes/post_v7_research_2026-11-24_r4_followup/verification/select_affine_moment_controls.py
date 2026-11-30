import heapq
import sys
from decimal import Decimal, getcontext
from fractions import Fraction


getcontext().prec = 55


def floor_sum(n, denominator, numerator, start):
    """Sum floor((numerator * i + start) / denominator), 0 <= i < n."""
    answer = 0
    while True:
        answer += (n - 1) * n // 2 * (numerator // denominator)
        numerator %= denominator
        answer += n * (start // denominator)
        start %= denominator
        far_endpoint = numerator * n + start
        if far_endpoint < denominator:
            return answer
        n, start = divmod(far_endpoint, denominator)
        denominator, numerator = numerator, denominator


def closest_parameters(target, limit):
    ln2 = Decimal(2).ln()
    ln3 = Decimal(3).ln()
    ln_target = (Decimal(target.numerator) / Decimal(target.denominator)).ln()
    candidates = []
    for d in range(86, limit + 1):
        e = int(((ln_target + d * ln2) / ln3).to_integral_value())
        error = abs(e * ln3 - d * ln2 - ln_target)
        candidates.append((error, d, e))
    return heapq.nsmallest(3, candidates)


def main():
    bits = int(sys.argv[1])
    limit = (100 * bits // 15) ** 2
    scale = 2**bits
    emitted = set()
    adjusted_offsets = len(sys.argv) > 2
    for target in map(Fraction, ("1", "3/4", "4/3", "5/4", "2/3", "3/2")):
        for error, d, e in closest_parameters(target, limit):
            key = (target, d, e) if adjusted_offsets else (d, e)
            if key in emitted:
                continue
            emitted.add(key)
            numerator = 3**e
            denominator = 2**d
            truth = floor_sum(scale, denominator, numerator, numerator * scale)
            precision = 2 * bits + 20
            while True:
                approximate = (numerator << precision) // denominator
                estimate = floor_sum(scale, 2**precision, approximate, approximate * scale)
                # Truncation only decreases the slope. Equal sums certify
                # equality of the two floors at every input in the bin.
                if truth == estimate:
                    break
                precision += 4
                if precision > 96:
                    raise RuntimeError("Truncation does not fit the 128-bit scan")
            if adjusted_offsets:
                anchors = (scale, 5 * scale // 4, 3 * scale // 2, 7 * scale // 4, 2 * scale - 1)
                offsets = {
                    int(target * a) - (numerator * a // denominator) + shift
                    for a in anchors
                    for shift in (-1, 0, 1)
                }
                for offset in sorted(offsets):
                    print(d, e, precision, approximate, offset)
            else:
                print(d, e, precision, approximate)
            print(f"target={target} log_gap={float(error):.9g} d={d} e={e}", file=sys.stderr)


if __name__ == "__main__":
    main()
