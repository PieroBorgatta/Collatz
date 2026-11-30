// Independent first-descent replay using exact parity lifts modulo 2^22.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>

using U = std::uint64_t;
using W = __uint128_t;
static_assert(std::numeric_limits<W>::digits == 128);

constexpr unsigned depth = 22;
constexpr U modulus = U{1} << depth;

std::string decimal(W x) {
    std::string digits;
    do {
        digits.push_back(static_cast<char>('0' + x % 10));
        x /= 10;
    } while (x);
    return {digits.rbegin(), digits.rend()};
}

template<typename N>
N step(N x) {
    const N half = x >> 1;
    if (!(x & 1)) return half;
    if (x > std::numeric_limits<N>::max() - half - 1) {
        throw std::overflow_error("shortcut exceeded available width");
    }
    return x + half + 1;
}

struct Scan {
    U checked = 0;
    U short_certificate = 0;
    U lifted = 0;
    U fallback = 0;
    unsigned longest = 0;

    void check(U seed, U current, unsigned ticks) {
        constexpr U narrow_limit = std::numeric_limits<U>::max() / 2;
        U peak = std::max(seed, current);
        while (current >= seed && current <= narrow_limit) {
            if (++ticks > 10000) throw std::runtime_error("first descent unresolved");
            current = step(current);
            peak = std::max(peak, current);
        }
        W maximum = peak;
        if (current >= seed) {
            W wide = current;
            do {
                if (++ticks > 10000) throw std::runtime_error("wide first descent unresolved");
                wide = step(wide);
                maximum = std::max(maximum, wide);
            } while (wide >= seed);
        }
        longest = std::max(longest, ticks);
        if (maximum > W{4} * seed * seed) {
            W exact = seed;
            maximum = seed;
            do {
                exact = step(exact);
                maximum = std::max(maximum, exact);
            } while (exact >= seed);
            std::cout << "exception " << seed << ' ' << decimal(maximum) << '\n';
        }
        ++checked;
    }
};

int main(int argc, char** argv) {
    try {
        if (argc != 4) throw std::invalid_argument("pass first/last index and upper exponent");
        const U begin = std::stoull(argv[1]), end = std::stoull(argv[2]);
        const unsigned exponent = std::stoul(argv[3]);
        if (begin >= end || end > modulus / 2 || exponent <= depth || exponent > 40) {
            throw std::invalid_argument("invalid range");
        }
        const U ceiling = U{1} << exponent;
        Scan count;
        for (U i = begin; i < end; ++i) {
            const U r = 2 * i + 1;
            if (r > 1) count.check(r, r, 0);
            const U representative = modulus + r;
            U x = representative;
            U odd_scale = 1;
            bool prefix_descends = false;
            bool all_slopes_at_least_one = true;
            for (unsigned t = 1; t <= depth; ++t) {
                if (x & 1) odd_scale *= 3;
                x = step(x);
                if (x < representative) {
                    if (odd_scale >= (U{1} << t)) {
                        throw std::logic_error("noncontracting descent");
                    }
                    prefix_descends = true;
                    break;
                }
                all_slopes_at_least_one &= odd_scale >= (U{1} << t);
            }
            const U lifts = (ceiling - representative) / modulus + 1;
            // All skipped prefix heights are below 2^depth * (seed + 1) <= 2*seed^2.
            if (prefix_descends) {
                count.short_certificate += lifts;
                count.checked += lifts;
            } else if (all_slopes_at_least_one) {
                count.lifted += lifts;
                for (U k = 0; k < lifts; ++k) {
                    // The first depth parities agree and none can give a descent.
                    count.check(representative + k * modulus, x + k * odd_scale, depth);
                }
            } else {
                count.fallback += lifts;
                for (U k = 0; k < lifts; ++k) {
                    const U seed = representative + k * modulus;
                    count.check(seed, seed, 0);
                }
            }
        }
        std::cout << "summary " << begin << ' ' << end << ' ' << count.checked
                  << ' ' << count.short_certificate << ' ' << count.lifted << ' '
                  << count.fallback << ' ' << count.longest << '\n';
    } catch (const std::exception& error) {
        std::cerr << error.what() << '\n';
        return 1;
    }
}
