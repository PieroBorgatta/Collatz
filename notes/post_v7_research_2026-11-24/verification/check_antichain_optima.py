"""Exact marked Collatz antichain optima with an ordinary-map dual replay."""

from argparse import ArgumentParser
from collections import defaultdict
from fractions import Fraction
from hashlib import sha256
import json


FIXTURES = [(3, 5), (13, 5), (31, 47)]


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def odd_edge(value):
    even = 3 * value + 1
    exponent = (even & -even).bit_length() - 1
    return even >> exponent, exponent


def ordinary_edge(value):
    return 3 * value + 1 if value % 2 else value // 2


def shortcut_edge(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def extend_odd(value, traces):
    """Memoize the actual suffix to the next known fate."""
    pending = []
    while value not in traces:
        following, exponent = odd_edge(value)
        pending.append((value, following, exponent))
        require(len(pending) < 4096, ("unresolved odd fate", pending[0][0]))
        value = following
    for source, following, exponent in reversed(pending):
        tail = traces[following]
        traces[source] = (
            None if tail is None else
            (tail[0] + 1, tail[1] + exponent, max(source, tail[2]))
        )


def power_gain(depth, exponent):
    return Fraction(3**depth, 2**exponent)


def build_graph(traces, candidates):
    """Link each marked source to its nearest later selected odd source."""
    nearest = {}
    parents = {}
    for source in sorted(candidates, key=lambda v: traces[v][0]):
        following, exponent = odd_edge(source)
        walked = [source]
        distance = exponent
        while following not in nearest and traces[following][0] != 0:
            walked.append(following)
            following, exponent = odd_edge(following)
            distance += exponent
        if following in nearest:
            parent, tail_distance = nearest[following]
            parents[source] = (parent, distance + tail_distance)
        for node in walked:
            # Only non-candidate intermediate results are reused as shortcuts.
            if node != source:
                elapsed = traces[source][1] - traces[node][1]
                parent, full_distance = parents.get(source, (None, distance))
                nearest[node] = (parent, full_distance - elapsed)
        nearest[source] = (source, 0)
    return {v: (p, j) for v, (p, j) in parents.items() if p is not None}


def optimize(weights, links, depth):
    """Tree recursion, primal witness, and nonnegative dual vertex charges."""
    child_values = defaultdict(Fraction)
    charges = {}
    children = defaultdict(list)
    roots = []
    for node in sorted(weights, key=depth.__getitem__, reverse=True):
        subtotal = child_values[node]
        best = max(weights[node], subtotal)
        charges[node] = best - subtotal
        if node in links:
            parent = links[node]
            child_values[parent] += best
            children[parent].append(node)
        else:
            roots.append(node)
    chosen = []
    stack = roots.copy()
    while stack:
        node = stack.pop()
        if weights[node] >= child_values[node]:
            chosen.append(node)
        else:
            stack.extend(children[node])
    total = sum(charges.values(), Fraction(0))
    require(total == sum((weights[v] for v in chosen), Fraction(0)), "primal/dual equality")
    return total, set(chosen), charges


def independent_ordinary_graph(y, p, low, high, peak_cap):
    """Replay the ordinary map and retain an uncompressed path closure."""
    # Ordinary time, odd count, and maximum ordinary state to first y.
    suffixes = {1: None, p: None, y: (0, 0, y)}
    weights = {}
    first_exit = set()
    late_cache = {}
    for v in range(low + (low % 2 == 0), high, 2):
        if v % 3 == 0:
            continue
        path = []
        state = v
        while state not in suffixes:
            path.append(state)
            require(len(path) < 16384, ("unresolved ordinary fate", v))
            state = ordinary_edge(state)
        tail = suffixes[state]
        for previous in reversed(path):
            if tail is not None:
                tail = (tail[0] + 1, tail[1] + previous % 2, max(previous, tail[2]))
            suffixes[previous] = tail
        result = suffixes[v]
        if result is None or (peak_cap is not None and result[2] > peak_cap):
            continue
        elapsed, odds, _ = result
        weights[v] = power_gain(odds, elapsed - odds)
        # Compute the last high odd test with the ordinary map.
        state = ordinary_edge(v)
        path = []
        while state != y and state not in late_cache and not (state % 2 and state >= low):
            path.append(state)
            state = ordinary_edge(state)
        high_later = state != y and late_cache.get(state, True)
        for previous in path:
            late_cache[previous] = high_later
        if not high_later:
            first_exit.add(v)
    return suffixes, weights, first_exit


def verify_by_charges(y, suffixes, weights, witness, charges):
    """Check the upper bound on uncompressed ordinary paths, then the witness."""
    require(set(charges) == set(weights), "independent candidate census")
    require(all(weight >= 0 for weight in charges.values()), "negative dual charge")
    require(witness <= set(weights), "ineligible chosen source")
    used = set()
    support = set()
    for source in weights:
        node = source
        while node not in support:
            support.add(node)
            if node == y:
                break
            node = ordinary_edge(node)
    # A propagated charge covers a vertex iff its route passes through it.
    covered = defaultdict(Fraction, charges)
    for node in sorted(support, key=lambda v: suffixes[v][0], reverse=True):
        require(covered[node] >= weights.get(node, 0), ("uncovered weight", node))
        if node != y:
            covered[ordinary_edge(node)] += covered[node]
    for source in witness:
        node = ordinary_edge(source)
        while node != y and node not in used:
            require(node not in witness, ("comparable witness", source, node))
            used.add(node)
            node = ordinary_edge(node)
    return covered[y], sum((weights[v] for v in witness), Fraction(0))


def finite_forests(y, traces, weights, low, high, peak_cap, horizons):
    """Finite guard and short-precedence forest, independently tested by rescan."""
    depths = {v: traces[v][0] for v in weights}
    late_height = {v: 0 for v in weights}
    for v in sorted(weights, key=depths.__getitem__):
        state, clock = v, 0
        while state != y:
            state, exponent = odd_edge(state)
            clock += exponent
            if state >= low:
                late_height[v] = clock
            if state in late_height:
                later = late_height[state]
                if later:
                    late_height[v] = clock + later
                break
    results = []
    for horizon in horizons:
        # Local peak test is deliberately truncated, as in the paper.
        local = {}
        source_range = range(low + (low % 2 == 0), high, 2)
        for v in source_range:
            if v % 3 == 0 or traces[v] is None:
                continue
            state = v
            peak = 3 * v + 1
            kept = True
            for clock in range(1, 2 * horizon + 1):
                if state == y:
                    break
                state = shortcut_edge(state)
                if state % 2:
                    if clock <= horizon and state != y:
                        peak = max(peak, 3 * state + 1)
                    if horizon < clock and state >= low:
                        kept = False
                        break
            if kept and (peak_cap is None or peak <= peak_cap):
                depth, exponent, _ = traces[v]
                local[v] = power_gain(depth, exponent)
        local_depths = {v: traces[v][0] for v in local}
        local_links = {v: p for v, (p, j) in build_graph(traces, local).items() if j <= horizon}
        # Direct shortcut replay audits compression and shortcut-clock units.
        for v in local:
            state = v
            nearest = None
            for _ in range(horizon):
                if state == y:
                    break
                state = shortcut_edge(state)
                if state in local:
                    nearest = state
                    break
            require(local_links.get(v) == nearest, ("short compression", v, horizon))
        optimum, chosen, _ = optimize(local, local_links, local_depths)
        union = set(weights) | set(local)
        late_sum = Fraction(0)
        for v in union:
            latest = late_height.get(v)
            if latest is None:
                state, clock = v, 0
                latest = 0
                while state != y:
                    state, exponent = odd_edge(state)
                    clock += exponent
                    if state >= low:
                        latest = clock
            if latest > horizon:
                late_sum += weights[v] if v in weights else local[v]
        results.append((horizon, optimum, late_sum, len(chosen)))
    return results


def serialize(value):
    return f"{value.numerator}/{value.denominator}"


def run_case(p, y, bits, traces, cap, horizons):
    low, high = 2**bits, 2**(bits + 1)
    peak_cap = None if cap is None else cap * low
    for v in range(low + 1, high, 2):
        extend_odd(v, traces)
    weights = {
        v: power_gain(traces[v][0], traces[v][1])
        for v in range(low + 1, high, 2)
        if v % 3 and traces[v] is not None
        and (peak_cap is None or 3 * traces[v][2] + 1 <= peak_cap)
    }
    graph = build_graph(traces, weights)
    links = {v: p for v, (p, _) in graph.items()}
    depths = {v: traces[v][0] for v in weights}
    optimum, chosen, charges = optimize(weights, links, depths)
    suffixes, independent, cut = independent_ordinary_graph(y, p, low, high, peak_cap)
    require(weights == independent, ("weight census disagreement", p, y, bits, cap))
    upper, lower = verify_by_charges(y, suffixes, independent, chosen, charges)
    require(upper == optimum == lower, ("independent optimum", p, y, bits, cap))
    odd_cut = {v for v in weights if traces[odd_edge(v)[0]][2] < low}
    require(cut == odd_cut, ("first odd exit mismatch", p, y, bits, cap))
    cut_gain = sum((weights[v] for v in cut), Fraction(0))
    require(optimum >= cut_gain, ("impossible optimum", p, y, bits, cap))
    finite = []
    for j, short, late, size in finite_forests(y, traces, weights, low, high, peak_cap, horizons):
        require(abs(optimum - short) <= late, ("late-mass inequality", p, y, bits, cap, j))
        finite.append(dict(
            horizon=j, optimum=serialize(short), late_mass=serialize(late),
            witness_size=size, relative_difference=(float((short - optimum) / optimum) if optimum else None),
        ))
    beta_octave = sum(
        (v * power_gain(traces[v][0], traces[v][1])
         for v in range(low + 1, high, 2) if traces[v] is not None),
        Fraction(0),
    ) * Fraction(2, y * low)
    witness_bytes = ",".join(str(v) for v in sorted(chosen)).encode("ascii")
    return dict(
        excluded_parent=p, target=y, cutoff_bits=bits, peak_cap_multiplier=cap,
        candidates=len(weights), witness_size=len(chosen), first_exit_size=len(cut),
        optimum=serialize(optimum), first_exit_gain=serialize(cut_gain),
        weighted_odd_band_mean=serialize(beta_octave),
        optimum_over_cut=(float(optimum / cut_gain) if cut_gain else None),
        normalized_optimum=(float(optimum / (y * beta_octave)) if beta_octave else None),
        witness_sha256=sha256(witness_bytes).hexdigest(), finite=finite,
    )


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--bits", nargs="+", type=int, default=[9, 11, 13, 15, 17])
    parser.add_argument("--horizons", nargs="+", type=int, default=[4, 12, 24, 48])
    parser.add_argument("--cap", type=int, default=None)
    parser.add_argument("--pair", nargs=2, action="append", type=int, metavar=("PARENT", "TARGET"))
    args = parser.parse_args()
    require(all(bits >= 7 for bits in args.bits), "each band must exceed the roots")
    require(all(j > 0 for j in args.horizons), "positive horizons only")
    require(args.cap is None or args.cap >= 3, "a peak cap must be at least three")
    rows = []
    for p, y in args.pair or FIXTURES:
        require(1 < p < 2**min(args.bits) and 1 < y < 2**min(args.bits)
                and p % 2 and y % 2 and odd_edge(p)[0] == y,
                ("need a positive odd parent and target below all bands", p, y))
        value = odd_edge(y)[0]
        steps = 0
        while value != 1:
            require(value != y and steps < 4096, ("unverified target", y))
            value = odd_edge(value)[0]
            steps += 1
        traces = {y: (0, 0, y), p: None, 1: None}
        for bits in sorted(set(args.bits)):
            rows.append(run_case(p, y, bits, traces, args.cap, args.horizons))
    print(json.dumps({"cases": rows}, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
