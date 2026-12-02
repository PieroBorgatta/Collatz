#!/usr/bin/env python3
"""Is the v3 critical-node operator a genuine finite-state factor?

Paper v3 (Section "The critical transfer operator") and
scripts/spectral_program/75_critical_symbolic_operator.py build a matrix
FULL on the "refined phase state" (v2(t) capped, odd(t) mod 4, h mod 4) of a
hit n = r + t*2^(A+1) at the critical phantom node (k=12, cycle 2, b=1).
An edge src -> dst with weight 2^(-delta) is recorded when the orbit of n
returns to the node before dropping below n.

This script replays that construction independently (integer arithmetic,
no numpy, the monitored phantom words rebuilt from the stored summary CSV)
and tests one structural claim:

    RENEWAL CLAIM.  Conditional on a return, the destination state is
    independent of the source state and follows the law of uniformly
    distributed bits, Pr(v2 = v, odd = o) = 2^(-v-2).  Consequently the
    matrix is, up to sampling noise, of rank one, FULL ~ a(src) * pi(dst),
    and its spectral radius is the mean weighted return
        rho = sum_src pi(src) a(src).

Reason (see MARKOV_IT.md): along a fixed exponent path the next hit has
parameter t* = t0* + 3^m w with w ranging over the non-negative integers,
so every low bit of t* is equidistributed whatever the source was.

The hit counter h only relabels copies of the same matrix; it is dropped.
Everything here is a finite computation over t < 2^T.
"""
from __future__ import annotations

import argparse
import csv
import math
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
SUMMARY = ROOT / "collatz_53_phantom_cycle_summary.csv"
STORED_SCAN = ROOT / "collatz_75_critical_symbolic_scan.csv"


def nu2(n: int) -> int:
    return (n & -n).bit_length() - 1


def rebuild_word(k: int, first_residue: int, length: int) -> list[int]:
    """Valuation word of the cycle of the Syracuse map on odd residues mod 2^k."""
    mod, x, word = 1 << k, first_residue, []
    for _ in range(length):
        m = 3 * x + 1
        a = nu2(m)
        word.append(a)
        x = (m >> a) % mod
    assert x == first_residue, "stored cycle does not close"
    return word


def periodic_point(word: list[int]) -> tuple[int, int]:
    """q_w = C/(2^A - 3^L) as (numerator, denominator)."""
    c, total = 0, 0
    for a in word:
        c = 3 * c + (1 << total)
        total += a
    return c, (1 << total) - 3 ** len(word)


def load_records() -> list[dict]:
    records = []
    with SUMMARY.open(encoding="utf-8") as handle:
        for row in csv.DictReader(handle, delimiter=";"):
            k = int(row["k"])
            if row["is_phantom"] != "1" or not 10 <= k <= 24:
                continue
            word = rebuild_word(k, int(row["first_residue"]), int(row["length"]))
            assert sum(word) == int(row["sum_a"])
            num, den = periodic_point(word)
            records.append({"k": k, "cycle": int(row["cycle_id"]), "word": word,
                            "A": sum(word), "num": num, "den": den})
    return records


def best_shadow(n: int, records: list[dict]):
    best, best_rank = None, (0, 0)
    for rec in records:
        diff = n * rec["den"] - rec["num"]
        v = 10 ** 9 if diff == 0 else nu2(abs(diff))
        b = (v - 1) // rec["A"]
        if b >= 1 and (b, v) > best_rank:
            best, best_rank = (rec["k"], rec["cycle"], b), (b, v)
    return best


def state_of(t: int, cap: int = 32) -> tuple[int, int]:
    if t == 0:
        return (cap + 1, 0)
    v = nu2(t)
    return (min(v, cap), (t >> v) % 4)


def power_radius(matrix: dict, states: list) -> float:
    vec = {s: 1.0 for s in states}
    norm = 0.0
    for _ in range(3000):
        new = {s: 0.0 for s in states}
        for (src, dst), w in matrix.items():
            new[src] += w * vec[dst]
        norm = max(abs(x) for x in new.values())
        if norm == 0:
            return 0.0
        vec = {s: x / norm for s, x in new.items()}
    return norm


