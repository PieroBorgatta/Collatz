#include <array>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <string>
#include <utility>
#include <vector>

using Wide = __uint128_t;

std::vector<std::uint8_t> odd_counts(unsigned depth) {
    std::vector<std::uint8_t> previous{0};
    for (unsigned bits = 1; bits <= depth; ++bits) {
        const unsigned modulus = 1U << (bits - 1);
        std::vector<std::uint8_t> next(2 * modulus);
        // The shortcut sends 2 * half to half and 2 * half + 1 to 3 * half + 2.
        for (unsigned half = 0; half < modulus; ++half) {
            next[2 * half] = previous[half];
            next[2 * half + 1] = static_cast<std::uint8_t>(
                1 + previous[(3 * half + 2) & (modulus - 1)]
            );
        }
        previous = std::move(next);
    }
    return previous;
}

struct Slope {
    const char* kind;
    unsigned exponent_of_three;
    unsigned exponent_of_two;
    Wide numerator;
    Wide denominator;
};

void scan_map(unsigned depth, const std::vector<std::uint8_t>& counts,
              const Slope& slope, int offset,
              const std::array<long double, 45>& single_weights) {
    const unsigned scale = 1U << depth;
    std::array<unsigned, 45> combined{};
    std::array<unsigned, 45> within_bin{};
    std::array<unsigned, 45> image{};
    Wide product = slope.numerator * scale;
    for (unsigned residue = 0; residue < scale; ++residue) {
        const unsigned quotient = slope.kind[0] == 'a'
            ? static_cast<unsigned>(product >> slope.exponent_of_two)
            : static_cast<unsigned>(product / slope.denominator);
        const int output = static_cast<int>(quotient) + offset;
        const unsigned output_count = counts[static_cast<unsigned>(output) & (scale - 1)];
        const unsigned combined_count = counts[residue] + output_count;
        ++combined[combined_count];
        ++image[output_count];
        if (output >= static_cast<int>(scale) && output < static_cast<int>(2 * scale)) {
            ++within_bin[combined_count];
        }
        product += slope.numerator;
    }

    long double raw = 0;
    long double restricted = 0;
    long double image_mean = 0;
    for (unsigned grade = 0; grade <= 2 * depth; ++grade) {
        const auto combined_weight = single_weights[grade] * single_weights[0];
        raw += combined_weight * combined[grade];
        restricted += combined_weight * within_bin[grade];
        image_mean += single_weights[grade] * image[grade];
    }

    std::cout << depth << ',' << slope.kind << ','
              << slope.exponent_of_two << ',' << slope.exponent_of_three << ',' << offset
              << ',' << static_cast<long double>(slope.numerator) / static_cast<long double>(slope.denominator)
              << ',' << raw / scale << ',' << restricted / scale << ','
              << image_mean / scale << '\n';
}

Wide parse_wide(const std::string& digits) {
    Wide number = 0;
    for (const char digit : digits) {
        number = 10 * number + static_cast<unsigned>(digit - '0');
    }
    return number;
}

int main(int argc, char** argv) {
    const unsigned depth = argc > 1 ? static_cast<unsigned>(std::atoi(argv[1])) : 16;
    if (depth < 8 || depth > 22) {
        return 1;
    }

    const long double p = 1 / std::log2(3.0L);
    const long double tilt = p / (1 - p);
    const auto counts = odd_counts(depth);
    std::array<long double, 45> single_weights{};
    single_weights[0] = std::pow(2 / (1 + tilt), depth);
    for (unsigned grade = 1; grade <= 2 * depth; ++grade) {
        single_weights[grade] = tilt * single_weights[grade - 1];
    }

    std::array<Wide, 56> power_of_three{};
    power_of_three[0] = 1;
    for (unsigned exponent = 1; exponent < power_of_three.size(); ++exponent) {
        power_of_three[exponent] = 3 * power_of_three[exponent - 1];
    }

    const int n = static_cast<int>(depth);
    const std::array<int, 5> offsets{-n, -2, 0, 2, n};
    std::cout << std::setprecision(17)
              << "bits,kind,d,e,q,slope,raw_moment,restricted_moment,image_mean\n";
    if (argc > 2) {
        unsigned d, e, truncation_bits;
        std::string numerator;
        while (std::cin >> d >> e >> truncation_bits >> numerator) {
            const Slope slope{"extended", e, d, parse_wide(numerator),
                              Wide{1} << truncation_bits};
            if (argc > 3) {
                int offset;
                if (!(std::cin >> offset)) {
                    return 2;
                }
                scan_map(depth, counts, slope, offset, single_weights);
            } else {
                for (const int offset : offsets) {
                    scan_map(depth, counts, slope, offset, single_weights);
                }
            }
        }
        return 0;
    }
    for (unsigned d = depth; d <= 85; ++d) {
        const Wide denominator = Wide{1} << d;
        for (unsigned e = 0; e < power_of_three.size(); ++e) {
            const Wide numerator = power_of_three[e];
            if (3 * numerator >= 2 * denominator && 2 * numerator <= 3 * denominator) {
                for (const int offset : offsets) {
                    scan_map(depth, counts, {"actual", e, d, numerator, denominator},
                             offset, single_weights);
                }
            }
        }
    }

    const std::array<std::pair<unsigned, unsigned>, 6> controls{{
        {1, 1}, {3, 4}, {4, 3}, {5, 4}, {2, 3}, {3, 2}
    }};
    for (const auto& [numerator, denominator] : controls) {
        for (const int offset : offsets) {
            scan_map(depth, counts, {"control", 0, 0, numerator, denominator},
                     offset, single_weights);
        }
    }
}
