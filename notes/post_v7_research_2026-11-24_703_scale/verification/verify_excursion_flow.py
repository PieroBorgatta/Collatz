"""Independent ordinary-map census and exact weighted-antichain flow certificate."""

from argparse import ArgumentParser
from collections import deque
from dataclasses import dataclass
from fractions import Fraction
from hashlib import sha256
import json
import sys


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def ordinary(value):
    return 3 * value + 1 if value & 1 else value >> 1


def raw_gain(odd, divisions):
    return Fraction(3**odd, 1 << divisions)


def fraction_text(value):
    return f"{value.numerator}/{value.denominator}"


def witness_digest(sources):
    return sha256(",".join(map(str, sorted(sources))).encode("ascii")).hexdigest()


def excursion():
    starts = [703]
    clocks = [(0, 0)]
    peaks = [703]
    value = 703
    ticks = odd = 0
    peak = value
    for _ in range(10_000):
        odd += value & 1
        ticks += 1
        value = ordinary(value)
        peak = max(peak, value)
        if value & 1:
            starts.append(value)
            clocks.append((ticks, odd))
            peaks.append(peak)
            if value < 703:
                break
    require(len(starts) == 52 and starts[-1] == 157 and max(starts) == 83501,
            "wrong first odd descent fixture")
    seen = set(starts[:-1])
    for _ in range(4096):
        if value == 1:
            break
        require(value not in seen, "a marked orbit state recurs before one")
        seen.add(value)
        value = ordinary(value)
    require(value == 1, "failed to certify the excursion continuation")
    return starts, clocks, peaks[-1]


@dataclass(slots=True)
class Arrival:
    source: int
    mark: int
    ticks: int
    odd: int
    peak: int
    first_exit: bool


def scan(low, marks):
    """Scan independently with no cached suffixes or shortened path horizon."""
    entered = {}
    checked = 0
    hit_one = 0
    hit_excluded = 0
    exceeds_cap = 0
    cap = 6 * low
    for source in range(low + 1, 2 * low, 2):
        if not source % 3:
            continue
        checked += 1
        value = source
        ticks = odd = 0
        peak = source
        has_later_high = False
        while True:
            if value > cap:
                exceeds_cap += 1
                break
            if value & 1:
                mark = marks.get(value)
                if mark is not None:
                    if mark:
                        entered[source] = Arrival(source, mark, ticks, odd, peak,
                                                  not has_later_high)
                    else:
                        hit_excluded += 1
                    break
                if value == 1:
                    hit_one += 1
                    break
                if ticks and value >= low:
                    has_later_high = True
                value = 3 * value + 1
                odd += 1
            else:
                value >>= 1
            ticks += 1
            if value > peak:
                peak = value
            if ticks == 16_384:
                raise ArithmeticError(("ordinary scan stopped without a classified fate", source))
    require(checked == len(entered) + hit_one + hit_excluded + exceeds_cap,
            "incomplete source census")
    return entered, dict(checked=checked, mark=len(entered), one=hit_one,
                         excluded=hit_excluded, violates_6X=exceeds_cap)


def all_comparabilities(entered, vertices, clocks, low):
    """Walk each marked route through the common target without using a graph closure."""
    comparables = {}
    terminal_clocks = {}
    for source, arrival in entered.items():
        value = source
        ticks = odd = 0
        peak = source
        later_high = False
        reached = []
        while value != vertices[-1]:
            require(value != vertices[0] and value != 1 and ticks < 16_384,
                    ("marked route did not reach the common target", source))
            if value & 1:
                if ticks:
                    candidate = entered.get(value)
                    if candidate is not None:
                        require(candidate.mark == arrival.mark,
                                ("cross-mark comparison", source, value))
                        require(candidate.peak <= arrival.peak,
                                ("cap eligibility not inherited under comparison", source, value))
                        reached.append(value)
                    later_high |= value >= low
                odd += 1
            value = ordinary(value)
            ticks += 1
            peak = max(peak, value)
        t_mark, o_mark = clocks[arrival.mark]
        t_end, o_end = clocks[-1]
        require((ticks, odd) == (arrival.ticks + t_end - t_mark,
                                 arrival.odd + o_end - o_mark),
                ("first-contact clocks do not compose", source))
        require((not later_high) == arrival.first_exit and peak == arrival.peak,
                ("first-exit or cap changed on the low supplied segment", source))
        terminal_clocks[source] = (odd, ticks - odd)
        comparables[source] = reached
    return comparables, terminal_clocks


