#!/usr/bin/env python3
"""Exact finite checks behind the atom-floor => logarithmic-density implication.

The implication (Weaver, rStation Paper 12 v1, Section 2; re-derived locally in
notes/post_v7_research_2026-11-17/agents/C_ATOM_TO_LOG_DENSITY_EN.md) rests on
one identification:

    k-letter positive-exponent words a = (a_1..a_k) with
        Y_k(a) := sum_{m=1..k} 3^(m-1) 2^(-(a_1+..+a_m))  ==  v   (mod 3^k)
    are exactly the words along which v has an integer Syracuse ancestor u at
    depth k (first inverse exponent a_1), u is positive and odd, the forward
    valuations of u are the reversed word, and 3^k u = 2^A v - C_w, C_w >= 0.

Part A checks that identification by brute force on a finite window, using two
independent formulas (integer inverse steps versus the modular sum).
Part B recomputes the Syracuse law exactly (rational arithmetic, complete
exponent periods) for small depth and compares with the floating-point table
produced by syracuse_atoms.cpp.
Part C evaluates the two elementary constants of the tail estimate.

Only Python's standard library is used. Everything here is finite arithmetic;
it illustrates and does not replace the paper proof.
"""
from fractions import Fraction
from itertools import product
import sys


def nu2(n: int) -> int:
    return (n & -n).bit_length() - 1


def syracuse(n: int) -> int:
    m = 3 * n + 1
    return m >> nu2(m)


def inverse_path(v: int, word):
    """Follow inverse steps y -> (2^e y - 1)/3; return the source or None."""
    y = v
    for e in word:
        t = (1 << e) * y - 1
        if t % 3:
            return None
        y = t // 3
    return y


def modular_sum(word, k: int) -> int:
    mod = 3 ** k
    inv2 = pow(2, -1, mod)
    total, acc = 0, 0
    for m, a in enumerate(word, start=1):
        acc += a
        total += 3 ** (m - 1) * pow(inv2, acc, mod)
    return total % mod


def affine_constant(forward_word):
    c, a = 0, 0
    for e in forward_word:
        c = 3 * c + (1 << a)
        a += e
    return c, a


def part_a() -> None:
    targets = [v for v in range(5, 200, 2) if v % 3]
    cap, checked, legal = 6, 0, 0
    for k in (1, 2, 3, 4):
        for v in targets:
            sources = set()
            for word in product(range(1, cap + 1), repeat=k):
                checked += 1
                u = inverse_path(v, word)
                congruent = modular_sum(word, k) == v % 3 ** k
                assert (u is not None) == congruent, (k, v, word)
                if u is None:
                    continue
                legal += 1
                assert u > 0 and u % 2 == 1, (k, v, word, u)
                # forward replay: valuations are the reversed word, endpoint is v
                x, forward = u, []
                for _ in range(k):
                    forward.append(nu2(3 * x + 1))
                    x = syracuse(x)
                assert x == v and tuple(forward) == tuple(reversed(word))
                c, a = affine_constant(forward)
                assert 3 ** k * u == (1 << a) * v - c and c >= 0
                assert Fraction(1, u) >= Fraction(3 ** k, (1 << a) * v)
                assert u <= (1 << a) * v
                assert u not in sources          # distinct words, distinct sources
                sources.add(u)
    print(f"Part A: {checked:,} words tested, {legal:,} legal; "
          "integer ancestry and the modular congruence agree on every word")


def exact_law(depth: int):
    """Exact P_n on Z/3^n for n = 0..depth, summing complete exponent periods."""
    laws = [[Fraction(1)]]
    for n in range(1, depth + 1):
        mod, period = 3 ** n, 2 * 3 ** (n - 1)
        geometric = Fraction(1) / (1 - Fraction(1, 2 ** period))
        prev, cur = laws[-1], [Fraction(0)] * mod
        for x in range(mod):
            if x % 3 == 0:
                continue
            z, acc = x, Fraction(0)
            for j in range(1, period + 1):
                z = 2 * z % mod
                if z % 3 == 1:
                    acc += Fraction(1, 2 ** j) * prev[(z - 1) // 3]
            cur[x] = acc * geometric
        assert sum(cur) == 1
        laws.append(cur)
    return laws


def part_b() -> None:
    laws = exact_law(5)
    float_minima = {2: 0.285714285714, 3: 0.164589556082,
                    4: 0.144916114247, 5: 0.108033920103}
    for n in range(2, 6):
        mod = 3 ** n
        units = [(laws[n][x] * mod, x) for x in range(mod) if x % 3]
        low, arg = min(units)
        high, argmax = max(units)
        assert argmax == mod - 1, "maximum is expected at -1"
        assert abs(float(low) - float_minima[n]) < 1e-11
        shown = str(low) if n <= 3 else f"{float(low):.12f}"
        print(f"Part B: depth {n}: exact minimum of 3^n P_n on units = {shown} "
              f"at x = {arg}; maximum at x = -1")
    assert laws[2][7] * 9 == Fraction(2, 7)
    # martingale property: P_{n-1}(x) is the sum of P_n over the three lifts
    for n in range(2, 6):
        low_mod = 3 ** (n - 1)
        for x in range(low_mod):
            assert laws[n - 1][x] == sum(laws[n][x + t * low_mod] for t in range(3))
    print("Part B: lifts sum to the coarser atom at every depth (exact)")


def part_c() -> None:
    # E[(4/3)^a] for Pr(a=j)=2^-j is sum (2/3)^j = 2, so
    # Pr(a_1+..+a_n > log2(X/v)) <= 2^n (X/v)^(-log2(4/3)).
    partial = sum(Fraction(2, 3) ** j for j in range(1, 200))
    assert 2 - partial < Fraction(1, 10 ** 30)
    assert Fraction(4, 3) ** 3 > 2                 # log2(4/3) > 1/3
    assert sum(Fraction(2 ** i, 1) / f for i, f in enumerate((1, 1, 2, 6))) > 6
    # exp(2) > 1 + 2 + 2 + 8/6 > 6, hence log(6)/8 < 1/4 < 1/3 < log2(4/3)
    print("Part C: E[(4/3)^a] = 2, log2(4/3) > 1/3, log(6)/8 < 1/4 (exact comparisons)")


if __name__ == "__main__":
    part_a()
    part_b()
    part_c()
    print("PASS")
    sys.exit(0)
