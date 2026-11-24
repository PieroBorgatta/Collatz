"""Check exact addition of the marked optima along a single observed segment."""

from argparse import ArgumentParser
from fractions import Fraction
import json
from math import comb
from pathlib import Path

from check_antichain_optima import odd_edge, power_gain, require, run_case, serialize
from check_bottom_calibration import census
from check_partial_optima import bracket, segment_bracket, verify_fixture


BRACKET_KEYS = ("lower", "upper", "first_exit_lower", "first_exit_upper")
PRECISION = 10**15


def shared_bracket(cases, first, cutoff, cap, horizon):
    vertices = [first, *(case["target"] for case in cases)]
    bounds, marks, edges, unresolved = segment_bracket(
        vertices, cutoff, 2 * cutoff, cap, horizon, PRECISION
    )
    closed = strict = 0
    for case, (_, v, _, limits) in zip(cases, marks):
        lo, hi, cut_lo, cut_hi = limits
        require(lo <= Fraction(case["optimum"]) <= hi
                and cut_lo <= Fraction(case["first_exit_gain"]) <= cut_hi,
                ("shared prefix intervals must contain the marked exact values", v, horizon))
        closed += lo == hi
        strict += lo > cut_hi
    return (bounds, {
        "observed_edges": edges,
        "unresolved_candidates": unresolved,
        "closed_layer_optima": closed,
        "strict_layer_advantages": strict,
    })


def compare_prefixes(cases, layer_prefixes, factors, first, target, cutoff, cap, exact):
    require(len(layer_prefixes) == len(cases), "supply one prefix result per marked edge")
    horizons = [entry["horizon"] for entry in layer_prefixes[0]["brackets"]]
    totals = [[Fraction(0) for _ in BRACKET_KEYS] for _ in horizons]
    for case, prefix, factor in zip(cases, layer_prefixes, factors):
        require((prefix["parent"], prefix["target"], prefix["scale_bits"], prefix["cap_multiple"])
                == (case["excluded_parent"], case["target"], case["cutoff_bits"],
                    case["peak_cap_multiplier"]), "the prefix fixture must match the completed one")
        require([entry["horizon"] for entry in prefix["brackets"]] == horizons,
                "all marks must have the same tested horizons")
        for total, entry in zip(totals, prefix["brackets"]):
            for index, key in enumerate(BRACKET_KEYS):
                total[index] += factor * Fraction(entry[key])

    physical_cap = None if cap is None else cap * cutoff
    output = []
    for horizon, total in zip(horizons, totals):
        direct = bracket(first, target, cutoff, 2 * cutoff, physical_cap, horizon, PRECISION)[:4]
        shared, stats = shared_bracket(cases, first, cutoff, physical_cap, horizon)
        for source in (total, direct, shared):
            require(source[0] <= exact[0] <= source[1] and source[2] <= exact[1] <= source[3],
                    ("combined prefix bounds must contain the completed optimum and cut", horizon))
        output.append({
            "horizon": horizon,
            "transported_layer_bounds": dict(zip(BRACKET_KEYS, map(serialize, total))),
            "direct_union_bounds": dict(zip(BRACKET_KEYS, map(serialize, direct))),
            "shared_prefix_bounds": dict(zip(BRACKET_KEYS, map(serialize, shared))),
            "shared_prefix_stats": stats,
            "strict_advantage_by_layers": total[0] > total[3],
            "strict_advantage_direct": direct[0] > direct[3],
            "strict_advantage_shared": shared[0] > shared[3],
        })
    return output