class Network:
    """Directed integer residual network using Dinic's blocking paths."""

    def __init__(self, size):
        self.arcs = [[] for _ in range(size)]
        self.original = []

    def arc(self, tail, head, capacity):
        left, right = self.arcs[tail], self.arcs[head]
        self.original.append((tail, len(left), capacity))
        left.append([head, len(right), capacity])
        right.append([tail, len(left) - 1, 0])

    def certify(self, source, sink, value, reachable):
        balance = [0] * len(self.arcs)
        cut = 0
        for tail, index, original in self.original:
            head, reverse, remainder = self.arcs[tail][index]
            sent = original - remainder
            reverse_edge = self.arcs[head][reverse]
            require(0 <= sent <= original and reverse_edge == [tail, index, sent],
                    ("invalid flow on an original arc", tail, head))
            balance[tail] -= sent
            balance[head] += sent
            if reachable[tail] and not reachable[head]:
                cut += original
        require(balance[source] == -value and balance[sink] == value,
                "invalid net flow")
        balance[source] = balance[sink] = 0
        require(not any(balance) and cut == value, "flow conservation or cut certificate")

    def flow(self, source, sink, upper):
        arcs = self.arcs
        total = 0
        while True:
            level = [-1] * len(arcs)
            level[source] = 0
            pending = deque([source])
            while pending:
                node = pending.popleft()
                for head, _, spare in arcs[node]:
                    if spare and level[head] < 0:
                        level[head] = level[node] + 1
                        pending.append(head)
            if level[sink] < 0:
                return total, [distance >= 0 for distance in level]

            cursor = [0] * len(arcs)

            def send(node, amount):
                if node == sink:
                    return amount
                while cursor[node] < len(arcs[node]):
                    edge = arcs[node][cursor[node]]
                    head, reverse, spare = edge
                    if spare and level[head] == level[node] + 1:
                        got = send(head, min(amount, spare))
                        if got:
                            edge[2] -= got
                            arcs[head][reverse][2] += got
                            return got
                    cursor[node] += 1
                return 0

            while total < upper:
                sent = send(source, upper - total)
                if not sent:
                    break
                total += sent


def exact_optimum(scores, comparables):
    """Recover a maximizing antichain and a min-cut certificate."""
    if not scores:
        return Fraction(0), [], 0, Fraction(0)
    nodes = sorted(scores)
    index = {source: at for at, source in enumerate(nodes)}
    denominator = max(value.denominator for value in scores.values())
    weights = [int(scores[source] * denominator) for source in nodes]
    require(all(Fraction(weight, denominator) == scores[source]
                for weight, source in zip(weights, nodes)), "nonintegral scaled gain")
    units = sum(weights)
    size = len(nodes)
    source, sink = 2 * size, 2 * size + 1
    network = Network(2 * size + 2)
    comparisons = 0
    for pos, state in enumerate(nodes):
        network.arc(source, pos, weights[pos])
        network.arc(size + pos, sink, weights[pos])
        for later in comparables[state]:
            other = index.get(later)
            if other is not None:
                network.arc(pos, size + other, units + 1)
                comparisons += 1

    flow, reachable = network.flow(source, sink, units)
    require(reachable[source] and not reachable[sink], "invalid residual cut")
    network.certify(source, sink, flow, reachable)
    cover = sum(weights[i] for i in range(size) if not reachable[i])
    cover += sum(weights[i] for i in range(size) if reachable[size + i])
    chosen = [v for i, v in enumerate(nodes) if reachable[i] and not reachable[size + i]]
    chosen_set = set(chosen)
    for i, v in enumerate(nodes):
        require(reachable[i] or not reachable[size + i],
                ("both copies covered in a transitive precedence relation", v))
        for later in comparables[v]:
            j = index.get(later)
            if j is not None:
                require(not reachable[i] or reachable[size + j],
                        ("invalid finite cut", v, later))
                require(v not in chosen_set or later not in chosen_set,
                        ("comparable primal witness", v, later))
    optimum = Fraction(units - flow, denominator)
    require(cover == flow and sum((scores[v] for v in chosen), Fraction(0)) == optimum,
            "primal, flow, and finite cut disagree")
    return optimum, chosen, comparisons, Fraction(flow, denominator)


