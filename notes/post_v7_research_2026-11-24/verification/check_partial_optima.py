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


def prefix_groups(low, high, cap, horizon, traces):
    sources = [v for v in range(low + 1, high, 2) if v % 3]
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
    counts = defaultdict(int)
    for v, charge in charges.items():
        terminal = traces[v][0]
        groups[terminal] += charge
        if traces[observed[v][0]][4] < low:
            cut_groups[terminal] += weights[v]
        counts[terminal] += 1
    witness_groups = defaultdict(Fraction)
    for v in witness:
        witness_groups[traces[v][0]] += weights[v]
    require(groups == witness_groups, "the witness must attain each separate group optimum")
    return groups, cut_groups, counts, len(observed)


def bracket(p, y, low, high, cap, horizon, precision):
    traces = {y: (y, 0, 0, y, y), p: None, 1: None}
    groups, cut_groups, counts, observed_size = prefix_groups(low, high, cap, horizon, traces)
    lower = groups.pop(y, Fraction(0))
    cut_lower = cut_groups.pop(y, Fraction(0))
    confirmed_count = counts.pop(y, 0)
    uncertain = unknown_upper(groups, y, precision)
    cut_upper = cut_lower + unknown_upper(cut_groups, y, precision)
    return (lower, lower + uncertain, cut_lower, cut_upper,
            confirmed_count, sum(counts.values()), len(groups), observed_size)


def unknown_upper(groups, target, precision):
    rounded = sum((precision * Fraction(target, terminal) * gain).__ceil__()
                  for terminal, gain in groups.items())
    return Fraction(rounded, precision)


def segment_bracket(vertices, low, high, cap, horizon, precision):
    """Certify all first contacts and the common terminal from one prefix graph."""
    first, *targets = vertices
    target = targets[-1]
    traces = {v: (v, 0, 0, v, v) for v in targets}
    traces.update({first: None, 1: None})
    groups, cuts, counts, edges = prefix_groups(low, high, cap, horizon, traces)
    known = {
        v: (groups.pop(v, Fraction(0)), cuts.pop(v, Fraction(0)), counts.pop(v, 0))
        for v in targets
    }
    combined_lower = combined_cut_lower = Fraction(0)
    factor = Fraction(1)
    layers = []
    for p, v in reversed(list(zip(vertices, targets))):
        lower, cut_lower, confirmed = known[v]
        upper = lower + unknown_upper(groups, v, precision)
        cut_upper = cut_lower + unknown_upper(cuts, v, precision)
        layers.append((p, v, confirmed, (lower, upper, cut_lower, cut_upper)))
        combined_lower += factor * lower
        combined_cut_lower += factor * cut_lower
        factor *= power_gain(1, odd_edge(p)[1])
    combined_upper = combined_lower + unknown_upper(groups, target, precision)
    combined_cut_upper = combined_cut_lower + unknown_upper(cuts, target, precision)
    return ((combined_lower, combined_upper, combined_cut_lower, combined_cut_upper),
            list(reversed(layers)), edges, sum(counts.values()))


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


def first_descent_segment(start):
    require(start > 1 and start % 2, "the first-descent start must be odd and greater than one")
    vertices = [start]
    for _ in range(4096):
        vertices.append(odd_edge(vertices[-1])[0])
        if vertices[-1] < start:
            return vertices
    raise ArithmeticError("first odd descent was not observed within 4,096 odd steps")


def run_segment(vertices, bits, cap, horizons):
    low = 2**bits
    require(max(vertices) < low, "the observed segment must be below the source band")
    physical_cap = None if cap is None else cap * low
    require(physical_cap is None or 3 * max(vertices[:-1]) + 1 <= physical_cap,
            "the observed segment must fit under the common peak cap")
    keys = ("lower", "upper", "first_exit_lower", "first_exit_upper")
    rows = []
    for horizon in horizons:
        bounds, layers, edges, pending = segment_bracket(
            vertices, low, 2 * low, physical_cap, horizon, 10**15
        )
        rows.append({
            "horizon": horizon, "observed_odd_edges": edges, "unresolved_candidates": pending,
            "combined": dict(zip(keys, map(serialize, bounds))),
            "marks": [{"parent": p, "target": y, "confirmed_candidates": n,
                       **dict(zip(keys, map(serialize, limits)))}
                      for p, y, n, limits in layers],
        })
    return {"segment": vertices, "scale_bits": bits, "cap_multiple": cap, "brackets": rows}


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--bits", nargs="+", type=int, default=[11, 13, 15])
    parser.add_argument("--horizons", nargs="+", type=int, default=[1, 2, 4, 8, 16, 32, 64])
    parser.add_argument("--cap", type=int)
    fixture_args = parser.add_mutually_exclusive_group()
    fixture_args.add_argument("--pair", nargs=2, action="append", type=int,
                              metavar=("PARENT", "TARGET"))
    fixture_args.add_argument("--segment", type=int, metavar="ODD_START",
                              help="reuse one prefix graph for its full first-descent excursion")
    parser.add_argument("--prefix-only", action="store_true")
    args = parser.parse_args()
    require(all(7 <= b <= 20 for b in args.bits), "checked scales are 2^7 through 2^20")
    require(all(1 <= h <= 4096 for h in args.horizons), "positive bounded horizons")
    require(args.cap is None or args.cap >= 3, "ordinary cap at least 3X")
    scales = sorted(set(args.bits))
    horizons = sorted(set(args.horizons))
    if args.segment is not None:
        vertices = first_descent_segment(args.segment)
        verify_fixture(*vertices[-2:])
        cases = [run_segment(vertices, bits, args.cap, horizons) for bits in scales]
        print(json.dumps(cases, indent=2, sort_keys=True))
        return

    fixtures = args.pair or FIXTURES
    for p, y in fixtures:
        verify_fixture(p, y)
        require(2**min(args.bits) > max(p, y), "source bands must lie above the parent and target")
    cases = [run_case(p, y, bits, args.cap, horizons, 10**15, not args.prefix_only)
             for p, y in fixtures for bits in scales]
    print(json.dumps(cases, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
