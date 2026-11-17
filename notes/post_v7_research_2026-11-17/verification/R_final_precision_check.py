"""Exact finite constants only; general proofs are in the English note."""
from fractions import Fraction
import json
checks = {
    "log2_3_lt_5_over_3": 3**3 < 2**5,
    "four_piece_clock_lt_eight": 5**4 < 2**3 * 3**4,
    "growing_budget_margin": Fraction(1,13)-Fraction(3,8)*Fraction(4,9)**2 == Fraction(1,351),
    "depth23_total": Fraction(19844)+Fraction(27,2)==Fraction(39715,2),
    "depth23_total_lt19858": Fraction(39715,2)<19858,
    "width_identity_complete_residues": all(sum((3*i+3)//4 for i in range(4*q+r)) == (3*(4*q+r)**2)//8 for q in range(100) for r in range(4)),
}
if not all(checks.values()):
    raise RuntimeError(checks)
print(json.dumps({"status":"passed", "checks":checks, "scope":"Exact constants plus finite width-identity examples only; the all-s identity follows from the four-residue algebra in the paper proof."}, indent=2))
