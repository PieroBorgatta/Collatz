"""Compare actual first-exit layers by independent forward and inverse routes."""

from collections import defaultdict
from fractions import Fraction
from math import log


class DyadicSum:
    def __init__(self):
        self.coefficients = defaultdict(int)

    def add(self, numerator, exponent):
        self.coefficients[exponent] += numerator

    def value(self):
        if not self.coefficients:
            return Fraction(0)
        largest = max(self.coefficients)
        numerator = sum(value << (largest - exponent)
                        for exponent, value in self.coefficients.items())
        return Fraction(numerator, 1 << largest)


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def ordinary_to_next_odd(v):
    v = 3 * v + 1
    exponent = 0
    while v % 2 == 0:
        v //= 2
        exponent += 1
    return v, exponent


def forward_status(v, cache):
    trace = []
    while v not in cache:
        following, exponent = ordinary_to_next_odd(v)
        trace.append((v, exponent))
        require(len(trace) < 2048, ("unresolved trajectory", trace[0][0]))
        v = following
    found = cache[v]
    for source, exponent in reversed(trace):
        if found is not None:
            odd_depth, total, peak = found
            found = (odd_depth + 1, exponent + total, max(source, peak))
        cache[source] = found
    return found


def forward_scan(y, p, X, rings, cache):
    raw = [[DyadicSum(), DyadicSum()] for _ in range(rings)]
    widths = [[0, 0] for _ in range(rings)]
    weighted_odd_mean = DyadicSum()
    labelled_odds = 0
    for ring in range(rings):
        low, high = X << ring, X << (ring + 1)
        for v in range(low + 1, high, 2):
            found = forward_status(v, cache)
            if found is None:
                continue
            depth, exponent, _ = found
            numerator = 3**depth
            if ring == 0:
                labelled_odds += 1
                weighted_odd_mean.add(v * numerator, exponent)
            following, _ = ordinary_to_next_odd(v)
            if cache[following][2] >= X:
                continue
            raw[ring][0].add(numerator, exponent)
            widths[ring][0] += 1
            if v % 3:
                raw[ring][1].add(numerator, exponent)
                widths[ring][1] += 1
    return [[value.value() for value in pair] for pair in raw], widths, \
        weighted_odd_mean.value() * Fraction(2, y * X), labelled_odds


def inverse_scan(y, p, X, rings):
    raw = [[DyadicSum(), DyadicSum()] for _ in range(rings)]
    widths = [[0, 0] for _ in range(rings)]
    stack = [(y, 1, 0)]
    seen = {y}
    maximum = X << rings
    while stack:
        target, numerator, total = stack.pop()
        bound = 2 * target
        exponent = 1
        while bound <= 3 * maximum - 2:
            if bound % 3 == 1:
                source = (bound - 1) // 3
                if source != p:
                    require(source not in seen, ("repeated inverse source", source))
                    seen.add(source)
                    require(source % 2 == 1 and 3 * source + 1 == bound,
                            ("bad inverse edge", source))
                    if source < X:
                        stack.append((source, 3 * numerator, total + exponent))
                    else:
                        ring = source.bit_length() - X.bit_length()
                        raw[ring][0].add(3 * numerator, total + exponent)
                        widths[ring][0] += 1
                        if source % 3:
                            raw[ring][1].add(3 * numerator, total + exponent)
                            widths[ring][1] += 1
            bound *= 2
            exponent += 1
    return [[value.value() for value in pair] for pair in raw], widths


def render_row(p, y, exponent, rings, cache):
    X = 1 << exponent
    gains, widths, beta, labelled_odds = forward_scan(y, p, X, rings, cache)
    require((gains, widths) == inverse_scan(y, p, X, rings),
            ("forward-inverse mismatch", p, y, exponent))
    require(beta > 0 and gains[0][0] > 0 and widths[0][1] > 0,
            ("empty check", p, y, exponent))
    # Exact tests above. Decimal estimates here only summarize finite samples.
    unit = [pair[1] for pair in gains]
    peak_predicted_unit_gain = float(y * beta) * log(4 / 3) / 6
    print(
        f"{p:2} {y:2} {exponent:2} {labelled_odds:7} {widths[0][1]:6} "
        f"{float(beta):.8f} {float(unit[0] / gains[0][0]):.6f} "
        f"{float(unit[0]) / peak_predicted_unit_gain:.6f} "
        f"{float(unit[1] / unit[0]):.6f} {float(unit[2] / unit[0]):.6f}"
    )


def main():
    rings = 3
    print(" p  y  M  marked cut_u     beta  unit/odd  gain/pred      ring1      ring2")
    checked = 0
    for p, y in ((3, 5), (13, 5), (31, 47)):
        require(ordinary_to_next_odd(p)[0] == y, ("parent mismatch", p, y))
        cache = {y: (0, 0, y), p: None, 1: None}
        for exponent in (9, 11, 13, 15, 17):
            render_row(p, y, exponent, rings, cache)
            checked += (1 << exponent) * (2**rings - 1) // 2
    print("Odd starts independently scanned:", checked)
    print("Exact agreement on all cut counts and dyadic gains.")


if __name__ == "__main__":
    main()
