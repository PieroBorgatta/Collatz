"""Replay nested marked optima inside an exhaustive finite physical cap."""

from argparse import ArgumentParser
from collections import defaultdict
from fractions import Fraction
import json

from check_antichain_optima import FIXTURES, build_graph, odd_edge, power_gain, require, serialize
from check_partial_optima import full_reference, trace_through_prefix, verify_fixture


def increase(node, weight, parents, chosen_weights, best, children):
    chosen_weights[node] = weight
    increment = max(weight, children[node]) - best[node]
    while increment:
        best[node] += increment
        if node not in parents:
            return increment
        node = parents[node]
        children[node] += increment
        increment = max(chosen_weights.get(node, 0), children[node]) - best[node]
    return Fraction(0)


def run_target(parent, target, low, ceilings, observed, reference_limits):
    status = {target: (target, 0, 0, target, target), parent: None, 1: None}
    candidates = []
    for v in range(low + 1, ceilings[-1], 2):
        if v % 3:
            trace_through_prefix(v, observed, status)
            if status[v] is not None and status[v][0] == target:
                candidates.append(v)
    traces = {v: row[1:4] for v, row in status.items()
              if row is not None and row[0] == target}
    links = {v: row[0] for v, row in build_graph(traces, candidates).items()}
    pending = iter(sorted(candidates, key=lambda v: status[v][3]))
    current = next(pending, None)
    children, best = defaultdict(Fraction), defaultdict(Fraction)
    weights = {}
    optimum, first_cut = Fraction(0), Fraction(0)
    out = []
    for ceiling in ceilings:
        while current is not None and status[current][3] <= 3 * ceiling:
            depth, exponent, _ = traces[current]
            weight = power_gain(depth, exponent)
            optimum += increase(current, weight, links, weights, best, children)
            if status[observed[current][0]][4] < low:
                first_cut += weight
            current = next(pending, None)
        if ceiling in reference_limits:
            exact, cut = full_reference(parent, target, low, ceiling, 3 * ceiling)
            require((optimum, first_cut) == (exact, cut), ("independent ordinary scan", parent, target, ceiling))
        out.append({"ceiling": ceiling, "ratio": ceiling // low, "ordinary_cap": 3 * ceiling,
                    "candidates": len(weights), "optimum": serialize(optimum), "cut": serialize(first_cut),
                    "optimum_over_cut": float(optimum / first_cut) if first_cut else None,
                    "independent_ordinary_scan": ceiling in reference_limits})
    require(current is None, "a retained finite path breached the largest cap")
    return {"target": target, "excluded_parent": parent, "band_lower_endpoint": low, "results": out}


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--low-bits", type=int, default=11)
    parser.add_argument("--high-bits", type=int, nargs="+", default=[12, 13, 14, 15, 17, 19])
    args = parser.parse_args()
    require(7 <= args.low_bits < min(args.high_bits) <= max(args.high_bits) <= 21,
            "choose nested dyadic bands in the checked finite range")
    low = 2**args.low_bits
    ceilings = sorted({2**bits for bits in args.high_bits})
    observed = {v: odd_edge(v) for v in range(3, ceilings[-1], 2)}
    for parent, target in FIXTURES:
        verify_fixture(parent, target)
        require(max(parent, target) < low, "both roots must be below the band")
    reference_limits = {ceiling for ceiling in ceilings if ceiling <= 2**15}
    rows = [run_target(p, y, low, ceilings, observed, reference_limits) for p, y in FIXTURES]
    print(json.dumps(rows, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
