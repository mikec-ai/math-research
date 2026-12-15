"""Arithmetic and sampling checks for affine.md. No asymptotic threshold inferred."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import gcd, isqrt


def require(ok):
    if not ok:
        raise ArithmeticError("finite affine check failed")


def squarefree_part(n):
    scale = 1
    for d in range(2, isqrt(abs(n)) + 1):
        while n % (d*d) == 0:
            n //= d*d
            scale *= d
    return n, scale


def pell():
    ps = [n for n in range(2, 101) if all(n % k for k in range(2, isqrt(n) + 1))]
    zeros = roots = checks = 0
    for d, e in product(range(-12, 13), range(1, 13)):
        if not d or gcd(d, e) != 1:
            continue
        disc, scale = squarefree_part(e*d)
        pairs = defaultdict(list)
        for x, y in product(ps, repeat=2):
            c = e*x*x - d*y*y
            if c == 0:
                if d != e:
                    require(x*x == d and y*y == e)
                    zeros += 1
                continue
            u, v = e*x, scale*y
            g = gcd(u, v)
            u, v = u//g, v//g
            n = e*c//(g*g)
            require(u*u - disc*v*v == n and gcd(v, n) == 1)
            r = (u*pow(v, -1, abs(n))) % abs(n)
            require((r*r-disc) % n == 0)
            pairs[c, g, r, n].append((u, v))
            roots += 1
        for (_, _, _, n), family in pairs.items():
            for (u, v), (s, t) in combinations(family, 2):
                top, bottom = u*s-disc*v*t, v*s-u*t
                require(top % n == bottom % n == 0)
                require((top//n)**2 - disc*(bottom//n)**2 == 1)
                checks += 1
    require(min(zeros, roots, checks) > 0)
    print("zero ratios, roots, unit quotients", zeros, roots, checks)


def variance():
    tested = 0
    for p in [3, 5, 7]:
        for rows in [((1, 1), (2, 3), (-1, 0)), ((1, 1), (2, 1), (3, 1))]:
            for mask in range(1, 1 << p):
                # F=p times the uniform law on a nonempty forbidden set.
                f = [Fraction(p*((mask >> i) & 1), mask.bit_count()) for i in range(p)]
                values = [[f[(a*x+b) % p] if a % p else Fraction(0)
                           for x in range(p)] for a, b in rows]
                mean = [sum(col)/len(rows) for col in zip(*values)]
                for k in [1, 2, 3]:
                    lhs = cost = var = Fraction(0)
                    lists = list(product(values, repeat=k))
                    for draws in lists:
                        avg = [sum(col)/k for col in zip(*draws)]
                        common = [x for x in range(p) if avg[x] == 0]
                        if not common:
                            break
                        lhs += sum(mean[x] for x in common)/len(common)
                        cost += Fraction(p, len(common))
                        var += sum((v-m)**2 for v, m in zip(avg, mean))/p
                    else:
                        require(lhs**2 <= cost*var)
                        require(k*var*p <= len(lists)*sum(x*x for x in f))
                        tested += 1
    require(tested > 0)
    print("conditional variance cases", tested)


def heavy():
    tested = 0
    for p in [3, 5, 7, 11]:
        for slopes in combinations(range(-9, 10), 4):
            mu = Counter(d % p for d in slopes)
            counts = [mu[x] for x in range(p)]
            dropped = sum(n for n in counts if p*n > 2*len(slopes))
            require(p*dropped <= 2*sum(abs(p*n-len(slopes)) for n in counts))
            tested += 1
    print("heavy-slope bounds", tested)


if __name__ == "__main__":
    pell()
    variance()
    heavy()
