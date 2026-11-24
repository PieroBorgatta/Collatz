"""Compare independent exact ordinary-map optima with the shared-prefix outputs."""

from argparse import ArgumentParser
from fractions import Fraction
import json
from pathlib import Path


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def compare(reference_path, primary_dir):
    reference = json.loads(reference_path.read_text())
    checks = []
    for case in reference["cases"]:
        bits, cap = case["scale_bits"], case["cap_multiple"]
        shared_path = primary_dir / f"partial_{bits}_{cap}.json"
        shared_list = json.loads(shared_path.read_text())
        require(len(shared_list) == 1, ("not a single fixed-input case", shared_path))
        shared = shared_list[0]
        require(shared["segment"] == reference["vertices"], "excursion changed")
        rows = [(row, row["candidates"]) for row in case["rows"]]
        for stage in shared["brackets"]:
            pairs = [(result, source, candidate_count)
                     for (result, candidate_count), source in
                     zip(rows, stage["marks"], strict=True)]
            pairs.append((case["common"], stage["combined"], None))
            closed_optima = closed_cuts = 0
            for result, bracket, count in pairs:
                if count is not None:
                    require((result["parent"], result["target"]) ==
                            (bracket["parent"], bracket["target"]), "mark changed")
                    require(bracket["confirmed_candidates"] <= count,
                            ("overcounted marked sources", bits, cap, stage["horizon"]))
                    if not stage["unresolved_candidates"]:
                        require(bracket["confirmed_candidates"] == count,
                                ("closed source census mismatch", bits, cap, stage["horizon"]))
                opt = Fraction(result["optimum"])
                cut = Fraction(result["first_exit_gain"])
                lo, hi = Fraction(bracket["lower"]), Fraction(bracket["upper"])
                lo_cut = Fraction(bracket["first_exit_lower"])
                hi_cut = Fraction(bracket["first_exit_upper"])
                require(lo <= opt <= hi and lo_cut <= cut <= hi_cut,
                        ("independent value outside bracket", bits, cap, stage["horizon"],
                         result.get("target"), opt, cut, lo, hi, lo_cut, hi_cut))
                closed_optima += lo == hi
                closed_cuts += lo_cut == hi_cut
            checks.append({
                "bits": bits, "cap": cap, "horizon": stage["horizon"],
                "prefix_pending": stage["unresolved_candidates"],
                "accepted_optimum_and_cut_pairs": len(pairs),
                "closed_optima": closed_optima, "closed_cuts": closed_cuts,
            })
    return checks


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("prefix_output_directory", type=Path)
    parser.add_argument("flow_references", nargs="+", type=Path)
    args = parser.parse_args()
    checks = []
    for filename in args.flow_references:
        checks.extend(compare(filename, args.prefix_output_directory))
    print(json.dumps(checks, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
