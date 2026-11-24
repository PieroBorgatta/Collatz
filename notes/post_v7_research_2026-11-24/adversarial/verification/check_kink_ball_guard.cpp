// Exact positive-integer guard for the explicit ternary ball in the kink proof.
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>

int main() {
    constexpr std::uint64_t source_limit = 3000000;
    constexpr int depth_limit = 512;
    constexpr std::uint64_t overflow_guard =
        (std::numeric_limits<std::uint64_t>::max() - 1) / 3;

    int longest = 0;
    std::uint64_t longest_source = 1;
    std::uint64_t hits_reference = 0;
    for (std::uint64_t source = 1; source <= source_limit; source += 2) {
        std::uint64_t current = source;
        int depth = 0;
        while (current != 1 && current != 53 && depth < depth_limit) {
            if (current > overflow_guard) {
                std::cerr << "affine step would overflow at start " << source << '\n';
                return EXIT_FAILURE;
            }
            current = 3 * current + 1;
            do {
                current /= 2;
            } while (current % 2 == 0);
            ++depth;
        }
        if (depth >= depth_limit) {
            std::cerr << "unresolved start " << source << '\n';
            return EXIT_FAILURE;
        }
        if (current == 53) {
            ++hits_reference;
        }
        if (depth > longest) {
            longest = depth;
            longest_source = source;
        }
    }
    std::cout << "source_limit=" << source_limit
              << " odd_starts=" << (source_limit + 1) / 2 << '\n'
              << "hits_reference=" << hits_reference << '\n'
              << "maximum_depth=" << longest
              << " first_source=" << longest_source << '\n'
              << "explicit_bounded_source_guard: PASS\n";
}
