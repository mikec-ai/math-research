#include <algorithm>
#include <cmath>
#include <cstdio>
#include <random>
using namespace std;
int cnt[1 << 20], a[40], v[1024], used[1024], n, k;
mt19937 gen;
int main() {
  n = 9;
  k = 24;
  gen.seed(33);
  for (int x = 0; x < (1 << n); x++)
    for (int i = 0; i < n; i++)
      v[x] |= ((x >> i) & 1) << (2 * i);
  int best = 1e6;
  for (int r = 0; r < 120; r++) {
    int cost = 0;
    for (int i = 0; i < k; i++) {
      int x;
      do {
        x = gen() % (1 << n);
      } while (used[x]);
      a[i] = x;
      used[x] = 1;
      for (int j = 0; j <= i; j++)
        for (int l = 0; l <= j; l++)
          cost += cnt[v[x] + v[a[j]] + v[a[l]]]++;
    }
    for (int t = 0; t < 60000; t++) {
      if (cost < best) {
        best = cost;
        printf("%d %d %d:", r, t, best);
        for (int i = 0; i < k; i++)
          printf(" %d", a[i]);
        puts("");
        fflush(stdout);
        if (!best)
          return 0;
      }
      int i = gen() % k, x = a[i],
          y = (gen() % 2 ? gen() % (1 << n) : x ^ (1 << (gen() % n)));
      if (used[y])
        continue;
      swap(a[i], a[k - 1]);
      int d = 0, old[1000], nw[1000], m = 0;
      for (int j = 0; j < k; j++)
        for (int l = 0; l <= j; l++) {
          int z = v[x] + v[a[j]] + v[a[l]];
          old[m] = z;
          d -= --cnt[z];
          nw[m++] = z + (v[y] - v[x]) * (1 + (j == k - 1) + (l == k - 1));
        }
      for (int j = 0; j < m; j++)
        d += cnt[nw[j]]++;
      double T = (n == 8 ? 1.45 : 1.65) * exp(-3. * t / 60000);
      if (d <= 0 || gen() < 4294967296. * exp(-d / T)) {
        cost += d;
        a[k - 1] = y;
        used[x] = 0;
        used[y] = 1;
      } else
        for (int j = 0; j < m; j++) {
          cnt[nw[j]]--;
          cnt[old[j]]++;
        }
    }
    for (int i = 0; i < k; i++) {
      used[a[i]] = 0;
      for (int j = 0; j <= i; j++)
        for (int l = 0; l <= j; l++)
          cnt[v[a[i]] + v[a[j]] + v[a[l]]]--;
    }
  }
}
