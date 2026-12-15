// Untrusted numerical search. verify.py checks the resulting integer weights.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
using Int = int64_t;
constexpr Int S = 1000000000000LL;

struct Group {
    array<int,10> root{};
    int count = 0, id = 0, scale = 1, high = 0;
    double step = 0;
};

int main(int argc, char **argv) {
    if (argc != 4) {
        cerr << "Usage: ./search groups.txt limit iterations > weights.txt\n";
        return 2;
    }
    int limit = stoi(argv[2]), rounds = stoi(argv[3]);
    if (limit < 12 || limit > 10000000 || rounds < 1) return 2;
    vector<int> smooth{1};
    for (int p = 2; p <= 251; ++p) {
        bool prime = true;
        for (int k = 2; k < p; k++) if (p % k == 0) prime = false;
        if (prime) {
            for (size_t i = 0; i < smooth.size(); ++i)
                if (smooth[i] <= limit / p) smooth.push_back(p * smooth[i]);
        }
    }
    sort(smooth.begin(),smooth.end());
    vector<int> index(limit+1);
    for (size_t i = 0; i < smooth.size(); ++i) index[smooth[i]] = i;
    vector<Group> groups;
    ifstream input(argv[1]);
    string line;
    int id = 0;
    while (getline(input,line)) {
        istringstream row(line);
        Group seed;
        char sign;
        row >> sign;
        seed.id = ++id;
        for (int v; row >> v;) {
            if (v <= 0 || seed.count == 10) return 2;
            seed.root[seed.count++] = v;
            seed.high = max(seed.high,v);
        }
        if (seed.count < 4 || seed.count % 2) return 2;
        for (int m : smooth) {
            if (m > limit / seed.high) break;
            Group g = seed;
            g.scale = m;
            g.high *= m;
            for (int j = 0; j < g.count; ++j)
                g.root[j] = index[m*g.root[j]];
            g.step = .68 / (g.high * double(g.count));
            groups.push_back(g);
        }
    }
    if (groups.empty()) return 2;
    sort(groups.begin(),groups.end(),[](const Group& a, const Group& b) {
        return a.high != b.high ? a.high < b.high : a.id < b.id;
    });
    cerr << groups.size() << " groups, " << smooth.size() << " vertices\n";

    // Diagonal primal-dual iteration. A group's weight is at most 1/high.
    size_t n = smooth.size();
    vector<double> weights(groups.size()), cost(n,.25), extrapolated(cost), load(n), step(n);
    for (const auto& g : groups)
        for (int i = 0; i < g.count; ++i) step[g.root[i]] += 1. / g.high;
    for (auto& f : step) f = f > 0 ? 1.4 / f : 0;
    vector<Int> best;
    Int top = 0;
    for (int t = 1; t <= rounds; ++t) {
        fill(load.begin(),load.end(),0.);
        for (size_t i = 0; i < groups.size(); ++i) {
            const Group& g = groups[i];
            double delta = g.count/2 - 1;
            for (int j = 0; j < g.count; ++j) delta -= extrapolated[g.root[j]];
            double w = weights[i] = max(0., weights[i] + g.step*delta);
            for (int j = 0; j < g.count; ++j) load[g.root[j]] += w;
        }
        for (size_t i = 0; i < n; ++i) {
            double next = clamp(cost[i] + step[i]*(load[i] - 1./smooth[i]), 0., 1.);
            extrapolated[i] = 2*next - cost[i];
            cost[i] = next;
        }
        if (t % 100 && t != rounds) continue;
        vector<Int> free(n), solution(groups.size());
        for (size_t i = 0; i < n; ++i) free[i] = S/smooth[i];
        Int total = 0;
        for (int pass = 0; pass < 2; ++pass) {
            for (size_t i = 0; i < groups.size(); ++i) {
                const Group& g = groups[i];
                double factor = 1.;
                for (int j = 0; j < g.count; ++j) {
                    int v = g.root[j];
                    factor = max(factor,load[v]*smooth[v]);
                }
                Int w = pass ? S : Int(S*weights[i]/factor);
                for (int j = 0; j < g.count; ++j) w = min(w,free[g.root[j]]);
                for (int j = 0; j < g.count; ++j) free[g.root[j]] -= w;
                solution[i] += w;
                total += w*(g.count/2 - 1);
            }
        }
        cerr << t << " iterations, score " << total << "\n";
        if (total > top) {
            top = total;
            best.swap(solution);
        }
    }
    if (best.empty()) return 2;
    for (size_t i = 0; i < groups.size(); ++i)
        if (best[i]) cout << groups[i].id << ' ' << groups[i].scale << ' ' << best[i] << '\n';
    return cout.flush() ? 0 : 1;
}