def singular_values(matrix: dict, states: list) -> tuple[float, float]:
    index = {s: i for i, s in enumerate(states)}
    n = len(states)
    dense = [[0.0] * n for _ in range(n)]
    for (src, dst), w in matrix.items():
        dense[index[src]][index[dst]] = w

    def top(a):
        v = [1.0] * n
        for _ in range(3000):
            u = [sum(a[i][j] * v[j] for j in range(n)) for i in range(n)]
            w = [sum(a[i][j] * u[i] for i in range(n)) for j in range(n)]
            nrm = math.sqrt(sum(x * x for x in w))
            if nrm == 0:
                return 0.0, [0.0] * n, v
            v = [x / nrm for x in w]
        u = [sum(a[i][j] * v[j] for j in range(n)) for i in range(n)]
        s = math.sqrt(sum(x * x for x in u))
        return s, ([x / s for x in u] if s else u), v

    s1, u1, v1 = top(dense)
    rest = [[dense[i][j] - s1 * u1[i] * v1[j] for j in range(n)] for i in range(n)]
    s2, _, _ = top(rest)
    return s1, s2


def run(T: int, max_steps: int, rule: str = "script75") -> dict:
    """rule = "script75": the hit/return rule of script 75 (best-shadow key tracking).
    rule = "pure": a hit is any n = residue mod 2^(A+1); return at the first later hit."""
    records = load_records()
    target = next(r for r in records if (r["k"], r["cycle"]) == (12, 2))
    key = (12, 2, 1)
    bits = target["A"] + 1
    modulus = 1 << bits
    residue = target["num"] * pow(target["den"], -1, modulus) % modulus or modulus

    sources, returns = Counter(), Counter()
    weights, counts = defaultdict(float), Counter()
    unresolved = 0
    ratio_sum = 0.0            # sum of t/t* over returns, to compare with sum of 2^-delta
    for t in range(1 << T):
        n0 = residue + t * modulus
        src = state_of(t)
        sources[src] += 1
        cur, last = n0, key
        for _ in range(max_steps):
            m = 3 * cur + 1
            cur = m >> nu2(m)
            if cur < n0:
                break
            if rule == "pure":
                if cur % modulus == residue % modulus:
                    t_next = (cur - residue) // modulus
                    dst = state_of(t_next)
                    weights[(src, dst)] += 2.0 ** -(t_next.bit_length() - t.bit_length())
                    counts[(src, dst)] += 1
                    returns[src] += 1
                    ratio_sum += (t + 0.5) / (t_next + 0.5)
                    break
                continue
            found = best_shadow(cur, records)
            if found is None:
                last = None
                continue
            if found != last:
                if found == key:
                    t_next = (cur - residue) // modulus
                    dst = state_of(t_next)
                    weights[(src, dst)] += 2.0 ** -(t_next.bit_length() - t.bit_length())
                    counts[(src, dst)] += 1
                    returns[src] += 1
                    ratio_sum += (t + 0.5) / (t_next + 0.5)
                    break
                last = found
        else:
            unresolved += 1

    total = sum(sources.values())
    states = sorted(set(sources) | {d for _, d in weights})
    full = {edge: w / sources[edge[0]] for edge, w in weights.items()}
    rho = power_radius(full, states)
    # Rank-one test on the joint matrix J(src,dst) = (sum of weights)/(all sources).
    # Dividing rows by their own source count instead would let states with a
    # handful of sources dominate the singular values with pure sampling noise.
    joint = {edge: w / total for edge, w in weights.items()}
    s1, s2 = singular_values(joint, states)
    mean_weighted_return = sum(weights.values()) / total

    n_ret = sum(counts.values())
    pooled = Counter()
    for (_, dst), c in counts.items():
        pooled[dst] += c
    pi_hat = {d: c / n_ret for d, c in pooled.items()}
    row = {s: sum(w for (a, _), w in full.items() if a == s) for s in states}
    rank_one_radius = sum(pi_hat.get(s, 0.0) * row[s] for s in states)

    uniform = lambda s: 0.0 if s[1] not in (1, 3) else 2.0 ** -(s[0] + 2)
    tv_uniform = 0.5 * sum(abs(pi_hat.get(s, 0.0) - uniform(s)) for s in set(pi_hat) | set(states))

    per_source = []
    for s in sorted(returns, key=lambda s: -returns[s])[:8]:
        law = {d: c / returns[s] for (a, d), c in counts.items() if a == s}
        tv = 0.5 * sum(abs(law.get(d, 0.0) - pi_hat.get(d, 0.0)) for d in set(law) | set(pi_hat))
        # expected TV of an empirical law of this size from the pooled law (rough scale)
        scale = 0.5 * sum(math.sqrt(p * (1 - p) / returns[s]) * math.sqrt(2 / math.pi)
                          for p in pi_hat.values())
        per_source.append((s, sources[s], returns[s], row[s], tv, scale))

    stored = None
    if STORED_SCAN.exists():
        with STORED_SCAN.open(encoding="utf-8") as handle:
            for r in csv.DictReader(handle, delimiter=";"):
                if int(r["T"]) == T:
                    stored = (float(r["rho"]), int(r["terminal_sources"]) // 4)
    return dict(T=T, total=total, n_ret=n_ret, unresolved=unresolved, rho=rho, s1=s1, s2=s2,
                rule=rule, mean_ratio=ratio_sum / total,
                mean_weighted_return=mean_weighted_return, rank_one_radius=rank_one_radius,
                tv_uniform=tv_uniform, per_source=per_source, stored=stored,
                target_word=target["word"], residue=residue, modulus=modulus,
                pi_hat=sorted(pi_hat.items(), key=lambda kv: -kv[1])[:8])


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--T", default="12,14,16")
    parser.add_argument("--max-steps", type=int, default=5000)
    parser.add_argument("--rule", choices=("script75", "pure"), default="script75")
    args = parser.parse_args()
    for T in (int(x) for x in args.T.split(",")):
        r = run(T, args.max_steps, args.rule)
        print(f"== T = {T}, rule {r['rule']}: target word {r['target_word']}, "
              f"hits n = {r['residue']} mod {r['modulus']}")
        print(f"   sources {r['total']:,}; returns {r['n_ret']:,} "
              f"({r['n_ret'] / r['total']:.4%}); unresolved {r['unresolved']}")
        if r["stored"] and r["rule"] == "script75":
            terminals = r["total"] - r["n_ret"]
            print(f"   stored by script 75: rho = {r['stored'][0]:.6f}, terminals = {r['stored'][1]:,}"
                  f"   | replay: rho = {r['rho']:.6f}, terminals = {terminals:,}")
        else:
            print(f"   replay: rho = {r['rho']:.6f} (no stored value for this T)")
        print(f"   joint matrix singular values: s1 = {r['s1']:.6f}, s2 = {r['s2']:.6f}, "
              f"s2/s1 = {r['s2'] / r['s1']:.4f}")
        print(f"   mean weighted return (sum of weights / sources) = {r['mean_weighted_return']:.6f}")
        print(f"   rank-one prediction sum pi(s) a(s)            = {r['rank_one_radius']:.6f}")
        print(f"   mean of t/t* over all sources (zero if no return) = {r['mean_ratio']:.6f}")
        print(f"   pooled destination law vs uniform-bit law: total variation = {r['tv_uniform']:.4f}")
        print("   pooled destination law (top):",
              ", ".join(f"v2={s[0]} odd={s[1]}: {p:.4f}" for s, p in r["pi_hat"]))
        print("   per-source destination law against the pooled law")
        print("     state (v2, odd)   sources  returns  row sum a(s)   TV to pooled   sampling scale")
        for s, n_src, n_ret, a, tv, scale in r["per_source"]:
            print(f"     {str(s):16s} {n_src:8,d} {n_ret:8,d}   {a:10.6f}    {tv:10.4f}    {scale:10.4f}")
        print()


if __name__ == "__main__":
    main()
