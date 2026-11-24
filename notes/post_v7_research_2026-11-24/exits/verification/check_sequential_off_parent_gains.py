"""Exact first-intersection replays for several scaled original sources."""

from dataclasses import dataclass
import json
from pathlib import Path
from runpy import run_path


support = run_path(str(Path(__file__).with_name("check_parallel_neighbor_exclusion.py")))
advance = support["advance"]
affine_prefix = support["affine_prefix"]
exact_cylinder = support["exact_cylinder"]
require = support["require"]
shortcut = support["shortcut"]


def witness(residue, bits, beta, ternary):
    dyadic = 2**bits
    lift = (residue - beta) * pow(ternary, -1, dyadic) % dyadic
    return beta + ternary * (lift + 4 * dyadic)


def companion(source, beta, power):
    value, remainder = divmod(source - beta, 3**power)
    require(remainder == 0 and value > 6, "positive integral affine companion")
    result = value - 5
    require(result % 6 == 1, "odd unit companion")
    return result


@dataclass
class RefiningPair:
    source: int
    clock: int
    ternary: int
    scale: int
    states: list
    counts: list

    @classmethod
    def start(cls, residue, clock, beta, scale):
        ternary = 3**(scale + 1)
        source = witness(residue, clock, beta, ternary)
        alternate, observed = (advance(v, clock) for v in
                               (companion(source, beta, scale), source))
        return cls(source, clock, ternary, scale,
                   [alternate[0], observed[0]], [alternate[1], observed[1]])

    def ordered(self):
        lower, higher = sorted(((self.counts[0] - self.scale, self.states[0], 0),
                                (self.counts[1], self.states[1], 1)))
        level = higher[0] - lower[0]
        return level, higher[1] - 3**level * lower[1], lower[2]

    def require_bit(self, bit, origin):
        if self.states[origin] % 2 != bit:
            self.source += 2**self.clock * self.ternary
            self.states[1] += 3**self.counts[1] * self.ternary
            self.states[0] += 3**self.counts[0] * (self.ternary // 3**self.scale)
        require(self.states[origin] % 2 == bit, "free base parity")

    def specify(self, bit, origin):
        self.require_bit(bit, origin)
        for i in range(2):
            self.counts[i] += self.states[i] % 2
            self.states[i] = shortcut(self.states[i])
        self.clock += 1

    def label_word(self, word):
        for bit in word:
            self.specify(int(bit), self.ordered()[2])

    def order_gap_two(self):
        start = self.clock
        while True:
            require(self.clock - start < 1000 * (start + 1), "finite chosen word search")
            level, gap, origin = self.ordered()
            require(level or gap, "no absorption before desired off-parent gate")
            if (level, gap) == (0, 2):
                if origin == 1:
                    self.label_word("0000111110")
                break
            if (level, gap) == (1, 1):
                labels = "0011"
            elif (level, gap) == (0, 1):
                labels = "1011110"
            elif level:
                labels = "1" if gap == 0 or gap % 2 else "0"
            else:
                labels = str(gap % 2)
            self.label_word(labels)
        require(self.ordered() == (0, 2, 0), "exact target order")


def odd_path_to_one(value, cap):
    require(value % 2 == 1, "odd starting value")
    states = [(value, 0, 0)]
    raw, odd = 0, 0
    while value != 1 and raw + odd <= cap:
        image = 3 * value + 1
        shifts = (image & -image).bit_length() - 1
        value = image >> shifts
        raw += shifts
        odd += 1
        states.append((value, raw, raw + odd))
    require(value == 1 and raw + odd <= cap, ("finite ordinary deadline", cap))
    return states


def select_stages(observed_word, beta, stages):
    residue, clock = exact_cylinder(observed_word)
    records = []
    for _ in range(stages):
        previous, scale = clock, clock + 1
        pair = RefiningPair.start(residue, clock, beta, scale)
        require(pair.ordered()[0] > 0, "new scaled companion starts live")
        pair.order_gap_two()
        for exponent in (1, 1, 1, 8, 1):
            pair.specify(1, origin=1)
            for _ in range(exponent - 1):
                pair.specify(0, origin=1)
        pair.require_bit(1, origin=1)
        require(pair.states[0] == pair.states[1] and pair.counts[0] - pair.counts[1] == scale,
                "exact odd common target and original count excess")
        records.append((scale, pair.clock, previous))
        pair.specify(1, origin=1)
        clock = pair.clock
        residue = pair.source % 2**clock
    return residue, clock, records


def terminal_program(residue, clock, records, beta):
    precision = records[-1][0] + 1
    ternary = 3**precision
    seed = witness(residue, clock, beta, ternary)
    value, odds, constant = affine_prefix(seed, clock)
    if value % 2 == 0:
        seed += 2**clock * ternary
    term = 3 * constant + 2**clock
    modulus = 3 ** (odds + 1 + precision)
    exponent = 400 * (clock + 1) + 1024
    desired = term + beta * 3 ** (odds + 1)
    q = desired * pow(2, -(clock + exponent), modulus) % modulus
    if q % 2 == 0:
        q += modulus
    source, remainder = divmod(2 ** (clock + exponent) * q - term, 3 ** (odds + 1))
    require(remainder == 0 and (source - beta) % ternary == 0
            and (source - seed) % 2 ** (clock + 1) == 0, "exact terminal program")
    tail = odd_path_to_one(q, 50 * q.bit_length() + 1000)
    return source, clock + exponent + odds + 1 + tail[-1][2], tail


def replay(observed_word, beta, stages):
    residue, clock, records = select_stages(observed_word, beta, stages)
    b, ordinary_end, tail = terminal_program(residue, clock, records, beta)
    observed = odd_path_to_one(b, ordinary_end)
    require(observed[-1][2] == ordinary_end and 10 * ordinary_end <= 11 * (b.bit_length() - 1),
            "observed exact near-halving first arrival at one")
    require(tuple(observed[j + 1][1] - observed[j][1] for j in range(len(observed_word)))
            == observed_word, "exact supplied observed prefix")
    by_value = {value: (pos, raw) for pos, (value, raw, _) in enumerate(observed)}
    require(len(by_value) == len(observed), "no repeated observed odd state")
    sources = [companion(b, beta, u) for u, _, _ in records]
    require(all(1 < a < b for a in sources) and len(set(sources)) == stages,
            "distinct smaller original sources")

    marked = []
    for a, (scale, merged_at, previous) in zip(sources, records, strict=True):
        alternate = odd_path_to_one(a, ordinary_end + scale)
        index, target, raw = next((index, value, raw)
                                  for index, (value, raw, _) in enumerate(alternate)
                                  if value in by_value)
        target_index, observed_raw = by_value[target]
        require(raw == observed_raw == merged_at and index == target_index + scale,
                "first common odd state at own raw clock with exact gain")
        require(alternate[index - 1][0] != observed[target_index - 1][0],
                "different last odd parents")
        require(raw - observed[target_index - 1][1] == 1
                and raw - alternate[index - 1][1] == 3, "exact final merger exponents")
        alternate_values = {value for value, _, _ in alternate}
        require(all(other not in alternate_values for other in sources if other != a),
                "pairwise incomparable original sources")
        require(alternate[-1][2] == ordinary_end + scale
                and 10 * alternate[-1][2] <= 11 * (a.bit_length() - 1),
                "near-halving ordinary clock from each smaller source")
        require(target > 3 * max(value for value, _, _ in tail) + 1,
                "common ordinary terminal peak below every target")
        marked.append({"scale": scale, "mark_raw_clock": merged_at, "stage_start": previous,
                       "companion_bits": a.bit_length(),
                       "ordinary_first_target_clock": alternate[index][2]})
    return {"initial_word": observed_word, "beta": beta, "coalescence_clock": clock,
            "source_bits": b.bit_length(), "ordinary_to_one": ordinary_end, "marks": marked}


if __name__ == "__main__":
    cases = [((1,), 1, 3), ((1, 2), 5, 2), ((2, 1), 7, 2)]
    print(json.dumps([replay(*case) for case in cases], sort_keys=True, indent=2))
