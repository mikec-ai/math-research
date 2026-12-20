"""Exact finite checks of the local join and tag descent in EXCITATION.md.

Run with Python 3.10 or later. The untouched A letters enter only through
their sum r. Values r > d-1 have no input. For each d we enumerate every
one-copy output (r, ell, i, j, s, t) and check the fixed-size tag again
on ordered pairs, grouping identical lists of local matrix coefficients.
This tests the tensor identities, leaving the price and hull arguments aside.
"""

from collections import defaultdict
from functools import cache
from itertools import product
from math import comb


def divide(f, g):
    """Monic division over Z, with coefficients in ascending order."""
    r = list(f)
    m = len(g) - 1
    q = [0] * (len(r) - m)
    for j in reversed(range(len(q))):
        a = q[j] = r.pop()
        for i in range(m):
            r[j + i] -= a * g[i]
    return tuple(q), tuple(r)


@cache
def cyclotomic(d):
    f = (-1,) + (0,) * (d - 1) + (1,)
    for e in range(1, d):
        if d % e == 0:
            f, rem = divide(f, cyclotomic(e))
            if any(rem):
                raise AssertionError((d, e, rem))
    return f


def add(x, y):
    return tuple(a + b for a, b in zip(x, y, strict=True))


class Ring:
    """Z[X]/Phi_d in the basis 1, zeta, ..., zeta^(m-1)."""

    def __init__(self, d):
        self.d = d
        self.phi = cyclotomic(d)
        self.m = len(self.phi) - 1
        self.zero = (0,) * self.m
        self.one = (1,) + (0,) * (self.m - 1)
        self.powers = [self.one]
        for _ in range(d):
            self.powers.append(divide((0,) + self.powers[-1], self.phi)[1])
        if self.powers[d] != self.one or len(set(self.powers)) != d:
            raise AssertionError(("root order", d))
        self.tags = [
            (a, b, self.power(a + b)) for a, b in product(range(self.m), repeat=2)
        ]

    def power(self, j):
        return self.powers[j % self.d]

    @cache
    def mul(self, x, y):
        f = [0] * (2 * self.m - 1)
        for i, a in enumerate(x):
            for j, b in enumerate(y):
                f[i + j] += a * b
        return divide(f, self.phi)[1]

    def direct(self, terms):
        value = self.zero
        for x, y in terms:
            value = add(value, self.mul(x, y))
        return value

    def tagged(self, terms):
        # The b,c matrices use only integer coordinates. Site z inserts
        # the vector for eta_a * eta_b. Sum all tags before testing support.
        coords = [0] * self.m
        for a, b, vector in self.tags:
            weight = sum(x[a] * y[b] for x, y in terms)
            if weight:
                for i, v in enumerate(vector):
                    coords[i] += weight * v
        return tuple(coords)


def local_map(ring, suffix=False, shift=0):
    """Sparse columns of the matrix at b or c, indexed by input (p, q)."""
    d = ring.d
    columns = defaultdict(list)
    coeffs = [ring.one]
    for s in range(d):
        if s:
            # Multiply by u - zeta^a v, indexing coefficients by v-degree.
            a = d - s + shift if suffix else s - 1
            factor = tuple(-x for x in ring.power(a))
            new = coeffs + [ring.zero]
            for q, value in enumerate(coeffs):
                new[q + 1] = add(new[q + 1], ring.mul(factor, value))
            coeffs = new
        for q, value in enumerate(coeffs):
            for i in range(d - s + q):
                columns[i + s - q, q].append((i, s, value))
    return columns


def contract(ring, shift=0):
    """Keep both matrix factors separate on each contributing input word."""
    k = ring.d - 1
    left, right = local_map(ring), local_map(ring, suffix=True, shift=shift)
    outputs = defaultdict(list)
    for (p, q), xs in left.items():
        for (u, v), ys in right.items():
            r, ell = k - p - u, k - q - v
            if min(r, ell) < 0:
                continue
            for i, s, x in xs:
                for j, t, y in ys:
                    outputs[r, ell, i, j, s, t].append((x, y))
    return outputs


def check(d):
    ring, k = Ring(d), d - 1
    outputs = contract(ring)
    groups = {}
    top = high = 0
    for key in product(range(d), repeat=6):
        r, ell, i, j, s, t = key
        terms = tuple(outputs.get(key, ()))
        direct, tagged = ring.direct(terms), ring.tagged(terms)
        if direct != tagged:
            raise AssertionError(("tag", d, key, direct, tagged))
        phase = None
        if s + t >= k:
            expected = ring.zero
            if s + t > k:
                high += 1
            elif r + ell + i + j == k:
                top += 1
                phase = s * (k - ell) % d
                expected = ring.power(phase)
                if ring.mul(tagged, ring.power(-phase)) != ring.one:
                    raise AssertionError(("correction", d, key))
            if direct != expected:
                raise AssertionError(("join", d, key, direct, expected))
        groups[terms, phase] = direct
    if top != d * comb(k + 3, 3) or high != d**5 * k // 2:
        raise AssertionError(("sector counts", d, top, high))

    # Expand each powered matrix *before* choosing a single pair of tags.
    # Ordered pairs of these representatives exhaust the distinct inputs
    # to this calculation, including cancellations in the higher sectors.
    for ((xs, a), x), ((ys, b), y) in product(groups.items(), repeat=2):
        terms = [(ring.mul(u, w), ring.mul(v, z)) for (u, v), (w, z) in product(xs, ys)]
        value = ring.tagged(terms)
        if value != ring.mul(x, y):
            raise AssertionError(("powered tag", d, xs, ys))
        if a is not None and b is not None:
            if ring.mul(value, ring.power(-a - b)) != ring.one:
                raise AssertionError(("powered correction", d, a, b))

    # Shift g_k by one factor. At s=1,t=k the forbidden coefficient
    # [u v^k] should now survive, even after tag descent.
    if d > 1:
        bad = contract(ring, shift=1)[k - 1, 0, 0, 0, 1, k]
        if ring.direct(bad) == ring.zero or ring.tagged(bad) != ring.direct(bad):
            raise AssertionError(("shifted suffix", d))
    print(
        f"d={d}  tags={len(ring.tags)}  one-copy entries={d**6}  "
        f"top nonzero={top}  higher zeros={high}  two-copy groups={len(groups) ** 2}"
    )


if __name__ == "__main__":
    for d in range(1, 9):
        check(d)
    print(
        "Passed exact joins and tag descent for d=1..8. Rejected shifted suffix for d=2..8."
    )
