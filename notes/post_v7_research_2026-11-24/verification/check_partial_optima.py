"""Finite antichain brackets from a right-censored actual orbit graph."""

from argparse import ArgumentParser
from collections import defaultdict
from fractions import Fraction
import json

from check_antichain_optima import FIXTURES, build_graph, independent_ordinary_graph
from check_antichain_optima import odd_edge, optimize, power_gain, require, serialize


def explored_edges(sources, stops, horizon):
    observed = {}
    for source in sources:
        state = source
        for _ in range(horizon):
            if state in stops:
                break
            if state not in observed:
                observed[state] = odd_edge(state)
            state = observed[state][0]
    return observed


def trace_through_prefix(source, observed, known):
    path = []
    seen = set()
    state = source
    while state not in known and state in observed and state not in seen:
        seen.add(state)
        path.append(state)
        state = observed[state][0]
    if state not in known:
        known[state] = None if state in seen else (state, 0, 0, state, state)
    trace = known[state]
    for node in reversed(path):
        if trace is not None:
            terminal, depth, exponent, peak, odd_peak = trace
            trace = (terminal, depth + 1, exponent + observed[node][1],
                     max(peak, 3 * node + 1), max(odd_peak, node))
        known[node] = trace


def bracket(p, y, low, high, cap, horizon, precision):
    sources = [v for v in range(low + 1, high, 2) if v % 3]
    traces = {y: (y, 0, 0, y, y), p: None, 1: None}
    observed = explored_edges(sources, traces, horizon)
    for v in sources:
        trace_through_prefix(v, observed, traces)
    model = {v: trace[1:4] for v, trace in traces.items() if trace is not None}
    weights = {v: power_gain(model[v][0], model[v][1]) for v in sources
               if v in model and (cap is None or model[v][2] <= cap)}
    all_links = build_graph(model, weights)
    for source, (following, _) in all_links.items():
        require(traces[source][0] == traces[following][0], ("inconsistent terminal", source, following))
    links = {v: relation[0] for v, relation in all_links.items()}
    _, witness, charges = optimize(weights, links, {v: model[v][0] for v in weights})
    groups = defaultdict(Fraction)
    cut_groups = defaultdict(Fraction)
    confirmed_count = 0
    unresolved_count = 0
    for v, charge in charges.items():
        terminal = traces[v][0]
        groups[terminal] += charge
        if traces[observed[v][0]][4] < low:
            cut_groups[terminal] += weights[v]
        if terminal == y:
            confirmed_count += 1
        else:
            unresolved_count += 1
    lower = groups.pop(y, Fraction(0))
    cut_lower = cut_groups.pop(y, Fraction(0))
    require(lower == sum((weights[v] for v in witness if traces[v][0] == y), Fraction(0)),
            "confirmed witness does not attain its lower bound")
    uncertain = unknown_upper(groups, y, precision)
    cut_upper = cut_lower + unknown_upper(cut_groups, y, precision)
    return (lower, lower + uncertain, cut_lower, cut_upper,
            confirmed_count, unresolved_count, len(groups), len(observed))


def unknown_upper(groups, target, precision):
    rounded = sum((precision * Fraction(target, terminal) * gain).__ceil__()
                  for terminal, gain in groups.items())
    return Fraction(rounded, precision)


def full_reference(p, y, low, high, cap):
    paths, weights, first_exit = independent_ordinary_graph(y, p, low, high, cap)
    counts = {v: paths[v][1] for v in weights}
    nearest, links = {}, {}
    for v in sorted(weights, key=counts.__getitem__):
        state, walked = odd_edge(v)[0], []
        while state != y and state not in nearest:
            walked.append(state)
            state = odd_edge(state)[0]
        following = nearest.get(state)
        if following is not None:
            links[v] = following
        for node in walked:
            nearest[node] = following
        nearest[v] = v
    cut_weight = sum((weights[v] for v in first_exit), Fraction(0))
    return optimize(weights, links, counts)[0], cut_weight


def run_case(p, y, bits, cap, horizons, precision, include_reference):
    low, high = 2**bits, 2**(bits + 1)
    maximum = None if cap is None else cap * low
    reference = full_reference(p, y, low, high, maximum) if include_reference else None
    output = []
    previous_lower, previous_upper = Fraction(0), None
    for horizon in horizons:
        lower, upper, cut_lower, cut_upper, confirmed, unresolved, terminals, observed = bracket(
            p, y, low, high, maximum, horizon, precision)
        require(previous_lower <= lower <= upper, ("bad optimum interval", p, y, bits, cap, horizon))
        relative = None
        if reference is not None:
            exact, exact_cut = reference
            require(lower <= exact <= upper and cut_lower <= exact_cut <= cut_upper,
                    ("finite bracket disagreement", p, y, bits, cap, horizon))
            relative = float((upper - lower) / exact) if exact else None
        if previous_upper is not None:
            require(upper <= previous_upper + Fraction(terminals, precision),
                    ("upper rises beyond outward rounding", p, y, bits, cap, horizon))
        output.append({
            "horizon": horizon, "confirmed_candidates": confirmed,
            "unresolved_candidates": unresolved, "unresolved_terminals": terminals,
            "observed_odd_edges": observed, "lower": serialize(lower), "upper": serialize(upper),
            "first_exit_lower": serialize(cut_lower), "first_exit_upper": serialize(cut_upper),
            "confirmed_beats_first_exit": lower > cut_upper, "relative_bracket_width": relative,
        })
        previous_lower, previous_upper = lower, upper
    return {"parent": p, "target": y, "scale_bits": bits, "cap_multiple": cap,
            "full_reference": [serialize(value) for value in reference] if reference else None,
            "brackets": output}


def verify_fixture(parent, target):
    require(1 < parent and 1 < target and parent % 2 and target % 2 and odd_edge(parent)[0] == target,
            ("need a distinct odd parent of a nonperiodic target", parent, target))
    state, seen = target, set()
    while state != 1:
        require(state not in seen and len(seen) < 4096, ("target was not certified nonperiodic", target))
        seen.add(state)
        state = odd_edge(state)[0]


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--bits", nargs="+", type=int, default=[11, 13, 15])
    parser.add_argument("--horizons", nargs="+", type=int, default=[1, 2, 4, 8, 16, 32, 64])
    parser.add_argument("--cap", type=int)
    parser.add_argument("--pair", nargs=2, action="append", type=int, metavar=("PARENT", "TARGET"))
    parser.add_argument("--prefix-only", action="store_true")
    args = parser.parse_args()
    require(all(7 <= b <= 20 for b in args.bits), "checked scales are 2^7 through 2^20")
    require(all(1 <= h <= 4096 for h in args.horizons), "positive bounded horizons")
    require(args.cap is None or args.cap >= 3, "ordinary cap at least 3X")
    fixtures = args.pair or FIXTURES
    for p, y in fixtures:
        verify_fixture(p, y)
        require(2**min(args.bits) > max(p, y), "source bands must lie above the parent and target")
    cases = [run_case(p, y, bits, args.cap, sorted(set(args.horizons)), 10**15, not args.prefix_only)
             for p, y in fixtures for bits in sorted(set(args.bits))]
    print(json.dumps(cases, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
