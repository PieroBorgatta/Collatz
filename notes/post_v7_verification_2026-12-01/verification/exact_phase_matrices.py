#!/usr/bin/env python3
"""Exact, independent replay of the two v3 phase-state matrices behind the
Lean-generated files, and comparison with what the project stored.

A.  T = 10, j_count = 32 ("high-bit tail" sample, t < 2^15, valuation cap from
    the CSV).  This is the matrix of the Lean bound rho <= 97/2000
    (lean/CollatzShadowing/Generated/T10J32HighBitTail*.lean).  We rebuild the
    FULL matrix with exact rationals and compare it entry by entry with
    scripts/phantom_taxonomy/high_bit_tail_edges_T10_j32.csv; we also check
    core + tail = full inside the CSV and that every rational literal of the
    Lean core/tail definitions is the CSV entry.

B.  T = 10 (t < 2^10, cap 32), the matrix of
    lean/CollatzShadowing/Generated/T10CriticalSymbolic.lean.  Script 75
    stores only its 100 most frequent edges.  We rebuild all edges, check the
    stored 100 are a subset with equal weights, and write the complete edge
    list in the same CSV schema so that the project's own generator
    (scripts/phantom_taxonomy/lean_phase_transfer.py) can be run on it.

Nothing is imported from the project's scripts: the return rule is the
independent re-implementation in renewal_structure_check.py (rule "script75").
All weights are Fractions; no floating point enters any comparison.
"""
from __future__ import annotations

import argparse
import csv
import re
import sys
from collections import Counter
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from renewal_structure_check import ROOT, best_shadow, load_records, nu2  # noqa: E402

CSV_J32 = ROOT / "scripts/phantom_taxonomy/high_bit_tail_edges_T10_j32.csv"
CSV_T10 = ROOT / "collatz_75_critical_symbolic_edges.csv"
LEAN_J32 = ROOT / "lean/CollatzShadowing/Generated/T10J32HighBitTail.lean"
LEAN_T10 = ROOT / "lean/CollatzShadowing/Generated/T10CriticalSymbolic.lean"


def setup():
    records = load_records()
    target = next(r for r in records if (r["k"], r["cycle"]) == (12, 2))
    modulus = 1 << (target["A"] + 1)
    residue = target["num"] * pow(target["den"], -1, modulus) % modulus or modulus
    return records, residue, modulus


def first_return(t: int, records, residue: int, modulus: int, max_steps: int = 5000):
    """Next hit parameter under the script-75 rule, or None (terminal)."""
    key = (12, 2, 1)
    n0 = residue + t * modulus
    cur, last = n0, key
    for _ in range(max_steps):
        m = 3 * cur + 1
        cur = m >> nu2(m)
        if cur < n0:
            return None
        found = best_shadow(cur, records)
        if found is None:
            last = None
            continue
        if found != last:
            if found == key:
                assert (cur - residue) % modulus == 0
                return (cur - residue) // modulus
            last = found
    raise RuntimeError(f"unresolved source t = {t}")


def state(t: int, h: int, cap: int):
    if t == 0:
        return (cap + 1, 0, h % 4)
    v = nu2(t)
    return (min(v, cap), (t >> v) % 4, h % 4)


def build(n_sources: int, cap: int):
    records, residue, modulus = setup()
    sources, weights, counts = Counter(), Counter(), Counter()
    for t in range(n_sources):
        nxt = first_return(t, records, residue, modulus)
        for h in range(4):
            src = state(t, h, cap)
            sources[src] += 1
            if nxt is None:
                continue
            delta = nxt.bit_length() - t.bit_length()
            assert delta >= 0
            dst = state(nxt, h + 1, cap)
            weights[(src, dst)] += Fraction(1, 1 << delta)
            counts[(src, dst)] += 1
    return sources, weights, counts


def parse_state(text: str):
    parts = dict(p.split("=", 1) for p in text.split("|"))
    return int(parts["v2"]), int(parts["odd"]), int(parts["h"])


def fmt_state(s) -> str:
    return f"v2={s[0]}|odd={s[1]}|h={s[2]}"


def lean_entries_if_style(text: str, name: str):
    """Entries of a matrix written as nested `if i = (..) then if j = (..) then q else`."""
    start = text.index(f"noncomputable def {name} ")
    end = text.index("noncomputable def ", start + 10) if "noncomputable def " in text[start + 10:] else len(text)
    body = text[start:end]
    # stop at the first blank line after the definition body
    body = body.split("\n\n", 1)[0]
    out, src = {}, None
    for line in body.splitlines():
        m = re.match(r"\s*if i = \((\d+), (\d+), (\d+)\) then", line)
        if m:
            src = tuple(int(x) for x in m.groups())
            continue
        m = re.match(r"\s*if j = \((\d+), (\d+), (\d+)\) then \(\((\d+) : NNReal\) / \((\d+) : NNReal\)\) else", line)
        if m:
            g = [int(x) for x in m.groups()]
            out[(src, tuple(g[:3]))] = Fraction(g[3], g[4])
    return out


def lean_entries_match_style(text: str):
    out, src = {}, None
    for line in text.splitlines():
        m = re.match(r"  \| (\d+), (\d+), (\d+) =>\s*$", line)
        if m:
            src = tuple(int(x) for x in m.groups())
            continue
        m = re.match(r"    \| (\d+), (\d+), (\d+) => \(\((\d+) : NNReal\) / \((\d+) : NNReal\)\)", line)
        if m:
            g = [int(x) for x in m.groups()]
            out[(src, tuple(g[:3]))] = Fraction(g[3], g[4])
        if line.startswith("set_option maxHeartbeats"):
            break
    return out


