#include <algorithm>
#include <iostream>
#include <stdexcept>
#include <string>

using Integer = long long;
using Wide = __int128;

struct Height {
    Wide numerator;
    Wide denominator;
};

class RawForest {
public:
    RawForest(int horizon, Height upper) : horizon_(horizon), upper_(upper) {}

    Integer residue_sum(Height centre) const {
        const Integer modulus = (Integer(1) << (3 * horizon_ + 1)) * pow3(horizon_ + 1);
        Integer sum = 0;
        for (Integer residue = 1; residue < modulus; residue += 2) {
            if (residue % 3 == 0) continue;
            const Integer root = residue + modulus;
            if (is_sink(root, centre)) sum += best(root, centre, horizon_, 1);
        }
        return sum;
    }

private:
    int horizon_;
    Height upper_;

    static Integer pow3(int exponent) {
        Integer result = 1;
        for (int i = 0; i < exponent; ++i) result *= 3;
        return result;
    }

    static bool odd(Integer value) {
        return value % 2 != 0;
    }

    bool in_band(Height height) const {
        return height.numerator >= height.denominator
            && height.numerator * upper_.denominator < height.denominator * upper_.numerator;
    }

    static void advance(Integer& value, Height& height) {
        if (odd(value)) {
            height.numerator *= 3;
            value = (3 * value + 1) / 2;
        } else {
            value /= 2;
        }
        height.denominator *= 2;
    }

    bool kept(Integer value, Height height) const {
        if (!odd(value) || value % 3 == 0 || !in_band(height)) return false;
        for (int clock = 1; clock <= 2 * horizon_; ++clock) {
            advance(value, height);
            if (clock > horizon_ && odd(value) && height.numerator >= height.denominator) {
                return false;
            }
        }
        return true;
    }

    bool is_sink(Integer value, Height height) const {
        if (!kept(value, height)) return false;
        for (int clock = 1; clock <= horizon_; ++clock) {
            advance(value, height);
            if (kept(value, height)) return false;
        }
        return true;
    }

    Integer best(Integer value, Height height, int remaining, Integer odd_power) const {
        const Integer own = kept(value, height) ? (odd_power << remaining) : 0;
        if (remaining == 0) return own;
        const Height doubled = {2 * height.numerator, height.denominator};
        Integer descendants = best(2 * value, doubled, remaining - 1, odd_power);
        if ((2 * value - 1) % 3 == 0) {
            const Integer odd_parent = (2 * value - 1) / 3;
            if (odd_parent % 3 != 0) {
                const Height inverse_odd = {2 * height.numerator, 3 * height.denominator};
                descendants += best(odd_parent, inverse_odd, remaining - 1, 3 * odd_power);
            }
        }
        return std::max(own, descendants);
    }
};

int main(int argc, char* argv[]) {
    if (argc != 6) throw std::runtime_error("usage: raw-forest J Rnum Rden znum zden");
    const int horizon = std::stoi(argv[1]);
    if (horizon < 0 || horizon > 5) throw std::runtime_error("small-horizon independent replay");
    const Height upper = {std::stoll(argv[2]), std::stoll(argv[3])};
    const Height centre = {std::stoll(argv[4]), std::stoll(argv[5])};
    std::cout << RawForest(horizon, upper).residue_sum(centre) << "\n";
}
