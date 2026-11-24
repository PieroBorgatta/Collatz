// Fixed-point interval replay of the stationary ternary cyclic recurrence.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>

struct Interval {
    std::uint64_t lower = 0;
    std::uint64_t upper = 0;
};

constexpr std::uint64_t scale = std::uint64_t{1} << 44;

void require(bool condition, const char* message) {
    if (!condition) {
        std::cerr << message << '\n';
        std::exit(1);
    }
}

std::vector<Interval> next_level(const std::vector<Interval>& previous, int depth) {
    const std::uint64_t modulus = 3 * previous.size();
    const std::uint64_t period = 2 * previous.size();
    const std::uint64_t inverse_two = (modulus + 1) / 2;
    const std::uint64_t passes = (44 + depth + 3) / period + 2;
    std::vector<Interval> result(modulus);
    Interval tail{0, scale << depth};
    for (std::uint64_t pass = 0; pass < passes; ++pass) {
        std::uint64_t next_residue = 1;
        for (std::uint64_t j = 0; j < period; ++j) {
            const std::uint64_t residue = (next_residue * inverse_two) % modulus;
            const Interval a = next_residue % 3 == 1
                ? previous[(next_residue - 1) / 3] : Interval{};
            tail = {(3 * a.lower + tail.lower) / 2, (3 * a.upper + tail.upper + 1) / 2};
            result[residue] = tail;
            next_residue = residue;
        }
        require(next_residue == 1, "multiplicative cycle failed");
    }
    return result;
}

int main(int argc, char** argv) {
    const int maximum = argc == 2 ? std::atoi(argv[1]) : 13;
    require(maximum > 0 && maximum <= 15, "verified memory range is 1 through 15");
    std::vector<Interval> values{{scale, scale}};
    std::cout << "depth modulus residue lower upper scale max_width\n";
    for (int depth = 1; depth <= maximum; ++depth) {
        values = next_level(values, depth);
        std::uint64_t lower = std::numeric_limits<std::uint64_t>::max();
        std::uint64_t upper = lower;
        std::uint64_t minimizing_residue = 0;
        std::uint64_t max_width = 0;
        unsigned __int128 total_lower = 0;
        unsigned __int128 total_upper = 0;
        for (std::uint64_t residue = 0; residue < values.size(); ++residue) {
            const Interval value = values[residue];
            require(value.lower <= value.upper, "invalid enclosure");
            total_lower += value.lower;
            total_upper += value.upper;
            if (residue % 3 == 0) {
                require(value.upper == 0, "nonunit mass");
                continue;
            }
            lower = std::min(lower, value.lower);
            if (value.upper < upper) {
                upper = value.upper;
                minimizing_residue = residue;
            }
            max_width = std::max(max_width, value.upper - value.lower);
        }
        const auto mass = static_cast<unsigned __int128>(values.size()) * scale;
        require(total_lower <= mass && mass <= total_upper, "mass outside enclosure");
        std::cout << depth << ' ' << values.size() << ' ' << minimizing_residue << ' '
                  << lower << ' ' << upper << ' ' << scale << ' ' << max_width << '\n';
    }
}
