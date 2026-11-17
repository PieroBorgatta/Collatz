#!/usr/bin/env python3
"""Exact diagnostic for the paper inverse-depth obstruction.

No asymptotic or infinite-tree claim is inferred from this finite replay.
"""

from fractions import Fraction as F
import json


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def check():
    expected = {
        1: (16, 4), 2: (32, 8), 4: (1, 16),
        5: (8, 2), 7: (4, 1), 8: (2, 32),
    }
    rows = []
    for residue, pair in expected.items():
        components = {1: F(0), 2: F(0)}
        allowed = []
        for exponent in range(1, 7):
            numerator = 2**exponent * residue - 1
            if numerator % 3 or numerator % 9 == 0:
                continue
            parent_residue = (numerator // 3) % 3
            require(parent_residue in (1, 2), "unit-parent guard")
            allowed.append(exponent)
            components[parent_residue] += F(3, 2**exponent) / (1 - F(1, 64))
        require(tuple(components[k] * 21 for k in (1, 2)) == pair,
                "component row mismatch")
        target_h = 1 if residue % 3 == 1 else 2
        ratio = (components[1] + 2 * components[2]) / target_h
        require(ratio <= F(11, 7), "weighted row bound")
        rows.append({
            "target_mod9": residue,
            "exponent_classes_mod6_represented_in_1_to_6": allowed,
            "gain_components": [str(components[k]) for k in (1, 2)],
            "weighted_row_ratio": str(ratio),
        })

    q, q0 = F(11, 7), F(40, 21)
    a, low = F(3125, 3456), F(27, 32)
    tests = {
        "weighted_depth_23_high": q**5 * a**23 < 1,
        "weighted_depth_23_low": q**5 * low**23 < 1,
        "raw_depth_33_high": q0**5 * a**33 < 1,
        "raw_depth_33_low": q0**5 * low**33 < 1,
        "raw_depth_32_high_fails": q0**5 * a**32 > 1,
    }
    rho = F(43, 42)
    a20 = F(5, 4)**23 * F(2, 3)**14
    d20 = F(3)**14 / F(2)**23
    c20 = (
        (rho / 2) / (1 - rho / 2)**2
        + sum((rho**s * F(5, 4)**s * F(2, 3)**(14*s//23)
               for s in range(23)), F()) / (1 - rho**23 * a20)
        + sum((rho**s * F(3)**(14*s//23) / F(2)**s
               for s in range(23)), F()) / (1 - rho**23 * d20)
    )
    tests.update({
        "weighted_depth_20_row": q < rho**20,
        "weighted_depth_20_high": rho**23 * a20 < 1,
        "weighted_depth_20_low": rho**23 * d20 < 1,
        "weighted_depth_20_constant_lt_10042": c20 < 10042,
        "recursive_packing_threshold_17_over_27": 3**17 < 2**27,
        "recursive_packing_entropy_lt_20_over_21": (
            27**567 < 2**540 * 10**210 * 17**357
        ),
        "weighted_depth_14_row": q < F(31, 30)**14,
        "weighted_depth_14_occupation_ratio": F(31, 30)**21 < 2,
    })
    for label, passed in tests.items():
        require(passed, label)

    # A separate positive-parent replay checks the modulus guard against
    # direct integer Syracuse arithmetic on a small exact domain.
    direct_checks = 0
    for target in range(1, 300, 2):
        if target % 3 == 0:
            continue
        for exponent in range(1, 19):
            numerator = 2**exponent * target - 1
            legal = numerator % 3 == 0 and numerator % 9 != 0
            if not legal:
                continue
            parent = numerator // 3
            require(parent > 0 and parent % 2 == 1 and parent % 3 != 0,
                    "actual positive odd unit parent")
            value = 3 * parent + 1
            actual_e = (value & -value).bit_length() - 1
            require(actual_e == exponent and value // 2**actual_e == target,
                    "exact observed exponent")
            direct_checks += 1

    return {
        "status": "passed",
        "arithmetic": "fractions.Fraction and exact integers",
        "rows": rows,
        "threshold_comparisons": tests,
        "paper_depth_20_constant": str(c20),
        "direct_parent_checks": direct_checks,
        "scope": "finite diagnostic accompanying the separate general paper proof",
    }


if __name__ == "__main__":
    print(json.dumps(check(), indent=2, sort_keys=True))
