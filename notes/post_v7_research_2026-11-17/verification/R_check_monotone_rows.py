#!/usr/bin/env python3
"""Complete54-row check for a capped3 monotone valuation profile.

Checks the exact geometric finite residue table independently of the paper
layercake argument, then compares all class maxima with its predictions.
No numerical optimizer or sampled height census is used.
"""
from fractions import Fraction as F
import json


def require(condition, label):
    if not condition:
        raise RuntimeError(label)


def v3(n):
    require(n > 0, 'positive valuation input')
    k = 0
    while n % 3 == 0:
        n //= 3
        k += 1
    return k


def check():
    weights = [F(1), F(729239, 500000), F(149, 100), F(2)]
    u = F(1, 64)
    f1, f2, limit = weights[1:]
    d1, d2 = f2-f1, limit-f2
    require(d1 > 0 and d2 > 0, 'monotone profile')
    s = f1/(1-u)+d1/(1-u**3)+d2/(1-u**9)
    s0 = f1/(1-u)+d1*u/(1-u**3)+d2*u/(1-u**9)
    s1 = f1/(1-u)+d1/(1-u**3)+d2*u**3/(1-u**9)
    predicted = {
        'phase0_mod9_1': F(16, 21)+F(3, 16)*s,
        'phase0_mod9_4': F(1, 21)+F(3, 4)*s,
        'phase0_mod9_7': F(4, 21)+F(3, 64)*s,
        'phase1_mod9_2': (F(32, 21)+F(3, 8)*s)/f1,
        'phase1_mod9_5': (F(8, 21)+F(3, 32)*s)/f1,
        'phase2': (F(2, 21)+F(3, 2)*s0)/f2,
        'phase3': (F(2, 21)+F(3, 2)*s1)/limit,
        'phase_ge4': (F(2, 21)+F(3, 2)*s)/limit}
    rows = []
    group_rows = {key: [] for key in predicted}
    q_bound = F(782491, 500000)
    for residue in range(1, 81):
        if residue % 3 == 0:
            continue
        n = residue if residue % 2 else residue+81
        components = [F(0) for _ in weights]
        for e in range(1, 55):
            num = 2**e*n-1
            if num % 3 or (num//3) % 3 == 0:
                continue
            parent = num//3
            require(parent > 0 and parent % 2 == 1, 'actual odd parent')
            require(n % 2 == 1, 'actual odd endpoint')
            components[min(v3(parent+1), 3)] += F(3, 2**e)/(1-F(1, 2**54))
        phase = v3(n+1)
        if phase == 0:
            group = 'phase0_mod9_'+str(n % 9)
        elif phase == 1:
            group = 'phase1_mod9_'+str(n % 9)
        else:
            group = 'phase'+str(phase) if phase < 4 else 'phase_ge4'
        ratio = sum(c*w for c, w in zip(components, weights))/weights[min(phase, 3)]
        require(ratio <= predicted[group], 'row below layercake supremum')
        require(ratio < q_bound, 'simple rational majorant')
        group_rows[group].append(ratio)
        rows.append({'target_mod81': residue, 'odd_representative': n,
                     'group': group, 'components': [str(c) for c in components],
                     'ratio': str(ratio)})
    for group, ratios in group_rows.items():
        require(max(ratios) == predicted[group], 'sharp finite class maximum '+group)
    maximum = max(F(row['ratio']) for row in rows)
    require(maximum == F(2175324759894489871, 1389999884990893750), 'exact global maximum')
    require(maximum < q_bound < F(59978, 38325), 'strict improvement over earlier profile')
    return {'status': 'passed', 'arithmetic': 'exact integers and fractions.Fraction',
            'scope': 'complete residue table under the paper exponent-periodicity argument; independent check of capped3 row-supremum formula',
            'weights': [str(w) for w in weights], 'target_modulus': 81,
            'exponent_period': 54, 'target_row_count': len(rows),
            'maximum_row': str(maximum), 'simple_upper_bound': str(q_bound),
            'class_suprema': {k: str(v) for k, v in predicted.items()},
            'rows': rows, 'optimality_claim': False}


if __name__ == '__main__':
    print(json.dumps(check(), indent=2, sort_keys=True))
