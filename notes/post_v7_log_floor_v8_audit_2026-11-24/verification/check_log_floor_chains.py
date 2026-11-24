"""Exact full-graph connector checks for the critical log-floor obstruction."""

from functools import cache
from itertools import product


def require(test, witness):
    if not test:
        raise ArithmeticError(witness)


@cache
def unit_exponents(depth):
    modulus = 3**depth
    order = 2 * 3**(depth - 1)
    table = {pow(2, e, modulus): e for e in range(1, order + 1)}
    require(len(table) == order and table[1] == order, ("unit order", depth))
    return table


def inverse_unit(y, exponent):
    x, remainder = divmod((y << exponent) - 1, 3)
    numerator = 3 * x + 1
    require(
        remainder == 0 and x > 0 and x % 2 == 1 and x % 3 != 0
        and numerator >> exponent == y and (numerator & -numerator) == 1 << exponent,
        ("actual unit edge", x, y, exponent),
    )
    return x


def full_graph_chain(source, target, length):
    k, r = source
    ell, a = target
    source_modulus = 3**k
    target_modulus = 3**ell
    e = unit_exponents(ell)[-2 * pow(a, -1, target_modulus) % target_modulus]
    f = unit_exponents(k + 1)[-(3 * r + 1) % (3 * source_modulus)]
    if f == 1:
        f += 2 * source_modulus

    modulus = 3**max(ell, k + length + 1)
    residue = -2 * pow(2, -e, modulus) % modulus
    n = residue if residue % 2 else residue + modulus
    require(
        n % target_modulus == a and n < 2 * modulus
        and (n << e) + 2 >= modulus,
        ("least odd representative and its height", source, target, length),
    )
    y = inverse_unit(n, e)
    for i in range(length):
        require((y + 1) % 3**(k + length - i) == 0, ("backbone", y, i))
        backbone = inverse_unit(y, 1)
        side = inverse_unit(y, f)
        require(backbone != side and side % source_modulus == r, ("side", y, i))
        require(side < (1 << (e + f + 1)) * modulus, ("side height", y, i))
        y = backbone
    require((y + 1) % source_modulus == 0, ("last backbone state", y))


if __name__ == "__main__":
    balls = [(depth, r) for depth in range(1, 5)
             for r in range(1, 3**depth) if r % 3 != 0]
    lengths = (1, 2, 4, 8)
    for source, target, length in product(balls, balls, lengths):
        full_graph_chain(source, target, length)
    print(f"{len(balls)**2 * len(lengths):,} full-graph chains passed")
    print(f"{len(balls)**2 * sum(lengths):,} exact two-parent rows passed")
