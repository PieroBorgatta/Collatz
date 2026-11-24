"""Independent exact replay of the arithmetic inputs for the logarithmic floor.

The row profiles use complete valuation-period sums, without solving the
cyclic doubling recurrence used by the earlier verifier.
"""

from decimal import Decimal, localcontext
from fractions import Fraction
from math import factorial


COEFFICIENTS = {
    1: Fraction("1"),
    4: Fraction("0.1842"),
    7: Fraction("0.9622"),
    10: Fraction("0.9915"),
    13: Fraction("0.2686"),
    16: Fraction("0.4841"),
    19: Fraction("0.4342"),
    22: Fraction("0.3647"),
    25: Fraction("0.7124"),
}
WIDER_COEFFICIENTS = {
    residue: Fraction(numerator, 10**7)
    for residue, numerator in zip(range(1, 81, 3), (
        1466124, 198451, 1070842, 1430612, 194152, 519447, 473610,
        390380, 974782, 622428, 258257, 766955, 1065774, 265323,
        687720, 392883, 286566, 517390, 1422611, 192598, 1408760,
        711064, 365546, 514035, 591118, 528397, 708262,
    ), strict=True)
}
Z = Fraction(50009, 100000)
Q = Fraction(3, 2)
RATE = Fraction(1411, 1000)


def require(test, label):
    if not test:
        raise ArithmeticError(label)


