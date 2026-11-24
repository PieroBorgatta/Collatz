#include <algorithm>
#include <array>
#include <charconv>
#include <cstddef>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

using Wide = unsigned __int128;

struct Witness {
    int cost = -1;
    Wide height = 0;
    std::vector<int> path;
};

struct Search {
    int budget;
    std::size_t precision;
    std::size_t portals;
    Wide visits = 0;
    std::vector<int> path;
    std::vector<std::vector<Witness>> best;
    std::array<std::vector<int>, 9> initial_exponents;

    Search(int budget, std::size_t precision, std::size_t portals)
        : budget(budget), precision(precision), portals(portals),
          best(portals, std::vector<Witness>(precision + 1)) {
        // The quotient (2^e y - 1)/3 is an integer unit precisely when
        // 2^e y is 4 or 7 modulo 9. For a unit y the classes repeat every 6.
        for (std::size_t residue = 1; residue < 9; ++residue) {
            std::size_t shifted = residue;
            for (int e = 1; e <= 6; ++e) {
                shifted = shifted * 2 % 9;
                if (shifted == 4 || shifted == 7) initial_exponents[residue].push_back(e);
            }
        }
    }

    void visit(Wide y, int cost) {
        ++visits;
        for (std::size_t p = 0; p < portals; ++p) {
            Wide shifted = (y << p) + 1;
            for (std::size_t k = 1; k <= precision && shifted % 3 == 0; ++k) {
                shifted /= 3;
                auto& witness = best[p][k];
                if (witness.cost == -1 || cost < witness.cost ||
                    (cost == witness.cost && y < witness.height)) {
                    witness = {cost, y, path};
                }
            }
        }
        for (int first : initial_exponents[y % 9]) {
            for (int exponent = first; cost + exponent <= budget; exponent += 6) {
                Wide ancestor = ((y << exponent) - 1) / 3;
                path.push_back(exponent);
                visit(ancestor, cost + exponent);
                path.pop_back();
            }
        }
    }
};

std::string decimal(Wide value) {
    std::string out;
    do {
        out.push_back(static_cast<char>('0' + value % 10));
        value /= 10;
    } while (value != 0);
    std::reverse(out.begin(), out.end());
    return out;
}

int positive(const char* input) {
    int value = 0;
    std::string s(input);
    auto [end, error] = std::from_chars(s.data(), s.data() + s.size(), value);
    if (error != std::errc{} || end != s.data() + s.size() || value < 1) {
        throw std::runtime_error("expected a positive integer");
    }
    return value;
}

int main(int argc, char** argv) {
    if (argc != 5) {
        std::cerr << "usage: basin_numeric_replay root cost_cap precision portals\n";
        return 2;
    }
    int root = positive(argv[1]), budget = positive(argv[2]);
    auto precision = static_cast<std::size_t>(positive(argv[3]));
    auto portals = static_cast<std::size_t>(positive(argv[4]));
    // The input root is at most 31 bits. Inverse words multiply it by
    // at most 2^budget, and the portal checks use at most 5 further bits.
    if (root % 2 == 0 || root % 3 == 0 || budget > 90 || portals > 6 || precision > 50) {
        throw std::runtime_error("require an odd unit root, budget <= 90, precision <= 50 and portals <= 6");
    }
    Search search(budget, precision, portals);
    search.visit(static_cast<Wide>(root), 0);
    std::cerr << "root=" << root << " budget=" << budget << " visited=" << decimal(search.visits) << '\n';
    std::cout << "root,e,k,cost,height,word\n";
    for (std::size_t p = 0; p < portals; ++p) {
        for (std::size_t k = 1; k <= precision; ++k) {
            auto const& witness = search.best[p][k];
            std::cout << root << ',' << (p + 1) << ',' << k << ',' << witness.cost << ','
                      << decimal(witness.height) << ',';
            for (std::size_t i = 0; i < witness.path.size(); ++i) {
                if (i) std::cout << ' ';
                std::cout << witness.path[i];
            }
            std::cout << '\n';
        }
    }
}
