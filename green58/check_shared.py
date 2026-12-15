"""Finite arithmetic checks for shared-divisors.md. Run with Python 3.8+."""

from collections import Counter, defaultdict
from itertools import combinations
from math import gcd, isqrt


def require(ok):
    if not ok:
        raise ValueError("shared divisor control failed")


def levels(limit):
    for p in range(2, limit + 1):
        if any(p % j == 0 for j in range(2, isqrt(p) + 1)):
            continue
        q, v = p, 1
        while q <= limit:
            yield p, v, q
            q *= p
            v += 1


def modulus(t, p, v):
    r = 0
    while r < v // 2 and t % p == 0:
        t //= p
        r += 1
    return p ** (v - r)


def roots():
    n = 0
    for p, v, q in levels(512):
        classes = defaultdict(set)
        for t in range(q):
            r = modulus(t, p, v)
            require(r * r % q == 0 and r % p == 0)
            classes[t * t % q].add((r, t % r))
        for options in classes.values():
            require(len(options) <= 4 and len({r for r, _ in options}) == 1)
            n += 1
    return n


def det(a):
    # Fraction-free elimination, including singular samples.
    prev = 1
    sign = 1
    for i in range(len(a) - 1):
        j = next((j for j in range(i, len(a)) if a[j][i]), None)
        if j is None:
            return 0
        if i != j:
            a[i], a[j] = a[j], a[i]
            sign = -sign
        pivot = a[i][i]
        for j in range(i + 1, len(a)):
            for k in range(i + 1, len(a)):
                numerator = pivot * a[j][k] - a[j][i] * a[i][k]
                require(numerator % prev == 0)
                a[j][k] = numerator // prev
        prev = pivot
    return sign * a[-1][-1]


def sample_control():
    pts = [(t, t**3 + 3 * t) for t in range(1, 14)]
    rows = [[1, t * t, x, t**4, t * t * x, x * x] for t, x in pts]
    indices = range(len(pts))
    info = []
    # Use a small synthetic heavy threshold to exercise both branches.
    for p, v, q in levels(max(x for _, x in pts)):
        keys = [(t * t % q, x % q) for t, x in pts]
        if len(set(keys)) == len(pts):
            continue
        counts = Counter(keys)
        info.append((p, v, keys, counts))
    for i, j in combinations(indices, 2):
        t, x = pts[i]
        u, y = pts[j]
        g = gcd(abs(t * t - u * u), abs(x - y))
        heavy = {}
        full = {}
        light = 1
        for p, v, keys, counts in info:
            if counts[keys[i]] >= 4:
                heavy[p] = modulus(t, p, v)
            if keys[i] == keys[j]:
                full[p] = modulus(t, p, v)
                require(full[p] == modulus(u, p, v))
                if counts[keys[i]] < 4:
                    light *= p
        from math import prod

        r = prod(full.values())
        require(r * r % g == 0 and prod(heavy.values()) * light % r == 0)
    repeated = nonzero = 0
    for ids in combinations(indices, 6):
        value = det([rows[i][:] for i in ids])
        if not value:
            continue
        nonzero += 1
        marks = 1
        seen = set()
        for p, v, keys, counts in info:
            group = defaultdict(list)
            for i in ids:
                group[keys[i]].append(i)
            for r, pair in group.items():
                if len(pair) == 2 and counts[r] < 4:
                    marks *= p
                    tag = (p, *pair)
                    if tag in seen:
                        repeated += 1
                    seen.add(tag)
        require(value % marks == 0)
    require(repeated and nonzero)
    require(det([[1, t * t, t * t, t**4, t**4, t**4] for t in range(1, 7)]) == 0)
    return nonzero, repeated


if __name__ == "__main__":
    a, b = sample_control()
    print(
        roots(),
        "square classes,",
        a,
        "nonzero determinants,",
        b,
        "repeated pair marks passed.",
    )
