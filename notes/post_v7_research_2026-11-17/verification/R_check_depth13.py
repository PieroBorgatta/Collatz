#!/usr/bin/env python3
"""Exact arithmetic for the attributed-packing depth13 application.

The general packing, inverse-tree, and complexity arguments are paper
proofs in DEPTH13_AND_GROWING_BUDGET_EN.md. This script checks precisely
the finite integer/rational certificates used there, not those proofs.
"""
from fractions import Fraction as F
import json


def require(condition, label):
    if not condition:
        raise RuntimeError(label)


def check():
    q = F(59978, 38325)
    rho = F(59, 57)
    require(3**94 < 2**149, 'theta*log2(3)<1')
    entropy_left = 149**2980
    entropy_right = 2**2831 * 94**1880 * 55**1100
    require(entropy_left < entropy_right, 'H2(94/149)<19/20')
    require(59**20 < 2 * 57**20, 'rho^20<2')
    require(59978 * 57**13 < 38325 * 59**13, 'q<rho^13')
    require(1 < q < rho**13, 'positive tree constant')
    require(2*q/(q-1) < 6, 'all distinct word tree constant')
    margin = F(1, 14) - F(9, 128)
    require(margin == F(1, 896), 'description entropy margin')
    c = F(195, 16384)
    b = F(131, 84) - c/2
    t = F(78249, 50000)
    poly_at_t = t*t-b*t-F(3, 2)*c
    require(b == F(1069057, 688128), 'sharpened quadratic coefficient')
    require(poly_at_t == -F(31229039, 35840000000000), 'rational radial lower corollary')
    upper_poly = q*q-b*q-F(3, 2)*c
    require(upper_poly > 0, 'radial upper/lower certificates consistent')
    return {
        'status': 'passed',
        'arithmetic': 'exact Python integers and fractions.Fraction',
        'scope': 'finite coefficients only; general theorems separately proved on paper',
        'packing_source': 'Valbuena pinned public source, ct-packing',
        'theta': '94/149', 'packing_beta': '19/20',
        'rho': str(rho), 'inverse_row_majorant': str(q),
        'entropy_integer_comparison': {
            'left': '149^2980', 'right': '2^2831*94^1880*55^1100',
            'left_bit_length': entropy_left.bit_length(),
            'right_bit_length': entropy_right.bit_length(),
            'strict_less': True},
        'inverse_depth_denominator': 13,
        'distinct_word_constant_upper': '6',
        'growing_piece_coefficient': '3/8',
        'source_bit_entropy_margin': str(margin),
        'radial_sharpening': {'c': str(c), 'B': str(b),
                              'polynomial_at_1.56498': str(poly_at_t)},
        'optimality_claim': False}


if __name__ == '__main__':
    print(json.dumps(check(), indent=2, sort_keys=True))
