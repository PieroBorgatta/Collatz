"""Check finite widths and physical grafts for the KL antichain deduction."""

from fractions import Fraction

from check_prefix_arithmetic import odd_step, require
from check_programmed_branching import bridge, prefix_word


def shortcut(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def parent_at(n, exponent):
    numerator = (n << exponent) - 1
    if numerator % 3:
        return None
    parent = numerator // 3
    return parent if parent % 3 else None


def leaves(root, cutoff):
    frontier = [root]
    seen = {root}
    terminal = set()
    while frontier:
        n = frontier.pop()
        children = [2 * n] if 2 * n <= cutoff else []
        odd_parent = parent_at(n, 1)
        if odd_parent is not None:
            children.append(odd_parent)
        if not children:
            terminal.add(n)
        for parent in children:
            require(parent <= cutoff and parent not in seen and shortcut(parent) == n,
                    ("bounded inverse tree", root, cutoff, parent, n))
            seen.add(parent)
            frontier.append(parent)
    return terminal


def check_width_inequalities():
    roots = {5, 20, 80, 320}
    roots.update(parent_at(5, exponent) for exponent in range(3, 39))
    roots.discard(None)
    checked = 0
    for root in sorted(roots):
        if root % 3 != 2 or root > 500:
            continue
        for scale in (4, 8, 16, 32, 64):
            cutoff = scale * root
            trunk = leaves(4 * root, cutoff)
            branch = set()
            child = parent_at(root, 1)
            if root % 9 == 2:
                require(child is not None, ("first odd arm", root))
                branch = leaves(2 * child, cutoff - scale // 2)
            elif root % 9 == 8:
                require(child is not None, ("second odd arm", root))
                branch = leaves(child, cutoff - scale // 2)
            require(trunk.isdisjoint(branch)
                    and len(leaves(root, cutoff)) >= len(trunk) + len(branch),
                    ("width inequality", root, cutoff))
            checked += 1
    return checked


def check_grafts(root, target, observed_parent, multiple):
    original = leaves(root, multiple * root)
    prefix = (1, 0, 0, 0, 1, 1, 0, 1, 1)
    w = prefix_word(prefix)
    grafts = {}
    for leaf in original:
        exponent = next(e for e in range(3, 9) if parent_at(leaf, e) is not None)
        v, bridge_exponent = bridge(parent_at(leaf, exponent), w, len(w) + 4)
        require(v not in grafts, ("distinct grafts", root, leaf))
        grafts[v] = (leaf, sum(w) + bridge_exponent + exponent)
    for start, (leaf, expected_clock) in grafts.items():
        current = start
        elapsed = 0
        last_odd = None
        visited_leaf = False
        seen = set()
        while current != target:
            require(current not in seen and (current == start or current not in grafts),
                    ("repeat or comparability", root, start, current))
            seen.add(current)
            if current in original:
                require(current == leaf and elapsed == expected_clock,
                        ("own leaf and extension clock", root, start, current, elapsed))
                visited_leaf = True
            if current % 2:
                last_odd = current
            current = shortcut(current)
            elapsed += 1
        require(visited_leaf and last_odd == root and last_odd != observed_parent,
                ("first arrival through other parent", target, start))
    return len(grafts)


def main():
    require(5 ** 50 < 2 ** 117, "linear-piece count exponent")
    require(Fraction(1792231, 1000000) ** 25 > 2 ** 21, "published KL exponent rounding")
    print(f"Exact residue-width inequalities: {check_width_inequalities()}")
    require(odd_step(5)[0] == 1 and odd_step(31)[0] == 47, "observed targets")
    require(odd_step(85)[0] == 1 and odd_step(125)[0] == 47, "alternative roots")
    guards = check_grafts(85, 1, 5, 64) + check_grafts(125, 47, 31, 64)
    print(f"Full guarded programmable grafts on bounded inverse leaves: {guards}")


if __name__ == "__main__":
    main()
