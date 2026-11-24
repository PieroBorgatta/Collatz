#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>

using Integer = std::uint64_t;
using ID = std::uint32_t;
using Wide = unsigned __int128;
constexpr ID missing = std::numeric_limits<ID>::max();

struct Ratio {
    Integer numerator;
    Integer denominator;
};

struct WordNode {
    ID parent;
    unsigned clock;
    unsigned odd_count;
    Integer child_values;
    Integer best;
    bool active;
};

struct TernaryCell {
    std::array<ID, 3> children{missing, missing, missing};
    ID first_event = missing;
};

struct Event {
    ID word;
    ID next;
};

std::string decimal(Wide value) {
    std::string digits;
    do {
        digits.push_back(static_cast<char>('0' + value % 10));
        value /= 10;
    } while (value != 0);
    std::reverse(digits.begin(), digits.end());
    return digits;
}

class InverseModel {
public:
    InverseModel(unsigned horizon, Ratio band_upper, bool charge)
        : horizon_(horizon), upper_(band_upper), weight_scale_(Integer(1) << horizon),
          charge_(charge) {
        powers_three_.reserve(horizon + 2);
        powers_three_.push_back(1);
        for (unsigned i = 0; i <= horizon; ++i) {
            powers_three_.push_back(3 * powers_three_.back());
        }
        while (odd_cap_ < horizon
                && Wide(powers_three_[odd_cap_ + 1]) * upper_.denominator
                     <= Wide(upper_.numerator) * weight_scale_) {
            ++odd_cap_;
        }
        precision_ = odd_cap_ + 1;
        inverse_twos_.resize(precision_ + 1);
        for (unsigned digits = 1; digits <= precision_; ++digits) {
            const Integer modulus = powers_three_[digits];
            const Integer inverse_two = (modulus + 1) / 2;
            inverse_twos_[digits].push_back(1);
            for (unsigned clock = 0; clock < horizon; ++clock) {
                inverse_twos_[digits].push_back(
                    Wide(inverse_twos_[digits].back()) * inverse_two % modulus);
            }
        }
        words_.push_back(WordNode{missing, 0, 0, 0, weight_scale_, true});
        cells_.push_back(TernaryCell{});
        enumerate(0, 0, 0, 0);
    }

    Wide average_numerator(Ratio point) {
        enabled_.assign(horizon_ + 1, std::vector<bool>(odd_cap_ + 1, false));
        for (unsigned clock = 0; clock <= horizon_; ++clock) {
            for (unsigned odd_count = 0; odd_count <= std::min(clock, odd_cap_); ++odd_count) {
                const Wide numerator = Wide(point.numerator) << clock;
                const Wide denominator = Wide(point.denominator) * powers_three_[odd_count];
                enabled_[clock][odd_count] = numerator >= denominator
                    && numerator * upper_.denominator < denominator * upper_.numerator;
            }
        }
        if (!enabled_[0][0]) throw std::runtime_error("probe must be in the source band");
        Wide result = 0;
        for (unsigned digit : {1u, 2u}) {
            const ID child = cells_[0].children[digit];
            result += child == missing
                ? Wide(root_value()) * powers_three_[precision_ - 1]
                : integrate(child, 1);
        }
        if (words_[0].child_values != 0 || words_[0].best != weight_scale_) {
            throw std::runtime_error("ternary traversal did not restore the inverse tree");
        }
        return result;
    }

    Wide average_denominator() const {
        return Wide(weight_scale_) * powers_three_[precision_];
    }

    void diagnostics() const {
        std::cerr << "candidate words=" << words_.size() - 1
                  << " ternary cells=" << cells_.size()
                  << " precision=" << precision_ << '\n';
    }

private:
    unsigned horizon_;
    Ratio upper_;
    Integer weight_scale_;
    bool charge_;
    unsigned odd_cap_ = 0;
    unsigned precision_;
    std::vector<Integer> powers_three_;
    std::vector<std::vector<Integer>> inverse_twos_;
    std::vector<WordNode> words_;
    std::vector<TernaryCell> cells_;
    std::vector<Event> events_;
    std::vector<std::vector<bool>> enabled_;

    void add_event(ID word, Integer residue, unsigned digits) {
        ID cell = 0;
        for (unsigned position = 0; position < digits; ++position) {
            const unsigned digit = residue % 3;
            residue /= 3;
            if (cells_[cell].children[digit] == missing) {
                cells_[cell].children[digit] = static_cast<ID>(cells_.size());
                cells_.push_back(TernaryCell{});
            }
            cell = cells_[cell].children[digit];
        }
        events_.push_back(Event{word, cells_[cell].first_event});
        cells_[cell].first_event = static_cast<ID>(events_.size() - 1);
    }

