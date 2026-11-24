// Experimental memory-bounded generation and exact replay of KL rows.
// Coefficient numerators use the denominator 2^32.
#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>
#include <fcntl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

using U128 = unsigned __int128;
using U64 = std::uint64_t;
using U32 = std::uint32_t;

constexpr U64 denominator = U64{1} << 32;
constexpr double requiredRatio = 1.00002;

struct Coefficients {
    U64 even;
    U64 residueTwo;
    U64 residueEight;
};

std::size_t powerOfThree(unsigned exponent) {
    std::size_t result = 1;
    for (unsigned i = 0; i < exponent; ++i)
        result *= 3;
    return result;
}

std::size_t incrementWrapped(std::size_t value, std::size_t add, std::size_t bound) {
    value += add;
    return value >= bound ? value - bound : value;
}

template <typename Value>
void writeVector(std::ostream &out, const std::vector<Value> &rows) {
    const double scale = double((U64{1} << 30) - 1) /
        double(*std::max_element(rows.begin(), rows.end()));
    char bytes[4];
    for (double row : rows) {
        U32 weight = static_cast<U32>(row * scale + 0.5);
        if (weight == 0)
            throw std::runtime_error("rounded weight is zero");
        for (int i = 0; i < 4; ++i)
            bytes[i] = static_cast<char>((weight >> (24 - 8 * i)) & 255);
        out.write(bytes, sizeof(bytes));
    }
    if (!out)
        throw std::runtime_error("cannot write certificate");
}

template <typename Value>
void generate(std::size_t n, Coefficients c, std::ostream &out) {
    const std::size_t stride = n / 3;
    const double a = double(c.even) / denominator;
    const double b = double(c.residueTwo) / denominator;
    const double e = double(c.residueEight) / denominator;
    std::vector<Value> current(n, 1), next(n), minima(stride);

    for (unsigned iteration = 1; iteration <= 5000; ++iteration) {
        for (std::size_t i = 0; i < stride; ++i)
            minima[i] = std::min({current[i], current[i + stride], current[i + 2 * stride]});
        bool enough = true;
        std::size_t principal = 2, sideTwo = 0, sideEight = 1;
        for (std::size_t row = 0; row < n; row += 3) {
            next[row] = a * current[principal] + b * minima[sideTwo];
            principal = incrementWrapped(principal, 4, n);
            next[row + 1] = a * current[principal];
            principal = incrementWrapped(principal, 4, n);
            next[row + 2] = a * current[principal] + e * minima[sideEight];
            principal = incrementWrapped(principal, 4, n);
            sideTwo = incrementWrapped(sideTwo, 4, stride);
            sideEight = incrementWrapped(sideEight, 2, stride);
            enough = enough && next[row] > requiredRatio * current[row]
                && next[row + 1] > requiredRatio * current[row + 1]
                && next[row + 2] > requiredRatio * current[row + 2];
        }
        if (enough) {
            std::cout << "iterations=" << iteration << '\n';
            writeVector(out, current);
            return;
        }
        if (iteration % 25 == 0)
            std::cerr << "iterations=" << iteration << '\n';
        current.swap(next);
    }
    throw std::runtime_error("power iteration did not find a positive margin");
}

class MappedCertificate {
    const unsigned char *data;
    std::size_t bytes;

public:
    MappedCertificate(const char *path, std::size_t n) : bytes(4 * n) {
        const int fd = open(path, O_RDONLY);
        if (fd == -1)
            throw std::runtime_error("cannot open certificate");
        struct stat info {};
        const bool exactSize = fstat(fd, &info) == 0 && U64(info.st_size) == bytes;
        void *address = exactSize ? mmap(nullptr, bytes, PROT_READ, MAP_PRIVATE, fd, 0)
                                  : MAP_FAILED;
        close(fd);
        if (address == MAP_FAILED)
            throw std::runtime_error("cannot map exact-sized certificate");
        data = static_cast<const unsigned char *>(address);
    }

    ~MappedCertificate() { munmap(const_cast<unsigned char *>(data), bytes); }
    MappedCertificate(const MappedCertificate &) = delete;
    MappedCertificate &operator=(const MappedCertificate &) = delete;

    U32 operator[](std::size_t row) const {
        const auto *at = data + 4 * row;
        return (U32(at[0]) << 24) | (U32(at[1]) << 16) | (U32(at[2]) << 8) | at[3];
    }
};

void verify(std::size_t n, Coefficients c, const MappedCertificate &weights) {
    const std::size_t modulus = 3 * n;
    const auto weight = [&](std::size_t literalResidue) {
        return weights[(literalResidue % modulus - 2) / 3];
    };
    const auto leastLift = [&](std::size_t literalResidue) {
        return std::min({weight(literalResidue), weight(literalResidue + n),
                         weight(literalResidue + 2 * n)});
    };
    U64 minimum = std::numeric_limits<U64>::max();
    U64 relativeNumerator = 1, relativeDenominator = 1;
    std::size_t minimizer = 0, relativeMinimizer = 0;
    U32 least = std::numeric_limits<U32>::max(), greatest = 0;
    for (std::size_t m = 2; m < modulus; m += 3) {
        const U32 current = weight(m);
        if (current == 0)
            throw std::runtime_error("certificate contains a zero weight");
        least = std::min(least, current);
        greatest = std::max(greatest, current);
        const U64 left = denominator * current;
        U128 right = U128{c.even} * weight(4 * m);
        if (m % 9 == 2)
            right += U128{c.residueTwo} * leastLift((4 * m - 2) / 3);
        if (m % 9 == 8)
            right += U128{c.residueEight} * leastLift((2 * m - 1) / 3);
        if (right <= left || right - left > std::numeric_limits<U64>::max())
            throw std::runtime_error("invalid margin at residue " + std::to_string(m));
        const U64 margin = static_cast<U64>(right - left);
        if (margin < minimum) {
            minimum = margin;
            minimizer = m;
        }
        if (U128{margin} * relativeDenominator < U128{left} * relativeNumerator) {
            relativeNumerator = margin;
            relativeDenominator = left;
            relativeMinimizer = m;
        }
    }
    std::cout << "rows=" << n << " min_weight=" << least << " max_weight=" << greatest
              << " min_margin=" << minimum << " residue=" << minimizer
              << " min_relative_margin=" << relativeNumerator << '/' << relativeDenominator
              << " residue=" << relativeMinimizer << " PASS\n";
}

int main(int argc, char **argv) {
    try {
        if (argc != 7)
            throw std::runtime_error("usage: kl_rows gen|verify level even side2 side8 file");
        const unsigned level = std::stoul(argv[2]);
        if (level < 4 || level > 20)
            throw std::runtime_error("supported levels are 4 to 20");
        const std::size_t n = powerOfThree(level - 1);
        const Coefficients c{std::stoull(argv[3]), std::stoull(argv[4]), std::stoull(argv[5])};
        const std::string mode = argv[1];
        if (mode == "gen") {
            if (level == 20)
                throw std::runtime_error("use kl_level20 to generate a level-20 certificate");
            std::ofstream out(argv[6], std::ios::binary);
            if (level < 19)
                generate<double>(n, c, out);
            else
                generate<float>(n, c, out);
        } else if (mode == "verify") {
            verify(n, c, MappedCertificate(argv[6], n));
        } else {
            throw std::runtime_error("unknown mode");
        }
    } catch (const std::exception &e) {
        std::cerr << e.what() << '\n';
        return 1;
    }
}
