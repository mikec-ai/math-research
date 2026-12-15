"""Small, exact determinant tests for green47/interpolation and green58/resultants."""
from fractions import Fraction
from itertools import combinations, permutations, product
from math import comb, factorial, lcm, prod
from unittest import TestCase


def det(a):
    n = len(a)
    return sum((-1)**sum(u > v for u, v in combinations(perm, 2))
               * prod(a[i][j] for i, j in enumerate(perm)) for perm in permutations(range(n)))


def valuation(n, p):
    power = 0
    while n and n % p == 0:
        n //= p
        power += 1
    return power


def exponent(i, r, p):
    total = 0
    while r <= i:
        total += i//r
        r *= p
    return total


class Interpolation(TestCase):
    def test_p_ordering(self):
        for p in (2, 3, 5, 7):
            for r in range(1, p+1):
                for mask in combinations(range(p), r):
                    xs = [mask[i % r]+p*(i//r) for i in range(51)]
                    for i in range(1, 15):
                        e = exponent(i, r, p)
                        self.assertEqual(valuation(prod(xs[i]-a for a in xs[:i]), p), e)
                        for x in xs[:i+1]:
                            self.assertLessEqual(valuation(prod(x-a for a in xs[:i+1]
                                                                 if x != a), p), e)
                        self.assertTrue(all(prod(x-a for a in xs[:i]) % (p**e) == 0
                                            for x in xs[i:]))
                        if 2*r >= p+1:
                            self.assertLessEqual(e, valuation(factorial(2*i), p))

    def test_confluent(self):
        for ms in product((1, 2), repeat=3):
            nodes = list(zip([2, 5, 13], ms))
            table = [[comb(i, j)*x**(i-j) if i >= j else 0 for i in range(sum(ms))]
                     for x, m in nodes for j in range(m)]
            self.assertEqual(det(table),
                             prod((y-x)**(m*n) for (x, m), (y, n) in combinations(nodes, 2)))


class Resultants(TestCase):
    def test_specialization(self):
        for m, k in product(range(1, 6), range(1, 9)):
            coeffs = [[comb(i+j, i)*comb(k+i+j-1, i+j) for i in range(m)] for j in range(m)]
            self.assertEqual(det(coeffs), prod(comb(k+j-1, j) for j in range(m)))

    def test_denominators(self):
        for a, b in [([1, 9], [22, 28]), ([1, 7, 13], [4, 10, 16])]:
            sums = [[x+y for y in b] for x in a]
            self.assertTrue(all(z in (5, 11, 17, 23, 29, 31, 37) for row in sums for z in row))
            m = len(a)
            r = prod(z for row in sums for z in row)
            v = prod(y-x for side in (a, b) for x, y in combinations(side, 2))
            for k in range(1, 5):
                ds = [prod(row[j]**k for row, j in zip(sums, perm))
                      for perm in permutations(range(m))]
                self.assertEqual(lcm(*ds), r**k)
                q = r**k * det([[Fraction(1, x**k) for x in row] for row in sums])/v
                self.assertEqual(q.denominator, 1)
                if k == 1:
                    self.assertEqual(q, 1)
                if k == 2 and m == 2:
                    self.assertEqual(q, 1750)

    def test_exact_residues(self):
        for a, b in product(permutations([1, 4]), permutations([2, 3])):
            q = (a[0]+b[0])*(a[1]+b[1]) + (a[0]+b[1])*(a[1]+b[0])
            self.assertEqual(q % 5, 0)
        self.assertNotEqual(2*(1+2)**2 % 5, 0)