def direct_profiles(z, last_depth):
    a, b = z.as_integer_ratio()
    rows = [1]
    common_denominator = 1
    modulus = 1
    for depth in range(1, last_depth + 1):
        modulus *= 3
        period = 2 * (modulus // 3)
        next_rows = [0] * modulus
        coefficients = (
            [1 << (period - index) for index in range(period)]
            if (a, b) == (1, 2)
            else [a**index * b**(period - index) for index in range(period)]
        )
        for y in range(1, modulus):
            if y % 3 == 0:
                continue
            state = y
            total = 0
            for numerator in coefficients:
                state = (2 * state) % modulus
                if state % 3 == 1:
                    total += numerator * rows[(state - 1) // 3]
            next_rows[y] = total
        rows = next_rows
        common_denominator *= b**period - a**period
        require(
            sum(rows) * (b - a)**depth == common_denominator * b**depth,
            ("complete mass", z, depth),
        )
        require(
            all(n == modulus - 1 or value < rows[-1] for n, value in enumerate(rows)),
            ("unique maximum", z, depth),
        )
        yield rows, common_denominator


def upper_height_power(value, power=Fraction(3, 10)):
    scale = 10**12
    with localcontext() as context:
        context.prec = 70
        base = Decimal(value.numerator) / value.denominator
        exponent = Decimal(power.numerator) / power.denominator
        upper = int(scale * base**exponent) + 1
    bound = Fraction(upper, scale)
    require(
        bound**power.denominator >= value**power.numerator,
        ("height-power upper enclosure", value, power),
    )
    return bound


def reflected_operator_upper(
    z, multiplier, rate, coefficients=COEFFICIENTS, power=Fraction(3, 10)
):
    modulus = 3 * len(coefficients)
    height_rate = Fraction(5, 4)
    require(set(coefficients) == set(range(1, modulus, 3))
            and min(coefficients.values()) > 0, "positive coefficients on all required classes")
    require(height_rate**power.denominator > 2**power.numerator,
            "reflected row geometric tail")
    ratio_tail = height_rate * z
    require(ratio_tail < 1, "convergence of reflected row tail")
    first_omitted = 63
    tail = (
        multiplier * ratio_tail**first_omitted * max(coefficients.values())
        / (z * (1 - ratio_tail) * min(coefficients.values()))
    )
    upper_rows = {}
    for n in range(4, 3 * modulus + 2, 3):
        total = tail
        for exponent in range(1, first_omitted, 2):
            m = (2**exponent * n + 1) // 3
            if m % 3 == 0:
                continue
            doubled = m % 3 == 2
            child = 2 * m if doubled else m
            total += (
                multiplier * z**(exponent - 1 + doubled)
                * coefficients[child % modulus]
                / coefficients[n % modulus]
                * upper_height_power(Fraction(child - 1, n - 1), power)
            )
        require(total < rate, ("reflected Lyapunov row", z, n))
        upper_rows[n] = total
    require(len(upper_rows) == modulus, "complete reflected row representatives")
    return upper_rows[4]


def reflected_rows():
    at_four = reflected_operator_upper(Fraction(1, 2), Q, RATE)
    require(
        Fraction("0.28") * at_four * COEFFICIENTS[4] * upper_height_power(Fraction(3))
        < Fraction("0.065") * RATE,
        "tail prefactor at -4",
    )
    print("27 reflected rows passed with a geometric tail starting at exponent 63")


def fair_initialization():
    gap = Fraction(0)
    for depth, (rows, denominator) in enumerate(direct_profiles(Fraction(1, 2), 8), 1):
        if depth >= 2:
            gap += Fraction(3, 16) * Fraction(rows[-4 % len(rows)], denominator)
    require(gap < Fraction("0.0926"), "fair finite gap sum")
    modulus = len(rows)
    for n in range(4, modulus + 2, 3):
        normalized = Q**8 * Fraction(rows[-n % modulus], denominator)
        prefactor = Fraction("0.28") * RATE**8 * COEFFICIENTS[n % 27]
        require(normalized**10 <= prefactor**10 * (n - 1)**3, ("depth-eight row", n))
    require(len(range(4, modulus + 2, 3)) == 2187, "complete depth-eight representatives")
    print("Eight fair profiles checked by direct finite valuation sums")
    print("2,187 reflected initial representatives and the finite gap passed")
    return gap


def tilt(gap):
    inflation = Fraction("1.04")
    prefactor = Fraction("0.066")
    rate = Fraction("0.943")
    for y in (1, 2, 4, 5, 7, 8):
        exponents = [
            exponent for exponent in range(1, 7)
            if 2**exponent * y % 9 in (4, 7)
        ]
        require(len(exponents) == 2, ("unit parents in one exponent period", y))
    require((2 * Z)**1000 <= Fraction(6, 5), "interpolation of z")
    require(inflation**1000 > 80**8, "finite tilt inflation")
    require(prefactor**1000 > Fraction("0.065")**999, "tilt tail prefactor")
    require(rate**1000 > (RATE / Q)**999 * Fraction(5, 2), "tilt tail rate")
    tilted_sum = inflation * gap * Fraction(16, 3) + prefactor * rate**9 / (1 - rate)
    gap_test = Z + Z**2 + Z**2 * (1 - Z**2) * tilted_sum
    require(gap_test < Fraction(49, 50), "tilt induction gap")
    for depth, (rows, denominator) in enumerate(direct_profiles(Z, 5), 1):
        require(3 * rows[-1] < 5 * denominator, ("finite tilted peak bound", depth))
    print("Exact tilt margin passed and depths 1–5 have the unique maximum at -1")


def ceil_fraction(value):
    return (value.numerator + value.denominator - 1) // value.denominator


def truncated_upper_profiles(z, last_depth):
    """Round explicit exponent sums up and bound the omitted row by all words."""
    scale = 10**14
    exponent_cap = 70
    weights = [ceil_fraction(scale * z**i) for i in range(exponent_cap)]
    upper = [scale]
    modulus = 1
    for depth in range(1, last_depth + 1):
        modulus *= 3
        new_upper = [0] * modulus
        tail = ceil_fraction(scale * z**exponent_cap / (1 - z)**depth)
        for y in range(1, modulus):
            if y % 3 == 0:
                continue
            state = y
            weighted_total = 0
            for weight in weights:
                state = 2 * state % modulus
                if state % 3 == 1:
                    weighted_total += weight * upper[(state - 1) // 3]
            new_upper[y] = (weighted_total + scale - 1) // scale + tail
        upper = new_upper
        yield upper, scale


def check_direct_tilt(z, coefficients, power, cutoff, row_rate,
                      initial_factor, early_bound, tail_initial, theta_denominator):
    at_four = reflected_operator_upper(z, Fraction(1), row_rate, coefficients, power)
    upper_sum = Fraction(0)
    for depth, (rows, scale) in enumerate(truncated_upper_profiles(z, cutoff), 1):
        if depth >= 2:
            upper_sum += Fraction(rows[-4 % len(rows)], scale)
    require(upper_sum < early_bound, ("finite gap sum", z))
    modulus = len(rows)
    coefficient_modulus = 3 * len(coefficients)
    for n in range(4, modulus + 2, 3):
        row = Fraction(rows[-n % modulus], scale)
        prefactor = initial_factor * coefficients[n % coefficient_modulus]
        require(
            row**power.denominator <= prefactor**power.denominator * (n - 1)**power.numerator,
            ("direct initial row", z, n),
        )
    require(
        initial_factor * at_four * coefficients[4] * upper_height_power(Fraction(3), power)
        < tail_initial,
        "direct first tail prefactor",
    )
    tail = tail_initial / (1 - row_rate)
    gap_test = z + z**2 + z**2 * (1 - z**2) * (early_bound + tail)
    require(gap_test < Fraction(997, 1000), ("maximum induction gap", z))
    require((2 * z)**theta_denominator > Fraction(8, 5) and 2**8 > 3**5,
            ("certified power range", z))
    print(
        f"Direct tilt {z}: {coefficient_modulus} rows, "
        f"{modulus // 3:,} initial bounds and gap {gap_test} passed"
    )


def direct_wider_tilts():
    check_direct_tilt(
        Fraction(1003, 2000), COEFFICIENTS, Fraction(3, 10), 8,
        Fraction(119, 125), Fraction(431, 2500), Fraction(503, 1000), Fraction(19, 500), 160,
    )
    check_direct_tilt(
        Fraction(103, 200), WIDER_COEFFICIENTS, Fraction(1, 4), 10,
        Fraction(19, 20), Fraction(1), Fraction(153, 250), Fraction(1, 40), 16,
    )
    print("Both direct initializations use explicit exponent truncation with a certified tail")
    require(
        sum(Fraction(1, factorial(i)) for i in range(6)) == Fraction(163, 60)
        and sum(Fraction(11, 10)**i / factorial(i) for i in range(6)) > 3,
        "finite exponential lower bounds",
    )
    require(Fraction(11, 10) + 16 / Fraction(163, 60) < 7, "critical middle bound")
    require(Fraction(20, 3) * (18 + Fraction(37, 2)) + 63 < 307, "critical cap")



if __name__ == "__main__":
    reflected_rows()
    tilt(fair_initialization())
    direct_wider_tilts()
