#!/usr/bin/env python3
"""Exact check of the row certificate at the slightly larger tilt z' = 515001/1000000.

Purpose.  The Green weight h_sigma does not depend on the tilt z; the tilt
only enters the analysis through theta(z) = ln(2z)/ln(log_2 3), and the
power-floor upper bound is proved for 1 <= sigma < 1 + theta(z) whenever
the row certificate (3)-(4) holds at z.  This script reruns the three
exact checks of check_direct_tilt.py with z' in place of 103/200 and the
27 potential coefficients multiplied by 100001/100000, all other
certificate constants unchanged.  Since theta(z') > theta(103/200), a pass
shows that the same proof covers sigma = 1 + theta(103/200) as well.

Exact rational and integer arithmetic only.  Run from the repository or
archive root:  python3 -B notes/v8_release_2026-12-02/verification/check_perturbed_tilt.py
"""
from dataclasses import replace
from fractions import Fraction
from math import log
from pathlib import Path
from runpy import run_path

ROOT = Path(__file__).resolve().parents[3]
base = run_path(str(ROOT / "notes/post_v7_log_floor_v8_audit_2026-11-24/verification/check_direct_tilt.py"))
old = base["EXTENDED_TILT"]
Z_NEW = Fraction(515001, 1000000)
SCALE_UP = Fraction(100001, 100000)
new = replace(old, z=Z_NEW, coefficients={k: v * SCALE_UP for k, v in old.coefficients.items()})
assert old.z == Fraction(103, 200) and new.z > old.z

base["check_reflected_rows"](new)
base["check_initial_profiles"](new)
base["check_maximum_margin"](new)

g = log(3) / log(2)
theta_old, theta_new = log(2 * 103 / 200) / log(g), log(2 * float(Z_NEW)) / log(g)
# exact comparison behind theta_new > theta_old: 2 z' > 2 z
assert 2 * Z_NEW > 2 * old.z
print(f"theta(103/200) = {theta_old:.10f} < theta({Z_NEW}) = {theta_new:.10f}  (floating point, for display)")
print("RESULT: PASS")
