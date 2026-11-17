#!/usr/bin/env python3
"""Complete rational periodic-row certificate, not a sampled root census.

For h determined modulo9, true inverse rows depend on the target modulo27
and exponents modulo18. The general periodicity argument is in the note.
"""
from fractions import Fraction as F
import json


def require(c, label):
    if not c:
        raise RuntimeError(label)


def v3(n):
    k = 0
    while n % 3 == 0:
        n //= 3
        k += 1
    return k


def check():
    weights = [F(1), F(2917, 2000), F(2)]
    rows = []
    bound = F(313, 200)
    for n in range(27):
        if n % 3 == 0:
            continue
        components = [F(0) for _ in weights]
        for e in range(1, 19):
            num = 2**e * n - 1
            if num % 3 or (num // 3) % 3 == 0:
                continue
            parent = num // 3
            component = min(v3(parent + 1), 2)
            components[component] += F(3, 2**e) / (1 - F(1, 2**18))
        target_weight = weights[min(v3(n + 1), 2)]
        ratio = sum(a * b for a, b in zip(components, weights)) / target_weight
        require(ratio < bound, 'pointwise rational row bound')
        rows.append({'target_mod27': n, 'component_sums': [str(a) for a in components],
                     'ratio': str(ratio)})
    maximum = max(F(row['ratio']) for row in rows)
    require(maximum == F(59978, 38325), 'exact maximum')
    require(F(131, 84) < bound < F(11, 7), 'comparison with proved barriers')
    return {'status': 'passed', 'scope': 'complete exact periodic rows under paper periodicity proof',
            'weights': [str(w) for w in weights], 'bound': str(bound),
            'maximum_row': str(maximum), 'rows': rows,
            'optimality_claim': False, 'arithmetic': 'exact integers and fractions.Fraction'}


if __name__ == '__main__':
    print(json.dumps(check(), indent=2, sort_keys=True))
