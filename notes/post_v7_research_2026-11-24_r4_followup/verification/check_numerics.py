#!/usr/bin/env python3
"""Replay the fixed meetings, exact fractional gates and intermediate loads."""

from collections import Counter
from typing import NamedTuple


def need(test, description):
    if not test:
        raise RuntimeError(description)


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def path_to(a, b):
    path = []
    while a != b:
        need(len(path) < 10000, f"unresolved path to {b}")
        path.append(a)
        a = step(a)
    return path


def exposure_limit(cap4, deadline):
    bound = (deadline ** 250 * cap4 ** 43 - 1) // 4 ** 43
    lo, hi = 0, 1 << ((bound.bit_length() + 249) // 250)
    while hi - lo > 1:
        middle = (hi + lo) // 2
        if middle ** 250 <= bound:
            lo = middle
        else:
            hi = middle
    return lo


class Case(NamedTuple):
    cap4: int
    exit: int
    meeting: int
    wall: int
    rich: int
    unit_rich: int
    exposed: int
    q32: int | None


CASES = (
    Case(3072, 593, 182, 145, 916, 798, 916, 48),
    Case(65536, 5, 20, 128, 4556740, 4501228, 4556740, None),
    Case(17179869184, 3306077855, 979578623, 33554432, 61560, 60724, 0, 6),
    Case(105063787570928, 22161892690745, 6566486723183, 1073741824, 92907212, 92899576, 0, 2),
    Case(538875555605744, 113669062510589, 33679722225359, 2147483648, 180954, 0, 0, 0),
    Case(538875555605744, 113669062510589, 33679722225359, 2667577343, 180956, 0, 0, 0),
    Case(538875555605744, 113669062510589, 33679722225359, 2667577344, 7968578416, 7968221320, 0, 2),
    Case(538875555605744, 113669062510589, 33679722225359, 4294967296, 11478830672, 11478298260, 0, 8),
    Case(1092455154978505, 215793610859951, 33679722225359, 4294967296, 46747908204, 46746833920, 0, 8),
    Case(18014398509481984, 4392344151352511, 51539607551, 68719476736, 84312003088, 84311779312, 0, 36),
    Case(828580931573, 198583267841, 39226324511, 20432129, 0, 0, 0, 0),
    Case(828580931573, 198583267841, 39226324511, 20971520, 53024438, 53017824, 0, 2),
)


def check_last_loads(meeting, loads):
    rows = (
        (4294967296, [(3556769791, 110775, 11), (4215430863, 1, 1), (4001366015, 51811, 3)]),
        (8589934592, [(8002732031, 110776, 12), (6002049023, 51811, 3)]),
        (17179869184, [(12004098047, 110776, 12), (13504610303, 51811, 3)]),
        (68719476736, [(60770746367, 110776, 12), (68367089663, 51811, 3)]),
        (1099511627776, [(1038325174271, 110776, 12), (778743880703, 51811, 3)]),
        (8796093022208, [(7884781792127, 110776, 12), (5913586344095, 51811, 3)]),
        (16839861112679, [(11827172688191, 110776, 12), (13305569274215, 51811, 3)]),
    )
    for wall, expected in rows:
        actual = []
        for port in loads:
            mass, count = Counter(), Counter()
            for a, weight in port.items():
                route = path_to(a, meeting)
                last = next(n for n in reversed(route) if n < wall)
                need(step(last) >= wall, "incorrect last upward departure")
                mass[last] += weight
                count[last] += 1
            actual.extend((p, mass[p], count[p]) for p in mass)
        need(sorted(actual) == sorted(expected), f"last-crossing receipt at Z={wall}")
    print(f"last-crossing cohorts agree at {len(rows)} intermediate walls")


def audit(case):
    x = case.cap4 // 4
    h_floor = case.cap4.bit_length() - 3
    deadline = ((case.cap4 - 1).bit_length() - 2) ** 2
    floor = exposure_limit(case.cap4, deadline)
    need(max(path_to(case.meeting, case.exit) + [case.exit]) <= x, "meeting-to-exit prefix exceeds cap")
    tail = path_to(case.exit, 1)
    if case.exit == 5:
        need(tail == [5, 8, 4, 2], "wrong target-5 control")
    else:
        need(step(case.exit) > x and max(tail) > case.cap4, "strict exit gate failed")

    arms = [Counter(), Counter()]
    loads = [Counter(), Counter()]
    units_32 = [set(), set()]
    m, y = case.meeting, case.wall
    need(m % 3 == 2 and 2 * m <= x, "expected two physically distinct predecessors")
    record_lowest_unit = m == 33679722225359 and case.cap4 == 538875555605744 and y == 2 ** 32
    least_odd_port_unit = y
    # State, port, parent clock and low count, first label and its clock,
    # minimum odd closer to the meeting, exposure after the first label.
    stack = [(2 * m, 0, 0, 0, 0, 0, x + 1, False), ((2 * m - 1) // 3, 1, 0, 0, 0, 0, x + 1, False)]
    while stack:
        n, port, d, k, label, label_clock, odd_min, exposed = stack.pop()
        d += 1
        if d > deadline:
            continue
        k += (n % 2 and 3 * n + 1 <= x)
        if record_lowest_unit and port == 1 and n % 3 and n >= 2 ** 30:
            least_odd_port_unit = min(least_odd_port_unit, n)
        if n < y:
            label, label_clock, exposed = n, d, odd_min <= floor
        if n % 2:
            odd_min = min(odd_min, n)
        if n > x // 2 and label:
            need(2 * label >= y, "first label missed the shell")
            if label % 3 and label_clock <= 32:
                units_32[port].add(label)
            if k > h_floor // 8:
                arms[port][k, label % 3 != 0, exposed] += 1
                loads[port][label] += 1
        if n <= x // 2:
            stack.append((2 * n, port, d, k, label, label_clock, odd_min, exposed))
        if n % 3 == 2:
            stack.append(((2 * n - 1) // 3, port, d, k, label, label_clock, odd_min, exposed))

    weight = [0, 0, 0]
    for (k, unit_a, exp_a), a in arms[0].items():
        for (j, unit_b, exp_b), b in arms[1].items():
            if k + j > h_floor // 2:
                add = 2 * a * b
                weight[0] += add
                weight[1] += add if unit_a and unit_b else 0
                weight[2] += add if exp_a or exp_b else 0
    q32 = 2 * len(units_32[0]) * len(units_32[1])
    need(weight == [case.rich, case.unit_rich, case.exposed], f"pair receipt at {case}")
    need(case.q32 is None or q32 == case.q32, f"clock-32 label receipt at {case}")
    if record_lowest_unit:
        need(least_odd_port_unit == 2667577343, "first unit wall on the odd port differs")
        check_last_loads(m, loads)
    print(f"4X={case.cap4} w={case.exit} m={m} Y={y} rich={weight[0]} units={weight[1]} exposed={weight[2]} Q32={q32}")


def check_boundaries():
    cap4 = 828580931573
    for p, q, y in ((323, 500, 20432129), (647, 1000, 20971520)):
        limit = cap4 ** p
        need((y - 1) ** q * 4 ** p < limit <= y ** q * 4 ** p, "wrong effective wall")
    end_route = path_to(215793610859951, 1)
    need(max(end_route) == 1092455154978506, "strict expiry peak changed")

    a, b = (path_to(n, 182) for n in (386, 398))
    need(set(a).isdisjoint(b) and len(a) == len(b) == 17, "small dual-exposure witness meeting differs")
    starts = [next(i for i, n in enumerate(route) if n < 145) for route in (a, b)]
    need(tuple(route[i] for route, i in zip((a, b), starts)) == (109, 95), "small dual-exposure labels differ")
    cutoff = exposure_limit(4 * 768, 100)
    odds = tuple(next(n for n in route[i + 1:] if n % 2 and n <= cutoff) for route, i in zip((a, b), starts))
    need(cutoff == 313 and odds == (41, 143), "small dual-exposure departures differ")
    need(max(path_to(593, 1)) == 4616, "small dual-exposure gate differs")

    witness_rows = (
        (4294967296, 979578623, (2174386144, 2899181440), (17, 19), (8, 11), (1,)),
        (26265946892732, 6566486723183, (17042430214144, 25563645313024), (41, 40), (23, 24), (1, 26, 27)),
        (134718888901436, 33679722225359, (69065619243008, 116548232478720), (47, 43), (27, 26), (1, 28, 30, 31, 32)),
    )
    for cap, m, seeds, clocks, odd, offsets in witness_rows:
        a, b = (path_to(s, m) for s in seeds)
        need(set(a).isdisjoint(b) and max(a + b + [m]) <= cap, "witness did not first meet under cap")
        need((len(a), len(b)) == clocks, "witness clocks differ")
        need(tuple(sum(u % 2 and 3 * u + 1 <= cap for u in path) for path in (a, b)) == odd, "witness odd counts differ")
        measured = tuple(i for i, (n, k) in enumerate(zip(reversed(a), reversed(b)), 1) if (n ^ k) & 1)
        need(measured == offsets, "witness parity mismatches differ")
    print(f"effective-wall, strict-expiry and {len(witness_rows)} direct witness receipts agree")


if __name__ == "__main__":
    check_boundaries()
    for case in CASES:
        audit(case)
