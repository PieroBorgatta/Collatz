// Exact outward integer intervals for the limiting marked antichain count.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>

using Wide = unsigned __int128;

struct Interval {
    std::uint64_t lower = 0;
    std::uint64_t upper = 0;
};

constexpr std::uint64_t scale = std::uint64_t{1} << 38;
constexpr std::uint64_t decimal_scale = 1000000000000ULL;

void require(bool condition, const char* message) {
    if (!condition) {
        std::cerr << message << '\n';
        std::exit(EXIT_FAILURE);
    }
}

std::uint64_t narrow(Wide value) {
    require(value <= std::numeric_limits<std::uint64_t>::max(), "interval overflow");
    return static_cast<std::uint64_t>(value);
}

std::vector<Interval> next_row(const std::vector<Interval>& previous,
                               int depth, bool squares) {
    const std::uint64_t modulus = 3 * previous.size();
    const std::uint64_t period = 2 * previous.size();
    const std::uint64_t inverse_two = (modulus + 1) / 2;
    const int passes = static_cast<int>((38 + 2 * depth + 4) / period) + 2;
    // The squared row has total mass modulus; the maximum gain is <=2^depth.
    const std::uint64_t ceiling = squares ? modulus : (std::uint64_t{1} << depth);
    Interval tail{0, narrow(Wide(ceiling) * scale)};
    std::vector<Interval> row(modulus);
    for (int pass = 0; pass < passes; ++pass) {
        std::uint64_t next = 1;
        for (std::uint64_t j = 0; j < period; ++j) {
            const std::uint64_t root = (next * inverse_two) % modulus;
            Interval child{};
            if (next % 3 == 1) {
                const std::uint64_t index = (next - 1) / 3;
                child = previous[index];
                if (!squares && index % 3 != 0) {
                    child.lower = std::max(child.lower, scale);
                    child.upper = std::max(child.upper, scale);
                }
            }
            if (squares) {
                tail = {narrow((9 * Wide(child.lower) + tail.lower) / 4),
                        narrow((9 * Wide(child.upper) + tail.upper + 3) / 4)};
            } else {
                tail = {narrow(std::max(3 * Wide(child.lower), Wide(tail.lower)) / 2),
                        narrow((std::max(3 * Wide(child.upper), Wide(tail.upper)) + 1) / 2)};
            }
            row[root] = tail;
            next = root;
        }
        require(next == 1, "multiplicative cycle failed");
    }
    return row;
}

std::uint64_t sqrt_ceiling(Wide product) {
    std::uint64_t lower = 0;
    std::uint64_t upper = scale;
    require(product <= Wide(scale) * scale, "sqrt search bound");
    while (lower < upper) {
        const std::uint64_t middle = lower + (upper - lower) / 2;
        if (Wide(middle) * middle >= product) {
            upper = middle;
        } else {
            lower = middle + 1;
        }
    }
    return lower;
}

void print_bracket(const std::vector<Interval>& max_gain,
                   const std::vector<Interval>& squares, int depth) {
    require(max_gain.size() == squares.size(), "mismatched ternary precisions");
    Wide lower = 0, upper = 0, square_low = 0, square_up = 0;
    for (std::uint64_t root = 0; root < squares.size(); ++root) {
        const Interval g = max_gain[root];
        const Interval s = squares[root];
        require(g.lower <= g.upper && s.lower <= s.upper, "invalid row enclosure");
        square_low += s.lower;
        square_up += s.upper;
        if (root % 3 == 0) {
            require(g.upper == 0 && s.upper == 0, "nonunit mass");
            continue;
        }
        if (g.lower < scale) {
            upper += scale - g.lower;
        }
        const std::uint64_t unit_crossing = narrow((2 * Wide(s.upper) + 2) / 3);
        if (unit_crossing < scale && g.upper < scale) {
            const std::uint64_t a =
                std::max(g.upper, sqrt_ceiling(Wide(unit_crossing) * scale));
            if (a == 0) {
                lower += scale;
            } else {
                const Wide discarded = a + (Wide(unit_crossing) * scale + a - 1) / a;
                const Wide total = scale + Wide(unit_crossing);
                if (discarded < total) lower += total - discarded;
            }
        }
    }
    const Wide mass = Wide(squares.size()) * scale;
    require(square_low <= mass && mass <= square_up, "squared law failed its mean");
    const Wide denominator = 2 * mass;
    std::cout << depth << " " << squares.size() << " "
              << narrow(lower * decimal_scale / denominator) << " "
              << narrow((upper * decimal_scale + denominator - 1) / denominator)
              << " " << decimal_scale << "\n";
}

int main(int argc, char** argv) {
    const int maximum = argc == 2 ? std::atoi(argv[1]) : 12;
    require(maximum >= 1 && maximum <= 12, "verified depth range 1 through 12");
    std::vector<Interval> squares{{scale, scale}};
    std::vector<Interval> max_gain(3);
    std::cout << "depth modulus lower upper denominator\n";
    for (int n = 1; n <= maximum + 1; ++n) {
        squares = next_row(squares, n, true);
        print_bracket(max_gain, squares, n - 1);
        if (n <= maximum) max_gain = next_row(max_gain, n, false);
    }
}
