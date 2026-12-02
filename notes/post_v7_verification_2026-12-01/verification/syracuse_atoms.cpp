// Exploratory numerics for the Syracuse law P_n on Z/3^n (Tao's Syracuse random
// variable): P_n(x) = Pr( sum_{m=1..n} 3^{m-1} 2^{-(a_1+...+a_m)} = x mod 3^n ),
// a_i iid with Pr(a=j)=2^{-j}, j>=1.
//
// Recurrence (peel the first exponent):
//   P_n(x) = sum_{j>=1, 2^j x = 1 (mod 3)} 2^{-j} P_{n-1}( (2^j x - 1)/3 mod 3^{n-1} ).
// Normalised atoms f_n(x) = 3^n P_n(x) (mean 1 over all residues, 3/2 over units).
//
// Floating point (double), exponent sum truncated at J; the neglected tail is
// < 2^{-J} in absolute probability, far below double precision for J = 120.
// This is a finite numerical experiment, NOT a certified enclosure.
//
// Build:  c++ -O2 -std=c++17 -o syracuse_atoms syracuse_atoms.cpp
// Run:    ./syracuse_atoms [maxDepth=15]
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cmath>

static uint64_t modinv(uint64_t a, uint64_t m) {
    // extended Euclid on signed 128-bit
    __int128 t = 0, newt = 1, r = m, newr = a % m;
    while (newr != 0) {
        __int128 q = r / newr;
        __int128 tmp = t - q * newt; t = newt; newt = tmp;
        tmp = r - q * newr; r = newr; newr = tmp;
    }
    if (t < 0) t += m;
    return (uint64_t)t;
}

int main(int argc, char** argv) {
    int maxDepth = (argc > 1) ? atoi(argv[1]) : 15;
    const int J = 120;
    std::vector<double> prev(1, 1.0); // P_0 on Z/1
    uint64_t mod = 1;
    printf("# n  min_unit(f_n)  argmin  argmin*13 mod 3^n  f_n(1/13)  max(f_n)  argmax-3^n  f_n(-1)*(2/3)^n\n");
    double pw[J + 1];
    pw[0] = 1.0;
    for (int j = 1; j <= J; ++j) pw[j] = pw[j - 1] * 0.5;
    for (int n = 1; n <= maxDepth; ++n) {
        uint64_t newmod = mod * 3;
        std::vector<double> cur(newmod, 0.0);
        for (uint64_t x = 0; x < newmod; ++x) {
            if (x % 3 == 0) continue;
            uint64_t z = x;
            double acc = 0.0;
            for (int j = 1; j <= J; ++j) {
                z <<= 1; if (z >= newmod) z -= newmod;
                if (z % 3 == 1) acc += pw[j] * prev[(z - 1) / 3];
            }
            cur[x] = acc;
        }
        double scale = pow(3.0, n);
        double mn = 1e300, mx = -1; uint64_t amn = 0, amx = 0; double total = 0;
        for (uint64_t x = 0; x < newmod; ++x) {
            total += cur[x];
            if (x % 3 == 0) continue;
            double f = cur[x] * scale;
            if (f < mn) { mn = f; amn = x; }
            if (f > mx) { mx = f; amx = x; }
        }
        uint64_t inv13 = modinv(13 % newmod, newmod);
        double f13 = (n >= 2) ? cur[inv13] * scale : NAN;
        unsigned __int128 chk = (unsigned __int128)amn * 13 % newmod;
        double fm1 = cur[newmod - 1] * scale * pow(2.0 / 3.0, n);
        printf("%2d  %.12f  %llu  %llu  %.12f  %.6f  %lld  %.12f   (mass %.15f)\n", n, mn,
               (unsigned long long)amn, (unsigned long long)chk, f13, mx,
               (long long)amx - (long long)newmod, fm1, total);
        fflush(stdout);
        prev.swap(cur);
        mod = newmod;
    }
    return 0;
}
