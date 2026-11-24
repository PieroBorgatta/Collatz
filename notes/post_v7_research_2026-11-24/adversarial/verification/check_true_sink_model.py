"""Independent raw-CRT verification of provisional sink coefficients."""

from fractions import Fraction

from true_sink_band_model import band_terms


def shortcut(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def provisional(value, scaled, horizon, upper):
    for _ in range(horizon):
        scaled *= Fraction(3 if value % 2 else 1, 2)
        value = shortcut(value)
        if value % 2 and 1 <= scaled < upper:
            return False
    return True


def direct_value(value, scaled, horizon, upper):
    own = Fraction(1) if value % 2 and value % 3 and 1 <= scaled < upper else Fraction(0)
    if horizon == 0:
        return own
    children = direct_value(2 * value, 2 * scaled, horizon - 1, upper) / 2
    if (2 * value - 1) % 3 == 0:
        odd_parent = (2 * value - 1) // 3
        children += Fraction(3, 2) * direct_value(
            odd_parent, Fraction(2, 3) * scaled, horizon - 1, upper
        )
    return max(own, children)


def compare(backward, forward, upper):
    expected, _ = band_terms(backward, forward, upper)
    boundaries = {Fraction(1), upper}
    for clock in range(1, forward + 1):
        for count in range(clock + 1):
            multiplier = Fraction(3**count, 2**clock)
            if clock <= backward:
                boundaries.update(
                    cut for cut in (multiplier, upper * multiplier) if 1 < cut < upper
                )
            boundaries.update(
                cut for cut in (1 / multiplier, upper / multiplier) if 1 < cut < upper
            )
    points = sorted(boundaries)
    modulus = 2 ** (forward + 1) * 3 ** (backward + 1)
    for left, right in zip(points, points[1:]):
        midpoint = (left + right) / 2
        weight = Fraction(0)
        for residue in range(1, modulus, 2):
            if residue % 3 and provisional(residue + modulus, midpoint, forward, upper):
                weight += direct_value(residue + modulus, midpoint, backward, upper)
        actual = weight / modulus
        predicted = next(term.coefficient for term in expected if term.left < midpoint < term.right)
        if actual != predicted:
            raise ArithmeticError((backward, forward, upper, midpoint, actual, predicted))
    return len(points) - 1


if __name__ == "__main__":
    inspected = 0
    for ratio in (Fraction(5, 4), Fraction(3, 2), Fraction(2), Fraction(5, 2)):
        for backward_depth, forward_horizon in ((0, 0), (0, 3), (1, 2), (2, 4), (3, 5)):
            inspected += compare(backward_depth, forward_horizon, ratio)
        print(f"R={ratio} provisional sink raw CRT PASS", flush=True)
    print(f"exact interval comparisons={inspected}", flush=True)
