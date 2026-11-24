// Propose a level-20 KL certificate with one compact iterate array.
// Run kl_rows verify and the independent integer replay on the output.
#include <algorithm>
#include <cstdint>
#include <cstring>
#include <fstream>
#include <iostream>
#include <memory>
#include <stdexcept>

namespace {

class Packed {
    static constexpr std::uint32_t mask = (1U << 20) - 1;
    std::unique_ptr<std::uint8_t[]> bytes;

    std::uint32_t read(std::size_t pos) const {
        return std::uint32_t(bytes[pos]) |
            (std::uint32_t(bytes[pos + 1]) << 8) | (std::uint32_t(bytes[pos + 2]) << 16);
    }

public:
    // Four-bit exponent relative to 2^-16 and sixteen-bit mantissa.
    explicit Packed(std::size_t n) : bytes(new std::uint8_t[(20 * n + 7) / 8 + 1]()) {}

    float get(std::size_t i) const {
        const auto code = (read((20 * i) / 8) >> ((4 * i) % 8)) & mask;
        const auto bits = (111U << 23) + (code << 7);
        float result;
        std::memcpy(&result, &bits, 4);
        return result;
    }

    void set(std::size_t i, double v) {
        const float value = static_cast<float>(v);
        std::uint32_t bits;
        std::memcpy(&bits, &value, 4);
        if (double(value) > v) --bits;
        if (bits < (111U << 23) || bits >= (127U << 23))
            throw std::runtime_error("packed iterate outside [2^-16,1)");
        const auto code = (bits - (111U << 23)) >> 7;
        const auto pos = (20 * i) / 8;
        const auto shift = (4 * i) % 8;
        const auto updated = (read(pos) & ~(mask << shift)) | (code << shift);
        bytes[pos] = std::uint8_t(updated);
        bytes[pos + 1] = std::uint8_t(updated >> 8);
        bytes[pos + 2] = std::uint8_t(updated >> 16);
    }
};

constexpr std::size_t pow3(unsigned exponent) {
    std::size_t result = 1;
    while (exponent-- > 0) result *= 3;
    return result;
}

constexpr std::size_t compact(std::size_t i) {
    return 2 * (i / 3) + (i % 3 == 2);
}

template <std::size_t modulus>
constexpr std::size_t add(std::size_t i, std::size_t v) {
    return i + v >= modulus ? i + v - modulus : i + v;
}

template <unsigned Level>
void run(double a, double b, double c, unsigned passes, const char *path, const char *warm) {
    constexpr std::size_t n = pow3(Level - 1), stride = n / 3;
    constexpr double bridgeSlack = 1.000014, required = 1.000010;
    // A root of residue 5 modulo 9 has only its principal arm.
    // Recover that row from the class-two weight after the principal step.
    const double omitted = a / bridgeSlack;
    Packed current(2 * stride);
    if (warm) {
        std::ifstream input(warm, std::ios::binary);
        constexpr std::size_t block = 131072;
        std::unique_ptr<unsigned char[]> bytes(new unsigned char[4 * block]);
        for (std::size_t start = 0; start < n; start += block) {
            const auto length = std::min(block, n - start);
            input.read(reinterpret_cast<char *>(bytes.get()), 4 * length);
            if (!input) throw std::runtime_error("warm certificate read failed");
            for (std::size_t j = 0; j < length; ++j) {
                const auto i = start + j;
                if (i % 3 == 1) continue;
                const auto *raw = bytes.get() + 4 * j;
                const auto weight = (std::uint32_t(raw[0]) << 24) |
                    (std::uint32_t(raw[1]) << 16) | (std::uint32_t(raw[2]) << 8) | raw[3];
                current.set(compact(i), double(weight) / 2147483648.);
            }
        }
        std::cerr << "warm certificate loaded" << std::endl;
    } else {
        for (std::size_t i = 0; i < 2 * stride; ++i) current.set(i, .5);
    }
    const auto leastLift = [&](std::size_t i) {
        const bool oneArm = i % 3 == 1;
        if (oneArm) i = (4 * i + 2) % stride;
        const float value = std::min({current.get(compact(i)),
            current.get(compact(i + stride)), current.get(compact(i + 2 * stride))});
        return oneArm ? omitted * value : double(value);
    };
    for (unsigned pass = 1; pass <= passes; ++pass) {
        double ratioMinimum = 100., maximum = 0.;
        std::size_t p = 2, pp = 42 % n, s2 = 0, s8 = 1, failures = 0;
        for (std::size_t i = 0; i < 2 * stride; i += 2) {
            const double x = current.get(i), y = current.get(i + 1);
            const double f = a * current.get(compact(p)) + b * leastLift(s2);
            const double g = a * omitted * current.get(compact(pp)) + c * leastLift(s8);
            if (f < required * x) current.set(i, f / required);
            if (g < required * y) current.set(i + 1, g / required);
            ratioMinimum = std::min({ratioMinimum, f / x, g / y});
            maximum = std::max({maximum, x, y});
            failures += f < required * x;
            failures += g < required * y;
            p = add<n>(p, 12);
            pp = add<n>(pp, 48);
            s2 = add<stride>(s2, 4);
            s8 = add<stride>(s8, 2);
        }
        if (pass == 1 || pass % 5 == 0 || failures == 0) {
            std::cerr.precision(13);
            std::cerr << "pass=" << pass << " minimum=" << ratioMinimum
                      << " updated rows=" << failures << '\n';
        }
        if (failures == 0) {
            std::ofstream out(path, std::ios::binary);
            const double scale = ((1U << 30) - 1) / maximum;
            constexpr std::size_t block = 131072;
            std::unique_ptr<char[]> bytes(new char[4 * block]);
            for (std::size_t start = 0; start < n; start += block) {
                const auto length = std::min(block, n - start);
                for (std::size_t j = 0; j < length; ++j) {
                    const auto i = start + j;
                    const double actual = i % 3 == 1
                        ? omitted * current.get(compact((4 * i + 2) % n))
                        : current.get(compact(i));
                    const auto weight = static_cast<std::uint32_t>(scale * actual + .5);
                    if (weight == 0) throw std::runtime_error("zero integer weight");
                    for (unsigned byte = 0; byte < 4; ++byte)
                        bytes[4 * j + byte] = static_cast<char>((weight >> (24 - 8 * byte)) & 255);
                }
                out.write(bytes.get(), 4 * length);
            }
            if (!out) throw std::runtime_error("integer weight write failed");
            return;
        }
    }
    throw std::runtime_error("packed iteration did not obtain margin");
}

}

int main(int argc, char **argv) {
    try {
        if (argc != 7 && argc != 8)
            throw std::runtime_error("usage: compact level coefficient_a coefficient_b coefficient_e passes output [warm]");
        constexpr double Q = 4294967296.;
        const auto a = std::stoull(argv[2]) / Q, b = std::stoull(argv[3]) / Q;
        const auto c = std::stoull(argv[4]) / Q;
        const auto passes = std::stoul(argv[5]);
        const auto level = std::stoul(argv[1]);
        if (passes < 1 || passes > 5000)
            throw std::runtime_error("pass bound must lie in [1, 5000]");
        if (level == 8)
            run<8>(a, b, c, static_cast<unsigned>(passes), argv[6], argc == 8 ? argv[7] : nullptr);
        else if (level == 20)
            run<20>(a, b, c, static_cast<unsigned>(passes), argv[6], argc == 8 ? argv[7] : nullptr);
        else
            throw std::runtime_error("only test level 8 and level 20 supported");
    } catch (const std::exception &failure) {
        std::cerr << failure.what() << '\n';
        return 1;
    }
}
