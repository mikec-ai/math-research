// Check finite obstructions to completely additive colorings modulo 2 or 3.
// Build with c++ -std=c++17 -O3 fixed.cpp -o fixed
#include <array>
#include <cstdlib>
#include <iostream>
#include <utility>
#include <vector>
using namespace std;

using Form = vector<pair<int, int>>;  // (prime, coefficient)
using Constraint = array<Form, 3>;
constexpr int maxPrime = 529;
int groupOrder;
long long nodes = 0;
array<int, maxPrime + 1> colors{};
array<vector<Constraint>, maxPrime + 1> buckets;
vector<int> primes;

bool monochrome(const Constraint& constraint) {
    for (const auto& form : constraint) {
        int sum = 0;
        for (auto [prime, coefficient] : form) sum += colors[prime] * coefficient;
        if (sum % groupOrder) return false;
    }
    return true;
}

bool solve(size_t depth, bool seenNonzero) {
    ++nodes;
    if (depth == primes.size()) return true;
    int p = primes[depth];
    // Normalize the first nonzero value to 1 by multiplication by a unit.
    for (int x = 0; x < (seenNonzero ? groupOrder : 2); ++x) {
        colors[p] = x;
        bool valid = true;
        for (const auto& constraint : buckets[p]) {
            if (monochrome(constraint)) {
                valid = false;
                break;
            }
        }
        if (valid && solve(depth + 1, seenNonzero || x)) return true;
    }
    return false;
}

long long cube(int n) { return 1LL * n * n * n; }

int main(int argc, char** argv) {
    if (argc != 2) return 2;
    groupOrder = atoi(argv[1]);
    if (groupOrder != 2 && groupOrder != 3) return 2;
    array<bool, maxPrime + 1> active{};
    int count = 0;
    array<int, 4> a;
    while (cin >> a[0]) {
        if (!(cin >> a[1] >> a[2] >> a[3])) return 2;
        for (int j = 0; j < 4; ++j) {
            if (a[j] <= 0 || a[j] > 30000) return 2;
            for (int k = 0; k < j; ++k) if (a[k] == a[j]) return 2;
        }
        if (cube(a[0]) + cube(a[1]) != cube(a[2]) + cube(a[3])) return 2;
        ++count;
        Constraint constraint;
        int last = 0;
        // Full division by smaller primes leaves no composite divisors at p.
        for (int p = 2; p <= maxPrime; ++p) {
            array<int, 4> exponents{};
            for (int j = 0; j < 4; ++j) {
                while (a[j] % p == 0) {
                    a[j] /= p;
                    ++exponents[j];
                }
            }
            for (int j = 1; j < 4; ++j) {
                int v = (exponents[j] - exponents[0]) % groupOrder;
                if (v < 0) v += groupOrder;
                if (v) {
                    constraint[j-1].emplace_back(p, v);
                    active[p] = true;
                    last = p;
                }
            }
        }
        for (int x : a) if (x != 1) return 2;
        if (!last) return 2;  // supplied inputs never need a constant constraint
        buckets[last].push_back(constraint);
    }
    if (!cin.eof() || !count) return 2;
    for (int p = 2; p <= maxPrime; ++p) if (active[p]) primes.push_back(p);
    bool avoiding = solve(0, false);
    cout << avoiding << " " << nodes << endl;
    return avoiding ? 1 : 0;
}
