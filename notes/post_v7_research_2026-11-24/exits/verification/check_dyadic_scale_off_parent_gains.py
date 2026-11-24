"""Exact scaled-clock, power-gain and antichain replays for long zero padding."""

import json
from pathlib import Path
from runpy import run_path


support = run_path(str(Path(__file__).with_name("check_sequential_off_parent_gains.py")))
RefiningPair = support["RefiningPair"]
advance = support["advance"]
affine_prefix = support["affine_prefix"]
exact_cylinder = support["exact_cylinder"]
require = support["require"]
witness = support["witness"]
odd_path_to_one = support["odd_path_to_one"]
mod_log_two = support["support"]["mod_log_two"]


def finish_attachment(pair):
    start = pair.clock
    pair.order_gap_two()
    steering = pair.clock - start
    for exponent in (1, 1, 1, 8, 1):
        pair.specify(1, origin=1)
        for _ in range(exponent - 1):
            pair.specify(0, origin=1)
    pair.require_bit(1, origin=1)
    require(pair.states[0] == pair.states[1] and pair.counts[0] == pair.counts[1],
            "matching odd counts at exact shifted merger")
    marked_clock = pair.clock
    pair.specify(1, origin=1)
    return steering, marked_clock


def selected_program(word, beta, ternary, requested):
    residue, clock = exact_cylinder(word)
    records = []
    for t in requested:
        require(t > clock, "positive even padding length")
        seed = witness(residue, clock, beta, ternary)
        _, count, constant = affine_prefix(seed, clock)
        modulus = 2**t
        padded_residue = -constant * pow(3**count, -1, modulus) % modulus
        require((padded_residue - residue) % 2**clock == 0, "preserved prescribed bits")
        seed = witness(padded_residue, t, beta, ternary)
        observed, actual_count = advance(seed, t)
        require(actual_count == count and count >= 2, "same odd count through exact even padding")
        require((3**count * seed + constant) // modulus == observed
                and 4 * constant < 3**count * modulus, "uniform normalized correction")
        s = t - 1
        quotient = (seed - padded_residue) >> s
        subtract = next(q for q in (1, 3, 5) if (quotient - q) % 3 != 0)
        alternate = quotient - subtract
        require(alternate > 1 and alternate % 2 == 1, "unit smaller companion")
        x, alt_count = advance(alternate, 1)
        pair = RefiningPair(seed, t, ternary, 0, [x, observed], [alt_count, count])
        level, offset, _ = pair.ordered()
        require(level == count - 1 and abs(offset) <= 12 * 3**count, "uniform live canonical state")
        steering, marked_clock = finish_attachment(pair)
        records.append({"selected_clock": t, "clock_shift": s, "marked_clock": marked_clock,
                        "padded_residue": padded_residue, "subtract": subtract,
                        "initial_odd_count": count, "steering_steps": steering})
        clock = pair.clock
        residue = pair.source % 2**clock
    return residue, clock, records


def narrow_pool_program(word, beta, ternary, t, extra):
    residue, clock, records = selected_program(word, beta, ternary, (t,))
    first = records[0]
    s = first["clock_shift"]
    for _ in range(extra):
        seed = witness(residue, clock, beta, ternary)
        ell = clock - s
        original = ((seed - first["padded_residue"]) >> s) - first["subtract"]
        gap = next(d for d in (2**(ell + 1), 2**(ell + 2)) if (original - d) % 3)
        alternate = original - gap
        require(alternate > 1 and alternate % 2 == 1, "positive unit in the narrow pool")
        observed, k = advance(seed, clock)
        ref_state, ref_count = advance(original, ell)
        x, odds = advance(alternate, ell)
        require((ref_state, ref_count) == (observed, k) and odds == k
                and observed - x == 3**k * (gap >> ell),
                "same shifted clock and exact live gap from original companion")
        pair = RefiningPair(seed, clock, ternary, 0, [x, observed], [k, k])
        steering, marked_clock = finish_attachment(pair)
        records.append({"selected_clock": clock, "clock_shift": s, "marked_clock": marked_clock,
                        "padded_residue": first["padded_residue"],
                        "subtract": first["subtract"] + gap,
                        "extra_source_gap": gap, "initial_odd_count": k,
                        "steering_steps": steering})
        clock = pair.clock
        residue = pair.source % 2**clock
    return residue, clock, records