    bool comparable_somewhere(unsigned clock, unsigned odd_count) const {
        const Wide numerator = Integer(1) << clock;
        const Wide denominator = powers_three_[odd_count];
        return numerator * upper_.numerator > denominator * upper_.denominator
            && numerator * upper_.denominator < denominator * upper_.numerator;
    }

    void enumerate(unsigned clock, unsigned odd_count, Integer offset, ID nearest) {
        if (odd_count == odd_cap_) return;
        const unsigned next_count = odd_count + 1;
        const Wide max_numerator = weight_scale_;
        if (max_numerator * upper_.numerator
                <= Wide(powers_three_[next_count]) * upper_.denominator) return;

        for (unsigned gap = 1; clock + gap <= horizon_; ++gap) {
            const unsigned next_clock = clock + gap;
            const unsigned remaining = horizon_ - next_clock;
            const unsigned maximum_final_count = next_count + remaining;
            // Even using every remaining shortcut tick as an odd inverse step
            // cannot bring any of these outward heights into the source band.
            if (Wide(weight_scale_) * upper_.denominator
                    >= Wide(powers_three_[maximum_final_count]) * upper_.numerator) break;

            const Integer next_offset = (offset << gap) + powers_three_[odd_count];
            ID next_nearest = nearest;
            if (comparable_somewhere(next_clock, next_count)) {
                const unsigned digits = next_count + 1;
                const Integer modulus = powers_three_[digits];
                const Integer forbidden =
                    Wide(next_offset % modulus) * inverse_twos_[digits][next_clock] % modulus;
                next_nearest = static_cast<ID>(words_.size());
                words_.push_back(WordNode{nearest, next_clock, next_count, 0, 0, false});
                const Integer odd_modulus = powers_three_[next_count];
                add_event(next_nearest, (forbidden + odd_modulus) % modulus, digits);
                add_event(next_nearest, (forbidden + 2 * odd_modulus) % modulus, digits);
            }
            enumerate(next_clock, next_count, next_offset, next_nearest);
        }
    }

    void set_active(ID word, bool active) {
        if (words_[word].active == active) throw std::runtime_error("unbalanced candidate event");
        words_[word].active = active;
        for (ID current = word; current != missing; current = words_[current].parent) {
            WordNode& node = words_[current];
            const Integer selected = node.active
                ? powers_three_[node.odd_count] << (horizon_ - node.clock)
                : 0;
            const Integer previous = node.best;
            node.best = std::max(selected, node.child_values);
            if (node.best == previous) break;
            if (node.parent != missing) {
                words_[node.parent].child_values -= previous;
                words_[node.parent].child_values += node.best;
            }
        }
    }

    Integer root_value() const {
        if (!charge_) return words_[0].best;
        const Integer below = words_[0].child_values;
        return below < weight_scale_ ? weight_scale_ - below : 0;
    }

    Wide integrate(ID cell, unsigned depth) {
        for (ID index = cells_[cell].first_event; index != missing; index = events_[index].next) {
            const ID word = events_[index].word;
            if (enabled_[words_[word].clock][words_[word].odd_count]) set_active(word, true);
        }
        Wide result = 0;
        if (depth == precision_) {
            result = root_value();
        } else {
            for (ID child : cells_[cell].children) {
                result += child == missing
                    ? Wide(root_value()) * powers_three_[precision_ - depth - 1]
                    : integrate(child, depth + 1);
            }
        }
        for (ID index = cells_[cell].first_event; index != missing; index = events_[index].next) {
            const ID word = events_[index].word;
            if (enabled_[words_[word].clock][words_[word].odd_count]) set_active(word, false);
        }
        return result;
    }
};

int main(int argc, char* argv[]) {
    if (argc != 4 && argc != 5) {
        throw std::runtime_error("usage: sparse-model J Rnumerator Rdenominator [charge]");
    }
    const bool charge = argc == 5;
    if (charge && std::string(argv[4]) != "charge") {
        throw std::runtime_error("unknown model mode");
    }
    const int horizon = std::stoi(argv[1]);
    if (horizon < 0 || horizon > 26) throw std::runtime_error("require 0 <= J <= 26");
    const Ratio upper = {std::stoull(argv[2]), std::stoull(argv[3])};
    if (upper.denominator == 0 || upper.denominator > (Integer(1) << 32)
            || upper.numerator <= upper.denominator
            || Wide(upper.numerator) > 4 * Wide(upper.denominator)) {
        throw std::runtime_error("require 1 < R <= 4");
    }
    InverseModel model(horizon, upper, charge);
    model.diagnostics();
    for (Ratio point; std::cin >> point.numerator >> point.denominator;) {
        if (point.denominator == 0) throw std::runtime_error("invalid probe");
        std::cout << decimal(model.average_numerator(point)) << '/'
                  << decimal(model.average_denominator()) << '\n';
    }
}
