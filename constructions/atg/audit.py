"""Reproduce the arithmetic and geometry tests with Python 3.10+, offline."""

from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement, product
from math import comb, cos, fsum, isclose, log, pi, sin, sqrt


def check(ok, what):
    if not ok:
        raise ValueError(what)


def close(a, b, name, tol=1e-9):
    check(isclose(a, b, abs_tol=tol, rel_tol=0), (name, a, b))


def coefficient(q):
    """Vandermonde dual by Lagrange basis, no tensor identity assumed."""
    n = q - 1
    for t in range(1, 4 * n + 2):
        coeff = [1]
        denom = 1
        for s in range(1, 4 * n + 2):
            if s != t:
                denom *= t - s
                coeff = [
                    a - s * b for a, b in zip([0] + coeff, coeff + [0], strict=True)
                ]
        yield Fraction(coeff[2 * n], denom)


def copying(q):
    n = q - 1
    weights = list(coefficient(q))
    moments = [
        sum(w * t**j for t, w in enumerate(weights, start=1)) for j in range(4 * n + 1)
    ]
    check(moments == [int(j == 2 * n) for j in range(4 * n + 1)], "interpolation")
    terms = {}
    for h, u, v, g in product(range(q), repeat=4):
        z = moments[2 * n - h + u - v + g]
        if not z:
            continue
        power = -h * h + 2 * h * u - 2 * h * v + g * g
        check(power >= 0, "negative power after interpolation")
        if power == 0:
            terms[h, u, v, g] = z
    check(terms == {(h, u, u, h): 1 for h, u in product(range(q), repeat=2)}, "copy")


def zero_filter(q):
    # For each surviving term compute the three integer powers independently.
    # Two copies give a nonnegative total at most 2(q-1)^2. The interpolation
    # weights at zero on nodes 1,...,degree+1 are signed binomial coefficients.
    powers = [
        (-h * h + 2 * h * u, -2 * h * v, g * g)
        for h, u, v, g in product(range(q), repeat=4)
        if g - h + u - v == 0
    ]
    degree = 2 * (q - 1) ** 2
    pairs = {tuple(x + y for x, y in zip(a, b)) for a, b in product(powers, repeat=2)}
    for a, b, c in pairs:
        check(0 <= a + b + c <= degree, "zero-level range")
        coeff = sum(
            (-1) ** (t - 1)
            * comb(degree + 1, t)
            * Fraction(t) ** a
            * Fraction(t) ** b
            * Fraction(t) ** c
            for t in range(1, degree + 2)
        )
        check(coeff == int(a + b + c == 0), "zero level")


def weight_test():
    for q in range(1, 8):
        copying(q)
    for q in range(1, 5):
        zero_filter(q)
    print("Two-copy zero extraction with nonzero nodes q=1..4.")
    # Two diagonal labels meet at the centre. Try every possible binary mask.
    count = 0
    for c in product((-1, 0, 2), repeat=4):
        for d in product((0, 1), repeat=4):
            recovered = tuple(x * Fraction(y, x) if x else 0 for x, y in zip(c, d))
            check((recovered == d) == all(x or not y for x, y in zip(c, d)), "mask")
            count += 1
    print(f"Exact copy filter q=1..7, {count} weight changes including forbidden ones.")


def gap(degrees):
    return 0.5 * log(len(degrees) * sum(degrees)) - log(fsum(map(sqrt, degrees)))


OCTANT = 1 + sqrt(2) - sqrt(3) - pi / 6


def formula(deg, col):
    r, c, e = len(deg), len(col), sum(deg)
    check(e == sum(col) and min(*deg, *col) > 0, "active degree lists")
    crofton = 2 * (sqrt(2) - 1) * log(r * c) + (4 - 2 * sqrt(2)) * log(e)
    band = crofton - 2 * OCTANT * (gap(deg) + gap(col))
    return crofton, band


def rank(edges, part):
    """Rank of an actual square flattening. Check disjoint row or column supports."""
    left, right = set(), set()
    for i, j in edges:
        word = (i, i, j, j)
        left.add(tuple(x for x, b in zip(word, part) if b))
        right.add(tuple(x for x, b in zip(word, part) if not b))
    # On a line through these projections, at least one side has both labels
    # or the other side is empty. The exceptional empty cut has rank one.
    check(max(len(left), len(right)) == len(edges), "unexpected partition")
    return min(len(left), len(right))


def mixed(deg):
    # Lower witness via diagonal weights on the edge leg. The upper bound
    # is the sum of the spectral values of individual stars.
    z = fsum(map(sqrt, deg))
    p = [sqrt(x) / z for x in deg]
    h_row = -fsum(u * log(u) for u in p)
    h_edge = -fsum(u * log(u / d) for u, d in zip(p, deg))
    close((h_row + h_edge) / 2, log(z), "entropy witness")
    return (h_row + h_edge) / 2