def summary(scores, cuts, comparables):
    cut_set = set(cuts)
    require(all(not cut_set.intersection(comparables[v]) for v in cut_set),
            "first-exit sources are not an antichain")
    cut_gain = sum((scores[v] for v in cuts), Fraction(0))
    optimum, chosen, comparisons, dual = exact_optimum(scores, comparables)
    require(optimum >= cut_gain, "the cut beat the reported optimum")
    return {
        "candidates": len(scores), "comparabilities": comparisons,
        "first_exit_size": len(cuts), "witness_size": len(chosen),
        "first_exit_gain": fraction_text(cut_gain), "optimum": fraction_text(optimum),
        "min_cut_dual": fraction_text(dual), "witness_sha256": witness_digest(chosen),
        "strict_advantage": optimum > cut_gain,
    }


def run(bits):
    low = 1 << bits
    vertices, clocks, excursion_peak = excursion()
    require(max(vertices) < low and excursion_peak < 5 * low,
            "the supplied excursion must fit both caps below the source band")
    entered, census = scan(low, {v: index for index, v in enumerate(vertices)})
    comparables, terminal_clocks = all_comparabilities(entered, vertices, clocks, low)
    results = []
    for cap in (5, 6):
        admitted = [v for v, a in entered.items() if a.peak <= cap * low]
        layers = [{} for _ in vertices]
        cuts = [[] for _ in vertices]
        common_weights = {}
        for source in admitted:
            a = entered[source]
            layers[a.mark][source] = raw_gain(a.odd, a.ticks - a.odd)
            if a.first_exit:
                cuts[a.mark].append(source)
            common_weights[source] = raw_gain(*terminal_clocks[source])
        rows = []
        joint_optimum = joint_cut = Fraction(0)
        for i in range(1, len(vertices)):
            row = summary(layers[i], cuts[i], comparables)
            rows.append(dict(parent=vertices[i-1], target=vertices[i], **row))
            ticks, odd = clocks[i]
            end_ticks, end_odd = clocks[-1]
            suffix = raw_gain(end_odd - odd, end_ticks - ticks - (end_odd - odd))
            joint_optimum += Fraction(row["optimum"]) * suffix
            joint_cut += Fraction(row["first_exit_gain"]) * suffix
        common = summary(common_weights, [v for layer in cuts for v in layer], comparables)
        require(Fraction(common["optimum"]) == joint_optimum
                and Fraction(common["first_exit_gain"]) == joint_cut
                and sum(row["witness_size"] for row in rows) == common["witness_size"],
                "individual and direct terminal flow certificates disagree")
        results.append({
            "cap_multiple": cap, "scale_bits": bits, "rows": rows, "common": common,
            "strict_layer_advantages": sum(row["strict_advantage"] for row in rows),
            "positive_layers": sum(row["candidates"] > 0 for row in rows),
        })
    return {"vertices": vertices, "scan": census, "cases": results}


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--bits", required=True, type=int, choices=(17, 19, 20))
    args = parser.parse_args()
    sys.setrecursionlimit(20_000)
    print(json.dumps(run(args.bits), indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