def check_bottom_moments(cases, layers, factors, first, target):
    require(len(cases) == len(layers), "supply one bottom result per marked edge")
    cutoff = layers[0]["cutoff"]
    bits = cutoff.bit_length() - 1
    require(cutoff == 2**bits and cutoff > max(case["excluded_parent"] for case in cases)
            and cutoff > target, "the common dyadic bottom cutoff must contain the segment")
    direct = census(first, target, bits)
    moments = [Fraction(0) for _ in range(3)]
    true_mean = Fraction(0)
    peak_tail = {cut: Fraction(0) for cut in direct["bottom_peak_tail_mean"]}
    for index, (case, layer, factor) in enumerate(zip(cases, layers, factors)):
        require((layer["excluded_parent"], layer["target"], layer["cutoff"])
                == (case["excluded_parent"], case["target"], cutoff),
                "the bottom census must follow the same marked edges at a common cutoff")
        require(set(layer["bottom_peak_tail_mean"]) == set(peak_tail), "peak cuts must match")
        discount = factor * Fraction(layer["target"], target)
        suffix_odds = len(cases) - 1 - index
        source_moments = list(map(Fraction, layer["mean_bottom_suffix_weights"]))
        for order, _ in enumerate(moments):
            moments[order] += discount * sum(
                comb(order, j) * suffix_odds**(order - j) * source_moments[j]
                for j in range(order + 1)
            )
        true_mean += discount * Fraction(layer["mean_bottom_true_weights"])
        for cut in peak_tail:
            peak_tail[cut] += discount * Fraction(layer["bottom_peak_tail_mean"][cut])
    require(list(map(serialize, moments)) == direct["mean_bottom_suffix_weights"],
            "the transported bottom suffix moments do not add")
    require(serialize(true_mean) == direct["mean_bottom_true_weights"],
            "the transported true correction means do not add")
    require({cut: serialize(value) for cut, value in peak_tail.items()} == direct["bottom_peak_tail_mean"],
            "the transported peak tails do not add")
    for key in ("eligible_entrances", "marked_sources"):
        require(direct[key] == sum(layer[key] for layer in layers), ("bottom counts do not add", key))
    return direct


def check_segment(cases, layer_prefixes, bottom_layers):
    require(bool(cases), "the segment must contain at least one edge")
    first = cases[0]["excluded_parent"]
    target = cases[-1]["target"]
    bits = cases[0]["cutoff_bits"]
    cap = cases[0]["peak_cap_multiplier"]
    cutoff = 2**bits
    parent = first
    exponents = []
    for case in cases:
        require(case["cutoff_bits"] == bits and case["peak_cap_multiplier"] == cap,
                "the source band and peak cap must be common")
        require(case["excluded_parent"] == parent and 1 < parent < cutoff and parent % 2,
                "the cases must be ordered successive odd edges below the band")
        following, exponent = odd_edge(parent)
        require(following == case["target"], ("unexpected odd edge", parent, following))
        require(cap is None or 3 * parent + 1 <= cap * cutoff,
                "the supplied segment must fit under the common cap")
        parent = following
        exponents.append(exponent)
    require(1 < target < cutoff, "the terminal target must be below the band")
    verify_fixture(cases[-1]["excluded_parent"], target)

    optimum = cut_gain = Fraction(0)
    transport = Fraction(1)
    factors = []
    for case, exponent in zip(reversed(cases), reversed(exponents)):
        factors.append(transport)
        optimum += transport * Fraction(case["optimum"])
        cut_gain += transport * Fraction(case["first_exit_gain"])
        transport *= power_gain(1, exponent)

    traces = {target: (0, 0, target), first: None, 1: None}
    combined = run_case(first, target, bits, traces, cap, horizons=())
    require(Fraction(combined["optimum"]) == optimum, "transported optima do not add")
    require(Fraction(combined["first_exit_gain"]) == cut_gain, "transported cut gains do not add")
    for key in ("candidates", "first_exit_size"):
        require(combined[key] == sum(case[key] for case in cases), ("counts do not add", key))
    result = {
        "segment_length": len(cases),
        "excluded_earliest_state": first,
        "terminal_target": target,
        "cutoff_bits": bits,
        "peak_cap_multiplier": cap,
        "optimum": serialize(optimum),
        "first_exit_gain": serialize(cut_gain),
        "candidates": combined["candidates"],
        "first_exit_size": combined["first_exit_size"],
        "witness_size": combined["witness_size"],
        "witness_sha256": combined["witness_sha256"],
    }
    if layer_prefixes is not None:
        result["prefix_comparison"] = compare_prefixes(
            cases, layer_prefixes, reversed(factors), first, target, cutoff, cap, (optimum, cut_gain)
        )
    if bottom_layers is not None:
        result["combined_bottom"] = check_bottom_moments(
            cases, bottom_layers, reversed(factors), first, target
        )
    return result


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("complete_optima", type=Path, help="JSON from check_antichain_optima.py")
    parser.add_argument("--prefix", type=Path, help="JSON from check_partial_optima.py")
    parser.add_argument("--bottom", type=Path, help="JSON from check_bottom_calibration.py")
    args = parser.parse_args()
    cases = json.loads(args.complete_optima.read_text())["cases"]
    prefixes = json.loads(args.prefix.read_text()) if args.prefix is not None else None
    bottom = json.loads(args.bottom.read_text()) if args.bottom is not None else None
    print(json.dumps(check_segment(cases, prefixes, bottom), indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