def integrate(edges, steps=4096):
    """Slice at all offset breakpoints, then use angular midpoint quadrature.
    Classify by actual party membership without the closed formula for lengths.
    """
    prices = {}

    def price(groups):
        if groups in prices:
            return prices[groups]
        left = tuple(g == 0 for g in groups)
        right = tuple(g == 2 for g in groups)
        raw = (log(rank(edges, left)) + log(rank(edges, right))) / 2
        # The only nontrivial quantum term has one singleton, a second
        # singleton in the band, and the opposite pair on the other side.
        if sorted(Counter(groups).values()) == [1, 1, 2] and groups.count(1) == 1:
            party = 0 if groups.count(0) == 1 else 2
            coord = groups.index(party) // 2
            value = mixed(list(Counter(e[coord] for e in edges).values()))
        else:
            value = raw
        prices[groups] = raw, value
        return raw, value

    cr, b = [], []
    for k in range(steps):
        u = 2 * pi * (k + 0.5) / steps
        coords = [-cos(u), cos(u), -sin(u), sin(u)]
        offsets = sorted(coords + [x - 1 for x in coords])
        for x, y in zip(offsets, offsets[1:]):
            mid = (x + y) / 2
            groups = tuple(int(p >= mid) + int(p >= mid + 1) for p in coords)
            c, v = price(groups)
            cr.append((y - x) * c)
            b.append((y - x) * v)
    return tuple(fsum(t) * pi / (2 * steps) for t in (cr, b))


def geometry_test():
    for mask in range(1, 16):
        edges = [divmod(i, 2) for i in range(4) if (mask >> i) & 1]
        deg, col = [list(Counter(d).values()) for d in zip(*edges)]
        c, v = formula(deg, col)
        check((c - v > 1e-10) == (len(set(deg)) > 1 or len(set(col)) > 1), "regularity")
        c_num, v_num = integrate(edges)
        close(c, c_num, "Crofton", 4e-7)
        close(v, v_num, "band", 4e-7)
    print(
        "All 15 nonempty binary supports agree with offset integration (4096 angles)."
    )
    c, b = formula([1, 2], [1, 2])
    close(c - b, 4 * OCTANT * log(sqrt(6) / (1 + sqrt(2))), "one missing corner")
    print(f"T0 in bits: Crofton {c / log(2):.10f}, two cuts {b / log(2):.10f}.")
    # Preflat comparison is insensitive to this missing edge in each row
    # and column of a cycle, despite a sparse 3-by-3 support.
    close(gap([2] * 3), 0, "biregular control")


def add(x, y):
    return tuple(a + b for a, b in zip(x, y, strict=True))


def fibers(words):
    return Counter(add(x, y) for x, y in combinations_with_replacement(words, 2))


def family(k):
    # Each group has its own marker and two private bit positions.
    for i in range(k):
        for a, b in product(range(2), repeat=2):
            yield (0,) * (3 * i) + (1, a, b) + (0,) * (3 * (k - i - 1))


def code_test():
    c = 3 - 2 * sqrt(2)
    tested = 0
    for n in (1, 2, 3):
        cube = list(product(range(2), repeat=n))
        for mask in range(1, 1 << len(cube)):
            words = [w for i, w in enumerate(cube) if mask >> i & 1]
            counts = fibers(words)
            d = list(counts.values())
            m, r, N = len(words), len(d), sum(d)
            check(d.count(1) >= m and N == m * (m + 1) // 2, "anchors")
            check((len(set(d)) == 1) == (N == r), "binary Sidon equivalence")
            D = r * N - fsum(map(sqrt, d)) ** 2
            check(D + 1e-8 >= c * (N - r) * d.count(1), "excess bound")
            q = D / (r * c * m)
            if q < 1 - 1e-8:
                check(N - r <= D / (r * c * (1 - q)) + 1e-8, "deletion estimate")
            tested += 1
    for k in range(1, 9):
        a = list(family(k))
        n = 4 * k * (4 * k + 1) // 2
        d = list(fibers(a).values())
        check(Counter(d) == Counter({1: n - 2 * k, 2: k}), "square distribution")
        check(
            len(fibers([w for i, w in enumerate(a) if i % 4 != 3]))
            == 3 * k * (3 * k + 1) // 2,
            "deletion witness",
        )
        close(
            (n - k) * n - fsum(map(sqrt, d)) ** 2,
            c * k * (n - 2 * k),
            "sharpness",
            2e-9,
        )
    print(f"{tested} nonempty binary sets through dimension 3. Sharp family k=1..8.")


if __name__ == "__main__":
    weight_test()
    geometry_test()
    code_test()