def power_radius(matrix: dict) -> float:
    states = sorted({s for e in matrix for s in e})
    vec = {s: 1.0 for s in states}
    norm = 0.0
    for _ in range(4000):
        new = {s: 0.0 for s in states}
        for (a, b), w in matrix.items():
            new[a] += float(w) * vec[b]
        norm = max(new.values())
        vec = {s: x / norm for s, x in new.items()}
    return norm


def part_a() -> bool:
    print("== A. T = 10, j_count = 32 (matrix of the Lean bound 97/2000)")
    stored = {"full": {}, "core": {}, "tail": {}}
    src_count, cap = {}, None
    with CSV_J32.open(encoding="utf-8") as fh:
        for r in csv.DictReader(fh, delimiter=";"):
            assert (r["T"], r["j_count"]) == ("10", "32")
            cap = int(r["v2_cap"])
            e = (parse_state(r["src"]), parse_state(r["dst"]))
            stored[r["graph"]][e] = Fraction(int(r["normalized_num"]), int(r["normalized_den"]))
            src_count[e[0]] = int(r["source_count"])
    sources, weights, _ = build(32 << 10, cap)
    mine = {e: w / sources[e[0]] for e, w in weights.items()}
    ok = True
    same = mine == stored["full"]
    print(f"   replay: {len(mine)} nonzero entries; stored CSV full: {len(stored['full'])}; identical: {same}")
    ok &= same
    counts_ok = all(sources[s] == c for s, c in src_count.items())
    print(f"   source counts identical: {counts_ok}")
    ok &= counts_ok
    summed = Counter()
    for g in ("core", "tail"):
        for e, w in stored[g].items():
            summed[e] += w
    split_ok = dict(summed) == stored["full"]
    print(f"   CSV core + tail = full exactly: {split_ok}")
    ok &= split_ok
    text = LEAN_J32.read_text(encoding="utf-8")
    for g, name in (("core", "t10j32HighBitTailCore"), ("tail", "t10j32HighBitTailTail")):
        lean = lean_entries_if_style(text, name)
        eq = lean == stored[g]
        print(f"   Lean {name}: {len(lean)} entries; equal to CSV {g}: {eq}")
        ok &= eq
    row = Counter()
    for (a, _), w in mine.items():
        row[a] += w
    print(f"   max row sum = {float(max(row.values())):.6f}; spectral radius (float) = {power_radius(mine):.6f}"
          f"   [Lean bound 97/2000 = 0.0485]")
    return ok


def part_b(out_csv: Path) -> bool:
    print("== B. T = 10 (matrix of T10CriticalSymbolic.lean)")
    sources, weights, counts = build(1 << 10, 32)
    mine = {e: w / sources[e[0]] for e, w in weights.items()}
    stored = {}
    with CSV_T10.open(encoding="utf-8") as fh:
        for r in csv.DictReader(fh, delimiter=";"):
            if r["T"] == "10":
                e = (parse_state(r["src"]), parse_state(r["dst"]))
                stored[e] = Fraction(r["weight_sum"]) / int(r["source_count"])
    lean = lean_entries_match_style(LEAN_T10.read_text(encoding="utf-8"))
    ok = True
    subset = all(e in mine and mine[e] == w for e, w in stored.items())
    print(f"   complete matrix: {len(mine)} nonzero entries; stored CSV: {len(stored)}; "
          f"stored is a sub-matrix with equal weights: {subset}")
    ok &= subset
    lean_eq = lean == stored
    print(f"   existing Lean file: {len(lean)} entries; equal to the stored (truncated) CSV: {lean_eq}")
    ok &= lean_eq
    missing = sorted(set(mine) - set(stored))
    print(f"   entries missing from the stored CSV and from the existing Lean file: {len(missing)}")
    miss_mass = sum(mine[e] for e in missing)
    print(f"   their total weight: {miss_mass} = {float(miss_mass):.6f} "
          f"(of {float(sum(mine.values())):.6f} in the complete matrix)")
    row_full, row_trunc = Counter(), Counter()
    for (a, _), w in mine.items():
        row_full[a] += w
    for (a, _), w in stored.items():
        row_trunc[a] += w
    print(f"   max row sum: complete {max(row_full.values())} = {float(max(row_full.values())):.9f}; "
          f"truncated {float(max(row_trunc.values())):.9f}")
    print(f"   spectral radius (float): complete {power_radius(mine):.9f}; truncated {power_radius(stored):.9f}"
          f"   [script 75 stored 0.027029516 for the complete matrix]")
    out_csv.parent.mkdir(parents=True, exist_ok=True)
    with out_csv.open("w", encoding="utf-8", newline="") as fh:
        w = csv.writer(fh, delimiter=";", lineterminator="\n")
        w.writerow(["T", "src", "dst", "count", "weight_sum", "source_count", "normalized_weight"])
        for e in sorted(mine):
            ws = weights[e]
            # exact rationals as "p/q" strings: Fraction() parses them, no float round trip
            w.writerow([10, fmt_state(e[0]), fmt_state(e[1]), counts[e], str(ws), sources[e[0]], str(mine[e])])
    print(f"   complete edge list written to {out_csv}")
    return ok


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--part", choices=("a", "b", "both"), default="both")
    ap.add_argument("--out", type=Path,
                    default=ROOT / "work/post_v7_verification_2026-12-01/t10_critical_symbolic_edges_complete.csv")
    args = ap.parse_args()
    ok = True
    if args.part in ("b", "both"):
        ok &= part_b(args.out)
    if args.part in ("a", "both"):
        ok &= part_a()
    print("RESULT:", "PASS" if ok else "FAIL")
    raise SystemExit(0 if ok else 1)


if __name__ == "__main__":
    main()
