"""Exact independent replay of the finite weighted step-grid proof."""

from fractions import Fraction
from random import Random


def verify(condition, message):
    if not condition:
        raise RuntimeError(message)


def tree_values(parents, weights, eligible):
    child_sums = [0] * len(parents)
    for v in range(len(parents) - 1, 0, -1):
        value = max(weights[v] if v in eligible else 0, child_sums[v])
        child_sums[parents[v]] += value
    return max(0, weights[0] - child_sums[0])


def charge(tree, x, u, cap=None, force=frozenset(), omit=frozenset()):
    parents, weights, logs, cap_limits = tree
    if x < 0 or u < 0 or (cap is not None and x >= cap):
        return 0
    active = {
        v for v in range(1, len(parents))
        if v not in omit and (
            v in force or (x >= -logs[v] and (cap is None or x < cap_limits[v]))
        ) and u >= logs[v]
    }
    return tree_values(parents, weights, active)


def tv(values):
    return sum(abs(y - x) for x, y in zip(values, values[1:]))


def cap_mask(x):
    return sum(1 for b in [1, 4, 4, 6, 8, 10] if x < b)


def proof_instance(rng, case):
    n = rng.randrange(2, 55)
    parents = [-1] + [rng.randrange(v) for v in range(1, n)]
    weights = [rng.randrange(0, 30) for _ in range(n)]
    logs = [0] + [rng.choice([i for i in range(-8, 10) if i]) for _ in range(1, n)]
    caps = [10] + [max(0, 10 - max(logs[v], 0)) for v in range(1, n)]
    for v in range(1, n):
        caps[v] = min(caps[v], caps[parents[v]])
    tree = parents, weights, logs, caps
    depths = [0]
    for parent in parents[1:]:
        depths.append(depths[parent] + 1)
    u_grid = [0] + sorted({l for l in logs if l > 0})

    for v in range(1, n):
        x = rng.randrange(0, 10)
        forced = [charge(tree, x, u, 10, force={v}) for u in u_grid]
        omitted = [charge(tree, x, u, 10, omit={v}) for u in u_grid]
        delta = [a - b for a, b in zip(omitted, forced)]
        verify(all(0 <= d <= weights[v] for d in delta), f"range {case}/{v}")
        verify(tv([0] + delta) <= (3 * depths[v] + 3) * weights[v],
               f"marginal variation {case}/{v}")

    for capped in [False, True]:
        cap = 10 if capped else None
        x_grid = {0} | {-l for l in logs if l < 0}
        if capped:
            x_grid |= set(caps) | {1, 4, 6, 8, 10}
        x_grid = sorted(x_grid)

        def q(x, u):
            return charge(tree, x, u, cap) * (cap_mask(x) if capped else 1)

        mixed = {}
        for x in x_grid:
            for u in u_grid:
                weight = (q(x, u) - q(x-Fraction(1, 2), u)
                          - q(x, u-Fraction(1, 2))
                          + q(x-Fraction(1, 2), u-Fraction(1, 2)))
                mixed[x + u] = mixed.get(x+u, 0) + weight
        for t2 in range(1, 20):
            t = Fraction(t2, 2)
            boundaries = sorted({0, t} | {x for x in x_grid if 0 < x < t}
                                | {t-u for u in u_grid if 0 < t-u < t})
            direct = 0
            for a, b in zip(boundaries, boundaries[1:]):
                middle = (a+b)/2
                direct += (b-a) * q(middle, t-middle)
            reconstruction = sum(max(t-a, 0) * w for a, w in mixed.items())
            verify(direct == reconstruction, f"mixed derivative {case}/{t}/{capped}")


rng = Random(1739)
for instance in range(500):
    proof_instance(rng, instance)
print("500 weighted trees, capped and uncapped, exact grid and marginal checks passed")
