// Exact range replay of the first-descent peak bound.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>

using Integer = std::uint64_t;
using Wide = __uint128_t;
static_assert(std::numeric_limits<Wide>::digits == 128);

std::string decimal(Wide value) {
    std::string digits;
    do {
        digits.push_back(static_cast<char>('0' + value % 10));
        value /= 10;
    } while (value);
    std::reverse(digits.begin(), digits.end());
    return digits;
}

template <typename Number>
Number shortcut(Number value) {
    if (value % 2 == 0) return value / 2;

    const Number extra = (value >> 1) + 1;
    if (value > std::numeric_limits<Number>::max() - extra) {
        throw std::overflow_error("shortcut step exceeded its integer width");
    }
    return value + extra;
}

struct FirstDescent {
    Wide peak;
    int steps;
};

FirstDescent first_descent(Integer seed) {
    constexpr int clock_limit = 10000;
    constexpr auto narrow_limit = std::numeric_limits<Integer>::max() / 2;
    Integer value = seed;
    Integer peak = seed;
    int steps = 0;
    while (value >= seed && value <= narrow_limit) {
        if (++steps > clock_limit) throw std::runtime_error("unresolved first descent");
        value = shortcut(value);
        peak = std::max(peak, value);
    }
    if (value < seed) return {peak, steps};

    Wide current = value;
    Wide wide_peak = peak;
    while (current >= seed) {
        if (++steps > clock_limit) throw std::runtime_error("unresolved wide first descent");
        current = shortcut(current);
        wide_peak = std::max(wide_peak, current);
    }
    return {wide_peak, steps};
}

Wide full_peak(Integer seed) {
    Wide value = seed;
    Wide peak = seed;
    for (int steps = 0; value != 1; ++steps) {
        if (steps >= 10000) throw std::runtime_error("unresolved exceptional full orbit");
        value = shortcut(value);
        peak = std::max(peak, value);
    }
    return std::max<Wide>(peak, 2);
}

int main(int argc, char** argv) {
    constexpr Integer greatest_allowed = Integer{1} << 40;
    try {
        if (argc != 3) {
            throw std::invalid_argument("pass the first and last anchors of a closed range");
        }
        const Integer first = std::stoull(argv[1]);
        const Integer last = std::stoull(argv[2]);
        if (first == 0 || first > last || last > greatest_allowed) {
            throw std::invalid_argument("invalid anchor range");
        }

        const Integer first_odd = std::max<Integer>(3, first) | 1;
        Integer checked = 0;
        Integer exceptions = 0;
        int longest = 0;
        for (Integer seed = first_odd; seed <= last; seed += 2) {
            const auto [peak, steps] = first_descent(seed);
            ++checked;
            longest = std::max(longest, steps);
            if (peak > Wide{4} * seed * seed) {
                std::cout << "exception " << seed << ' ' << decimal(peak) << ' '
                          << decimal(full_peak(seed)) << '\n';
                ++exceptions;
            }
        }
        std::cout << "range " << first << ' ' << last << ' ' << checked << ' '
                  << exceptions << ' ' << longest << '\n';
    } catch (const std::exception& error) {
        std::cerr << error.what() << '\n';
        return 1;
    }
}
