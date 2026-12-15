"""Exact finite checks for divisor-lines.md and ../green58/dense-anchors.md."""

from collections import Counter, defaultdict
from itertools import combinations, permutations, product
from math import gcd, isqrt


def require(test):
    if not test:
        raise ArithmeticError("divisor line or anchor check failed")


def grid(values, w):
    points = {}
    for x in values:
        n = x - w
        for a in range(1, isqrt(abs(n)) + 1):
            if n % a:
                continue
            for d in {a, -a, n // a, -n // a}:
                points[d, n // d] = x
    return points


def direction(left, right):
    a, b = left
    u = right[0] - a
    v = right[1] - b
    if not u or not v:
        return None
    g = gcd(u, v) * (1 if u > 0 else -1)
    return u // g, v // g


def counts(points, limit):
    lines = defaultdict(set)
    for x, y in combinations(points, 2):
        slope = direction(x, y)
        if slope:
            u, v = slope
            lines[u, v, u * x[1] - v * x[0]].update((x, y))
    pairs, triples = Counter(), Counter()
    for (u, v, _), pts in lines.items():
        r = len(pts)
        for point in pts:
            value = points[point]
            triples[value] += (r - 1) * (r - 2)
            if abs(u * v) <= limit:
                pairs[value] += r - 1
    return +pairs, +triples


def direct(points, limit):
    pairs, triples = Counter(), Counter()
    for (a, b), (d, e) in permutations(points, 2):
        u, v = d - a, e - b
        if u * v and abs(u * v) <= limit * gcd(u, v) ** 2:
            pairs[points[a, b]] += 1
    for z, y, t in permutations(points, 3):
        u, v = y[0] - z[0], y[1] - z[1]
        if u * v and u * (t[1] - z[1]) == v * (t[0] - z[0]):
            triples[points[z]] += 1
    return pairs, triples


def check_grids():
    trials = 0
    for values in ((0, 1, 2, 5), (3, 4, 6, 9), (0, 4, 8, 12), (1, 2, 4, 7)):
        for w in values:
            points = grid(values, w)
            require(points == {(a, b): w + a * b
                               for a, b in product(range(-12, 13), repeat=2)
                               if a * b and w + a * b in values})
            for limit in (1, 2, 7):
                require(counts(points, limit) == direct(points, limit))
                trials += 1
    # Both signs of one product can lie on the same eligible line.
    require(counts(grid({0, 1, 4}, 0), 1)[1][1] >= 2 * 3 * 2)
    return trials


def check_anchors():
    trials = 0
    for k, h, e, start in ((1, 11, 1, 0), (1, 1000, -7, 1),
                            (3, 1, 2, 1), (5, 2, 3, 1)):
        roots = [start + k * j for j in range(8)]
        values = [(h + e * r * r) // k for r in roots]
        require(all(k * x - h == e * r * r for x, r in zip(values, roots)))
        lam = k * e
        totals = []
        for w, r0 in zip(values[:2], roots[:2]):
            points = grid(values, w)
            for x, r in zip(values, roots):
                if x != w:
                    a, b = (r - r0) // k, e * (r + r0)
                    require(points[a, b] == x and b == lam * a + 2 * e * r0)
            totals.append(counts(points, abs(lam)))
            trials += 1
        b1, b2 = (2 * e * r for r in roots[:2])
        require((b1 - b2) * (b1 + b2) == 4 * lam * (values[0] - values[1]))
        for j, lower in enumerate((6, 6 * 5)):
            overlap = totals[0][j] & totals[1][j]
            require(all(overlap[x] >= lower for x in values[2:]))
    return trials


def check_graphs():
    # All nonempty 3 by 3 zero-one matrices, with normalized weights cleared.
    n = 3
    cells = list(product(range(n), repeat=2))
    for mask in range(1, 1 << len(cells)):
        edges = {edge for i, edge in enumerate(cells) if mask >> i & 1}
        size = len(edges)
        rows = Counter(u for u, _ in edges)
        cols = Counter(v for _, v in edges)
        rect = {edge: sum((i, edge[1]) in edges and (edge[0], j) in edges
                          for i, j in edges) for edge in edges}
        four = sum(rect.values())
        require(four == sum(all((u, v) in edges for u, v in product((a, b), (c, d)))
                            for a, b, c, d in product(range(n), repeat=4)))
        weight = sum(rows[u] * cols[v] for u, v in edges)
        require(four * n**4 >= size**4 and weight**4 <= four**3 * n**4)
        good = [(u, v) for u, v in edges
                if min(rows[u], cols[v]) * 100 * n**5 >= size**3]
        require(any(50 * n**2 * rect[u, v] >= 49 * size * rows[u] * cols[v]
                    for u, v in good))
    return (1 << len(cells)) - 1


if __name__ == "__main__":
    print("Grid comparisons", check_grids())
    print("Anchor checks", check_anchors())
    print("Bipartite graphs", check_graphs())
