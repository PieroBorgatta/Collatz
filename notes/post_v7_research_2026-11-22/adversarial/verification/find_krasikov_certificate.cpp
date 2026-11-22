// Numerically search for positive weights. The Python checker is exact.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <vector>

int power3(int k) {
    int v = 1;
    for (int j = 0; j < k; ++j) v *= 3;
    return v;
}

int main(int argc, char** argv) {
    if (argc != 2) return 2;
    constexpr int level = 11;
    constexpr double gamma = 21.0 / 25.0;
    const int modulus = power3(level);
    const int lower = modulus / 3;
    const double principal = std::pow(2.0, -2 * gamma);
    const double branch1 = std::pow(3.0 / 4.0, gamma);
    const double branch3 = std::pow(3.0 / 2.0, gamma);
    std::vector<double> weights(lower, 1.0), updated(lower, 1.0);
    auto index = [](int residue) { return (residue - 2) / 3; };

    for (int iteration = 0; iteration < 4000; ++iteration) {
        double minimum_weight = std::numeric_limits<double>::infinity();
        double minimum_ratio = std::numeric_limits<double>::infinity();
        for (int i = 0; i < lower; ++i) {
            const int m = 3 * i + 2;
            const int mod9 = m % 9;
            double value = principal * weights[index(4 * m % modulus)];
            if (mod9 != 5) {
                const int ancestor = mod9 == 2 ? (4 * m - 2) / 3 : (2 * m - 1) / 3;
                const int base = ancestor % lower;
                const double folded = std::min({
                    weights[index(base)],
                    weights[index(base + lower)],
                    weights[index(base + 2 * lower)]
                });
                value += (mod9 == 2 ? branch1 : branch3) * folded;
            }
            updated[i] = value;
            minimum_weight = std::min(minimum_weight, value);
            minimum_ratio = std::min(minimum_ratio, value / weights[i]);
        }
        if (minimum_ratio > 1.000001) {
            std::ofstream output(argv[1]);
            for (const double value : weights) {
                output << std::llround(1000000000.0 * value) << '\n';
            }
            std::cout << "level " << level << ", rows " << lower
                      << ", numeric iteration " << iteration
                      << ", minimum ratio " << minimum_ratio << '\n';
            return output ? 0 : 3;
        }
        for (double& value : updated) value /= minimum_weight;
        weights.swap(updated);
    }
    std::cerr << "No strictly feasible vector found\n";
    return 1;
}
