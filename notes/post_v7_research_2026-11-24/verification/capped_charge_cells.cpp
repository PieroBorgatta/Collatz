// Exact backwards charge on octave-height cells, with a physical odd cap.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>

using U64 = std::uint64_t;
using U128 = unsigned __int128;

void require(bool condition, const char* message) {
    if (!condition) {
        std::cerr << message << '\n';
        std::exit(1);
    }
}

std::string decimal(U128 value) {
    if (!value) return "0";
    std::string out;
    while (value) {
        out.push_back(static_cast<char>('0' + value % 10));
        value /= 10;
    }
    std::reverse(out.begin(), out.end());
    return out;
}

struct Subtree {
    U64 best = 0;
    bool needs_digits = false;
    bool closed = true;
};

struct ChargeCell {
    U128 lower = 0;
    U128 upper = 0;
};

struct CellSolver {
    int depth;
    U64 cap;
    const std::vector<U64>& thirds;
    int precision;
    U64 unit;
    U128 z_num;
    U128 z_den;
    std::unordered_map<U64, Subtree> cache;
    U64 tested = 0;

    bool below(int n, int d, U64 border) const {
        return (z_num << d) < border * z_den * thirds[n];
    }

    U64 own_weight(int n, int d) const {
        if (below(n, d, 1) || !below(n, d, 2)) return 0;
        require(d <= precision, "capped exponent exceeds fixed denominator");
        U128 weight = static_cast<U128>(thirds[n]) << (precision - d);
        return weight >= unit ? unit : static_cast<U64>(weight);
    }

    Subtree known_value(int n, int d, U64 residue, int digits) {
        const U64 own = own_weight(n, d);
        if (own == unit) return {unit, false, false};
        if (n == depth) return {own, false, false};
        const U64 key = (residue << 16) | (static_cast<U64>(digits) << 11)
            | (static_cast<U64>(n) << 6) | static_cast<U64>(d);
        if (const auto it = cache.find(key); it != cache.end()) return it->second;
        auto result = known_children(n, d, residue, digits);
        result.best = std::max(result.best, own);
        if (cache.size() < 250000) cache.emplace(key, result);
        return result;
    }

    Subtree known_children(int n, int d, U64 residue, int digits) {
        Subtree result;
        int e = residue % 3 == 1 ? 2 : 1;
        if (!below(n + 1, d + e, cap)) return result;
        if (digits == 1) return {0, true, false};
        while (below(n + 1, d + e, cap)) {
            const auto numerator = (static_cast<U128>(residue) << e) - 1;
            const U64 child = (numerator / 3) % thirds[digits - 1];
            if (child % 3) {
                const auto tail = known_value(n + 1, d + e, child, digits - 1);
                result.best += tail.best;
                if (result.best >= unit) return {unit, false, false};
                result.needs_digits |= tail.needs_digits;
                result.closed &= tail.closed;
            }
            e += 2;
        }
        return result;
    }

    ChargeCell integrate(U64 residue, int digits) {
        ++tested;
        const auto proper = known_children(0, 0, residue, digits);
        if (proper.best >= unit) return {};
        if (!proper.needs_digits) {
            U128 charge = static_cast<U128>(unit - proper.best) * thirds[depth + 1 - digits];
            return {proper.closed ? charge : 0, charge};
        }
        require(digits <= depth, "incomplete ternary precision at full depth");
        ChargeCell total;
        for (U64 refinement = 0; refinement < 3; ++refinement) {
            const auto sub = integrate(residue + refinement * thirds[digits], digits + 1);
            total.lower += sub.lower;
            total.upper += sub.upper;
        }
        return total;
    }
};

int main(int argc, char** argv) {
    require(argc == 3, "usage: capped_charge_cells odd-depth log2-odd-cap");
    const int depth = std::atoi(argv[1]);
    const int cap_bits = std::atoi(argv[2]);
    require(1 <= depth && depth <= 26, "verified range is depths 1 through 26");
    require(1 <= cap_bits && cap_bits <= 8, "verified cap is a power of two up to 256");
    const U64 cap = U64{1} << cap_bits;
    std::vector<U64> thirds{1};
    for (int n = 0; n <= depth; ++n) thirds.push_back(3 * thirds.back());
    int precision = 0;
    while ((U64{1} << precision) < cap * thirds[depth]) ++precision;
    require(precision < 60, "exponent packing");
    const U64 unit = U64{1} << precision;
    std::set<U64> boundaries{unit, 2 * unit};
    for (int n = 0; n <= depth; ++n) {
        for (U64 border : {U64{1}, U64{2}, cap}) {
            for (int d = n; d <= precision; ++d) {
                const U128 value = (static_cast<U128>(border) * thirds[n]) << (precision - d);
                if (value < unit) break;
                if (value < 2 * unit) boundaries.insert(static_cast<U64>(value));
            }
        }
    }
    const auto denominator = static_cast<U128>(unit) * thirds[depth + 1];
    std::cout << "low high grid lower upper denominator tested\n";
    U64 lower = *boundaries.begin();
    for (U64 upper : boundaries) {
        if (upper == lower) continue;
        CellSolver solver{depth, cap, thirds, precision, unit,
                          static_cast<U128>(lower) + upper, 2 * static_cast<U128>(unit),
                          {}, 0};
        const auto one = solver.integrate(1, 1);
        const auto two = solver.integrate(2, 1);
        std::cout << lower << ' ' << upper << ' ' << unit << ' '
                  << decimal(one.lower + two.lower) << ' '
                  << decimal(one.upper + two.upper) << ' '
                  << decimal(denominator) << ' ' << solver.tested << '\n';
        lower = upper;
    }
}
