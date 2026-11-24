"""Exact closed-tree brackets for the peak-capped band coefficient."""

from argparse import ArgumentParser
from bisect import bisect_left
from fractions import Fraction
from functools import lru_cache
import importlib.util
from itertools import count
import json
from pathlib import Path

from backward_charge_model import exact_log_interval, require


def finite_workload(steps):
    path = (
        Path(__file__).resolve().parents[2]
        / "post_v7_research_2026-11-22_continuation"
        / "verification" / "check_lindley_profile.py"
    )
    spec = importlib.util.spec_from_file_location("prior_lindley", path)
    lindley = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(lindley)
    rows = lindley.workload_rows(steps)
    distribution = sorted(lindley.distribution(rows).items())
    maxima = []
    prefix = [Fraction(0)]
    for max_gain, probability in distribution:
        maxima.append(max_gain)
        prefix.append(prefix[-1] + probability)
    require(prefix[-1] == 1, "workload distribution not normalized")
    return maxima, prefix


def position_boundaries(horizon, dilation, cap):
    boundaries = {Fraction(1), dilation}
    for n in range(horizon + 1):
        for bound in (Fraction(1), dilation, cap):
            upper_value = bound * 3**n
            for exponent in range(n, upper_value.numerator.bit_length() + 1):
                position = upper_value / 2**exponent
                if position < 1:
                    break
                if position < dilation:
                    boundaries.add(position)
    return sorted(boundaries)


def adaptive_backward(z, dilation, cap, horizon):
    """Split ternary cylinders only where the known tree cannot certify."""
    statistics = [0, 0, 0]

    @lru_cache(maxsize=200_000)
    def best(height, residue, modulus, remaining):
        own = Fraction(int(1 <= height < dilation))
        if remaining == 0:
            return own, False, False
        proper, more, closed = children(height, residue, modulus, remaining)
        return max(own, proper), more, closed

    def children(height, residue, modulus, remaining, stop_at_one=False):
        """Return known lower sum, possible unknown digits, and closure."""
        smallest = 2 if residue % 3 == 1 else 1
        factor = Fraction(2**smallest, 3)
        if height * factor >= cap:
            return Fraction(0), False, True
        if modulus == 3:
            return Fraction(0), True, False
        proper = Fraction(0)
        more = False
        closed = True
        finer_modulus = modulus // 3
        e = smallest
        while height * factor < cap:
            child = ((residue << e) - 1) // 3 % finer_modulus
            if child % 3:
                value, child_more, child_closed = best(
                    height * factor, child, finer_modulus, remaining - 1
                )
                proper += value / factor
                if stop_at_one and proper >= 1:
                    return proper, False, False
                more |= child_more
                closed &= child_closed
            e += 2
            factor *= 4
        return proper, more, closed

    def integrate(residue, modulus):
        statistics[0] += 1
        proper, more, closed = children(z, residue, modulus, horizon, stop_at_one=True)
        if proper >= 1:
            statistics[1] += 1
            return Fraction(0), Fraction(0)
        if not more:
            charge = 1 - proper
            statistics[2] += int(closed)
            return charge if closed else Fraction(0), charge
        subcells = [integrate(residue + j * modulus, 3 * modulus) for j in range(3)]
        return tuple(sum((pair[k] for pair in subcells), Fraction(0)) / 3 for k in (0, 1))

    a, b = (integrate(residue, 3) for residue in (1, 2))
    expected = tuple((a[k] + b[k]) / 3 for k in (0, 1))
    best.cache_clear()
    return expected, statistics


def direct_actual_backward(z, dilation, cap, horizon):
    """Independent actual positive odd inverse recursion on a full quotient."""
    modulus = 3 ** (horizon + 1)
    lower = upper = Fraction(0)
    for residue in range(modulus):
        if residue % 3 == 0:
            continue
        # The magnitude dominates finite affine errors at test midpoints.
        root = residue + modulus * (10**15 + (residue % 2 == 0))
        scale = Fraction(root, z)

        def recurse(v, left):
            own = Fraction(int(scale <= v < scale * dilation))
            if left == 0:
                return own, False
            child_sum, closed = reverse_children(v, left)
            return max(own, child_sum), closed

        def reverse_children(v, left):
            child_sum = Fraction(0)
            closed = True
            for exponent in count(1):
                numerator = (v << exponent) - 1
                if numerator >= 3 * cap * scale:
                    break
                if numerator % 3 == 0:
                    u = numerator // 3
                    if u % 3:
                        value, complete = recurse(u, left - 1)
                        child_sum += value * Fraction(3, 1 << exponent)
                        closed &= complete
            return child_sum, closed

        proper, closed = reverse_children(root, horizon)
        charge = max(Fraction(0), 1 - proper)
        upper += charge
        if closed:
            lower += charge
    return lower / modulus, upper / modulus


def calc(horizon, forward, dilation, cap, audit):
    backward_cells = position_boundaries(horizon, dilation, cap)
    maxima, cumulative = finite_workload(forward)
    forward_bounds = sorted({cap / value for value in maxima if 1 < cap / value < dilation})
    tail = Fraction(19, 20) ** forward
    lower = upper = Fraction(0)
    total_statistics = [0, 0, 0]
    for a, b in zip(backward_cells, backward_cells[1:]):
        midpoint = (a + b) / 2
        (closed, potential), statistics = adaptive_backward(midpoint, dilation, cap, horizon)
        require(0 <= closed <= potential, ("bad enclosure", a, b))
        for i, value in enumerate(statistics):
            total_statistics[i] += value
        if audit:
            require((closed, potential) == direct_actual_backward(midpoint, dilation, cap, horizon),
                    ("independent direct inverse mismatch", a, b, closed, potential))
        if potential == 0:
            continue
        cuts = [a, *(z for z in forward_bounds if a < z < b), b]
        for low, high in zip(cuts, cuts[1:]):
            probability = cumulative[bisect_left(maxima, 2 * cap / (low + high))]
            lo_log, hi_log = exact_log_interval(high / low)
            lower += closed * max(Fraction(0), probability - tail) * lo_log / 2
            upper += potential * probability * hi_log / 2
    denominator = 10**12
    return dict(
        band=str(dilation), odd_height_cap=str(cap), backward_depth=horizon,
        forward_depth=forward, backward_cells=len(backward_cells) - 1,
        examined_ternary_cells=total_statistics[0],
        certified_zero_charges=total_statistics[1],
        closed_ternary_cells=total_statistics[2],
        direct_inverse_audit=audit, denominator=denominator,
        lower_numerator=(denominator * lower).__floor__(),
        upper_numerator=(denominator * upper).__ceil__(),
    )


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("depth", type=int)
    parser.add_argument("--forward", type=int, default=256)
    parser.add_argument("--dilation", type=Fraction, default=Fraction(2))
    parser.add_argument("--cap", type=Fraction, default=Fraction(2))
    parser.add_argument("--audit", action="store_true")
    args = parser.parse_args()
    require(args.cap >= args.dilation > 1, "require odds cap at least the band dilation")
    require(args.depth > 0 and args.forward > 0, "positive depths only")
    print(json.dumps(calc(args.depth, args.forward, args.dilation, args.cap, args.audit),
                     indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
