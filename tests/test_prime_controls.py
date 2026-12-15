"""Exact checks for isolated square blocks, reciprocal symbols and rational masks."""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, lcm, prod
from unittest import TestCase


def legendre(a, p):
    value = pow(a, (p-1)//2, p)
    return -1 if value == p-1 else value


def jacobi(a, n):
    out = 1
    p = 3
    while p*p <= n:
        while n % p == 0:
            out *= legendre(a, p)
            n //= p
        p += 2
    return out * (legendre(a, n) if n != 1 else 1)


class PrimeTests(TestCase):
    def test_anchors(self):
        for p in (11, 13, 17):
            anchors = {0, 1, 3}
            average = 0
            squares = {i*i % p for i in range(p)}
            for h in range(p):
                image = {(h+s) % p for s in squares}
                eligible = image-anchors
                outside = len(anchors-image)
                average += outside
                choices = list(combinations(eligible, outside))
                kept = Counter()
                for choice in choices:
                    selected = image-set(choice)
                    self.assertLessEqual(len(selected | anchors), (p+1)//2)
                    lost = sum((h+t*t) % p not in selected for t in range(p))
                    self.assertGreaterEqual(lost, 2*outside-1)
                    kept.update(selected)
                for x in image:
                    expected = F(len(eligible)-outside, len(eligible)) if x in eligible else F(1)
                    self.assertEqual(F(kept[x], len(choices)), expected)
            self.assertEqual(2*average, len(anchors)*(p-1))

    def test_frame(self):
        for p in (3, 5, 7, 11, 13):
            for b, c in product(range(p), repeat=2):
                val = sum(legendre(x+b, p)*legendre(x+c, p) for x in range(p))
                self.assertEqual(val, p*(b == c)-1)
        for q, r in combinations(range(3, 110, 2), 2):
            if gcd(q, r) == 1:
                self.assertEqual(jacobi(r-q, q)*jacobi(q-r, r), (-1)**((q//2)*(r//2)))

    def test_fixed_product(self):
        ps = [7, 11, 13]
        d = 8*prod(ps)
        for sign in (-1, 1):
            qs = [q for q in range(9, 15*d, 8) if q % 3 == (q+d) % 5 == 0
                  and prod(legendre(q, p) for p in ps) == sign]
            self.assertTrue(qs)
            for q in qs:
                self.assertEqual(gcd(q, q+d), 1)
                self.assertEqual(jacobi(d, q), sign)
                self.assertEqual(jacobi(-d, q+d), sign)
            for p in ps:
                for r in (1, 2, -1, -2):
                    for delta in (0, d):
                        self.assertEqual(sum(jacobi(p*r, q+delta) for q in qs), 0)

    def test_overlaps(self):
        h = 1024
        ps = [37, 41, 43, 47, 53, 59, 61, 67, 71]
        centers = [(16, 1), (1, 2), (-800, 9), (1536, 1), (2441, 30)]
        hits = {(p, s, t): {n for n in range(1, h+1) if (t*n-s) % p == 0}
                for p in ps for s, t in centers}
        types = Counter()
        for p, q in combinations(ps, 2):
            for (s, t), (u, v) in product(centers, repeat=2):
                actual = hits[p, s, t] & hits[q, u, v]
                self.assertLessEqual(len(actual), 1)
                for n in actual:
                    i, j = (t*n-s)//p, (v*n-u)//q
                    if i*j == 0:
                        types['zero'] += 1
                    elif (s, t) == (u, v):
                        types['same'] += 1
                        self.assertEqual(i % q, 0)
                        self.assertEqual(gcd(i//q, t), 1)
                        self.assertEqual((s+p*q*(i//q)) % t, 0)
                    else:
                        types['cross'] += 1
                        self.assertEqual((s*v-t*u) % gcd(i, j), 0)
                        self.assertEqual(gcd(t, i), 1)
                        self.assertEqual(gcd(v, j), 1)
                        period = lcm(i, j)
                        self.assertEqual((t*(n+period)-s) % i, 0)
                        self.assertEqual((v*(n+period)-u) % j, 0)
        self.assertEqual(set(types), {'zero', 'same', 'cross'})

    def test_moving_center(self):
        h = 127
        kinds = set()
        for t, s in product(range(1, 31), range(-30, 31)):
            if t == abs(s) or not s:
                continue
            x, z = h+t*t, h+s*s
            u, v = t-s, t+s
            for p in (7, 11, 13):
                if u % p:
                    continue
                for c, a in product(range(1, 7), range(p, 61, p)):
                    b, remainder = divmod(c*(x-z), a)
                    if remainder:
                        continue
                    center = (a+b)**2-4*c*x
                    self.assertEqual(center, (a-b)**2-4*c*z)
                    factor = a*a-c*u*u
                    self.assertEqual(factor % (p*p), 0)
                    self.assertEqual((center+4*c*h)*a*a, factor*(a*a-c*v*v))
                    if center == -4*c*h:
                        self.assertIn(c, (1, 4))
                        kinds.add('left' if not factor else 'right')
                    else:
                        self.assertGreaterEqual(abs(factor), p*p)
                        kinds.add('other')
                    self.assertEqual(t*(h+t*t)-s*(h+s*s), u*(h+t*t+t*s+s*s))
        self.assertEqual(kinds, {'left', 'right', 'other'})

    def test_two_center_cofactors(self):
        for gap in range(1, 180):
            weight = F()
            for g in range(1, gap+1):
                if gap % g == 0:
                    d = gap//g
                    phi = sum(gcd(r, d) == 1 for r in range(1, d+1))
                    weight += F(phi, g*d)
            self.assertEqual(weight, 1)
        cases = set()
        for r, s, p0, q0 in product(range(1, 10), range(1, 10), (11, 13), (17, 23)):
            d = r*p0-s*q0
            if not d or gcd(r, s) != 1 or gcd(r*s, d) != 1:
                continue
            for prime in (3, 5, 7, 11):
                zeros = sum((p0+s*j)*(q0+r*j) % prime == 0 for j in range(prime))
                self.assertEqual(zeros, 1 if r*s*d % prime == 0 else 2)
                cases.add((r % prime == 0, s % prime == 0, d % prime == 0))
                if r*s*d % prime == 0:
                    self.assertEqual(F(prime-2, prime-1),
                                     F(prime-1, prime)*(1-F(1, (prime-1)**2)))
        self.assertEqual(len(cases), 4)

    def test_outsider_mass(self):
        # Repetitions in the outsider residues must be counted by mass.
        for p in (5, 7, 11, 13, 17):
            for h, e, length in product((-3, 1, 8), (-2, 1, 3), range(1, p)):
                full = {(h+e*j*j) % p for j in range(p)}
                roots = range(length)
                used = {(h+e*j*j) % p for j in roots}
                room = len(full-used)
                other = [a for a in range(p) if a not in full][:room]
                xs = other+[a+p for a in other[::2]]+[h+e*p*p]
                counts = Counter(x % p for x in xs)
                self.assertLessEqual(len(set(counts) | used), (p+1)//2)
                negative = sum(legendre(e*(x-h), p) == -1 for x in xs)
                self.assertEqual(negative, sum(n for u, n in counts.items() if u not in full))
                self.assertLessEqual(negative**2, (p-length)*sum(n*n for n in counts.values()))

    def test_rough_character_truncation(self):
        primes = (2, 3, 5, 7, 11, 13)
        nmax = 2500
        for char in (lambda n: 1, lambda n: legendre(n, 17),
                     lambda n: (0 if n % 2 == 0 else (-1)**((n*n-1)//8))*legendre(n, 5)):
            exact = sum(char(n) for n in range(1, nmax+1) if gcd(n, prod(primes)) == 1)
            truncated = 0
            for order in range(len(primes)+1):
                for subset in combinations(primes, order):
                    d = prod(subset)
                    truncated += (-1)**order*char(d)*sum(char(n) for n in range(1, nmax//d+1))
                error = sum(nmax//prod(t) for t in combinations(primes, order+1))
                self.assertLessEqual(abs(truncated-exact), error)

    def test_lines(self):
        from green47.check_divisor_lines import check_anchors, check_graphs, check_grids
        self.assertEqual((check_grids(), check_anchors(), check_graphs()), (48, 8, 511))

    def test_opposite_image_collision_budget(self):
        for p in (5, 7, 11, 13, 17):
            e = next(v for v in range(2, p) if legendre(v, p) == -1)
            for i, j in product(range(1, p+1), repeat=2):
                dense = {t*t % p for t in range(i)}
                other = Counter(e*t*t % p for t in range(j))
                if len(dense | set(other)) > (p+1)//2:
                    continue
                self.assertEqual(dense & set(other), {0})
                self.assertLessEqual(len(other), p-i+1)
                self.assertLessEqual(j*j, (p-i+1)*sum(n*n for n in other.values()))
