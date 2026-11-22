"""Exact finite inputs for the tilted peak bound and the logarithmic floor."""

from fractions import Fraction


COEFFICIENTS = dict(zip(
    range(1, 27, 3),
    (Fraction(n, 10_000) for n in (10000, 1842, 9622, 9915, 2686, 4841, 4342, 3647, 7124)),
    strict=True,
))
RATE = Fraction(1411, 1000)
Q = Fraction(3, 2)
TILT = Fraction(50009, 100000)
DENOMINATOR = 10**10


def require(condition, witness):
    if not condition:
        raise ArithmeticError(witness)


def upper_power_3_10(value):
    """Least grid point with tenth power at least value cubed."""
    target = value.numerator**3 * DENOMINATOR**10
    scale = value.denominator**3
    lo = 0
    hi = DENOMINATOR * (1 + value.numerator // value.denominator)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid**10 * scale >= target:
            hi = mid
        else:
            lo = mid
    return Fraction(hi, DENOMINATOR)


def reflected_row_upper(n):
    total = Fraction(0)
    for a in range(1, 80, 2):
        m = ((1 << a) * n + 1) // 3
        coefficient = Fraction(3, 1 << a)
        if m % 3 == 0:
            continue
        if m % 3 == 2:
            m *= 2
            coefficient /= 2
        ratio = upper_power_3_10(Fraction(m - 1, n - 1))
        total += coefficient * COEFFICIENTS[m % 27] * ratio / COEFFICIENTS[n % 27]
    geometric = Fraction(5, 8)
    require(geometric**10 * 2**7 > 1, "reflected row tail rate")
    tail = 3 * geometric**81 / ((1 - geometric) * min(COEFFICIENTS.values()))
    return total + tail


def check_reflected_operator():
    # In each residue class mod 81, the height ratios decrease with n.
    representatives = [n if n >= 4 else n + 81 for n in range(1, 81, 3)]
    for n in representatives:
        require(reflected_row_upper(n) < RATE, ("reflected row at", n))
    at_four = reflected_row_upper(4)
    require(at_four < Fraction(1277, 1000), "reflected row at four")
    require(
        Fraction(28, 100) * at_four * COEFFICIENTS[4] * upper_power_3_10(Fraction(3))
        < Fraction(65, 1000) * RATE,
        "coefficient of the reflected exponential bound",
    )
    print("27 exact reflected Lyapunov rows passed")


def half_tilt_profiles(max_depth):
    """Solve each cyclic doubling recurrence with one common denominator."""
    values = [1]
    denominator = 1
    for k in range(1, max_depth + 1):
        modulus = 3**k
        residues = []
        residue = 1
        while not residues or residue != 1:
            residues.append(residue)
            residue = (2 * residue) % modulus
        period = len(residues)
        require(period == 2 * 3**(k - 1), ("doubling orbit", k))
        cycle_denominator = (1 << period) - 1
        addends = [
            values[((2 * r - 1) // 3) % len(values)] if r % 3 == 2 else 0
            for r in residues
        ]
        values = [0] * modulus
        numerator = sum(b << (period - i) for i, b in enumerate(addends))
        for r, b in zip(residues, addends, strict=True):
            values[r] = numerator
            numerator = 2 * (numerator - b * cycle_denominator)
        denominator *= cycle_denominator
        require(numerator == values[1] and min(values) >= 0, ("cyclic row", k))
        require(sum(values) == 2**k * denominator, ("row normalization", k))
        yield values, denominator


def check_initial_values():
    early = Fraction(0)
    for k, (values, denominator) in enumerate(half_tilt_profiles(8), 1):
        if k >= 2:
            early += Fraction(3, 16) * Fraction(values[-4 % len(values)], denominator)
    require(early < Fraction(926, 10000), "depths two through eight at minus four")
    modulus = len(values)
    for residue in range(1, modulus, 3):
        n = residue if residue >= 4 else residue + modulus
        value = Fraction(values[-n % modulus], denominator)
        comparison = value / (Fraction(28, 100) * (RATE / Q)**8 * COEFFICIENTS[n % 27])
        require(comparison**10 <= (n - 1)**3, ("reflected depth-eight row", n))
    print("Eight exact profiles and 2,187 depth-eight reflected representatives passed")


def check_tilt_margin():
    rate = Fraction(943, 1000)
    finite_inflation = Fraction(26, 25)
    prefactor = Fraction(66, 1000)
    require((2 * TILT)**1000 < Fraction(6, 5), "Hölder tilt")
    require(80**8 < finite_inflation**1000, "early Hölder inflation")
    require(Fraction(65, 1000)**999 < prefactor**1000, "tilted tail prefactor")
    require((RATE / Q)**999 * Fraction(5, 2) < rate**1000, "tilted tail rate")
    early = Fraction(926, 10000) * Fraction(16, 3) * finite_inflation
    tail = prefactor * rate**9 / (1 - rate)
    margin_test = TILT + TILT**2 + TILT**2 * (1 - TILT**2) * (early + tail)
    require(margin_test < Fraction(49, 50), "tilted maximum induction margin")
    print("Tilt 50009/100000 has exact comparison constant below 49/50")


if __name__ == "__main__":
    check_reflected_operator()
    check_initial_values()
    check_tilt_margin()
