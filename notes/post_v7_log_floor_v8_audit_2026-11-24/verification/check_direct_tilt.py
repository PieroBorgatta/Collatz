"""Check two direct rational tilted row bounds for the log-floor proof."""

from dataclasses import dataclass
from fractions import Fraction
from math import isqrt
from pathlib import Path
from runpy import run_path


ORIGINAL_CHECKER = (Path(__file__).resolve().parents[2] /
                    'post_v7_research_2026-11-22' / 'verification' /
                    'check_critical_log_floor.py')
original = run_path(str(ORIGINAL_CHECKER))
upper_power_3_10 = original['upper_power_3_10']
require = original['require']

SCALE = 10**12
SWEEPS = 64


@dataclass(frozen=True)
class TiltCertificate:
    z: Fraction
    coefficients: dict[int, Fraction]
    height_exponent: Fraction
    height_ratio_upper: Fraction
    row_rate: Fraction
    initial_depth: int
    initial_factor: Fraction
    next_at_minus_four: Fraction
    early_sum: Fraction
    theta_denominator: int

    @property
    def modulus(self):
        return 3 * len(self.coefficients)


SMALL_TILT = TiltCertificate(
    z=Fraction(1003, 2000),
    coefficients=original['COEFFICIENTS'],
    height_exponent=Fraction(3, 10),
    height_ratio_upper=Fraction(5, 4),
    row_rate=Fraction(119, 125),
    initial_depth=8,
    initial_factor=Fraction(431, 2500),
    next_at_minus_four=Fraction(19, 500),
    early_sum=Fraction(503, 1000),
    theta_denominator=160,
)

EXTENDED_TILT = TiltCertificate(
    z=Fraction(103, 200),
    coefficients=dict(zip(
        range(1, 81, 3),
        (Fraction(n, 10**7) for n in (
            1466124, 198451, 1070842, 1430612, 194152, 519447, 473610,
            390380, 974782, 622428, 258257, 766955, 1065774, 265323,
            687720, 392883, 286566, 517390, 1422611, 192598, 1408760,
            711064, 365546, 514035, 591118, 528397, 708262,
        )),
        strict=True,
    )),
    height_exponent=Fraction(1, 4),
    height_ratio_upper=Fraction(6, 5),
    row_rate=Fraction(19, 20),
    initial_depth=10,
    initial_factor=Fraction(1),
    next_at_minus_four=Fraction(1, 40),
    early_sum=Fraction(153, 250),
    theta_denominator=16,
)


