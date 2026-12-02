// Independent numerical replay of the tilted row sums used in the v8 candidate
// (notes/post_v7_log_floor_v8_audit_2026-11-24/PROOF_EN.md, Section 1).
//
//   R_{k,z}(y) = sum over k-letter positive-exponent words, legal at y mod 3^k,
//                of z^(d-k), d = total exponent;      R_{0,z} = 1.
//   R_{k,z}(y) = sum_{e>=1, 2^e y = 1 (mod 3)} z^(e-1) R_{k-1,z}( (2^e y - 1)/3 ).
//
// Written from the definition only; it shares no code with the project's
// checkers. Double precision, exponent truncated at J (tail < z^J/(1-z)).
// This is a finite numerical experiment that illustrates, and does not prove,
// the all-depth statements.
//
// Build:  c++ -O2 -std=c++17 -o tilted_rows tilted_rows.cpp
// Run:    ./tilted_rows <num> <den> [maxDepth=13]      e.g. ./tilted_rows 103 200
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cmath>

int main(int argc, char** argv) {
    if (argc < 3) { fprintf(stderr, "usage: %s num den [maxDepth]\n", argv[0]); return 2; }
    double z = atof(argv[1]) / atof(argv[2]);
    int maxDepth = (argc > 3) ? atoi(argv[3]) : 13;
    const int J = 160;
    std::vector<double> pw(J + 1);
    pw[1] = 1.0;                       // z^(e-1)
    for (int e = 2; e <= J; ++e) pw[e] = pw[e - 1] * z;
    std::vector<double> prev(1, 1.0);
    uint64_t mod = 1;
    double sumR4 = 0.0;                // sum_{j=2..10} R_j(-4)
    printf("# z = %s/%s = %.6f\n", argv[1], argv[2], z);
    printf("# k   max_y R_k(y)   argmax-3^k   R_k(-1)   R_k(-4)   runner-up/max\n");
    for (int k = 1; k <= maxDepth; ++k) {
        uint64_t newmod = mod * 3;
        std::vector<double> cur(newmod, 0.0);
        for (uint64_t y = 0; y < newmod; ++y) {
            if (y % 3 == 0) continue;
            uint64_t w = y; double acc = 0.0;
            for (int e = 1; e <= J; ++e) {
                w <<= 1; if (w >= newmod) w -= newmod;
                if (w % 3 == 1) acc += pw[e] * prev[(w - 1) / 3];
            }
            cur[y] = acc;
        }
        double mx = -1, second = -1; uint64_t amx = 0;
        for (uint64_t y = 0; y < newmod; ++y) {
            if (cur[y] > mx) { second = mx; mx = cur[y]; amx = y; }
            else if (cur[y] > second) second = cur[y];
        }
        uint64_t m4 = (newmod - (4 % newmod)) % newmod;
        double r4 = cur[m4];
        if (k >= 2 && k <= 10) sumR4 += r4;
        printf("%2d  %.12f  %lld  %.12f  %.12f  %.6f\n", k, mx,
               (long long)amx - (long long)newmod, cur[newmod - 1], r4, second / mx);
        prev.swap(cur); mod = newmod;
    }
    double eps = z * z * (1 - z * z);
    printf("# sum_{j=2..10} R_j(-4) = %.12f   (certified bound used in the proof: 153/250 = 0.612)\n", sumR4);
    printf("# z + z^2 + z^2(1-z^2)*(153/250 + (1/40)/(1-19/20)) = %.12f   (must be < 1)\n",
           z + z * z + eps * (153.0 / 250.0 + (1.0 / 40.0) / (1.0 - 19.0 / 20.0)));
    printf("# limit bound 1 + 1/(1+z) = %.12f\n", 1.0 + 1.0 / (1.0 + z));
    return 0;
}