def terminal(residue, clock, beta, precision):
    ternary = 3**precision
    seed = witness(residue, clock, beta, ternary)
    state, count, constant = affine_prefix(seed, clock)
    if state % 2 == 0:
        seed += 2**clock * ternary
    term = 3 * constant + 2**clock
    desired = term + beta * 3**(count + 1)
    direct_class, period, modulus = mod_log_two(desired, count + 1 + precision)
    minimum = clock + 700
    direct = minimum + (direct_class - minimum) % period
    require(pow(2, direct, modulus) == desired % modulus, "exact direct-to-one congruence")
    total = direct if direct <= 500000 else minimum
    q = desired * pow(2, -total, modulus) % modulus
    if q % 2 == 0:
        q += modulus
    require(q == 1 if total == direct else q > 0, "correct terminal branch")
    b, remainder = divmod(2**total * q - term, 3**(count + 1))
    require(remainder == 0 and (b - beta) % ternary == 0
            and (b - seed) % 2 ** (clock + 1) == 0, "exact terminal source")
    tail = odd_path_to_one(q, 60 * q.bit_length() + 1000)
    return b, total + count + 1 + tail[-1][2], count + 1, direct, q


def replay(word, beta, precision, requested, extra=0):
    if extra:
        residue, clock, rows = narrow_pool_program(word, beta, 3**precision, requested[0], extra)
    else:
        residue, clock, rows = selected_program(word, beta, 3**precision, requested)
    b, time, prefix_count, direct_exponent, q = terminal(residue, clock, beta, precision)
    observed = odd_path_to_one(b, time)
    require(observed[-1][2] == time, "first original hit of one")
    require(tuple(observed[j+1][1] - observed[j][1] for j in range(len(word))) == word,
            "exact preservation of supplied observed exponents")
    by_value = {value: (pos, raw) for pos, (value, raw, _) in enumerate(observed)}
    sources = []
    for row in rows:
        s = row["clock_shift"]
        source = ((b - row.pop("padded_residue")) >> s) - row.pop("subtract")
        require(1 < source < b and source % 2 == 1 and source % 3 != 0,
                "actual smaller original unit")
        sources.append(source)
    require(len(set(sources)) == len(sources), "different original shifts")
    if extra:
        require(all((sources[0] - source) * 2**20 < sources[0] for source in sources),
                "all original companions in the same narrow physical band")
        require(len({row["clock_shift"] for row in rows}) == 1, "same exact gain for all marks")
    baseline = time - (b.bit_length() - 1)
    for row, source in zip(rows, sources, strict=True):
        shift = row["clock_shift"]
        alt = odd_path_to_one(source, time - shift)
        pos, mark, clock = next((i, value, raw) for i, (value, raw, _) in enumerate(alt)
                                if value in by_value)
        observed_pos, observed_clock = by_value[mark]
        require(pos == observed_pos and observed_clock == clock + shift == row["marked_clock"],
                "first common odd state and exact dyadic gain")
        require(clock - alt[pos - 1][1] == 3
                and observed_clock - observed[observed_pos - 1][1] == 1,
                "different last odd parents")
        visited = {value for value, _, _ in alt}
        require(all(other not in visited for other in sources if other != source),
                "actual incomparable scaled sources")
        require(alt[-1][2] == time - shift, "exact ordinary clock saving")
        require(abs((alt[-1][2] - (source.bit_length() - 1)) - baseline) <= 1,
                "bounded common additive clock surplus")
        row["companion_bits"] = source.bit_length()
        row["mark_bits"] = mark.bit_length()
        row["own_shortcut_to_mark"] = clock
    return {"supplied_word": word, "ternary_representative": beta, "narrow_pool": extra > 0,
            "source_bits": b.bit_length(), "programmed_odd_count": prefix_count,
            "ordinary_clock_surplus_rounded": baseline, "marks": rows,
            "terminal_is_one": q == 1,
            "symbolic_direct_exponent_bits": direct_exponent.bit_length()}


if __name__ == "__main__":
    cases = [((1,), 1, 1, (120,)),
             ((1,), 1, 1, (2048,)),
             ((1, 2), 5, 2, (180, 560, 1200)),
             ((2, 1), 7, 2, (250, 800)),
             ((1, 2), 5, 2, (512,), 2)]
    print(json.dumps([replay(*case) for case in cases], sort_keys=True, indent=2))