def upper_height_power(ratio, exponent):
    if exponent == Fraction(3, 10):
        return upper_power_3_10(ratio)
    require(exponent == Fraction(1, 4), 'supported height exponent')
    scale = 10**10
    numerator = ratio.numerator * scale**4
    root = isqrt(isqrt(numerator // ratio.denominator))
    if root**4 * ratio.denominator < numerator:
        root += 1
    return Fraction(root, scale)


def row_upper(n, certificate, tail):
    """Upper bound for T_z V(n) / V(n) in the unnormalized R convention."""
    coefficients = certificate.coefficients
    denominator = coefficients[n % certificate.modulus]
    total = Fraction(0)
    for exponent in range(1, 80, 2):
        child = ((1 << exponent) * n + 1) // 3
        if child % 3 == 0:
            continue
        weight = certificate.z**(exponent - 1)
        if child % 3 == 2:
            child *= 2
            weight *= certificate.z
        ratio = upper_height_power(Fraction(child - 1, n - 1), certificate.height_exponent)
        total += weight * coefficients[child % certificate.modulus] * ratio / denominator
    return total + tail


def check_reflected_rows(certificate):
    coefficients = certificate.coefficients
    require(set(coefficients) == set(range(1, certificate.modulus, 3)),
            'reflected coefficient coverage')
    minimum = min(coefficients.values())
    require(minimum > 0, 'positive reflected coefficients')
    power_upper = certificate.height_ratio_upper
    exponent = certificate.height_exponent
    tail_ratio = certificate.z * power_upper
    require(power_upper**exponent.denominator > 2**exponent.numerator and
            tail_ratio < 1, 'geometric row tail')
    tail = (tail_ratio**81 * max(coefficients.values()) /
            (certificate.z * (1 - tail_ratio) * minimum))

    # For each residue modulo three times the coefficient modulus, the
    # reflected child residues and type factors
    # are fixed, and the height ratios decrease as n increases.
    modulus = 3 * certificate.modulus
    for n in range(1, modulus, 3):
        representative = n if n >= 4 else n + modulus
        require(row_upper(representative, certificate, tail) < certificate.row_rate,
                ('reflected row', representative))
    initial_value_at_four = (certificate.initial_factor * coefficients[4] *
                             upper_height_power(Fraction(3), exponent))
    require(initial_value_at_four * row_upper(4, certificate, tail) <
            certificate.next_at_minus_four, 'first tail coefficient at -4')
    print(f'{certificate.modulus} exact reflected rows have rate below {certificate.row_rate}')


def rounded_profiles(z, final_depth):
    """Enclose R_{k,z} in integer grids by iterating its positive recurrence."""
    lower = upper = [SCALE]
    a, b = z.numerator, z.denominator
    for depth in range(1, final_depth + 1):
        modulus = 3**depth
        previous_modulus = len(upper)
        doubles = [2 * y % modulus for y in range(modulus)]
        children = [((2 * y - 1) // 3) % previous_modulus
                    for y in range(2, modulus, 3)]
        require(len(set(children)) == previous_modulus, ('child permutation', depth))
        lower_addends = [0] * modulus
        upper_addends = [0] * modulus
        for y, child in zip(range(2, modulus, 3), children, strict=True):
            lower_addends[y] = lower[child]
            upper_addends[y] = upper[child]

        # Sum over all exponent words for the initial upper bound.
        mass = (1 - z)**(-depth)
        cap = -(-(SCALE * mass.numerator) // mass.denominator)
        lower = [0] * modulus
        upper = [cap if y % 3 else 0 for y in range(modulus)]
        for _ in range(SWEEPS):
            lower = [addend + a * lower[target] // b
                     for addend, target in zip(lower_addends, doubles, strict=True)]
            upper = [addend + (a * upper[target] + b - 1) // b
                     for addend, target in zip(upper_addends, doubles, strict=True)]

        # The doubling permutation and the child permutation give the exact
        # unnormalized total (1-z)^(-depth) on the full residue space.
        require(Fraction(sum(lower), SCALE) <= mass <= Fraction(sum(upper), SCALE),
                ('profile normalization', depth))
        yield upper


def check_initial_profiles(certificate):
    early = 0
    profiles = rounded_profiles(certificate.z, certificate.initial_depth)
    for depth, upper in enumerate(profiles, 1):
        if depth >= 2:
            early += upper[-4 % len(upper)]
    require(Fraction(early, SCALE) < certificate.early_sum, 'sum at -4 through initial depth')

    modulus = len(upper)
    exponent = certificate.height_exponent
    for n in range(1, modulus, 3):
        representative = n if n >= 4 else n + modulus
        coefficient = certificate.coefficients[representative % certificate.modulus]
        ratio = Fraction(upper[-representative % modulus], SCALE) / (
            certificate.initial_factor * coefficient)
        require(ratio**exponent.denominator <= (representative - 1)**exponent.numerator,
                ('reflected initialization', representative))
    print(f'{depth} rationally enclosed profiles and {modulus // 3:,} representatives passed')


def check_maximum_margin(certificate):
    z = certificate.z
    tail = certificate.next_at_minus_four / (1 - certificate.row_rate)
    gap = z + z**2 + z**2 * (1 - z**2) * (certificate.early_sum + tail)
    require(gap < Fraction(997, 1000), 'maximum induction margin')
    require((2 * z)**certificate.theta_denominator > Fraction(8, 5) and 3**5 < 2**8,
            'strict lower bound for the log-height gain exponent')
    require(1 < 2 * z < Fraction(3, 2) and 3**2 > 2**3,
            'log-height gain exponent lies in (0,1)')
    print(f'Direct tilt {z} has exact maximum-induction factor {gap} below 997/1000')
    print(f'The quantitative exponent theta is strictly above 1/{certificate.theta_denominator}')


if __name__ == '__main__':
    for certificate in (SMALL_TILT, EXTENDED_TILT):
        check_reflected_rows(certificate)
        check_initial_profiles(certificate)
        check_maximum_margin(certificate)
