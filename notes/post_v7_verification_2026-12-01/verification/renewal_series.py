#!/usr/bin/env python3
"""The spectral radius of the v3 critical-node operator as an explicit series.

For the phantom word w = (1,1,2,1,1,1) (L = 6 odd steps, A = 7 halvings) the
hits are the odd n = 103 (mod 256), i.e. the integers whose first six Syracuse
exponents are w.  Under the "pure" return rule (return = first later hit that
occurs before the orbit drops below its starting value) MARKOV_IT.md shows

    rho_infinity  =  sum over ascending first-return words e of  3^(-k(e)),
    p_return      =  sum over the same words of                  2^(-(E(e) - A)),

where a word e = (e_1 .. e_{k+L}) is an ascending first-return word of return
time k >= 1 when
    * it begins with w and ends with w,
    * w does not occur at any shift 1 .. k-1,
    * 2^(e_1 + .. + e_j) < 3^j for every 1 <= j <= k   (the orbit stays above
      its start; for j > k this is automatic because every prefix of w is
      expansive).

This script evaluates both series by dynamic programming over
(pattern-matching state, exponent total) and compares them with the direct
enumeration of renewal_structure_check.py.  The height test uses exact integer
comparisons; the accumulated weights are floating point, and the truncation
error is bounded by the reported tail estimate.
"""
from __future__ import annotations

import sys

W = (1, 1, 2, 1, 1, 1)
L, A = len(W), sum(W)


def kmp_transitions():
    """delta[s][letter class]: letter classes 1, 2 and 'other' (>= 3)."""
    def step(state: int, letter: int) -> int:
        text = list(W[:state]) + [letter]
        for size in range(min(len(text), L), 0, -1):
            if tuple(text[-size:]) == W[:size]:
                return size
        return 0
    return {s: {1: step(s, 1), 2: step(s, 2), 3: 0} for s in range(L)}


def border() -> int:
    for size in range(L - 1, 0, -1):
        if W[-size:] == W[:size]:
            return size
    return 0


def run(max_len: int):
    delta = kmp_transitions()
    # exact height bound: largest E with 2^E < 3^j
    emax = [0] * (max_len + 2)
    for j in range(1, max_len + 2):
        e = (3 ** j).bit_length() - 1          # 2^e <= 3^j < 2^(e+1); 3^j is never a power of 2
        emax[j] = e
    # layer[s] = dict E -> (weight for rho, weight for p_return)
    layer = {s: {} for s in range(L)}
    layer[border()][A] = (1.0, 1.0)
    rho = p_ret = 0.0
    first_terms = []
    last_rho_term = 0.0
    for j in range(L + 1, max_len + 1):          # text position of the new letter
        cap = emax[j]
        new = {s: {} for s in range(L)}
        rho_term = p_term = 0.0
        for s in range(L):
            for total, (wr, wp) in layer[s].items():
                # letters 1 and 2 individually, letters >= 3 share the same next state
                for letter in (1, 2):
                    e_new = total + letter
                    if e_new > cap:
                        continue
                    nxt = delta[s][letter]
                    contrib = (wr / 3.0, wp / (1 << letter))
                    if nxt == L:                 # a complete occurrence of w ends here
                        rho_term += contrib[0]
                        p_term += contrib[1]
                        continue
                    slot = new[nxt]
                    old = slot.get(e_new)
                    slot[e_new] = contrib if old is None else (old[0] + contrib[0], old[1] + contrib[1])
                for letter in range(3, cap - total + 1):
                    e_new = total + letter
                    contrib = (wr / 3.0, wp / (1 << letter))
                    slot = new[0]
                    old = slot.get(e_new)
                    slot[e_new] = contrib if old is None else (old[0] + contrib[0], old[1] + contrib[1])
        rho += rho_term
        p_ret += p_term
        k = j - L
        if rho_term and len(first_terms) < 6:
            first_terms.append((k, rho_term, p_term))
        last_rho_term = rho_term
        layer = new
    alive = sum(wr for s in range(L) for wr, _ in layer[s].values())
    # Density mass of the prefixes still alive.  The letter weights 2^(-e) sum to at
    # most one, so this mass bounds the omitted part of p; and since every return
    # word has 2^beta < 3^k, i.e. 3^(-k) < 2^(-beta), it also bounds the omitted
    # part of rho_infinity.
    alive_density = sum(wp for s in range(L) for _, wp in layer[s].values())
    return rho, p_ret, first_terms, last_rho_term, alive, alive_density


def main() -> None:
    max_len = int(sys.argv[1]) if len(sys.argv) > 1 else 500
    rho, p_ret, first_terms, last_term, alive, alive_density = run(max_len)
    print(f"word w = {W}, L = {L}, A = {A}; return times k up to {max_len - L}")
    print("first nonzero terms (k, 3^-k-weighted count, density):")
    for k, r, p in first_terms:
        print(f"   k = {k:3d}   rho-term = {r:.10f}   density = {p:.10f}")
    print(f"rho_infinity  = sum 3^(-k)        = {rho:.9f}")
    print(f"p_return      = sum 2^(-(E-A))    = {p_ret:.9f}")
    print(f"last rho-term = {last_term:.3e}; 3^(-k)-weight of prefixes still alive = {alive:.3e} (not a bound)")
    print(f"tail bound for both series (density mass of prefixes still alive) = {alive_density:.3e}")
    print("direct enumeration at T = 20 (renewal_structure_check.py --rule pure):")
    print("   mean weighted return 0.030825, spectral radius 0.030805, return fraction 0.104938")


if __name__ == "__main__":
    main()
